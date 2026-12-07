-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailEquippedSoluti<truncated>
-- Debug sources: @ItemDetailEquippedSolution.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailEquippedSoluti_truncated = {}

-- Original source @ItemDetailEquippedSolution.lua, lines 10-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailEquippedSoluti<truncated>][string:Ctor]
ItemDetailEquippedSoluti_truncated.Ctor = function(self)
  self._wtCheck = self:Wnd("WBP_DFCommonCheckInstruction", DFCheckBoxOnly)
  if IsHD() then
    self._wtAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_77", self._OnHovered, self._OnUnhovered)
  else
    self._wtAnchor = self:Wnd("DFTipsAnchor_77", UIWidgetBase)
    self._wtCheck:SetCallback(self._OnCheckChanged, self)
  end
  self._wtPaegPanel = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
  self._wtDFImage_141 = self:Wnd("DFImage_141", UIWidgetBase)
  self._wtWrapBox = self:Wnd("DFWrapBox_56", UIWidgetBase)
  self._wtDescText = self:Wnd("DFRichTextBlock_106", UITextBlock)
  self._wtWeaponNameText = self:Wnd("DFCommonTextBlock_0", UITextBlock)
  self._allLabelWeakUI = {}
end

-- Original source @ItemDetailEquippedSolution.lua, lines 36-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailEquippedSoluti<truncated>][string:RefreshUI]
ItemDetailEquippedSoluti_truncated.RefreshUI = function(self, labelTexts, labelTipText, labelTipDesc, weaponName)
  labelTexts = labelTexts or {}
  self._labelTipText = labelTipText or ""
  labelTipDesc = labelTipDesc or ""
  weaponName = weaponName or ""
  self:_OnHideDescriptionTip()
  for _, weakUI in ipairs(self._allLabelWeakUI) do
    local uiIns = getfromweak(weakUI)
    if uiIns and isvalid(uiIns) and uiIns.IsValid and uiIns:IsValid() then
      uiIns:Collapsed()
    end
  end
  for idx, labelText in ipairs(labelTexts) do
    local uiIns = getfromweak(self._allLabelWeakUI[idx])
    if uiIns and isvalid(uiIns) and uiIns.IsValid and uiIns:IsValid() then
      uiIns:RefreshUI(labelText)
      uiIns:SetVisibility(ESlateVisibility.HitTestInvisible)
    else
      local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailEquippedLabel, self._wtWrapBox)
      if weakUIIns then
        uiIns = getfromweak(weakUIIns)
        if uiIns then
          table.insert(self._allLabelWeakUI, weakUIIns)
          uiIns:RefreshUI(labelText)
        else
          logerror("ItemDetailEquippedSolution:RefreshUI: weakUiIns is nil!")
        end
      end
    end
  end
  local bSHowTag = #labelTexts ~= 0
  if bSHowTag then
    self._wtPaegPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtDFImage_141:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtPaegPanel:SetVisibility(ESlateVisibility.Collapsed)
    self._wtDFImage_141:SetVisibility(ESlateVisibility.Collapsed)
  end
  local bShowTips = labelTipText ~= ""
  if bShowTips then
    self._wtCheck:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtCheck:SetVisibility(ESlateVisibility.Collapsed)
  end
  local bShowDesc = labelTipDesc ~= ""
  if bShowDesc then
    self._wtDescText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtDescText:SetText(labelTipDesc)
  else
    self._wtDescText:SetVisibility(ESlateVisibility.Collapsed)
  end
  self._wtWeaponNameText:SetText(weaponName)
end

-- Original source @ItemDetailEquippedSolution.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailEquippedSoluti<truncated>][string:_OnHovered]
ItemDetailEquippedSoluti_truncated.OnHovered = function(self)
  self:_OnShowDescriptionTip()
end

-- Original source @ItemDetailEquippedSolution.lua, lines 116-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailEquippedSoluti<truncated>][string:_OnShowDescriptionTip]
ItemDetailEquippedSoluti_truncated.OnShowDescriptionTip = function(self)
  self:_OnHideDescriptionTip()
  local datas = {}
  table.insert(datas, {
    textContent = self._labelTipText,
    styleRowId = "C000"
  })
  self._tipHandle = Module.CommonTips:ShowCommonMessagesWithAnchor(datas, self._wtAnchor)
end

-- Original source @ItemDetailEquippedSolution.lua, lines 126-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailEquippedSoluti<truncated>][string:_OnHideDescriptionTip]
ItemDetailEquippedSoluti_truncated.OnHideDescriptionTip = function(self)
  if self._tipHandle and self._tipHandle.GetUIIns then
    self._wtCheck:SetIsChecked(false, false)
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtAnchor)
    self._tipHandle = nil
  end
end

-- Original source @ItemDetailEquippedSolution.lua, lines 136-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailEquippedSoluti<truncated>][string:_OnCheckChanged]
ItemDetailEquippedSoluti_truncated.OnCheckChanged = function(self, bChecked)
  if bChecked then
    self:_OnShowDescriptionTip()
  else
    self:_OnHideDescriptionTip()
  end
end

-- Original source @ItemDetailEquippedSolution.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailEquippedSoluti<truncated>][string:OnHide]
ItemDetailEquippedSoluti_truncated.OnHide = function(self)
  self:_OnHideDescriptionTip()
end

-- Original source @ItemDetailEquippedSolution.lua, lines 148-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailEquippedSoluti<truncated>][string:OnClose]
ItemDetailEquippedSoluti_truncated.OnClose = function(self)
  self:_OnHideDescriptionTip()
  Facade.UIManager:ClearAllSubUI(self)
  self._allLabelWeakUI = {}
end

return ItemDetailEquippedSoluti_truncated
