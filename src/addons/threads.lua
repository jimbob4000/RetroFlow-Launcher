Threads = {}
Threads.Generation = 0

local Queue = {}
local Task = nil

local Trash = {
    Type = nil,
    Garbadge = nil
}

local uniques = {}

function Threads.bumpGeneration()
    Threads.Generation = Threads.Generation + 1
end

local function valid_image_handle(image)
    return type(image) == "number" and image ~= 0 and image ~= 1
end

-- Leak fix: a finished or dropped task must not clear the entry of a newer task
-- queued for the same key (the old task was removed, then the key re-added).
local function release_unique(task)
    if task and uniques[task.UniqueKey] == task then
        uniques[task.UniqueKey] = nil
    end
end

-- Starts the next queued task, if any. Returns true if a load was started.
local function start_next()
    local new_order = {}
    for _, v in ipairs(Queue) do
        if v.Type == "Skip" then
        else
            new_order[#new_order + 1] = v
        end
    end
    Queue = new_order
    if #Queue == 0 then
        return false
    end
    Task = table.remove(Queue, 1)
    if Task.Type == "ImageLoad" then
        if Task.Path then
            local Task_Path_GSub = Task.Path:gsub("%%", "%%%%")
            Graphics.loadImageAsync(Task_Path_GSub)
            return true
        else
            release_unique(Task)
            Task = nil
        end
    end
    return false
end

-- Collects the finished task's result.
local function collect()
    local f_save = function()
        Trash.Type = Task.Type
        Trash.Link = Task.Link
        if Task.Type == "ImageLoad" then
            -- Leak fix: getAsyncResult returns the handle as a string; convert it so
            -- valid_image_handle accepts it and unwanted results really get freed.
            local result = tonumber(System.getAsyncResult())
            -- Speed: only check the file is still there when the load did not give an image
            -- (doesFileExist costs a few ms on the main thread for every cover).
            if not valid_image_handle(result) and not System.doesFileExist(Task.Path) then
                error("File not found?")
            end
            if Task.Generation == Threads.Generation then
                local current = Task.Table[Task.Index]
                if Task.Table ~= Trash and valid_image_handle(tonumber(current)) and valid_image_handle(result) then
                    -- a duplicate load for an entry that already has an image: keep the one in use
                    Graphics.freeImage(result)
                else
                    Task.Table[Task.Index] = result
                end
            elseif valid_image_handle(result) then
                Graphics.freeImage(result)
            end
        elseif Task.Type == "Skip" then
            
        end
        release_unique(Task)
        Task = nil
    end
    local TempTask = Task
    local success, err = pcall(f_save)
    if success then
        if Task == nil then
            if TempTask.OnComplete then
                TempTask.OnComplete()
            end
        end
    else
        Task.Retry = Task.Retry - 1
        if Task.Retry > 0 then
            table.insert(Queue, Task)
        else
            release_unique(Task)
        end
        Task = nil
    end
end

function Threads.update()
    if (#Queue == 0 and not Task) or System.getAsyncState() == 0 then
        return
    end
    if Task then
        collect()
    end
    -- Speed: start the next load straight away instead of on the next frame,
    -- so the loader thread is not left idle for a frame between covers.
    if not Task and #Queue > 0 then
        start_next()
    end
    if Trash.Garbadge then
        if Trash.Type == "ImageLoad" then
            if valid_image_handle(Trash.Garbadge) then
                Graphics.freeImage(Trash.Garbadge)
            end
        end
        Trash.Garbadge = nil
    end
end

function Threads.clear()
    Threads.bumpGeneration()
    Queue = {}
    uniques = {}
    if Task ~= nil then
        Task.Table = Trash
        Task.Index = "Garbadge"
    end
end

---@param UniqueKey string
---@param T table
---@return boolean
---Adds task to threads
function Threads.addTask(UniqueKey, T)
    if UniqueKey and uniques[UniqueKey] or not UniqueKey then
        return false
    end
    local newTask = {
        Type = T.Type,
        Table = T.Table,
        Index = T.Index,
        Path = T.Path,
        Retry = 1,
        UniqueKey = UniqueKey,
        Generation = T.Generation or Threads.Generation
    }
    Queue[#Queue + 1] = newTask
    uniques[UniqueKey] = newTask
    return true
end

---@param UniqueKey string
---Removes task by `UniqueKey`
function Threads.remove(UniqueKey)
    if uniques[UniqueKey] then
        if Task == uniques[UniqueKey] then
            Task.Table, Task.Index = Trash, "Garbadge"
        else
            uniques[UniqueKey].Type = "Skip"
        end
        uniques[UniqueKey] = nil
    end
end

---@param UniqueKey string
---Checks if task is in order by `UniqueKey`
function Threads.check(UniqueKey)
    return uniques[UniqueKey] ~= nil
end
