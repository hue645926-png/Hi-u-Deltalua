-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.UpdateSettlement.SettlementCutscene2
-- Debug sources: @SettlementCutscene2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementCutscene2 = {}

-- Original source @SettlementCutscene2.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.UpdateSettlement.SettlementCutscene2][string:Ctor]
SettlementCutscene2.Ctor = function(self)
  self._wtMediaImg = self:Wnd("wtMediaImg", UIMediaImage)
  self._mediaPath = nil
  Module.CommonBar:RegStackUIHideBar(self)
end

-- Original source @SettlementCutscene2.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.UpdateSettlement.SettlementCutscene2][string:OnInitExtraData]
SettlementCutscene2.OnInitExtraData = function(self, mediaPath)
  self._mediaPath = mediaPath
end

-- Original source @SettlementCutscene2.lua, lines 26-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.UpdateSettlement.SettlementCutscene2][string:OnShow]
SettlementCutscene2.OnShow = function(self)
  if self._mediaPath and self._mediaPath ~= "" then
    self._wtMediaImg:StopMedia(true)
    self._wtMediaImg:Play(self._mediaPath)
  else
    logwarning("SettlementCutscene2.OnShow empty mediaPath")
  end
end

-- Original source @SettlementCutscene2.lua, lines 35-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.UpdateSettlement.SettlementCutscene2][string:OnHide]
SettlementCutscene2.OnHide = function(self)
  if self._mediaPath and self._mediaPath ~= "" then
    self._wtMediaImg:StopMedia(true)
  end
end

return SettlementCutscene2
