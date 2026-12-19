import os

board_config_path = "/home/developer/aosp/device/redmi/begonia/BoardConfig.mk"
with open(board_config_path, "r") as f:
    content = f.read()

target = "BOARD_BOOTIMG_HEADER_VERSION := 2"
replacement = "BOARD_BOOTIMG_HEADER_VERSION := 2\nBOARD_BOOT_HEADER_VERSION := 2"

if target in content and "BOARD_BOOT_HEADER_VERSION" not in content:
    content = content.replace(target, replacement)
    with open(board_config_path, "w") as f:
        f.write(content)
    print("Added BOARD_BOOT_HEADER_VERSION := 2 successfully.")
else:
    print("Already present or target not found.")
