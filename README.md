
# RetroFlow Launcher

[![](https://github.com/jimbob4000/RetroFlow-Launcher/raw/main/Media/main_screen.png "main_screen")](https://github.com/jimbob4000/RetroFlow-Launcher/blob/main/Media/main_screen.png)

<!--- **Project archived:** RetroFlow is no longer in active development. --->

## About
RetroFlow Launcher is an expanded version of [HexFlow Launcher](https://github.com/VitaHEX-Games/HexFlow-Launcher); a 3D coverflow-style launcher for PS Vita. 

RetroFlow lets you integrate retro games into a single launcher without the need to create bubbles for each game.

**Supported systems:**

* **Sony**: PS Vita, PSP, PlayStation, PlayStation Mobile.
* **Nintendo**: Nintendo 64, Nintendo 3DS, Nintendo DS, Super Nintendo (SNES), Nintendo Entertainment System (NES), Game Boy, Game Boy Color, Game Boy Advance.
* **Sega**: Sega Dreamcast, Sega Mega Drive / Genesis, Sega CD, Sega 32X, Sega Master System, Sega Game Gear.
* **NEC**: PC Engine, PC Engine CD, TurboGrafx-16, TurboGrafx-CD.
* **SNK**: Neo Geo (FBA 2012), Neo Geo Pocket Color.
* **Atari**: Atari Lynx, Atari 2600, Atari 5200, Atari 7800, Atari ST.
* **Commodore**: Commodore Amiga, Commodore 64.
* **Bandai**: WonderSwan, WonderSwan Color.
* **Microsoft**: MS-DOS.
* **Arcade**: ReBOX, FBA 2012, MAME 2003 Plus, MAME 2000.
* **Other systems**: MSX, MSX2, ZX Spectrum, ColecoVision, Vectrex, ScummVM, EasyRPG, PICO-8.


**Main features added since forking HexFlow:**

* No need to create bubbles for games
* Retro game categories added
* Create your own categories (Collections)
* Favourite and Recently played categories
* Ability to hide individual categories and collections.
* Ability to search for games
* Ability to rename games
* Support for game background images
* Support for multiple music tracks
* Support for multiple wallpapers
* Load from cache for faster startup
* File browser added for setting up game directories
* Smooth scrolling of game covers
* Covers load much faster
* Fully translated
* Additional 2D list and side-scrolling views
* Physical Vita game cartridge support

 
**Note:**
RetroFlow runs as a homebrew app and does not replace the PS Vita LiveArea. However, you can hide the LiveArea and have RetroFlow reopen after you close a game by installing the [Return to Launcher plugin](https://github.com/jimbob4000/Vita-Return-to-Launcher). See the [FAQ for setup instructions](https://github.com/jimbob4000/RetroFlow-Launcher/blob/main/docs/FAQs.md#can-retroflow-reopen-after-i-close-a-game).


# Quick Start

1. Install RetroFlow.
2. Install RetroArch and/or Adrenaline if required.
3. Copy your games into the RetroFlow ROM folders or configure your own directories.
4. Open RetroFlow and select Rescan.
5. Download covers and enjoy your library.

For full setup instructions, see the Installation & Setup section below.

# Installation & Setup

## 1. Install the RetroFlow VPK

* Install the [latest version of RetroFlow](https://github.com/jimbob4000/RetroFlow-Launcher/releases) 
* On the first run it will install some required files for Adrenaline if necessary.
* Adrenaline Bubble Booter will be installed automatically if you haven't got it already, you will be prompted to restart the Vita if this is installed. 
* RetroFlow Adrenaline Launcher vpk will also be installed which is used for launching games with Adrenaline. You don't need to open this bubble, but keep it as RetroFlow uses it when launching games with Adrenaline.


## 2. Install any other necessary apps
* [Adrenaline v7](https://github.com/TheOfficialFloW/Adrenaline/releases/tag/v7) by TheOfficialFloW or [Adrenaline v8.1.0](https://github.com/isage/Adrenaline/releases/tag/v8.1.0) / [v8.0.2](https://github.com/isage/Adrenaline/releases/tag/v8.0.2) by Isage, for PSP and PS1 games. (Other versions unsupported).
* [DaedalusX64](https://github.com/Rinnegatamante/DaedalusX64-vitaGL/releases) is required for N64 games. 
* [RetroArch](https://www.retroarch.com/index.php?page=platforms) is supported for selected retro systems. Recommended version: [1.9.4](https://github.com/jimbob4000/RetroFlow-Launcher/blob/main/docs/Recommended-emulator-versions.md).
* [Emu4Vita++](https://github.com/noword/Emu4VitaPlus) is supported for selected retro systems. Version 0.71 or newer is required.
* [Flycast](https://www.psx-place.com/threads/release-flycast-vita-v-1-0-3-sega-dreamcast-emulator-for-psvita-pstv.38180/) is required to play Dreamcast games. Also see the [compatibility list](https://newflycast.rinnegatamante.it/)  as not all games are playable yet.
* [FAKE-08](https://github.com/jtothebell/fake-08/releases) is required for PICO-8 games.
* [ScummVM](https://www.scummvm.org/downloads/) is required for ScummVM games.  Recommended version: [2.6.1](https://github.com/jimbob4000/RetroFlow-Launcher/blob/main/docs/Recommended-emulator-versions.md).
* [DSVita](https://github.com/Grarak/DSVita) is required for Nintnedo DS games.
* [Azahar](https://github.com/Grarak/azahar) is required for Nintendo 3DS games.
* [EasyRPG Player](https://www.rinnegatamante.eu/vitadb/#/info/5) is required for EasyRPG games.
* [ReBOX](https://github.com/Reyanon/ReBOX/releases) is required for ReBOX arcade games. Version 1.3.0 or newer is required.



## 3. Check your PS1 and PSP are in the right Adrenaline folders


* PS1 and PSP games with eboot files should be saved here: `ux0:pspemu/PSP/GAME/`
* PSP ISO and CSO games should be saved here: `ux0:pspemu/ISO/`
* uma0, ur0, imc0 and xmc0 partitions are also supported.
* The partition you use for Adrenaline will also need to be selected in the 'Scan settings' in RetroFlow.
* **Tip:** PS1 games can also be launched using RetroArch, helpful for games which don't run well in Adrenaline.

## 4. Add your retro games to RetroFlow

For best results it's recommended that your games are named using the **no-intro** file naming convention, e.g. "Game Name (USA)", these names are used to download matching cover images.

#### Option 1 - Use the default folders

* Launch RetroFlow for the first time, RetroFlow will create the folders where you can save your games.
* Once it's finished loading; close RetroFlow and copy or move your favourite retro games into the relevant game subfolders here: `ux0:/data/RetroFlow/ROMS/`

#### Option 2 - Use your own game folders

* If you don't want to save your games in the RetroFlow data folder, you can use your own directories.
* Go to 'Scan settings' and then 'Edit game directories' to change the path to game folders.
* Once you are done, select 'Rescan' to find the games.

#### Disc based games

 * PC Engine CD and TurboGrafx-CD: RetroFlow will look for '.cue' files for these CD systems. Please make sure all the games are loose with the system's ROM folder with .cue files.
 * Dreamcast:  '.gdi' and '.cdi' games are supported.
 * PS1 using RetroArch - They will use the 'PCSX ReARMed' core, more information on supported extensions here: [https://docs.libretro.com/library/pcsx_rearmed/](https://docs.libretro.com/library/pcsx_rearmed/)

#### DSVita & Azahar
* The default and recommended ROM directories are `ux0:data/dsvita` and `ux0:/data/azahar/roms`. If you use a different directory you may not be able to fully configure the game settings in DSVita.

#### ReBOX
* The default ROM directory is `ux0:/data/RetroFlow/ROMS/ReBOX`. If your games are already in `ux0:/data/rebox/roms`, choose that folder in 'Edit game directories' instead.
* To also see your games in ReBOX's own list, add the RetroFlow folder in ReBOX under 'Settings > Folders'.
* Don't rename the .zip or .7z files, ReBOX needs the original MAME names, e.g. `sf2.zip`.


## 5. Rescan to find your games

* Press 'Start' and go to 'Scan Settings', select your Adrenaline location, and if you are using custom game folders, select those too, then select 'Rescan'.
* Your retro games should now appear when you restart the app.
* 'Startup scan' can be turned off once you have finished adding your games, the app will start faster when it's turned off.


## 6. Download covers & backgrounds

* To download cover images, press start, go to 'Artwork' then choose which covers or backgrounds you would like to download.
* From version 5 onwards you can also extract background images for PSP games from PSP iso files.
* If you add your own covers, rescan for them to be updated.

# FAQ's & Troubleshooting

Please see the [FAQ's](https://github.com/jimbob4000/RetroFlow-Launcher/blob/main/docs/FAQs.md) page for answers to common questions and issues.

# Controls

Navigate your library using the **DPad** or the **Left Stick** or with the **Touch Screen**.

**D-Pad Up**: Jump to the recently played / favourites category / select a random game, or filter categories to only show collections. (D-Pad Right when viewing games in list view)

**R/L triggers**: Skip 5 items

**Cross**: Select/Launch game/app

**Square**: Change Category

**Triangle**: Game Details/Game options menu/About

**Circle**: Change View/Cancel

**Start**: Settings menu

**Select**: Search

**D-Pad Down + Square**: Go back one category

**D-Pad Down + L/R triggers**: Skip games alphabetically

**Hold D-Pad Left/Right/Up/Down**: Scroll quickly through games/menus.


# Customisation


## Adding Custom game covers & backgrounds

#### Covers:
* Custom covers can be saved in the game folders here: `ux0:/data/RetroFlow/COVERS/`.

#### Backgrounds:
* Custom game backgrounds can be saved in the game folders here: `ux0:/data/RetroFlow/BACKGROUNDS/`.

#### Filenames:
* For Vita, PSP, PSX, PSM games and Homebrew the cover image file name must match the **Game ID** or the **Game Name** of each app. For PSP homebrews in eboot format, name the image using the name of the parent folder.
* For retro games the cover image name should match the **Game Name** i.e. "Game Name (USA).png".
* See the [FAQ's](https://github.com/jimbob4000/RetroFlow-Launcher/blob/main/docs/FAQs.md#custom-covers---how-do-i-add-custom-covers) page for more information.
* **Don't forget** you need to **rescan your games** so the custom cover is found.

#### Image format:
* Cover and background images must be in **png** format. 


## Adding Custom wallpaper & music

#### Wallpaper:
* You can add as many wallpapers as you like by saving them here: `ux0:/data/RetroFlow/WALLPAPER/`. 
* Images must be in .jpg or .png format, the recommended size is 960px x 544px. 
* Some custom backgrounds are available [HERE](https://github.com/andiweli/hexflow-covers/tree/main/Backgrounds)
You can change your background within the app by going to Settings > Theme > Custom background.

#### Custom Music:
* Songs can be added to `ux0:/data/RetroFlow/MUSIC/`. 
* Music can be in **.ogg** or **.mp3** format.

#### Custom Music to get you started:
* Check out the awesome 6 free-to-use loopable background music tracks by andiweli (a key contributor to the HexFlow and RetroFlow projects).
* You can download the tracks here: [https://github.com/andiweli/hexflow-covers/tree/main/Music](https://github.com/andiweli/hexflow-covers/tree/main/Music)
* The music was taken from the never released Amiga game "PhaseOut" back in the 90s for which he did the music for. Years later a C64 version [became available](https://www.c64-wiki.de/wiki/Phase_Out).



# Credits

* Original [HexFlow](https://github.com/VitaHEX-Games/HexFlow-Launcher) app by: VitaHex Games.
* Programming/UI: Sakis RG.
* Rinnegatamante and all the contributors to [Lua Player Plus Vita](http://rinnegatamante.github.io/lpp-vita/).
* [cy33hc](https://github.com/cy33hc) for vita launcher and copyicons, his work has been inspiring.
* Aurora wallpaper: Photo by [Maria Vojtovicova](https://unsplash.com/@maripopeo).
* Blur 2 and Blur 3 wallpaper by [Tech & ALL](https://techandall.com/10-blur-wallpapers-backgrounds-for-your-website/).

### Source
The lua code is all contained within this repository.
The lua code is interpreted by RetroFlow's [custom build of Lua Player Plus](https://github.com/jimbob4000/lpp-vita) for PSVITA. Thanks and credit to the Lua Player Plus Vita plus team, Rinnegatamante, and also cy33hc for vita launcher and copyicons. See the repo link above for full credits.

### Special thanks

* Creckeryop
* andiweli: [HEXFlow Covers database](https://github.com/andiweli/hexflow-covers)
* DRok17: for his work on bubble builders.
* Rinnegatamante: for tips and support with Lua.  
* [shoui520](https://github.com/shoui520): for the updated Adrenaline Bubble Booter plugins for Adrenaline 8, from their version of [Adrenaline Bubble Manager](https://github.com/shoui520/AdrenalineBubbleManager).
* ONElua and all the contributors to the original [Adrenaline Bubble Manager](https://github.com/ONElua/AdrenalineBubbleManager).
* BlackSheepBoy69: for sharing tips and code from [HexFlow Launcher Unofficial Custom](https://github.com/BlackSheepBoy69/HexFlow-Launcher-Unofficial-Custom)

#### Translations

* French - @chronoss and @Axce
* German - @stuermerandreas
* Hungarian - @dagadtwok
* Spanish - @kodyna91 and @Johnepo
* Italian - @TheheroGAC
* Russian - @\_novff
* Portuguese - @nighto
* Portuguese (Brazil) - @dariofflima
* Japanese - @kuragehimekurara1 and @iGlitch
* Chinese - @acd13141
* Polish - @SK00RUPA


# Support

**Help and FAQ's:**
For help and answers to frequent questions please visit the [FAQ's](https://github.com/jimbob4000/RetroFlow-Launcher/blob/main/docs/FAQs.md) page.

**Feature requests:** 
Please note that I'm not a developer by trade, this mod started as a personal project, some requests will be beyond my knowledge to implement.
Please feel free to build upon the mod as long as you provide credit to the original HexFlow developer and the people who contributed to the project.
<br><br>

**Supporting developers:** 
I don't accept donations or payment for this project, however if you would like to support VitaHex; the developer of the original HexFlow app you can support their work by becoming a [Patron](https://www.patreon.com/vitahex).

You can also donate to them using [PayPal](https://www.paypal.com/cgi-bin/webscr?cmd=_s-xclick&hosted_button_id=RM8ECMVYMTXGJ&source=url). If you would like to follow them, you can find VitaHex on [Twitter](https://twitter.com/VitaHex), or their website [vitahex.weebly.com](https://vitahex.weebly.com/).



**Disclaimer:**
<br>
RetroFlow does not support or facilitate piracy in any way. On the contrary, we are against it.
 
RetroFlow and any individual software authors will not be held responsible for any damages or loss resulting from the use of the homebrew software, by downloading the application you are agreeing to these terms.
