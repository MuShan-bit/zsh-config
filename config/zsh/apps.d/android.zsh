export ANDROID_HOME="${ANDROID_HOME:-$HOME/Library/Android/sdk}"
export ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$ANDROID_HOME}"
zsh_add_path "$ANDROID_HOME/platform-tools" "$ANDROID_HOME/emulator"
