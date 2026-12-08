set -gx ANDROID_HOME $HOME/Android/Sdk
if test -d $ANDROID_HOME
  fish_add_path -gP $ANDROID_HOME/emulator $ANDROID_HOME/platform-tools $ANDROID_HOME/tools/bin
  set -gx ANDROID_SDK_ROOT $ANDROID_HOME
end
