local db_Cache_Folder = "ux0:/data/RetroFlow/CACHE/"

local db_Cached_File_files = (db_Cache_Folder .. "db_files.lua")
local db_Cached_File_folders = (db_Cache_Folder .. "db_folders.lua")
local db_Cached_File_all_games = (db_Cache_Folder .. "db_all_games.lua")

local db_Cached_File_games = (db_Cache_Folder .. "db_games.lua")
local db_Cached_File_homebrews = (db_Cache_Folder .. "db_homebrews.lua")
local db_Cached_File_psp = (db_Cache_Folder .. "db_psp.lua")
local db_Cached_File_psx = (db_Cache_Folder .. "db_psx.lua")
local db_Cached_File_n64 = (db_Cache_Folder .. "db_n64.lua")
local db_Cached_File_snes = (db_Cache_Folder .. "db_snes.lua")
local db_Cached_File_nes = (db_Cache_Folder .. "db_nes.lua")
local db_Cached_File_n3ds = (db_Cache_Folder .. "db_n3ds.lua")
local db_Cached_File_nds = (db_Cache_Folder .. "db_nds.lua")
local db_Cached_File_gba = (db_Cache_Folder .. "db_gba.lua")
local db_Cached_File_gbc = (db_Cache_Folder .. "db_gbc.lua")
local db_Cached_File_gb = (db_Cache_Folder .. "db_gb.lua")
local db_Cached_File_dreamcast = (db_Cache_Folder .. "db_dreamcast.lua")
local db_Cached_File_sega_cd = (db_Cache_Folder .. "db_sega_cd.lua")
local db_Cached_File_32x = (db_Cache_Folder .. "db_32x.lua")
local db_Cached_File_md = (db_Cache_Folder .. "db_md.lua")
local db_Cached_File_sms = (db_Cache_Folder .. "db_sms.lua")
local db_Cached_File_gg = (db_Cache_Folder .. "db_gg.lua")
local db_Cached_File_tg16 = (db_Cache_Folder .. "db_tg16.lua")
local db_Cached_File_tgcd = (db_Cache_Folder .. "db_tgcd.lua")
local db_Cached_File_pce = (db_Cache_Folder .. "db_pce.lua")
local db_Cached_File_pcecd = (db_Cache_Folder .. "db_pcecd.lua")
local db_Cached_File_amiga = (db_Cache_Folder .. "db_amiga.lua")
local db_Cached_File_c64 = (db_Cache_Folder .. "db_c64.lua")
local db_Cached_File_wswan_col = (db_Cache_Folder .. "db_wswan_col.lua")
local db_Cached_File_wswan = (db_Cache_Folder .. "db_wswan.lua")
local db_Cached_File_msx2 = (db_Cache_Folder .. "db_msx2.lua")
local db_Cached_File_msx1 = (db_Cache_Folder .. "db_msx1.lua")
local db_Cached_File_zxs = (db_Cache_Folder .. "db_zxs.lua")
local db_Cached_File_atari_7800 = (db_Cache_Folder .. "db_atari_7800.lua")
local db_Cached_File_atari_5200 = (db_Cache_Folder .. "db_atari_5200.lua")
local db_Cached_File_atari_2600 = (db_Cache_Folder .. "db_atari_2600.lua")
local db_Cached_File_atari_lynx = (db_Cache_Folder .. "db_atari_lynx.lua")
local db_Cached_File_colecovision = (db_Cache_Folder .. "db_colecovision.lua")
local db_Cached_File_vectrex = (db_Cache_Folder .. "db_vectrex.lua")
local db_Cached_File_rebox = (db_Cache_Folder .. "db_rebox.lua")
local db_Cached_File_fba = (db_Cache_Folder .. "db_fba.lua")
local db_Cached_File_mame_2003_plus = (db_Cache_Folder .. "db_mame_2003_plus.lua")
local db_Cached_File_mame_2000 = (db_Cache_Folder .. "db_mame_2000.lua")
local db_Cached_File_neogeo = (db_Cache_Folder .. "db_neogeo.lua")
local db_Cached_File_ngpc = (db_Cache_Folder .. "db_ngpc.lua")
local db_Cached_File_psm = (db_Cache_Folder .. "db_psm.lua")
local db_Cached_File_scummvm = (db_Cache_Folder .. "db_scummvm.lua")
local db_Cached_File_pico8 = (db_Cache_Folder .. "db_pico8.lua")
local db_Cached_File_atari_st = (db_Cache_Folder .. "db_atari_st.lua")
local db_Cached_File_dos = (db_Cache_Folder .. "db_dos.lua")
local db_Cached_File_easyrpg = (db_Cache_Folder .. "db_easyrpg.lua")
local db_Cached_File_sysapps = (db_Cache_Folder .. "db_sysapps.lua")
-- local db_Cached_File_favorites = (db_Cache_Folder .. "db_favorites.lua")


function delete_tables()
    -- List directory
    db_Cached_Files = System.listDirectory(db_Cache_Folder)

    -- Delete old files
    for i, file in pairs(db_Cached_Files) do
        if file.directory then
            System.deleteDirectory(db_Cache_Folder .. file.name)
        else
            System.deleteFile(db_Cache_Folder .. file.name)
        end
    end
end

-- PRINT ALL TABLES AT ONCE 
function print_tables()

    -- Create directories - Database Cache
    System.createDirectory(db_Cache_Folder)

    -- Delete old files
    delete_tables()
    
    -- START CREATE DATABASE CACHE

    -- local db_files = assert(io.open(db_Cached_File_files, "w"))
    -- printTable(files_table, db_files)
    -- db_files:close()

    -- local db_folders = assert(io.open(db_Cached_File_folders, "w"))
    -- printTable(folders_table, db_folders)
    -- db_folders:close()

    local db_games = open_table_file_for_save(db_Cached_File_games)
    printTable(games_table, db_games)
    finish_table_file_save(db_games)

    local db_homebrews = open_table_file_for_save(db_Cached_File_homebrews)
    printTable(homebrews_table, db_homebrews)
    finish_table_file_save(db_homebrews)

    local db_psp = open_table_file_for_save(db_Cached_File_psp)
    printTable(psp_table, db_psp)
    finish_table_file_save(db_psp)

    local db_psx = open_table_file_for_save(db_Cached_File_psx)
    printTable(psx_table, db_psx)
    finish_table_file_save(db_psx)

    local db_n64 = open_table_file_for_save(db_Cached_File_n64)
    printTable(n64_table, db_n64)
    finish_table_file_save(db_n64)

    local db_snes = open_table_file_for_save(db_Cached_File_snes)
    printTable(snes_table, db_snes)
    finish_table_file_save(db_snes)

    local db_nes = open_table_file_for_save(db_Cached_File_nes)
    printTable(nes_table, db_nes)
    finish_table_file_save(db_nes)

    local db_n3ds = open_table_file_for_save(db_Cached_File_n3ds)
    printTable(n3ds_table, db_n3ds)
    finish_table_file_save(db_n3ds)

    local db_nds = open_table_file_for_save(db_Cached_File_nds)
    printTable(nds_table, db_nds)
    finish_table_file_save(db_nds)
    
    local db_gba = open_table_file_for_save(db_Cached_File_gba)
    printTable(gba_table, db_gba)
    finish_table_file_save(db_gba)

    local db_gbc = open_table_file_for_save(db_Cached_File_gbc)
    printTable(gbc_table, db_gbc)
    finish_table_file_save(db_gbc)

    local db_gb = open_table_file_for_save(db_Cached_File_gb)
    printTable(gb_table, db_gb)
    finish_table_file_save(db_gb)

    local db_dreamcast = open_table_file_for_save(db_Cached_File_dreamcast)
    printTable(dreamcast_table, db_dreamcast)
    finish_table_file_save(db_dreamcast)

    local db_sega_cd = open_table_file_for_save(db_Cached_File_sega_cd)
    printTable(sega_cd_table, db_sega_cd)
    finish_table_file_save(db_sega_cd)

    local db_sega_32x = open_table_file_for_save(db_Cached_File_32x)
    printTable(s32x_table, db_sega_32x)
    finish_table_file_save(db_sega_32x)

    local db_md = open_table_file_for_save(db_Cached_File_md)
    printTable(md_table, db_md)
    finish_table_file_save(db_md)

    local db_sms = open_table_file_for_save(db_Cached_File_sms)
    printTable(sms_table, db_sms)
    finish_table_file_save(db_sms)

    local db_gg = open_table_file_for_save(db_Cached_File_gg)
    printTable(gg_table, db_gg)
    finish_table_file_save(db_gg)

    local db_tg16 = open_table_file_for_save(db_Cached_File_tg16)
    printTable(tg16_table, db_tg16)
    finish_table_file_save(db_tg16)

    local db_tgcd = open_table_file_for_save(db_Cached_File_tgcd)
    printTable(tgcd_table, db_tgcd)
    finish_table_file_save(db_tgcd)

    local db_pce = open_table_file_for_save(db_Cached_File_pce)
    printTable(pce_table, db_pce)
    finish_table_file_save(db_pce)

    local db_pcecd = open_table_file_for_save(db_Cached_File_pcecd)
    printTable(pcecd_table, db_pcecd)
    finish_table_file_save(db_pcecd)

    local db_amiga = open_table_file_for_save(db_Cached_File_amiga)
    printTable(amiga_table, db_amiga)
    finish_table_file_save(db_amiga)

    local db_c64 = open_table_file_for_save(db_Cached_File_c64)
    printTable(c64_table, db_c64)
    finish_table_file_save(db_c64)

    local db_wswan_col = open_table_file_for_save(db_Cached_File_wswan_col)
    printTable(wswan_col_table, db_wswan_col)
    finish_table_file_save(db_wswan_col)

    local db_wswan = open_table_file_for_save(db_Cached_File_wswan)
    printTable(wswan_table, db_wswan)
    finish_table_file_save(db_wswan)

    local db_msx2 = open_table_file_for_save(db_Cached_File_msx2)
    printTable(msx2_table, db_msx2)
    finish_table_file_save(db_msx2)

    local db_msx1 = open_table_file_for_save(db_Cached_File_msx1)
    printTable(msx1_table, db_msx1)
    finish_table_file_save(db_msx1)

    local db_zxs = open_table_file_for_save(db_Cached_File_zxs)
    printTable(zxs_table, db_zxs)
    finish_table_file_save(db_zxs)

    local db_atari_7800 = open_table_file_for_save(db_Cached_File_atari_7800)
    printTable(atari_7800_table, db_atari_7800)
    finish_table_file_save(db_atari_7800)

    local db_atari_5200 = open_table_file_for_save(db_Cached_File_atari_5200)
    printTable(atari_5200_table, db_atari_5200)
    finish_table_file_save(db_atari_5200)

    local db_atari_2600 = open_table_file_for_save(db_Cached_File_atari_2600)
    printTable(atari_2600_table, db_atari_2600)
    finish_table_file_save(db_atari_2600)

    local db_atari_lynx = open_table_file_for_save(db_Cached_File_atari_lynx)
    printTable(atari_lynx_table, db_atari_lynx)
    finish_table_file_save(db_atari_lynx)

    local db_colecovision = open_table_file_for_save(db_Cached_File_colecovision)
    printTable(colecovision_table, db_colecovision)
    finish_table_file_save(db_colecovision)

    local db_vectrex = open_table_file_for_save(db_Cached_File_vectrex)
    printTable(vectrex_table, db_vectrex)
    finish_table_file_save(db_vectrex)

    local db_rebox = open_table_file_for_save(db_Cached_File_rebox)
    printTable(rebox_table, db_rebox)
    finish_table_file_save(db_rebox)

    local db_fba = open_table_file_for_save(db_Cached_File_fba)
    printTable(fba_table, db_fba)
    finish_table_file_save(db_fba)

    local db_mame_2003_plus = open_table_file_for_save(db_Cached_File_mame_2003_plus)
    printTable(mame_2003_plus_table, db_mame_2003_plus)
    finish_table_file_save(db_mame_2003_plus)

    local db_mame_2000 = open_table_file_for_save(db_Cached_File_mame_2000)
    printTable(mame_2000_table, db_mame_2000)
    finish_table_file_save(db_mame_2000)

    local db_neogeo = open_table_file_for_save(db_Cached_File_neogeo)
    printTable(neogeo_table, db_neogeo)
    finish_table_file_save(db_neogeo)

    local db_ngpc = open_table_file_for_save(db_Cached_File_ngpc)
    printTable(ngpc_table, db_ngpc)
    finish_table_file_save(db_ngpc)

    local db_psm = open_table_file_for_save(db_Cached_File_psm)
    printTable(psm_table, db_psm)
    finish_table_file_save(db_psm)

    local db_scummvm = open_table_file_for_save(db_Cached_File_scummvm)
    printTable(scummvm_table, db_scummvm)
    finish_table_file_save(db_scummvm)

    local db_pico8 = open_table_file_for_save(db_Cached_File_pico8)
    printTable(pico8_table, db_pico8)
    finish_table_file_save(db_pico8)

    local db_atari_st = open_table_file_for_save(db_Cached_File_atari_st)
    printTable(atari_st_table, db_atari_st)
    finish_table_file_save(db_atari_st)

    local db_dos = open_table_file_for_save(db_Cached_File_dos)
    printTable(dos_table, db_dos)
    finish_table_file_save(db_dos)

    local db_easyrpg = open_table_file_for_save(db_Cached_File_easyrpg)
    printTable(easyrpg_table, db_easyrpg)
    finish_table_file_save(db_easyrpg)

    local db_sysapps = open_table_file_for_save(db_Cached_File_sysapps)
    printTable(sysapps_table, db_sysapps)
    finish_table_file_save(db_sysapps)

    -- local db_favorites = assert(io.open(db_Cached_File_favorites, "w"))
    -- printTable(favorites_table, db_favorites)
    -- db_favorites:close()

    -- END CREATE DATABASE CACHE

end


-- PRINT TABLES PER SYSTEM (Useful for when covers are downloaded)


function print_table_system(def_user_db_file, def_table_name)
    -- Create directories - Database Cache
    local db_Cached_File_files = (db_Cache_Folder .. (def_user_db_file))
    local db_files = open_table_file_for_save(db_Cached_File_files)
    printTable((def_table_name), db_files)
    finish_table_file_save(db_files)
end

function print_table_recently_played()
    local db_Cached_File_recently_played = "ux0:/data/RetroFlow/recently_played.lua"
    local table_to_save = recently_played_full_table or recently_played_table

    -- Create directories - Database Cache
    local db_recently_played = open_table_file_for_save(db_Cached_File_recently_played)
    printTable(table_to_save, db_recently_played)
    finish_table_file_save(db_recently_played)
end

function print_table_recently_played_pre_launch()
    local db_Cached_File_recently_played = "ux0:/data/RetroFlow/recently_played.lua"

    -- Create directories - Database Cache
    local db_recently_played = open_table_file_for_save(db_Cached_File_recently_played)
    printTable(recently_played_pre_launch_table, db_recently_played)
    finish_table_file_save(db_recently_played)
end

function print_table_renamed_games()
    local db_Cached_File_renamed_games = "ux0:/data/RetroFlow/renamed_games.lua"

    -- Create directories - Database Cache
    local db_renamed_games = open_table_file_for_save(db_Cached_File_renamed_games)
    printTable(renamed_games_table, db_renamed_games)
    finish_table_file_save(db_renamed_games)
end

function print_table_launch_overrides()
    local db_Cached_File_launch_overrides = "ux0:/data/RetroFlow/launch_overrides.lua"

    -- Create directories - Database Cache
    local db_launch_overrides = open_table_file_for_save(db_Cached_File_launch_overrides)
    printTable(launch_overrides_table, db_launch_overrides)
    finish_table_file_save(db_launch_overrides)
end

function print_table_hidden_games()
    local db_Cached_File_hidden_games = "ux0:/data/RetroFlow/hidden_games.lua"

    -- Create directories - Database Cache
    local db_hidden_games = open_table_file_for_save(db_Cached_File_hidden_games)
    printTable(hidden_games_table, db_hidden_games)
    finish_table_file_save(db_hidden_games)
end

function print_table_rom_dirs(def_table_name)
    local db_Cached_File_rom_directories = "ux0:/data/RetroFlow/rom_directories.lua"

    -- Create directories - Database Cache
    local db_rom_directories = open_table_file_for_save(db_Cached_File_rom_directories)
    table.sort((def_table_name), function(a, b) return (a.v:lower() < b.v:lower()) end)
    printTable((def_table_name), db_rom_directories)
    finish_table_file_save(db_rom_directories)
end

function print_table_collection_files(def_table_name)
    local db_Cached_File_collections = "ux0:/data/RetroFlow/collections.lua"

    -- Create directories - Database Cache
    local db_collections = open_table_file_for_save(db_Cached_File_collections)
    -- table.sort((def_table_name), function(a, b) return (a.v:lower() < b.v:lower()) end)
    printTable((def_table_name), db_collections)
    finish_table_file_save(db_collections)
end

function print_table_collection(def_user_db_file, def_table_name)
    local db_Cached_Folder_collections = "ux0:/data/RetroFlow/COLLECTIONS/"
    local db_Cached_File_collections = (db_Cached_Folder_collections .. (def_user_db_file))
    local db_file_collection = open_table_file_for_save(db_Cached_File_collections)
    printTable((def_table_name), db_file_collection)
    finish_table_file_save(db_file_collection)
end

function print_missing_covers()
    local db_Cached_File_missing_covers = "ux0:/data/RetroFlow/TITLES/missing_covers.lua"

    -- Create directories - Database Cache
    local db_missing_covers = open_table_file_for_save(db_Cached_File_missing_covers)
    printTable(missing_artwork_table, db_missing_covers)
    finish_table_file_save(db_missing_covers)
end

function print_missing_snaps()
    local db_Cached_File_missing_snaps = "ux0:/data/RetroFlow/TITLES/missing_snaps.lua"

    -- Create directories - Database Cache
    local db_missing_snaps = open_table_file_for_save(db_Cached_File_missing_snaps)
    printTable(missing_artwork_table, db_missing_snaps)
    finish_table_file_save(db_missing_snaps)
end

-- MAIN PRINT FUNCTION

--[[
Source and credit: https://gist.github.com/marcotrosi/163b9e890e012c6a460a

Notes:
A simple function to print tables or to write tables into files.
Great for debugging but also for data storage.
When writing into files the 'return' keyword will be added automatically,
so the tables can be loaded with 'dofile()' into a variable.
The basic datatypes table, string, number, boolean and nil are supported.
The tables can be nested and have number and string indices.
This function has no protection when writing files without proper permissions and
when datatypes other then the supported ones are used.
--]]

-- t = table
-- f = filename [optional]
function printTable(t, f)

   local function printTableHelper(obj, cnt)

      local cnt = cnt or 0

      if type(obj) == "table" then

         io.write("\n", string.rep("\t", cnt), "{\n")
         cnt = cnt + 1

         for k,v in pairs(obj) do

            if not (type(k) == "string" and string.match(k, "ricon")) then -- Custom edit - ricon removed (breaks single cover download)
               if type(k) == "string" then
                  io.write(string.rep("\t",cnt), '["'..k..'"]', ' = ')
               end

               if type(k) == "number" then
                  io.write(string.rep("\t",cnt), "["..k.."]", " = ")
               end

               printTableHelper(v, cnt)
               io.write(",\n")
            end
         end

         cnt = cnt-1
         io.write(string.rep("\t", cnt), "}")

      elseif type(obj) == "string" then
         io.write(string.format("%q", obj))

      else
         io.write(tostring(obj))
      end 
   end

   if f == nil then
      printTableHelper(t)
   else
      io.output(f)
      io.write("return")
      printTableHelper(t)
      io.output(io.stdout)
   end
end
