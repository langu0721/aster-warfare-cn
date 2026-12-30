# Aster 汉化版 · Warfare Tycoon（[布雷德利] 战争大亨）

《[布雷德利] 战争大亨》（place `31490825`）的汉化 + 增强脚本，内嵌 [Aster UI](https://github.com/Zhoufuz/AsterUI) 界面库（黑金主题）。

## 功能

- **全界面汉化**：脚本菜单、灵动岛、提示气泡全部中文化。
- **AsterUI 界面**：黑金玻璃主题，桌面分组侧栏 / 手机紧凑标签栏，替代原 AsterFlow 界面。
- **灵动岛联动**：点击灵动岛即可开 / 关面板（双向切换）；`RightShift` 同样可开 / 关面板。
- **启动加载动画**：脚本执行时显示黑金卡片（三斜杠 Logo + 旋转环 + “正在加载 Aster”），完成后自动消失。
- **视觉**：ESP（方框 / 名称 / 血条 / 距离 / 骨骼 / 射线 / 离屏箭头）、自瞄（腰射 / 爆头 / 静音 / 火箭 / 载具 / 飞行 / 陆地）、车辆透视、雷达、FOV 圈、锁定提示等。
- **移动与飞行**：飞行速度 / 转向 / 半径增强、飞行防坠毁、直升机机动增强、陆地载具机动增强。
- **传送**：据点、基地、最近空投、地面补给、自定义坐标。
- **一键购买**：扫描自己家商店，按类别 / 单价上限 / 预算上限批量下单。
- **一键收集**：触发地图上全部「Pick up」解锁部件。
- **秒互动**：把全部 `ProximityPrompt` 的长按时间改为 0。
- **自动收集**：每 3 秒自动收取现金 / 收集部件。
- **设置持久化**：开关状态写入 `aster-warfare-settings.json`，重载后自动恢复。

## 使用

脚本为单文件 Luau，体积约 1.9 MB，需用执行器（Executor）运行。

> 仓库通过 `.gitattributes` 保留了脚本的 CRLF 原始换行，下载后与本地文件逐字节一致。

### 方式一：一键脚本

直接执行仓库里的 [`loadstring.lua`](loadstring.lua)，它会自动下载并运行主脚本（含设置持久化所需的 `onCleanup`）。

### 方式二：直接执行本地文件

```luau
loadstring(readfile("aster-warfare-cn.luau"))()
```

### 方式三：从本仓库加载

```luau
loadstring(game:HttpGet("https://raw.githubusercontent.com/langu0721/aster-warfare-cn/main/aster-warfare-cn.luau"))()
```

### 完整加载器（推荐，启用设置持久化）

```luau
local g = getgenv()
if type(g.__AsterStop) == "function" then pcall(g.__AsterStop) end
g.__AsterStop = nil
g.__Aster = nil
local state = g.__AsterState
if type(state) ~= "table" then state = { Settings = {} } end
state.onCleanup = function(stop) g.__AsterStop = stop end
g.__AsterState = state
local f = loadstring(game:HttpGet("https://raw.githubusercontent.com/langu0721/aster-warfare-cn/main/aster-warfare-cn.luau"), "@aster-warfare-cn.luau")
local ok, res = pcall(f, state)
if ok then g.__Aster = res end
```

`state.onCleanup` 必须先于脚本执行设置，否则脚本报 `attempt to call a nil value`。

## 目录结构

```
aster-warfare-cn.luau   # 完整单文件脚本（内嵌 AsterUI 库）
loadstring.lua           # 一键 loadstring 脚本
README.md                # 本文件
LICENSE                  # MIT
.gitattributes           # 保留 CRLF 换行
```

## 说明

- 界面里 **会话 → 卸载脚本** 可完整卸载（清理所有连接、恢复原始 `ProximityPrompt`）。
- `RightShift` 与灵动岛点击都可以开 / 关面板。
- 界面库来自 [Zhoufuz/AsterUI](https://github.com/Zhoufuz/AsterUI)，遵循其 MIT 许可。

## 免责声明

本项目仅供学习与个人测试使用。请遵守游戏的服务条款与 Roblox 的相关规定，使用者需自行承担全部风险。

## License

MIT
