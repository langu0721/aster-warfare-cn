--[[
	Aster 汉化版 · Warfare Tycoon
	一键 loadstring 脚本

	用法（Roblox 执行器）：
	1) 执行本文件即可自动下载并运行完整脚本；
	2) 或手动执行：
	   loadstring(game:HttpGet("https://raw.githubusercontent.com/langu0721/aster-warfare-cn/main/aster-warfare-cn.luau"))()

	说明：设置持久化需要 state.onCleanup，因此这里用完整加载器而不是一行 loadstring。
]]

local URL = "https://raw.githubusercontent.com/langu0721/aster-warfare-cn/main/aster-warfare-cn.luau"

local g = getgenv()

-- 卸载上一个实例，避免重复叠加
if type(g.__AsterStop) == "function" then
	pcall(g.__AsterStop)
end
g.__AsterStop = nil
g.__Aster = nil

-- 设置状态（脚本内部会调用 state.onCleanup）
local state = g.__AsterState
if type(state) ~= "table" then
	state = { Settings = {} }
end
state.onCleanup = function(stop)
	g.__AsterStop = stop
end
g.__AsterState = state

local src = game:HttpGet(URL)
local chunk, err = loadstring(src, "@aster-warfare-cn.luau")
if not chunk then
	error("加载失败: " .. tostring(err), 0)
end

local ok, result = pcall(chunk, state)
if ok then
	g.__Aster = result
	print("[Aster] 已加载，按右 Shift 或点击灵动岛打开面板")
else
	error("运行失败: " .. tostring(result), 0)
end
