#!/bin/bash
set -euo pipefail

echo "==> 1/4 安装依赖..."
npm install

echo "==> 2/4 生成 iOS 原生工程..."
if [ ! -d "ios" ]; then
  npx cap add ios
else
  npx cap sync ios
fi

echo "==> 3/4 应用横屏锁定与图标配置..."
bash ./configure_ios.sh

echo "==> 4/4 免签编译真机 IPA（支持巨魔 TrollStore）..."
rm -rf build Payload chaichai_trollstore.ipa

if [ -d "ios/App/App.xcworkspace" ]; then
  BUILD_TARGET=(-workspace ios/App/App.xcworkspace)
else
  BUILD_TARGET=(-project ios/App/App.xcodeproj)
fi

xcodebuild "${BUILD_TARGET[@]}"   -scheme App   -configuration Release   -sdk iphoneos   -destination 'generic/platform=iOS'   CODE_SIGN_IDENTITY=""   CODE_SIGNING_REQUIRED=NO   CODE_SIGNING_ALLOWED=NO   -derivedDataPath build

mkdir -p Payload
cp -R build/Build/Products/Release-iphoneos/App.app Payload/
zip -r -9 chaichai_trollstore.ipa Payload > /dev/null

echo "✅ 打包完成！输出文件：$(pwd)/chaichai_trollstore.ipa"
echo "👉 把 chaichai_trollstore.ipa 隔空投送到 iPad，用巨魔商店（TrollStore）打开安装即可永久使用。"
