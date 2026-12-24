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

## Testing and feedback

Test builds are shared with a small group of testers on different devices. When reporting a problem, please include:

- your SoC and box model
- the emulator and game
- `/emuelec/logs/emuelec.log`
- for performance issues: the FPS overlay (or `show fps: advanced` for ARMSX2) and the output of
  ```
  dmesg | grep cpufreq; cat /sys/devices/system/cpu/cpufreq/policy0/scaling_cur_freq /sys/class/thermal/thermal_zone0/temp
  ```

For general EmuELEC help, use the official [forum](https://emuelec.org/), [wiki](https://github.com/EmuELEC/EmuELEC/wiki) and [Discord](https://discord.gg/jQWCFwTn5T).

**No ROMs or BIOS files are included or provided.**

---

## License

Same terms as upstream EmuELEC: based on CoreELEC (GPLv2 / GPLv2-or-later). Upstream code keeps its original license; patches to upstream code use the upstream project's license unless stated otherwise.

The distribution contains non-commercial emulators, cores and libraries and therefore **must not be sold, bundled or included in commercial products** (TV boxes, handhelds, SBCs or similar). See the [upstream README](https://github.com/EmuELEC/EmuELEC#license) for the full license and branding terms.

EmuELEC logos and branding belong to the EmuELEC team.

---

Credits to the EmuELEC, CoreELEC, LibreELEC, Lakka and Batocera teams and to all upstream emulator developers.
