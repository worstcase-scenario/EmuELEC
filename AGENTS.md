# AGENTS.md

Guidelines for AI coding agents working on the EmuELEC repository.

## Project overview

EmuELEC is a retro-gaming distribution for Amlogic devices, based on CoreELEC/LibreELEC.
The build system is the LibreELEC package framework: every component is a `package.mk`
under `packages/`, cross-compiled with the project toolchain.

Device targets:
- `Amlogic-ng`: older SoCs (S905X2, S922X, ...)
- `Amlogic-no`: newer SoCs (S905X4, ...), aarch64 only

Most GPUs are Mali (Bifrost/Valhall). Assume **GLES and Vulkan only, no desktop OpenGL**,
and no X11/Wayland display server (KMSDRM/fbdev).

## Building

Build single packages with `build_mt`, not `build`, and always pass the full target:

```
PROJECT=Amlogic-ce DEVICE=Amlogic-no ARCH=aarch64 DISTRO=EmuELEC ./scripts/build_mt <package>
```

For Amlogic-ng use `DEVICE=Amlogic-ng`. Clean a package before rebuilding after source or patch changes:

```
PROJECT=Amlogic-ce DEVICE=Amlogic-no ARCH=aarch64 DISTRO=EmuELEC ./scripts/clean <package>
```

Large packages (MAME, LTO builds) can run out of memory. Limit parallelism with
`THREADCOUNT=<n>` (packages in parallel) and `CONCURRENCY_MAKE_LEVEL=<n>` (jobs per package).

Never suggest deleting source or build directories as a first step. Ask to check the state first.

## Package layout

- Libretro cores: `packages/sx05re/libretro/<name>/package.mk`
- Standalone emulators: `packages/sx05re/emulators/<name>/package.mk`
- Patches: `packages/.../<name>/patches/NNN-description.patch`, applied in numeric order.
  Add new patches with the next free number. Do not rewrite existing ones unless asked.
- Pin sources to a specific commit hash or release tag (`PKG_VERSION`), never a moving branch.
- Keep `package.mk` minimal: only the variables and functions the package actually needs.
  Prefer `PKG_TOOLCHAIN="manual"` with explicit `make_target` / `makeinstall_target`
  for simple Makefile-based cores, and build with `DEBUG=0`.
- Bundle small missing libraries inside the package (vendored or built statically)
  instead of adding new global packages, unless several packages need them.
- A `package.mk` nested inside another package's directory is still a normal package.

## Integration points

Adding a package is not enough to make it usable. Depending on type:

**Libretro core**
- `distributions/EmuELEC/options`: add the core to `LIBRETRO_CORES` (alphabetical).
  Libretro cores go here, not into `packages/sx05re/emuelec/package.mk`.
- `packages/sx05re/emuelec-emulationstation/config/es_systems.json`: add the core to
  an existing system or create a new system entry.
- `packages/sx05re/emuelec-emulationstation/config/es_features.cfg`: only if the core
  needs feature flags.
- `packages/sx05re/emuelec/tmpfiles.d/emuelec-dirs.conf`: add `/storage/roms/<system>`
  for a new system.

**Standalone emulator**
- `packages/sx05re/emuelec/package.mk`: add to `PKG_EMUS`.
- `packages/sx05re/emuelec/bin/emuelecRunEmu.sh`: add the launch case.
- A start script `<name>start.sh` installed to `/usr/bin`, plus a gptokeyb mapping in
  `/usr/config/emuelec/configs/gptokeyb/` if the emulator needs keyboard/mouse input.
- `es_systems.json` and `emuelec-dirs.conf` as above.

Validate `es_systems.json` after editing (e.g. `python3 -m json.tool`).

## Code rules

- Implement only what was requested. No extra features, options or "nice to have" additions.
- Keep code and scripts compact and functional. No boilerplate, no speculative abstractions,
  no comments that restate the code.
- Do not add anything untested or without a clear purpose.
- Check dependencies, includes and build options before delivering a package or patch.
- Analyse before concluding: verify a finding (logs, code, reproduction) before stating a cause.
- Prefer SDL3 over SDL2 when porting or updating an emulator, where practical.
- Device scripts must not depend on tools that are not in the image (e.g. there is no `xmllint`).

## Privacy

Never put personal data into files, patches, headers or commit messages: no real names,
e-mail addresses, IP addresses, hostnames or local paths of contributors.
Use a generic copyright line such as `Copyright (C) 2026-present EmuELEC`.

## Testing on a device

- Copy test binaries and scripts to `/emuelec/bin/` (persistent and writable), not `/usr/bin/`.
- Copy test libretro cores to `/tmp/cores/`.
- When giving test instructions, show the complete start block (all exports plus the
  start command), not only the changed line.
- Logs: `/emuelec/logs/emuelec.log`.

## Instructions and output style

- Give instructions as single, numbered steps; put every terminal command in its own
  copyable code block.
- Do not push to repositories. Deliver files or patches; the maintainer commits and pushes.
- For PRs, provide the complete changed files rather than one combined diff against the tree,
  unless a patch is explicitly requested.
