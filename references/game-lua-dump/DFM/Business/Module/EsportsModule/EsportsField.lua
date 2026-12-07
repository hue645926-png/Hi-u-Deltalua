-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.EsportsModule.EsportsField
-- Debug sources: @EsportsField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EsportsField = {}

-- Original source @EsportsField.lua, lines 8-10.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsField][string:OnDestroyField].<upvalue:log>
EsportsField.OnDestroyField = function(...)
  loginfo("[EsportsField] ", ...)
end

-- Original source @EsportsField.lua, lines 13-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsField][string:Ctor]
EsportsField.Ctor = function(self)
  self._needRewardPanelItemList = nil
  self._isEnableHandlePurchaseLogic = false
end

-- Original source @EsportsField.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsField][string:SetMainPanel]
EsportsField.SetMainPanel = function(self, mainPanel)
end

-- Original source @EsportsField.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsField][string:GetMainPanel]
EsportsField.GetMainPanel = function(self)
end

-- Original source @EsportsField.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsField][string:OnDeclareField]
EsportsField.OnDeclareField = function(self)
  log("OnDeclareField")
end

-- Original source @EsportsField.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsField][string:OnClearField]
EsportsField.OnClearField = function(self)
  log("OnClearField")
end

-- Original source @EsportsField.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsField][string:OnDestroyField]
EsportsField.OnDestroyField__L46_48 = function(self)
  log("OnDestroyField")
end

-- Original source @EsportsField.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsField][string:GetNeedRewardPanelItemList]
EsportsField.GetNeedRewardPanelItemList = function(self)
  return self._needRewardPanelItemList
end

-- Original source @EsportsField.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsField][string:SetNeedRewardPanelItemList]
EsportsField.SetNeedRewardPanelItemList = function(self, itemList)
  self._needRewardPanelItemList = itemList
end

-- Original source @EsportsField.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsField][string:EnableHandlePurchaseLogic]
EsportsField.EnableHandlePurchaseLogic = function(self, isEnable)
  self._isEnableHandlePurchaseLogic = isEnable
end

-- Original source @EsportsField.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsField][string:GetIsHandlePurchaseLogic]
EsportsField.GetIsHandlePurchaseLogic = function(self)
  return self._isEnableHandlePurchaseLogic
end

return EsportsField
