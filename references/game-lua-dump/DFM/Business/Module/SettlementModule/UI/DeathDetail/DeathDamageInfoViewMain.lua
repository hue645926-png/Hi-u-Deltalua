-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewMain
-- Debug sources: @DeathDamageInfoViewMain.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DeathDamageInfoViewMain = {}

-- Original source @DeathDamageInfoViewMain.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewMain][string:Ctor]
DeathDamageInfoViewMain.Ctor = function(self)
  self._wtDeathDamageInfoView = self:Wnd("WBP_SettlementTipsFailDetail", DeathDamageInfoViewNew)
end

-- Original source @DeathDamageInfoViewMain.lua, lines 11-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewMain][string:OnInitExtraData]
DeathDamageInfoViewMain.OnInitExtraData = function(self, isSettlement)
  self._wtDeathDamageInfoView:OnInitExtraData(isSettlement)
  if IsHD() then
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  else
    Module.CommonBar:RegStackUIHideBar(self)
  end
end

-- Original source @DeathDamageInfoViewMain.lua, lines 20-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewMain][string:OnOpen]
DeathDamageInfoViewMain.OnOpen = function(self)
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  if IsHD() then
    Module.CommonBar:RegStackUIDefaultEsc(self, false)
    if self.WBP_CommonKeyIconBoxText then
      self.WBP_CommonKeyIconBoxText:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  if self.wtCommonButtonClose then
    self.wtCommonButtonClose:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return DeathDamageInfoViewMain
