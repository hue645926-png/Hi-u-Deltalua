-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.AchievementModule.AchievementField
-- Debug source: @AchievementField.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/AchievementModule/AchievementField.lua
-- Native chunk: module_bytecode/000148_AchievementField.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMAchievement)
local AchievementField = class("AchievementField", require("DFM.YxFramework.Managers.Module.FieldBase"))
local _curAchievementIcon

function AchievementField:Ctor()
  self._achievementTable = Facade.TableManager:GetTable("Achievement")
end

function AchievementField:SetIsAchievementVar(bAchievementVar)
end

function AchievementField:GetIsAchievementVar()
end

function AchievementField:SetMainPanel(mainPanel)
end

function AchievementField:GetTable()
  return self._achievementTable
end

function AchievementField:SetCurAchievementIcon(unIns)
  _curAchievementIcon = unIns
end

function AchievementField:GetCurAchievementIcon()
  return _curAchievementIcon
end

function AchievementField:OnDeclareField()
end

function AchievementField:OnClearField()
end

function AchievementField:OnDestroyField()
end

return AchievementField
