# EmuELEC – worstcase-scenario fork

A development fork of [EmuELEC](https://github.com/EmuELEC/EmuELEC) focused on **EmuELEC NO** (`Amlogic-no`, kernel 5.15) for current Amlogic devices such as S905X4, S922X/A311D and related SoCs.

This fork is where new emulator packages, driver updates and performance work are built and tested before they are proposed upstream as pull requests. It is **not** an official EmuELEC release.

---

## What's different from upstream

### Drivers and system
- **Mali Bifrost r54** kernel driver and userspace (from CoreELEC) instead of r44
- **MaliSX2** as a selectable Vulkan driver (Mesa panvk on kbase)
- **CPU frequency fix:** on boxes whose vendor bootloader (BL31) returns an invalid DVFS table index, cpufreq failed to register and the CPU stayed at 1.5 GHz. The kernel now falls back to the most conservative OPP table, so these boxes reach their full 2.0 GHz.
- Larger system partition (`*_XL` branches) to fit the extra emulators

### Additional emulators and cores
Standalone:
ARMSX2 (PS2, Vulkan), Azahar (3DS, Vulkan), Basilisk II (68k Mac), DREAMM, eka2l1 (N-Gage), GSplus (Apple IIgs), Keisho (Sega Model 3), MAME standalone (Vulkan), openMSX-LD (MSX LaserDisc), PocketHLE (Pocket PC / Gizmondo), Pocket Native, Ruffle (Flash), touchHLE (iOS), Tsugaru (FM Towns), Vita3K (PS Vita), Visual Pinball, XRoar, Ymir (Saturn)

Libretro:
AppleWin, ARMSX2, Azahar, Cranked (Playdate), Galaksija, Geardox, Geartowns, Genesis Plus GX Mega-LD, melonDS DS, SM2 (Sega Model 2), v-bear (Super A'Can), VBoy Color, Zeebx (Zeebo)

### Tools
- `sdl_swcursor`: shared software mouse cursor (LD_PRELOAD) for SDL apps without a hardware cursor
- Extra ES options, e.g. ARMSX2 CPU core count / OSD / EE cycle settings and PPSSPP internal resolution

Not every package is in every branch – see below.

---

## Branches

The fork contains many feature branches, one per package or topic. The main development line for EmuELEC NO:

| Branch | Purpose |
|---|---|
| `EE_NO_XL` | EmuELEC NO with a 1 GB larger system partition |
| `EMU_BUMP_NO_XL` | Version updates of emulators and cores, based on `EE_NO_XL` |
| `MALI_R54_NO_XL` | Mali r54 driver update, based on `EMU_BUMP_NO_XL` |
| `PERF_NO_XL` | Performance fixes and tuning, based on `MALI_R54_NO_XL` (current test builds) |

Other branches hold single packages or upstream PRs in progress (e.g. `Tsugaru`, `Geartowns`, `sdlcursor`, `touchhle`, `steamlink`).

---

## Building

Prerequisites (Debian/Ubuntu), same as upstream:

```
apt install gcc make git unzip wget xz-utils libsdl2-dev libsdl2-mixer-dev libfreeimage-dev libfreetype6-dev libcurl4-openssl-dev rapidjson-dev libasound2-dev libgl1-mesa-dev build-essential libboost-all-dev cmake fonts-droid-fallback libvlc-dev libvlccore-dev vlc-bin texinfo premake4 golang libssl-dev curl patchelf xmlstarlet default-jre xsltproc libvpx-dev rdfind tzdata xfonts-utils lzop
```

Clone and pick a branch:

```
git clone https://github.com/worstcase-scenario/EmuELEC.git
cd EmuELEC
git checkout PERF_NO_XL
```

Update package (`.tar`):

```
PROJECT=Amlogic-ce DEVICE=Amlogic-no ARCH=aarch64 DISTRO=EmuELEC make release
```

Full image:

```
PROJECT=Amlogic-ce DEVICE=Amlogic-no ARCH=aarch64 DISTRO=EmuELEC make image
```

Single package (multi-threaded):

```
PROJECT=Amlogic-ce DEVICE=Amlogic-no ARCH=aarch64 DISTRO=EmuELEC ./scripts/build_mt <package>
```

**Use the correct device tree (DTB) for your box.**

---


For general EmuELEC help, use the official [forum](https://emuelec.org/), [wiki](https://github.com/EmuELEC/EmuELEC/wiki) and [Discord](https://discord.gg/jQWCFwTn5T).

**No ROMs or BIOS files are included or provided.**

---

## Supported devices and DTBs

EmuELEC NO uses CoreELEC's Amlogic-no kernel (5.15). The image ships these device trees in `device_trees/` (from the kernel's DTS `Makefile`). Copy the one for your box to the root of the boot partition and rename it to `dtb.img`.

Generic DTBs (`2g`, `4g`, `_1gbit` = gigabit Ethernet) are for boxes without their own entry.

**Tested by our testers so far:** S905X4 (X96 X4, `sc2_s905x4_x96_x4_4g`) and S922X (Odroid N2). All other devices are untested with this fork – they share the kernel with CoreELEC NO, but emulator performance and the Vulkan driver depend on the GPU.

114 DTBs.

| SoC | DTBs |
|---|---|
| S905X2 | `g12a_s905x2_2g`, `g12a_s905x2_2g_1gbit`, `g12a_s905x2_4g`, `g12a_s905x2_4g_1gbit`, `g12a_s905x2_beelink_gt_mini_a_2g`, `g12a_s905x2_beelink_gt_mini_a_4g`, `g12a_s905x2_beelink_gt1_mini_2g`, `g12a_s905x2_beelink_gt1_mini_4g`, `g12a_s905x2_mecool_m8s_plus_t2` |
| S905Y2 | `g12a_s905y2_2g`, `g12a_s905y2_4g`, `g12a_s905y2_radxa_zero` |
| S922X | `g12b_s922x_bananapi_m2s`, `g12b_s922x_beelink_gt_king`, `g12b_s922x_beelink_gt_king_rev_a`, `g12b_s922x_beelink_gs_king_x`, `g12b_s922x_beelink_gs_king_x_rev_a`, `g12b_s922x_minix_u22xj_max`, `g12b_s922x_minix_u22xj_max_rev_a`, `g12b_s922x_minix_u22xj`, `g12b_s922x_minix_u22xj_rev_a`, `g12b_s922x_odroid_n2`, `g12b_s922x_odroid_n2plus`, `g12b_s922x_odroid_n2plus_rev_c`, `g12b_s922x_ugoos_am6_2g`, `g12b_s922x_ugoos_am6_4g`, `g12b_s922x_ugoos_am6_rev_a_2g`, `g12b_s922x_ugoos_am6_rev_a_4g`, `g12b_s922x_ugoos_am6b_2g`, `g12b_s922x_ugoos_am6b_4g`, `g12b_s922x_ugoos_am6b_rev_a_2g`, `g12b_s922x_ugoos_am6b_rev_a_4g` |
| S922Z | `g12b_s922z_amazon_2nd_gen_cube` |
| A311D | `g12b_a311d_bananapi_m2s`, `g12b_a311d_khadas_vim3`, `g12b_a311d_radxa_zero2`, `g12b_a311d_libre_computer_alta` |
| S905X3 | `sm1_s905x3_2g`, `sm1_s905x3_2g_1gbit`, `sm1_s905x3_4g`, `sm1_s905x3_4g_1gbit`, `sm1_s905x3_bananapi_m2pro`, `sm1_s905x3_bananapi_m5`, `sm1_s905x3_beelink_gt1mini2_2g`, `sm1_s905x3_beelink_gt1mini2_4g`, `sm1_s905x3_buzztv_xrs4500`, `sm1_s905x3_gtcombo`, `sm1_s905x3_odroid_c4`, `sm1_s905x3_mecool_k5`, `sm1_s905x3_starnet_apple_x3`, `sm1_s905x3_tiger_1b`, `sm1_s905x3_magicsee_c500_pro_2g`, `sm1_s905x3_magicsee_c500_pro_4g`, `sm1_s905x3_ugoos_x3_pro_4g_1gbit` |
| S905D3 | `sm1_s905d3_libre_computer_solitude`, `sm1_s905d3_khadas_vim3l` |
| S905X4 | `sc2_s905x4_2g`, `sc2_s905x4_2g_1gbit`, `sc2_s905x4_4g`, `sc2_s905x4_4g_1gbit`, `sc2_s905x4_buzztv_u5_4g_1gbit`, `sc2_s905x4_buzztv_x5_2g`, `sc2_s905x4_buzztv_x5_2g_1gbit`, `sc2_s905x4_buzztv_x5_4g`, `sc2_s905x4_buzztv_x5_4g_1gbit`, `sc2_s905x4_mecool_kt1`, `sc2_s905x4_mecool_kt1_s2x`, `sc2_s905x4_sei_smb_280_id5`, `sc2_s905x4_sei_smb_280_id6`, `sc2_s905x4_sei_smb_280_id7`, `sc2_s905x4_tencent_aurora_6s`, `sc2_s905x4_ugoos_am7`, `sc2_s905x4_ugoos_x4`, `sc2_s905x4_tanix_x4_2g`, `sc2_s905x4_tanix_x4_2g_1gbit`, `sc2_s905x4_tanix_x4_4g`, `sc2_s905x4_tanix_x4_4g_1gbit`, `sc2_s905x4_x96_x4_2g`, `sc2_s905x4_x96_x4_2g_1gbit`, `sc2_s905x4_x96_x4_4g`, `sc2_s905x4_x96_x4_4g_1gbit` |
| S905W2 | `s4_s905w2_2g`, `s4_s905w2_4g` |
| S905Y4 | `s4_s905y4_2g`, `s4_s905y4_4g`, `s4_s905y4_buzztv_hd5_2g`, `s4_s905y4_buzztv_hd5_4g`, `s4_s905y4_khadas_vim1s` |
| S905X5M | `s7d_s905x5m_2g`, `s7d_s905x5m_2g_1gbit`, `s7d_s905x5m_4g`, `s7d_s905x5m_4g_1gbit`, `s7d_s905x5m_odroid_c5`, `s7d_s905x5m_ugoos_x5m_pro`, `s7d_s905x5m_ugoos_sk4`, `s7d_s905x5m_xiaomi_3rd_gen` |
| S905Y5 | `s7_s905y5_2g`, `s7_s905y5_4g`, `s7_s905y5_sei_900_hdplus` |
| S905X5 | `s6_s905x5_ugoos_am9`, `s6_s905x5_ugoos_am9_pro` |
| S905X5L | `s6_s905x5l_magentatv_one` |
| S928X | `s5_s928x_minix_u8k_ultra`, `s5_s928x_tencent_aurora_5x`, `s5_s928x_ugoos_am8_4g`, `s5_s928x_ugoos_am8_8g`, `s5_s928x_ugoos_sk1_8g`, `s5_s928x_x96_x10_4g`, `s5_s928x_x96_x10_8g` |
| A311D2 | `t7_a311d2_beelink_gt_king_ii_4g`, `t7_a311d2_beelink_gt_king_ii_8g`, `t7_a311d2_khadas_vim4`, `t7c_a311d2_khadas_vim4n` |
| POP1-G | `t7_pop1-g_amazon_3rd_gen_cube` |

---

## Available systems and emulators

Generated from `es_systems.json` in this branch. The default emulator/core of each system is shown in **bold**. Libretro cores are listed by core name, standalone emulators by their ES emulator name.

190 systems.

| Manufacturer | System | Emulators / cores |
|---|---|---|
|  | Discrete Integrated Circuit Emulator | **`dice`** |
|  | Electronika | **`bk`** |
|  | Lowres NX | **`lowresnx`** |
|  | PuzzleScript | **`puzzlescript`** |
|  | TEC Redshift | **`exa`** |
|  | Video Driver | **`HYPSEUS`** |
|  | Z-Machine | **`mojozork`** |
| Aaron Giles | Dreamm | **`dreamm`** |
| Acorn Computers | Archimedes | **`mame`**, `mame_auto` |
| Acorn Computers | Electron | **`mame`**, `mame_auto` |
| Acorn Electronics | BBC Micro | **`mame`**, `mame_auto`, `b2` |
| Aduros | Wasm-4 | **`wasm4`** |
| Amstrad | Amstrad CPC | **`cap32`** |
| Amstrad | Amstrad GX4000 | **`cap32`** |
| APF Electronics | APF-MP1000 | **`mame`**, `mame_auto` |
| Apple | Apple 2 | **`applewin`**, `mame`, `mame_auto` |
| Apple | Apple IIgs | **`gsplus`**, `mame`, `mame_auto` |
| Apple | iPhone | **`touchhle`** |
| Apple | Macintosh | **`basilisk2`**, `mame`, `mame_auto`, `minivmac` |
| Arcade | Arcade | `AdvanceMame`, **`mame2003_plus`**, `mame2010`, `fbneo`, `fbalpha2012`, `mame`, `FBNEOSA (FbneoSA)`, `MAMESA (mamesa)`, `MAMESA (mamesa-malisx2)`, `MAMESA (mamesa-gles)` |
| Arcade | Arcade MAME | **`AdvanceMame`**, `mame2003_plus`, `mame2010`, `fbneo`, `fbalpha2012`, `mame`, `FBNEOSA (FbneoSA)`, `MAMESA (mamesa)`, `MAMESA (mamesa-malisx2)`, `MAMESA (mamesa-gles)` |
| Arcade | Daphne | **`HYPSEUS`**, `daphne` |
| Arcade | Final Burn Neo | **`fbneo`**, `mame2003_plus`, `fbalpha2012`, `FBNEOSA (FbneoSA)`, `MAMESA (mamesa)`, `MAMESA (mamesa-malisx2)`, `MAMESA (mamesa-gles)` |
| Atari | Atari 2600 | **`STELLASA`**, `stella` |
| Atari | Atari 5200 | **`a5200`**, `atari800` |
| Atari | Atari 7800 | **`prosystem`** |
| Atari | Atari 800 | **`atari800`** |
| Atari | Atari Jaguar | **`bigpemu`**, `virtualjaguar` |
| Atari | Atari Jaguar CD | **`bigpemu`**, `virtualjaguar` |
| Atari | Atari Lynx | **`handy`**, `mednafen_lynx`, `gearlynx` |
| Atari | Atari ST | `HATARISA`, **`hatari`** |
| Bally Manufacturing | Bally Astrocade | **`mame`**, `mame_auto` |
| Bandai | Bandai Wonderswan | **`mednafen_wswan`** |
| Bandai | Bandai Wonderswan Color | **`mednafen_wswan`** |
| Bandai | SuFami Turbo | **`snes9x`**, `mesen-s` |
| belogic | uzebox | `uzem` |
| Capcom | Capcom PlaySystem 1 | `AdvanceMame`, `mame2003_plus`, `mame2010`, **`fbneo`**, `fbalpha2012`, `mame`, `FBNEOSA (FbneoSA)`, `MAMESA (mamesa)`, `MAMESA (mamesa-malisx2)`, `MAMESA (mamesa-gles)` |
| Capcom | Capcom PlaySystem 2 | `AdvanceMame`, `mame2003_plus`, `mame2010`, **`fbneo`**, `fbalpha2012`, `mame`, `FBNEOSA (FbneoSA)`, `MAMESA (mamesa)`, `MAMESA (mamesa-malisx2)`, `MAMESA (mamesa-gles)` |
| Capcom | Capcom PlaySystem 3 | `AdvanceMame`, `mame2003_plus`, `mame2010`, **`fbneo`**, `fbalpha2012`, `mame`, `FBNEOSA (FbneoSA)`, `MAMESA (mamesa)`, `MAMESA (mamesa-malisx2)`, `MAMESA (mamesa-gles)` |
| Carra | Vircon32 | **`vircon32`** |
| Coleco | ColecoVision | **`bluemsx`**, `gearcoleco`, `jollycv` |
| Commodore | Commodore 128 | **`vice_x128`** |
| Commodore | Commodore 64 | **`vice_x64`**, `vice_x64sc` |
| Commodore | Commodore Amiga | `AMIBERRY (AMIBERRY-LITE)`, `AMIBERRY`, **`puae`**, `puae2021`, `uae4arm_32b` |
| Commodore | Commodore Amiga CD 32 | `AMIBERRY (AMIBERRY-LITE)`, `AMIBERRY`, **`puae`**, `puae2021`, `uae4arm_32b` |
| Commodore | Commodore Plus4 | **`vice_xplus4`** |
| Commodore | Commodore Vic 20 | **`vice_xvic`** |
| Dingoo | Dingoo A320 | **`dingooemu`** |
| Dragon Data | Dragon 32 | **`xroar`**, `mame`, `mame_auto` |
| Dragon Data | Dragon 64 | **`xroar`**, `mame`, `mame_auto` |
| EasyRPG | EasyRPG | **`easyrpg`** |
| Elektor | Elektor TV Games Computer | **`amiarcadia`**, `mame`, `mame_auto` |
| Elektronika Inženjering | Galaksija | **`galaksija`** |
| Emerson | Arcadia 2001 | **`amiarcadia`**, `mame`, `mame_auto` |
| EmuELEC | Media Player | `mpv`, `ffplay` |
| Entex Industries | Adventure Vision | **`mame`**, `mame_auto` |
| Epoch | Cassette Vision | **`pd777`** |
| Epoch Co. | Super Cassette Vision | **`emuscv`** |
| Fairchild | Channel F | **`freechaf`** |
| freej2me | Java Games | **`freej2me`** |
| Fujitsu | FM Towns | `mame`, `mame_auto`, `geartowns`, **`tsugaru`** |
| Fujitsu | Fujitsu Micro 7 | **`mame`**, `mame_auto` |
| Funtech | Super A'Can | **`v_bear`** |
| Game Park | GP 32 | **`gp32emu`**, `mame`, `mame_auto` |
| gmloader | Gamemaker Loader | **`gmloader`** |
| Hartung | Game Master | **`mame`**, `mame_auto` |
| id | Doom | `prboom`, **`Chocolate-Doom`**, `LZDoom`, `GZDoom` |
| id | Wolfenstein 3D | **`ECWolf (ecwolf)`** |
| IGS | PolyGame Master | **`mame`**, `MAMESA (mamesa)`, `MAMESA (mamesa-malisx2)`, `MAMESA (mamesa-gles)` |
| Interton | Interton Video Computer 4000 | **`amiarcadia`**, `mame`, `mame_auto` |
| Joseph Weisbecker | CHIP-8 | **`jaxe`** |
| Karaoke | Karaoke | **`pocketcdg`** |
| Kevin Bates | Arduboy | **`arduous`**, `ardens` |
| Lexaloffle | PICO-8 fantasy console | **`Pico-8`**, `fake08` |
| LucasArts | ScummVM | **`SCUMMVMSA`**, `scummvm` |
| Macromedia | Adobe Flash Player | **`ruffle`**, `azahar-sa` |
| Magnavox - Philips | Magnavox Odyssey 2 | **`o2em`** |
| Magnavox - Philips | Philips VideoPac | **`o2em`** |
| Mattel | Captain Power | **`HYPSEUS`** |
| Mattel | Mattel Intellivision | **`freeintv`**, `jzintv` |
| Memotech | Memotech MTX 512 | **`memu`**, `mame`, `mame_auto` |
| Microsoft | DOS x86 | `DOSBOXSDL2`, **`dosbox_pure`**, `dosbox_svn`, `virtualxt`, `geardox` |
| Microsoft | MSX | **`openmsx`**, `bluemsx`, `fmsx` |
| Microsoft | MSX TURBO R | **`openmsx`** |
| Microsoft | MSX2 | **`openmsx`**, `bluemsx`, `fmsx` |
| Microsoft | MSX2+ | **`openmsx`**, `bluemsx`, `fmsx` |
| Microsoft | Pocket PC | **`pockethle`** |
| Miles Gordon Technology | SAM Coupé | **`simcoupe`** |
| Milton Bradley | Milton Bradley Microvision | **`mame`**, `mame_auto`, `mvem` |
| Milton Bradley | Milton Bradley Vectrex | **`vecx`** |
| NEC | NEC PC-8800 | **`quasi88`** |
| NEC | NEC PC-9800 | **`np2kai`**, `nekop2` |
| NEC | NEC PC-Engine | **`mednafen_pce_fast`**, `mednafen_supergrafx`, `geargrafx` |
| NEC | NEC PC-Engine CD | **`mednafen_pce_fast`**, `mednafen_supergrafx`, `geargrafx` |
| NEC | NEC PC-FX | **`mednafen_pcfx`** |
| NEC | NEC Super Grafx | **`mednafen_supergrafx`**, `mednafen_pce_fast`, `geargrafx` |
| NEC | NEC TurboGrafx 16 | **`mednafen_pce_fast`**, `mednafen_supergrafx`, `geargrafx` |
| NEC | NEC TurboGrafx 16-CD | **`mednafen_pce_fast`**, `mednafen_supergrafx`, `geargrafx` |
| Nesbox | TIC-80 | **`tic80`** |
| Nintendo | Nintendo 3DS | **`azahar`**, `azahar-sa`, `pocket-native` |
| Nintendo | Nintendo 64 | **`mupen64plus_next`**, `mupen64plus_next_alt`, `mupen64plus_32b`, `parallel_n64_32b`, `mupen64plussa (rice)`, `mupen64plussa (glide64mk2)` |
| Nintendo | Nintendo DS | **`melonds`**, `desmume`, `melondsds` |
| Nintendo | Nintendo Entertainment System | **`nestopia`**, `fceumm`, `fceumm_mod`, `mesen` |
| Nintendo | Nintendo Entertainment System Hacks | **`nestopia`**, `fceumm`, `fceumm_mod`, `mesen` |
| Nintendo | Nintendo Famicom | **`nestopia`**, `fceumm`, `fceumm_mod`, `mesen` |
| Nintendo | Nintendo Famicom Disk System | **`nestopia`**, `fceumm`, `fceumm_mod`, `mesen` |
| Nintendo | Nintendo Game and Watch | **`gw`** |
| Nintendo | Nintendo Game Boy | **`gambatte`**, `gearboy`, `sameboy`, `tgbdual`, `mgba`, `vbam`, `vba_next`, `mesen-s` |
| Nintendo | Nintendo Game Boy Advance | **`mgba`**, `gpsp`, `vbam`, `vba_next` |
| Nintendo | Nintendo Game Boy Advance hacks | **`mgba`**, `gpsp`, `vbam`, `vba_next` |
| Nintendo | Nintendo Game Boy Color | **`gambatte`**, `gearboy`, `sameboy`, `tgbdual`, `mgba`, `vbam`, `vba_next`, `mesen-s` |
| Nintendo | Nintendo Game Boy Color Hacks | **`gambatte`**, `gearboy`, `sameboy`, `tgbdual`, `mgba`, `vbam`, `vba_next`, `mesen-s` |
| Nintendo | Nintendo Game Boy Hacks | **`gambatte`**, `gearboy`, `sameboy`, `tgbdual`, `mgba`, `vbam`, `vba_next`, `mesen-s` |
| Nintendo | Nintendo GameCube | **`dolphin`** |
| Nintendo | Nintendo Super Famicom | **`snes9x`**, `snes9x2010`, `snes9x2002`, `snes9x2005_plus`, `mesen-s`, `mednafen_supafaust` |
| Nintendo | Nintendo Super Nintendo | **`snes9x`**, `snes9x2010`, `snes9x2002`, `snes9x2005_plus`, `mesen-s`, `mednafen_supafaust` |
| Nintendo | Nintendo Super Nintendo Hacks | **`snes9x`**, `snes9x2010`, `snes9x2002`, `snes9x2005_plus`, `mesen-s`, `mednafen_supafaust` |
| Nintendo | Nintendo Virtual Boy | **`mednafen_vb`**, `vboycolor` |
| Nintendo | Nintendo Wii | **`dolphin`** |
| Nintendo | Pokemon Mini | **`pokemini`** |
| Nintendo | Satellaview | **`snes9x`**, `mesen-s` |
| Nintendo - Near | Near's Super Nintendo MSU1 | **`snes9x`**, `mednafen_supafaust`, `mesen-s` |
| Nokia | Nokia N-Gage | **`eka2l1`** |
| Palm | Palm OS (m515) | **`mu`** |
| Panasonic | Panasonic 3DO | **`opera`** |
| Panic | Playdate | **`cranked`** |
| Philips | Philips CDI | **`same_cdi`**, `zcdi` |
| Philips | Philips P2000T | **`m2000`** |
| Pioneer | LaserActive Mega LD | **`genesis_plus_gx_megald`** |
| Pioneer | MSX Palcom LaserDisc | **`openmsx-ld`** |
| Ports | ikemen | **`ikemen`** |
| Ports | OpenBOR | **`OPENBOR (OpenBOR)`**, `OPENBOR (OpenBORff)` |
| Ports | Ports | **`ports`** |
| Sammy | Atomiswave | **`flycast`**, `flycast_32b`, `flycastsa`, `flycast_dojo`, `retrorun (flycast)`, `retrorun (flycast_32b)` |
| Sega | Sega 32X | `picodrive` |
| Sega | Sega CD | **`genesis_plus_gx`**, `picodrive` |
| Sega | Sega Dreamcast | **`flycast`**, `flycast_32b`, `flycastsa`, `flycast_dojo`, `retrorun (flycast)`, `retrorun (flycast_32b)` |
| Sega | Sega Game Gear | **`gearsystem`**, `genesis_plus_gx`, `picodrive` |
| Sega | Sega Game Gear Hacks | **`gearsystem`**, `genesis_plus_gx`, `picodrive` |
| Sega | Sega Genesis | **`genesis_plus_gx`**, `genesis_plus_gx_cart_special`, `genesis_plus_gx_wide`, `clownmdemu`, `picodrive` |
| Sega | Sega Genesis Hacks | **`genesis_plus_gx`**, `genesis_plus_gx_wide`, `genesis_plus_gx_cart_special`, `clownmdemu`, `picodrive` |
| Sega | Sega Master System | **`gearsystem`**, `genesis_plus_gx`, `clownmdemu`, `picodrive` |
| Sega | Sega Mega Drive | **`genesis_plus_gx`**, `genesis_plus_gx_cart_special`, `clownmdemu`, `genesis_plus_gx_wide`, `picodrive` |
| Sega | Sega Mega Drive Japan | **`genesis_plus_gx`**, `genesis_plus_gx_wide`, `clownmdemu`, `genesis_plus_gx_cart_special`, `picodrive` |
| Sega | Sega Mega Drive MSU | **`genesis_plus_gx_wide`**, `clownmdemu`, `genesis_plus_gx` |
| Sega | Sega Model 1 | **`keisho`**, `keisho (keisho-gles)`, `keisho (keisho-sw)` |
| Sega | Sega Model 2 | **`sm2`**, `keisho`, `keisho (keisho-gles)`, `keisho (keisho-sw)` |
| Sega | Sega Model 3 | **`keisho`**, `keisho (keisho-gles)`, `keisho (keisho-sw)` |
| Sega | Sega Naomi | **`flycast`**, `flycast_32b`, `flycastsa`, `flycast_dojo`, `retrorun (flycast)`, `retrorun (flycast_32b)` |
| Sega | Sega Pico | **`genesis_plus_gx`** |
| Sega | Sega Saturn | `yabasanshiro`, `mednafen_saturn`, **`yabasanshiro (yabasanshiroSA_pirry)`**, `yabasanshiro (yabasanshiroSA_pirryvk)`, `ymir` |
| Sega | Sega SC-3000 | **`bluemsx`** |
| Sega | Sega SG-1000 | **`gearsystem`**, `genesis_plus_gx`, `picodrive` |
| Sharp | Sharp X1 | **`x1`** |
| Sharp | Sharp X68000 | **`px68k`** |
| Sinclair | Sinclair ZX Spectrum | **`fuse`** |
| Sinclair | Sinclair ZX81 | **`81`** |
| SNK | SNK Neo-Geo | **`fbneo`**, `mame2003_plus`, `fbalpha2012`, `geolith`, `FBNEOSA (FbneoSA)`, `MAMESA (mamesa)`, `MAMESA (mamesa-malisx2)`, `MAMESA (mamesa-gles)` |
| SNK | SNK Neo-Geo CD | **`neocd`**, `fbneo` |
| SNK | SNK Neo-Geo Pocket | **`mednafen_ngp`** |
| SNK | SNK Neo-Geo Pocket Color | **`mednafen_ngp`** |
| Solarus | Solarus | **`Solarus (solarus)`** |
| Sony | Sony Playstation | **`pcsx_rearmed_32b`**, `pcsx_rearmed`, `swanstation`, `Duckstation (duckstation)`, `PPSSPPSDL` |
| Sony | Sony Playstation 2 | **`armsx2SA`**, `armsx2SA (armsx2SA-malisx2)` |
| Sony | Sony Playstation Portable | **`PPSSPPSDL`** |
| Sony | Sony Playstation Portable Minis | **`PPSSPPSDL`** |
| Sony | Sony Playstation Vita | **`vita3k`**, `vita3k (vita3k-malisx2)` |
| Sony | Sony PocketStation | **`pokket`** |
| Sunplus | Native 32 | **`native32emu`** |
| Tandy | Tandy MC-10 | **`xroar`**, `mame`, `mame_auto` |
| Tandy | TRS-80 CoCo | **`xroar`**, `mame`, `mame_auto` |
| Tandy | TRS-80 CoCo 3 | **`xroar`**, `mame`, `mame_auto` |
| Tangerine Computer Systems | Oric Atmos | **`oricutron`**, `mame`, `mame_auto` |
| TecToy | Zeebo | **`zeebx`**, `zeebx-sa` |
| Texas Instruments | Texas Instruments TI-83 | **`numero`** |
| Texas Instruments | Texas Instruments TI-99/4A | **`mame`**, `mame_auto`, `ti99sim` |
| Thomson | Thomson - MO/TO | **`theodore`** |
| Tiger Electronics | Game.com | **`mame`**, `mame_auto` |
| Tiger Telematics | Gizmondo | **`pockethle`** |
| Tomy | Tomy Tutor | **`mame`**, `mame_auto` |
| Tsukuda Original | Othello Multivision | **`picodrive`** |
| Valve | Steam Link | **`steamlink`** |
| Visual Pinball | Visual Pinball | **`vpinball`** |
| VTech | CreatiVision | **`mame`**, `mame_auto`, `jollycv` |
| Vtech | Socrates | **`mame`**, `mame_auto` |
| Vtech | V.Smile | **`mame`**, `mame_auto` |
| watara | Supervision | **`potator`** |
| Welback Holdings | MegaDuck | **`sameduck`** |
| Worlds of Wonder | ActionMax | **`HYPSEUS`** |
| X16Community | Commander X16 | **`x16emu`** |

---

## License

Same terms as upstream EmuELEC: based on CoreELEC (GPLv2 / GPLv2-or-later). Upstream code keeps its original license; patches to upstream code use the upstream project's license unless stated otherwise.

The distribution contains non-commercial emulators, cores and libraries and therefore **must not be sold, bundled or included in commercial products** (TV boxes, handhelds, SBCs or similar). See the [upstream README](https://github.com/EmuELEC/EmuELEC#license) for the full license and branding terms.

EmuELEC logos and branding belong to the EmuELEC team.

---

Credits to the EmuELEC, CoreELEC, LibreELEC, Lakka and Batocera teams and to all upstream emulator developers.
