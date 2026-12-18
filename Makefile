CMAKE := cmake
CMAKE_GEN_OPTIONS := -DCMAKE_BUILD_TYPE=Release

PROJECT_DIR := .
BUILD_DIR := ./build

LOCAL_INSTALL_CMD = $(CMAKE) --install $(BUILD_DIR) --prefix "$(HOME)/.local"
ROOT_INSTALL_CMD = $(CMAKE) --install $(BUILD_DIR) --prefix /usr/local

.PHONY: clean generate build install appimage

clean:
	rm -rf $(BUILD_DIR) $(APPDIR) $(APPIMAGE)

generate:
	$(CMAKE) -S $(PROJECT_DIR) -B $(BUILD_DIR) $(CMAKE_GEN_OPTIONS)

build:
	$(CMAKE) --build $(BUILD_DIR) -j"$(nproc)"

install:
	[ "$$(id -u)" -eq 0 ] && $(ROOT_INSTALL_CMD) || $(LOCAL_INSTALL_CMD)

uninstall:
	@test -f $(BUILD_DIR)/install_manifest.txt || { echo "There is not registered installation"; exit 1; }
	$(CMAKE) -DMANIFEST=$(abspath $(BUILD_DIR)/install_manifest.txt) -P cmake/uninstall.cmake
