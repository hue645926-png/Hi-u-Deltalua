-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CommonKeyIconTipsItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonKeyIconTipsItem = {}

-- Original source @CommonKeyIconTipsItem.lua, lines 14-22.
-- First live path: PRIMARY._G[string:CommonKeyIconTipsItem][string:Ctor]
CommonKeyIconTipsItem.CommonKeyIconTipsItem_Ctor = function(self)
  if IsHD() then
    self._wtDFRadiaImage = self:Wnd("DFRadialImage_74", UIProgressBar)
    self._wtcircleBG = self:Wnd("DFImage_42", UIImage)
    self._wtMainTextBlock = self:Wnd("DFTextBlock_79", UITextBlock)
    self._wtKeyIconBox = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
  end
end

-- Original source @CommonKeyIconTipsItem.lua, lines 32-75.
-- First live path: PRIMARY._G[string:CommonKeyIconTipsItem][string:Init]
CommonKeyIconTipsItem.CommonKeyIconTipsItem_Init = function(self, itemView, displayActionName, locText, handle)
  if IsHD() then
    self._wtMainTextBlock:SetText(locText)
    self._wtKeyIconBox:InitByDisplayInputActionName(displayActionName, true, 0, false)
    self._wtDFRadiaImage:SetPercent(0)
    if handle then
      self:SetLongPressBindingByInputMonitor(handle)
      self._wtcircleBG:SelfHitTestInvisible()
    else
      self._wtcircleBG:Hidden()
    end
    if itemView then
      itemView:SetSingleHoldKeyTip(self)
    end
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self)
    if canvasSlot then
      local anchor = FAnchors()
      anchor.Minimum = FVector2D(0.5, 0.5)
      anchor.Maximum = FVector2D(0.5, 0.5)
      self.Slot:SetAnchors(anchor)
      local margin = FMargin()
      margin.Left = 0
      margin.Right = 0
      margin.Top = 0
      margin.Bottom = 0
      self.Slot:SetOffsets(margin)
    end
    self:Collapsed()
  end
end

-- Original source @CommonKeyIconTipsItem.lua, lines 77-87.
-- First live path: PRIMARY._G[string:CommonKeyIconTipsItem][string:SetLongPressBindingByInputMonitor]
CommonKeyIconTipsItem.CommonKeyIconTipsItem_SetLongPressBindingByInputMonitor = function(self, actionHandle)
  if IsHD() and actionHandle then
    self._wtKeyIconBox:BP_ShowHoldProgressBarTips(true)
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:AddHoldDisplayActionProgressedBinding(actionHandle, self._OnConfirmBtnInLongPressing, self)
    inputMonitor:AddHoldDisplayActionReleaseBinding(actionHandle, self._OnConfirmBtnLongPressFinished, self)
  end
end

-- Original source @CommonKeyIconTipsItem.lua, lines 89-96.
-- First live path: PRIMARY._G[string:CommonKeyIconTipsItem][string:_OnConfirmBtnInLongPressing]
CommonKeyIconTipsItem.CommonKeyIconTipsItem_OnConfirmBtnInLongPressing = function(self, Percent)
  if IsHD() then
    self:SelfHitTestInvisible()
    if self._wtKeyIconBox then
      self._wtKeyIconBox:BP_UpdateProgressBar(Percent)
    end
  end
end

-- Original source @CommonKeyIconTipsItem.lua, lines 98-105.
-- First live path: PRIMARY._G[string:CommonKeyIconTipsItem][string:_OnConfirmBtnLongPressFinished]
CommonKeyIconTipsItem.CommonKeyIconTipsItem_OnConfirmBtnLongPressFinished = function(self)
  if IsHD() then
    self:Collapsed()
    if self._wtKeyIconBox then
      self._wtKeyIconBox:BP_UpdateProgressBar(0)
    end
  end
end

return CommonKeyIconTipsItem
