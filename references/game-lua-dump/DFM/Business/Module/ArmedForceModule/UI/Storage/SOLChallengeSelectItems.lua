-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Storage.SOLChallengeSelectItems
-- Debug sources: @SOLChallengeSelectItems.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLChallengeSelectItems = {}

-- Original source @SOLChallengeSelectItems.lua, lines 15-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.SOLChallengeSelectItems][string:Ctor]
SOLChallengeSelectItems.Ctor = function(self)
  self._wtTitle = self:Wnd("DFCommonTextBlock_91", UITextBlock)
  self._wtDesc = self:Wnd("DFTextBlock_88", UITextBlock)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnShowInstruction, self._OnHideInstruction)
  self._wtDFHorizontalBox = self:Wnd("DFHorizontalBox_87", UIWidgetBase)
  self._wtTipsCheckBox = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  self._data = nil
end

-- Original source @SOLChallengeSelectItems.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.SOLChallengeSelectItems][string:OnShowBegin]
SOLChallengeSelectItems.OnShowBegin = function(self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtLimitgroupFlash, self.PlayFlashAni, self)
  if IsHD() then
    self:_EnableNavigation()
  end
end

-- Original source @SOLChallengeSelectItems.lua, lines 40-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.SOLChallengeSelectItems][string:OnHideBegin]
SOLChallengeSelectItems.OnHideBegin = function(self)
  self:RemoveAllLuaEvent()
  if IsHD() then
    self:_DisableNavigation()
  end
end

-- Original source @SOLChallengeSelectItems.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.SOLChallengeSelectItems][string:OnHide]
SOLChallengeSelectItems.OnHide = function(self)
end

-- Original source @SOLChallengeSelectItems.lua, lines 62-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.SOLChallengeSelectItems][string:RefreshData]
SOLChallengeSelectItems.RefreshData = function(self, data)
  if data then
    self._data = data
    self._wtTitle:SetText(Module.ArmedForce.Config.Loc.BelongsToLimitgroup)
    self._wtDesc:SetText(string.format(Module.ArmedForce.Config.Loc.TotalPurchaseLimitStr, data.usedLimitNum, data.totalLimitNum))
  end
end

-- Original source @SOLChallengeSelectItems.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.SOLChallengeSelectItems][string:PlayFlashAni]
SOLChallengeSelectItems.PlayFlashAni = function(self)
  self:PlayAnimation(self.WBP_SOLChallenge_SelectItems_Flash, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SOLChallengeSelectItems.lua, lines 76-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.SOLChallengeSelectItems][string:_OnShowInstruction]
SOLChallengeSelectItems.OnShowInstruction = function(self)
  if self._data then
    local datas = {}
    table.insert(datas, {
      textContent = Module.ArmedForce.Config.Loc.PurchaseLimitGroupTips,
      styleRowId = "C001"
    })
    self._tipHandle = Module.CommonTips:ShowCommonMessagesWithAnchor(datas, self._wtDFTipsAnchor)
  end
end

-- Original source @SOLChallengeSelectItems.lua, lines 87-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.SOLChallengeSelectItems][string:_OnHideInstruction]
SOLChallengeSelectItems.OnHideInstruction = function(self)
  if self._tipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtDFTipsAnchor)
    self._tipHandle = nil
  end
end

-- Original source @SOLChallengeSelectItems.lua, lines 95-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.SOLChallengeSelectItems][string:_EnableNavigation]
SOLChallengeSelectItems.EnableNavigation = function(self)
  if not IsHD() then
    return
  end
  if not self._wtNavGroup then
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtDFHorizontalBox, self, "Hittest")
    if self._wtNavGroup then
      self._wtNavGroup:AddNavWidgetToArray(self._wtTipsCheckBox)
      local navStrategy = self._wtNavGroup:GetOwnerNavStrategy()
      if navStrategy then
        navStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.LastFocusedOrHittestOrDistance)
      end
    end
  end
end

-- Original source @SOLChallengeSelectItems.lua, lines 113-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.SOLChallengeSelectItems][string:_DisableNavigation]
SOLChallengeSelectItems.DisableNavigation = function(self)
  if not IsHD() then
    return
  end
  if self._wtNavGroup then
    self._wtNavGroup = nil
  end
end

return SOLChallengeSelectItems
