-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>
-- Debug sources: @StrategicSelectionSOLActionFileDetailItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StrategicSelectionSOLActionFileDetai_truncated = {}

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 10-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:Ctor]
StrategicSelectionSOLActionFileDetai_truncated.Ctor = function(self)
  self._wtContentTitle = self:Wnd("DFTextBlock", UITextBlock)
  self._wtContentValue = self:Wnd("DFRichTextBlock", UITextBlock)
  self._wtLine = self:Wnd("DFImage_37", UIWidgetBase)
  self._wtInstruction = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_1", self._OnInstructionHovered, self._OnInstructionUnhovered)
    self._wtInstruction:ClearSound()
  else
    self._wtTipsAnchor = self:Wnd("DFTipsAnchor_1", UIWidgetBase)
    self._wtInstruction:SetCallback(self._OnInstructionCheckStateChanged, self)
  end
  self._tipText = ""
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnInstructionHovered]
StrategicSelectionSOLActionFileDetai_truncated.OnInstructionHovered = function(self)
  self._wtTipHandle = self:ShowCommonMessageWithAnchor(self._tipText, self._wtTipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 29-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnInstructionUnhovered]
StrategicSelectionSOLActionFileDetai_truncated.OnInstructionUnhovered = function(self)
  if self._wtTipHandle then
    self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtTipsAnchor)
    self._wtTipHandle = nil
  end
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 36-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnInstructionCheckStateChanged]
StrategicSelectionSOLActionFileDetai_truncated.OnInstructionCheckStateChanged = function(self, bChecked)
  if bChecked then
    self._wtTipHandle = self:ShowCommonMessageWithAnchor(self._tipText, self._wtTipsAnchor)
  elseif self._wtTipHandle then
    self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtTipsAnchor)
    self._wtTipHandle = nil
  end
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:ShowCommonMessageWithAnchor]
StrategicSelectionSOLActionFileDetai_truncated.ShowCommonMessageWithAnchor = function(self, content, tipsAnchor)
  return Module.CommonTips:ShowCommonMessageWithAnchor(content, tipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:RemoveCommonMessageWithAnchor]
StrategicSelectionSOLActionFileDetai_truncated.RemoveCommonMessageWithAnchor = function(self, handle, tipsAnchor)
  Module.CommonTips:RemoveCommonMessageWithAnchor(handle, tipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 55-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:ShowInstruction]
StrategicSelectionSOLActionFileDetai_truncated.ShowInstruction = function(self, bShow, tipText)
  bShow = setdefault(bShow, true)
  self._tipText = tipText
  if bShow then
    self._wtInstruction:SelfHitTestInvisible()
  else
    self._wtInstruction:Collapsed()
  end
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:GetInstruction]
StrategicSelectionSOLActionFileDetai_truncated.GetInstruction = function(self)
  return self._wtInstruction
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 69-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:ShowTip]
StrategicSelectionSOLActionFileDetai_truncated.ShowTip = function(self)
  if IsHD() then
    self:_OnInstructionCheckStateChanged(true)
  else
    self._wtInstruction:SetIsChecked(true)
  end
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 77-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:ClearTip]
StrategicSelectionSOLActionFileDetai_truncated.ClearTip = function(self)
  if IsHD() then
    self:_OnInstructionCheckStateChanged(false)
  else
    self._wtInstruction:SetIsChecked(false)
  end
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 85-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:CheckTipIsOnOpen]
StrategicSelectionSOLActionFileDetai_truncated.CheckTipIsOnOpen = function(self, bCloseTip)
  bCloseTip = setdefault(bCloseTip, false)
  if self._wtTipHandle then
    if bCloseTip then
      self:ClearTip()
    end
    return true
  end
  return false
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 96-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:CheckNeedHideTipUI]
StrategicSelectionSOLActionFileDetai_truncated.CheckNeedHideTipUI = function(self, absolutePoint)
  if self._wtTipHandle then
    local bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._wtInstruction, absolutePoint)
    if not bInsideTipBtn then
      bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._wtTipHandle:GetUIIns(), absolutePoint)
      if not bInsideTipBtn then
        self:ClearTip()
      end
    end
    return true
  end
  return false
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:SetTitle]
StrategicSelectionSOLActionFileDetai_truncated.SetTitle = function(self, title)
  self._wtContentTitle:SetText(title)
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:SetValue]
StrategicSelectionSOLActionFileDetai_truncated.SetValue = function(self, value)
  self._wtContentValue:SetText(value)
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 118-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:SetTextStyle]
StrategicSelectionSOLActionFileDetai_truncated.SetTextStyle = function(self, bLocked, bExtremeHigh)
  if bExtremeHigh then
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtContentValue, "C023")
  elseif bLocked then
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtContentValue, "C002")
  else
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtContentValue, "C001")
  end
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 128-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:ShowLine]
StrategicSelectionSOLActionFileDetai_truncated.ShowLine = function(self, bShow)
  bShow = setdefault(bShow, true)
  if bShow then
    self._wtLine:SelfHitTestInvisible()
  else
    self._wtLine:Collapsed()
  end
end

-- Original source @StrategicSelectionSOLActionFileDetailItem.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:PlayLineAnim]
StrategicSelectionSOLActionFileDetai_truncated.PlayLineAnim = function(self)
  self:PlayAnimation(self.WBP_StrategicSelection_SOL_ActionFile_DetailItem_Refresh, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

return StrategicSelectionSOLActionFileDetai_truncated
