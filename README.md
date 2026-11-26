<p align="center">
    <picture>
        <source media="(prefers-color-scheme: dark)" srcset=".meta/logo-dark.png" width="40%" />
        <source media="(prefers-color-scheme: light)" srcset=".meta/logo-light.png" width="40%" />
        <img alt="T3 Foundation" src=".meta/logo-light.png" width="40%" />
    </picture>
</p>

# T3 Gemstone Firmware

  [![T3 Foundation](./.meta/t3-foundation.svg)](https://www.t3vakfi.org/en) [![Documentation](https://img.shields.io/badge/Documentation-gray?style=flat&logo=Mintlify)](https://docs.t3gemstone.org/en/sdk/introduction)

## What is it?

This repository collects the firmware files that T3 Gemstone boards need in their images.
The [SDK](https://github.com/t3gemstone/sdk) fetches it and installs the files into `/lib/firmware`
of every image it builds.

The directory layout follows `/lib/firmware`, so each file sits at the path its kernel driver
requests it from.

| Path | Hardware | Driver | Boards |
|---|---|---|---|
| `rtw88/` | Realtek RTL8822CS Wi-Fi | rtw88 | T3 Gemstone O1 |
| `rtl_bt/` | Realtek RTL8822CS Bluetooth | btrtl | T3 Gemstone O1 |
| `cnm/` | Chips&Media Wave521c video codec | wave5 | T3 Gemstone O1, BeagleY-AI |

The Edge AI remote core firmware is not part of this repository. It is distributed as the
`t3-edgeai-firmware` Debian package from
[firmware-o1-edge-ai](https://github.com/t3gemstone/firmware-o1-edge-ai).

## Sources and licences

[`WHENCE`](WHENCE) lists where every file comes from (upstream repository and commit), its
version and its licence. The licence texts are in the `LICENCE.*` files. They are installed
next to the firmware, since the licences require the notices to be distributed with it.

## Installing

```bash
 ./copy-firmware.sh <rootfs>/lib/firmware
```

The script installs every file listed in `WHENCE`, together with `WHENCE` and the licence files.
It refuses to install anything if a file in the repository is missing from `WHENCE`, or a file
listed there is missing from the repository.

## Updating a firmware file

1. Replace the file with the new version from its upstream repository.
2. Update its entry in `WHENCE` (commit, version) in the same commit.
3. Update the version pinned for `src/gemstone-firmware` in the SDK's `repos.yml`.
