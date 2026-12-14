# ResistorGUI

Desktop application for calculating resistor values from their color bands.

- **Language:** C++20
- **UI toolkit:** Qt 6 (Widgets)
- **Build system:** CMake (a helper `Makefile` is also included)
- **License:** GPLv3

## Requirements

| Tool | Minimum version |
|---|---|
| CMake | 3.16 |
| C++20-capable compiler | GCC 10+ / Clang 12+ |
| Qt | 6.x with the **Widgets** module |

> This project does not build with Qt 5; Qt 6 is required.

## Distribution dependencies

### Ubuntu / Debian and derivatives

Tested on Ubuntu 22.04 or newer (Qt 6 is not available in the official Ubuntu 20.04 repositories).

```bash
sudo apt update
sudo apt install -y build-essential cmake ninja-build qt6-base-dev
```

Optional, to display the window's SVG icon correctly:

```bash
sudo apt install -y libqt6svg6
```

### Fedora

```bash
sudo dnf install -y gcc-c++ make cmake ninja-build qt6-qtbase-devel
```

Optional, for the SVG icon:

```bash
sudo dnf install -y qt6-qtsvg
```

## Building

From the project root:

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j"$(nproc)"
```

The executable is generated at `build/ResistorGUI`.

### Using the included Makefile

```bash
make generate
make build
```

> `make generate` does not set a build type, so the default configuration is used (without optimizations). For a `Release` build, configure manually with CMake as shown above or run:
>
> ```bash
> cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
> make build
> ```

## Running

```bash
./build/ResistorGUI
```

## Installation (optional)

Install the executable to `~/.local/bin`:

```bash
cmake --install build --prefix "$HOME/.local"
```

You can also use a system prefix, for example `/usr/local`:

```bash
sudo cmake --install build --prefix /usr/local
```

## Building an AppImage (optional)

The `Makefile` includes an `appimage` target that uses `linuxdeploy`, `linuxdeploy-plugin-qt`, and `appimagetool`. These tools are usually not available in distribution repositories; download their AppImages and place them in your `PATH`:

```bash
mkdir -p "$HOME/.local/bin"

wget -O "$HOME/.local/bin/linuxdeploy" \
  https://github.com/linuxdeploy/linuxdeploy/releases/download/continuous/linuxdeploy-x86_64.AppImage

wget -O "$HOME/.local/bin/linuxdeploy-plugin-qt" \
  https://github.com/linuxdeploy/linuxdeploy-plugin-qt/releases/download/continuous/linuxdeploy-plugin-qt-x86_64.AppImage

wget -O "$HOME/.local/bin/appimagetool" \
  https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage

chmod +x "$HOME/.local/bin/linuxdeploy" \
         "$HOME/.local/bin/linuxdeploy-plugin-qt" \
         "$HOME/.local/bin/appimagetool"
```

Make sure `~/.local/bin` is in your `PATH`, then run:

```bash
make appimage
```

The result will be `ResistorGUI-x86_64.AppImage`.

## Troubleshooting

### `Could not load the Qt platform plugin "xcb"`

On Ubuntu 24.04 and later, the Qt 6 `xcb` plugin requires `libxcb-cursor0`:

```bash
sudo apt install -y libxcb-cursor0
```

On Fedora, install the Wayland plugin if you use that session:

```bash
sudo dnf install -y qt6-qtwayland
```

For more details about the error:

```bash
QT_DEBUG_PLUGINS=1 ./build/ResistorGUI
```

### CMake cannot find Qt 6

Check that the development package is installed and that CMake can locate it:

```bash
# Ubuntu / Debian
dpkg -l | grep qt6-base-dev

# Fedora
rpm -q qt6-qtbase-devel
```

If you installed Qt 6 in a custom location, point CMake to it:

```bash
cmake -S . -B build -DCMAKE_PREFIX_PATH=/path/to/Qt/6.x/gcc_64
```

### The window icon does not appear

Install SVG support (`libqt6svg6` on Ubuntu/Debian or `qt6-qtsvg` on Fedora). The application still works, but the icon will be empty.
