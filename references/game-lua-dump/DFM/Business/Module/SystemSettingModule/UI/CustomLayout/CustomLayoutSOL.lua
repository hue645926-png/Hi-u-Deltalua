-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSOL
-- Debug sources: @CustomLayoutSOL.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutSOL = {}

-- Original source @CustomLayoutSOL.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSOL][string:Ctor]
CustomLayoutSOL.Ctor = function(self)
  self._wtDFCanvasPanel_4 = self:Wnd("DFCanvasPanel_4", UIWidgetBase)
end

-- Original source @CustomLayoutSOL.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSOL][string:OnOpen]
CustomLayoutSOL.OnOpen = function(self)
  self:SpecialWidgetInit()
end

-- Original source @CustomLayoutSOL.lua, lines 19-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSOL][string:OnClose]
CustomLayoutSOL.OnClose = function(self)
end

-- Original source @CustomLayoutSOL.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSOL][string:SpecialWidgetInit]
CustomLayoutSOL.SpecialWidgetInit = function(self)
  self:PeakRanksWidgetInit()
end

-- Original source @CustomLayoutSOL.lua, lines 26-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSOL][string:PeakRanksWidgetInit]
CustomLayoutSOL.PeakRanksWidgetInit = function(self)
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if gameState and isvalid(gameState) and gameState.IsGameModePeakRanks and gameState:IsGameModePeakRanks() and self._wtDFCanvasPanel_4 then
    self._wtDFCanvasPanel_4:Visible()
  end
end

return CustomLayoutSOL
