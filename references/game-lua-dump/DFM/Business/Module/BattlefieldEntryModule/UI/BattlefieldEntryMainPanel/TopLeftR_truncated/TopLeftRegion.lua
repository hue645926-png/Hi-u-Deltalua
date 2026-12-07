-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TopLeftR<truncated>
-- Debug sources: @TopLeftRegion.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TopLeftR_truncated = {}

-- Original source @TopLeftRegion.lua, lines 13-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TopLeftR<truncated>][string:Ctor]
TopLeftR_truncated.Ctor = function(self)
  self._wtSettingBtn = self:Wnd("wtSettingBtn", UIButton)
  self._wtQuitBtn = self:Wnd("wtQuitBtn", UIButton)
  self._wtPlayerInfoBtn = self:Wnd("wtPlayerInfoBtn", UIButton)
  self._wtSettingBtn:Event("OnClicked", self._OnSettingBtnClicked, self)
  self._wtQuitBtn:Event("OnClicked", self._OnQuitBtnClicked, self)
  self._wtPlayerInfoBtn:Event("OnClicked", self._OnPlayerInfoBtnClick, self)
end

-- Original source @TopLeftRegion.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TopLeftR<truncated>][string:_OnSettingBtnClicked]
TopLeftR_truncated.OnSettingBtnClicked = function(self)
  Module.SystemSetting:ShowSystemSettingMainView()
end

-- Original source @TopLeftRegion.lua, lines 30-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TopLeftR<truncated>][string:_OnQuitBtnClicked]
TopLeftR_truncated.OnQuitBtnClicked = function(self)
  Module.IrisSafeHouse:EnterModeHallDontForceExitTeamFlow()
end

-- Original source @TopLeftRegion.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TopLeftR<truncated>][string:_OnPlayerInfoBtnClick]
TopLeftR_truncated.OnPlayerInfoBtnClick = function(self)
  Module.RoleInfo:ShowMainPanel()
end

return TopLeftR_truncated
