-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.NetworkLoadingPanel
-- Debug sources: @NetworkLoadingPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NetworkLoadingPanel = {}

-- Original source @NetworkLoadingPanel.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.NetworkLoadingPanel][string:Ctor]
NetworkLoadingPanel.Ctor = function(self)
  self._wtAnimTip = self:Wnd("NetworkTip", UIWidgetBase)
  self._delayShowHandle = nil
end

-- Original source @NetworkLoadingPanel.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.NetworkLoadingPanel][string:OnClose]
NetworkLoadingPanel.OnClose = function(self)
  self:_RemoveTimer()
end

-- Original source @NetworkLoadingPanel.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.NetworkLoadingPanel][string:OnShow]
NetworkLoadingPanel.OnShow = function(self)
  self._wtAnimTip:Collapsed()
end

-- Original source @NetworkLoadingPanel.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.NetworkLoadingPanel][string:_RemoveTimer]
NetworkLoadingPanel.RemoveTimer = function(self)
  Timer.CancelDelay(self._delayShowHandle)
  self._delayShowHandle = nil
end

-- Original source @NetworkLoadingPanel.lua, lines 30-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.NetworkLoadingPanel][string:_DelayShowTip]
NetworkLoadingPanel.DelayShowTip = function(self)
  if self._wtAnimTip then
    self._wtAnimTip:Visible()
  end
end

-- Original source @NetworkLoadingPanel.lua, lines 38-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.NetworkLoadingPanel][string:SetShowTime]
NetworkLoadingPanel.SetShowTime = function(self, t)
  self:_RemoveTimer()
  if t and 0 < t then
    self._delayShowHandle = Timer.DelayCall(t, self._DelayShowTip, self)
  else
    self:_DelayShowTip()
  end
end

-- Original source @NetworkLoadingPanel.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.NetworkLoadingPanel][string:CloseSelf]
NetworkLoadingPanel.CloseSelf = function(self)
  Facade.UIManager:CloseUI(self)
end

return NetworkLoadingPanel
