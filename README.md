# Clash Party Themes

个人制作的 **Clash Party（Mihomo Party）** 自定义 CSS 皮肤仓库。

## 皮肤展示

### 1. 祀 · 青玉墨韵（`themes/si-qingyu.css`）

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
├── previews/                  # 各皮肤预览效果图（供 README 展示）
│   ├── si-qingyu-light.png
│   └── si-qingyu-dark.png
├── scripts/
│   ├── sync-to-app.ps1        # 将仓库内的皮肤同步安装到 Clash Party 主题目录
│   └── pull-from-app.ps1      # 将在 Clash Party 目录中微调过的皮肤拉回仓库
└── README.md
```

## 快速同步

### 1. 将仓库皮肤安装到 Clash Party

```powershell
.\scripts\sync-to-app.ps1
```

默认目标目录：`%APPDATA%\mihomo-party\themes\`（也可传入 `-AppThemesDir` 指定其他路径）。

### 2. 把在 Clash Party 中修改过的皮肤拉回仓库

```powershell
# 同步仓库中已追踪的全部皮肤
.\scripts\pull-from-app.ps1

# 或从 Clash Party 导入某个新建的皮肤文件
.\scripts\pull-from-app.ps1 -Name my-theme.css
```

## 新增皮肤与预览图规范

1. 在 `themes/` 目录下新建 `<name>.css`；
2. 文件**第 1 行**必须是单行注释 `/* 主题显示名称 */`（Clash Party 以此作为界面下拉框显示名）；
3. 推荐将背景图压成 WebP 并以 `data:image/webp;base64,...` 内嵌在 CSS 末尾，保证离线稳定加载；
4. 将预览效果图放到 `previews/` 目录下，统一命名为：
   - 双模式：`previews/<name>-light.png` 与 `previews/<name>-dark.png`（也可使用 `.jpg`）
   - 单模式：`previews/<name>.png`
   > 截图上传公开仓库前请注意隐藏个人订阅名、官网地址和端口等隐私信息。
5. 在上方 **「皮肤展示」** 区域按相同格式新增一条小节和预览图表格即可；
6. 运行 `.\scripts\sync-to-app.ps1` 同步并在 Clash Party 的 **设置 → 外观设置 → 自定义主题** 中切换生效。
