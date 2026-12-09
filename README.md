# Clash Party Themes

个人制作的 **Clash Party（Mihomo Party）** 自定义 CSS 皮肤仓库。

## 皮肤展示

### 1. 祀 · 青玉墨韵（[`themes/si-qingyu.css`](./themes/si-qingyu.css)）

- **支持模式**：浅色模式（宣纸青玉）& 深色模式（墨黛鎏金）双模式自适应
- **特色说明**：内嵌 2K WebP 壁纸（完全离线可用）、青玉鎏金配色、轻磨砂透明卡片，并针对设置页二级折叠面板与顶部标题栏构图做了专门适配

| 浅色模式（宣纸青玉） | 深色模式（墨黛鎏金） |
| :---: | :---: |
| ![祀 · 青玉墨韵 浅色模式预览](./previews/si-qingyu-light.png) | ![祀 · 青玉墨韵 深色模式预览](./previews/si-qingyu-dark.png) |

---

## 目录结构

```text
clash-party-themes/
├── themes/                    # 自定义皮肤 CSS（单文件离线可用）
│   └── si-qingyu.css          # 祀 · 青玉墨韵
├── previews/                  # 各皮肤预览效果图
│   ├── si-qingyu-light.png
│   └── si-qingyu-dark.png
├── scripts/
│   ├── sync-to-app.ps1        # 将仓库内的皮肤一键安装到 Clash Party 主题目录
│   └── pull-from-app.ps1      # 将在 Clash Party 目录中微调过的皮肤拉回仓库
└── README.md
```

## 安装方法与快速同步

### 1. 直接下载安装（推荐）

无需克隆仓库，直接下载单个皮肤 `.css` 文件即可使用：

1. 进入本仓库的 [`themes/`](./themes) 目录，点开你喜欢的皮肤文件（例如 [`si-qingyu.css`](./themes/si-qingyu.css)），点击页面右上角的 **Download raw file（下载图标）** 将 `.css` 文件保存到本地；
2. 打开 **Clash Party** 的主题文件夹：
   - **快捷方式**：打开软件 → **设置 → 外观设置 → 自定义主题**，直接点击打开主题目录（或使用导入功能）；
   - **手动路径**：
     - **Windows**：`%APPDATA%\mihomo-party\themes\`（在资源管理器地址栏直接粘贴回车即可，实际路径为 `C:\Users\<用户名>\AppData\Roaming\mihomo-party\themes\`）
     - **macOS**：`~/Library/Application Support/mihomo-party/themes/`
     - **Linux**：`~/.config/mihomo-party/themes/`
3. 将下载好的 `.css` 文件放进该主题文件夹；
4. 回到 Clash Party 的 **设置 → 外观设置 → 自定义主题**，点击刷新（或重启软件）后在下拉列表中选择对应皮肤名称即可生效。

### 2. 使用脚本一键同步（Windows）

如果你克隆了整个仓库，可以直接运行脚本批量安装全部皮肤到 Clash Party：

```powershell
.\scripts\sync-to-app.ps1
```

默认目标目录为 `%APPDATA%\mihomo-party\themes\`（也可传入 `-AppThemesDir` 指定自定义路径）。

如需将自己在 Clash Party 目录中微调过的皮肤同步回仓库，可运行：

```powershell
# 拉回仓库中已有的皮肤改动
.\scripts\pull-from-app.ps1

# 或从 Clash Party 导入某个新建的皮肤文件
.\scripts\pull-from-app.ps1 -Name my-theme.css
```
