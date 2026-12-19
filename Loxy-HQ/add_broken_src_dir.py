board_config_path = "/home/developer/aosp/device/redmi/begonia/BoardConfig.mk"
with open(board_config_path, "r") as f:
    content = f.read()

target = "BUILD_BROKEN_DUP_RULES := true"
replacement = """BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_SRC_DIR_IS_WRITABLE := true
BUILD_BROKEN_SRC_DIR_RW_ALLOWLIST := /tmp/ccache /home/developer/.ccache"""

if target in content and "BUILD_BROKEN_SRC_DIR_IS_WRITABLE" not in content:
    content = content.replace(target, replacement)
    with open(board_config_path, "w") as f:
        f.write(content)
    print("Added BUILD_BROKEN_SRC_DIR_IS_WRITABLE successfully.")
else:
    print("Already present or target not found.")
