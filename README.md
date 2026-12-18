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

## Running

```bash
./build/ResistorGUI
```

## Installation (optional)

Install the executable to `~/.local/bin`:

```bash
make install # installs to $HOME/.local
sudo make install # installs to /usr/local
```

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
