# 拆拆小英雄：花园僵尸大作战 — iPad 巨魔（TrollStore）免签打包工程

本工程已集成你的 10 张高清游戏素材（已完成透明抠图与边缘精修）、iPad 底部防误触安全区适配、横屏锁定、全屏无状态栏配置，以及高清 1024×1024 应用图标。

---

## 方式一：没有 Mac —— GitHub Actions 免费云端出 `.ipa`（推荐）

1. 登录 [GitHub](https://github.com/)，点击右上角 **+** → **New repository**，新建一个仓库（公开或私有均可，例如 `chaichai-ipad`）。
2. 把本压缩包解压后的**全部文件**（**特别注意包含隐藏文件夹 `.github/workflows/build-ipa.yml`**）上传到仓库根目录：
   - 推荐用 Git 命令推送（最稳，不会漏掉 `.github` 隐藏文件夹）：
     ```bash
     git init
     git branch -M main
     git add .
     git commit -m "init chaichai ipad app"
     git remote add origin https://github.com/你的用户名/你的仓库名.git
     git push -u origin main
     ```
   - 如果直接在网页端上传，请手动点 **Add file → Create new file**，路径填 `.github/workflows/build-ipa.yml`，把本包里的同名文件内容粘进去提交。
3. 打开仓库顶部的 **Actions** 标签页，会看到 **Build TrollStore IPA (iPad)** 正在运行（也可以手动点 **Run workflow** 触发）。
4. 等待约 **3～5 分钟** 出现绿色对勾 ✅，点进这次运行记录，拉到最底部 **Artifacts**，点击下载 `chaichai-trollstore-ipa`。
5. 解压拿到 `chaichai_trollstore.ipa`，在 iPad 上分享到 **TrollStore（巨魔商店）** → **Install**，永久离线安装完成！

---

## 方式二：手头有 Mac —— 本地一键出 `.ipa`

在 Mac 上安装好 Node.js 和 Xcode 后，打开终端进入本文件夹，运行一条命令即可：

```bash
bash ./build_local_ipa.sh
```

完成后当前目录会生成 `chaichai_trollstore.ipa`，隔空投送（AirDrop）到 iPad 用巨魔打开安装。

---

## 后续补齐剩余 6 张僵尸高清图

目前以下 6 种僵尸自动使用内置 Canvas 造型兜底：
- `zombie_normal.png`
- `zombie_skate.png`
- `zombie_shield.png`
- `zombie_pole.png`
- `zombie_football.png`
- `zombie_gargantuar.png`

后续有图时，直接放进 `www/assets/` 文件夹，再重新推送到 GitHub（或本地再跑一次 `build_local_ipa.sh`），用巨魔覆盖安装即可，进度和图标都会无缝保留。
