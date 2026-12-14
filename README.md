# NT Games

Remakes of some classic games for NTOS. Aimed mostly at NT RISC architectures. With source code and binaries for all platforms. Alpha, AXP64, ARM, AARCH64, MIPS, PowerPC, Itanium, etc.

![screenshot](screenshot.png)

PRs with fixes, features and new games welcome!

## RISC building instructions

### ARM

Only available in MSVC (2022), `C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsamd64_armXXX.bat`.

### PINT (Windows NT on the Raspberry Pi)

`./pint.sh` builds all the games with the PINT SDKs in Docker
([tenox7/pint35sdk](https://hub.docker.com/r/tenox7/pint35sdk) for PINT 3.5,
[tenox7/pint40sdk](https://hub.docker.com/r/tenox7/pint40sdk) for PINT 4.0;
their page tells how to set them up once).
The exes go to `out/pint35` and `out/pint40`, and into one zip for each, as in the releases.

### Windows XP on ARM64

`A64=path/to/a64.sh ./pint.sh arm64` builds all the games for Windows XP on ARM64 with Microsoft C
for ARM64, through `tools/apps64/a64.sh` of [PiXPSP1](https://github.com/danifunker/PiXPSP1)
(a port of Windows XP SP1 to ARM64, for the Raspberry Pi 4 and QEMU). That needs the kit of a
PiXPSP1 ARM64 build: XP's ARM64 headers, import libraries and msvcrt.dll (its `APPS64.md` tells how).
The games need no source change. The exes go to `out/arm64` and into `out/ntgames-arm64.zip`.
Built, not run yet.

### IA64

Win7 SDK only (not Visual Studio), use `setenv /ia64 /2008 /release`

For security cookie complain add `/GS-` flag.

Also 2003 is problematic use Win7 SDK only.

### AXP64

Microsoft Platform SDK for Windows 2000 RC2, aka psdk99, `setwin64.bat`, use `cl.exe -D_AXP64_=1 -D_ALPHA64_=1 -DALPHA=1 -DWIN64 -D_WIN64 -DWIN32 -D_WIN32  -Wp64 -W4 -Ap64`

## License
All code is public domain.
