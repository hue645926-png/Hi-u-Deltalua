-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.AchievementModule.AchievementConfig
-- Debug source: @AchievementConfig.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/AchievementModule/AchievementConfig.lua
-- Native chunk: module_bytecode/000147_AchievementConfig.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMAchievement)
UITable[UIName2ID.AchievementMainPanel] = {
  UILayer = EUILayer.Sub,
  LuaPath = "DFM.Business.Module.AchievementModule.UI.AchievementMainPanel",
  BPKey = "WBP_Common_AchievementIcon"
}
local AchievementConfig = {
  AchievementTipsInfoText = NSLOCTEXT("AchievementModule", "Lua_Achievement_AchievementTipsInfoText", [[
{achievementName}
{achievementDesc}]])
}
return AchievementConfig
