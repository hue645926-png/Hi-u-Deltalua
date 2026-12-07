-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBG
-- Debug sources: @CustomLayoutBG.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutBG = {}

-- Original source @CustomLayoutBG.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBG][string:Ctor]
CustomLayoutBG.Ctor = function(self)
  self._wtCanvasBattle = self:Wnd("Canvas_Battle", UIWidgetBase)
  self._wtCanvasSOL = self:Wnd("Canvas_SOL", UIWidgetBase)
end

-- Original source @CustomLayoutBG.lua, lines 16-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBG][string:OnOpen]
CustomLayoutBG.OnOpen = function(self)
  local mode = Server.ArmedForceServer:GetCurArmedForceMode()
  if mode == EArmedForceMode.MP then
    self._wtCanvasBattle:Visible()
    self._wtCanvasSOL:Collapsed()
  else
    self._wtCanvasBattle:Collapsed()
    self._wtCanvasSOL:Visible()
  end
end

-- Original source @CustomLayoutBG.lua, lines 27-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBG][string:OnClose]
CustomLayoutBG.OnClose = function(self)
end

return CustomLayoutBG
