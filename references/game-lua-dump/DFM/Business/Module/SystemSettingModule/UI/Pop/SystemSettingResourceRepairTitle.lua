-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResourceRepairTitle
-- Debug sources: @SystemSettingResourceRepairTitle.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingResourceRepairTitle = {}

-- Original source @SystemSettingResourceRepairTitle.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResourceRepairTitle][string:Ctor]
SystemSettingResourceRepairTitle.Ctor = function(self)
  self._wtTitle = self:Wnd("DFTextBlock_50", UITextBlock)
  self._wtContent = self:Wnd("WBP_SetUp_PopWindow_RepairContent", UIWidgetBase)
  self._wtContentTxt = self._wtContent:Wnd("DFTextBlock_50", UITextBlock)
  self._wtFuncBtn = self._wtContent:Wnd("WBP_CommonButtonV3S1_91", UIButton)
end

-- Original source @SystemSettingResourceRepairTitle.lua, lines 21-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResourceRepairTitle][string:OnShow]
SystemSettingResourceRepairTitle.OnShow = function(self)
end

-- Original source @SystemSettingResourceRepairTitle.lua, lines 24-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResourceRepairTitle][string:SetInfo]
SystemSettingResourceRepairTitle.SetInfo = function(self, info)
  self._wtTitle:SetText(info.Title)
  self._wtContentTxt:SetText(info.Content)
  self._wtContentTxt:SetText(info.Content)
  self._wtFuncBtn:BP_SetMainTitle(info.BtnTxt)
  self._wtFuncBtn:Event("OnClicked", info.func, self)
end

-- Original source @SystemSettingResourceRepairTitle.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResourceRepairTitle][string:OnClose]
SystemSettingResourceRepairTitle.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

return SystemSettingResourceRepairTitle
