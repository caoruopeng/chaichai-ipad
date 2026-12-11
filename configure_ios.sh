#!/bin/bash
set -euo pipefail

PLIST="ios/App/App/Info.plist"
ICON_SRC="resources/icon-1024.png"
ICON_DIR="ios/App/App/Assets.xcassets/AppIcon.appiconset"

echo "==> 配置 iPad 横屏锁定、全屏隐藏状态栏与应用名称..."
/usr/libexec/PlistBuddy -c "Set :CFBundleDisplayName 拆拆小英雄" "$PLIST" ||   /usr/libexec/PlistBuddy -c "Add :CFBundleDisplayName string 拆拆小英雄" "$PLIST"

/usr/libexec/PlistBuddy -c "Delete :UIStatusBarHidden" "$PLIST" 2>/dev/null || true
/usr/libexec/PlistBuddy -c "Add :UIStatusBarHidden bool true" "$PLIST"

/usr/libexec/PlistBuddy -c "Delete :UIViewControllerBasedStatusBarAppearance" "$PLIST" 2>/dev/null || true
/usr/libexec/PlistBuddy -c "Add :UIViewControllerBasedStatusBarAppearance bool false" "$PLIST"

/usr/libexec/PlistBuddy -c "Delete :UIRequiresFullScreen" "$PLIST" 2>/dev/null || true
/usr/libexec/PlistBuddy -c "Add :UIRequiresFullScreen bool true" "$PLIST"

for KEY in "UISupportedInterfaceOrientations" "UISupportedInterfaceOrientations~ipad"; do
  /usr/libexec/PlistBuddy -c "Delete :$KEY" "$PLIST" 2>/dev/null || true
  /usr/libexec/PlistBuddy -c "Add :$KEY array" "$PLIST"
  /usr/libexec/PlistBuddy -c "Add :$KEY:0 string UIInterfaceOrientationLandscapeLeft" "$PLIST"
  /usr/libexec/PlistBuddy -c "Add :$KEY:1 string UIInterfaceOrientationLandscapeRight" "$PLIST"
done

echo "==> 替换高清 1024x1024 iPad 应用图标..."
if [ -f "$ICON_SRC" ] && [ -d "$ICON_DIR" ]; then
  find "$ICON_DIR" -maxdepth 1 -name "*.png" -delete
  cp "$ICON_SRC" "$ICON_DIR/AppIcon-512@2x.png"
  cat > "$ICON_DIR/Contents.json" << 'JSON'
{
  "images" : [
    {
      "filename" : "AppIcon-512@2x.png",
      "idiom" : "universal",
      "platform" : "ios",
      "size" : "1024x1024"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
JSON
fi

echo "==> iOS 原生配置完成！"
