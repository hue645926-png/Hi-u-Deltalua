-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutManeger
-- Debug sources: @CustomLayoutManeger.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutManeger = {}

-- Original source @CustomLayoutManeger.lua, lines 12-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutManeger][string:Ctor]
CustomLayoutManeger.Ctor = function(self)
  self._wtPopWindows = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtPopWindows:BindCloseCallBack(fCallbackIns)
  self._wtShareBtn = self:Wnd("wtShareBtn", DFCommonButtonOnly)
  self._wtShareBtn:Event("OnClicked", self._OnOpenSharePanelClick, self)
  self._wtLoadBtn = self:Wnd("wtLoadBtn", DFCommonButtonOnly)
  self._wtLoadBtn:Event("OnClicked", self._OnOpenLoadPanelClick, self)
end

-- Original source @CustomLayoutManeger.lua, lines 25-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutManeger][string:OnInitExtraData]
CustomLayoutManeger.OnInitExtraData = function(self, Caller, fShareLayout, layoutName)
  self._fShareLayout = fShareLayout
  self._Caller = Caller
  self._layoutName = layoutName
end

-- Original source @CustomLayoutManeger.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutManeger][string:OnOpen]
CustomLayoutManeger.OnOpen = function(self)
  self._wtPopWindows:SetTitle(self._layoutName)
end

-- Original source @CustomLayoutManeger.lua, lines 35-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutManeger][string:_OnOpenSharePanelClick]
CustomLayoutManeger.OnOpenSharePanelClick = function(self)
  self._fShareLayout(self._Caller)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutManeger.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutManeger][string:_OnOpenLoadPanelClick]
CustomLayoutManeger.OnOpenLoadPanelClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.CustomLayoutLoadLayout, nil, nil)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutManeger.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutManeger][string:_OnCloseBtnClicked]
CustomLayoutManeger.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutManeger.lua, lines 49-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutManeger][string:OnClose]
CustomLayoutManeger.OnClose = function(self)
end

return CustomLayoutManeger
