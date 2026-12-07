-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CommonCheckTab.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonCheckTab = {}

-- Original source @CommonCheckTab.lua, lines 14-28.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:Ctor]
CommonCheckTab.CommonCheckTab_Ctor = function(self)
  self._wtCheckBox = self:Wnd("CheckBox_01", UICheckBox)
  if self._wtCheckBox == nil then
    logwarning(self:GetCppInst(), " has no UICheckBox, cannot bind to CommonCheckTab！", debug.traceback())
  end
  self._wtNameText = self:Wnd("TextBlock_01", UITextBlock)
  self._wtReddot = self:Wnd("WBP_CommonOthersPoint", UIWidgetBase)
  self._btnText = ""
  self._paramNum = 0
  if self._wtReddot == nil then
    self._wtReddot = self:Wnd("WBP_CommonPoint", UIWidgetBase)
  end
  safesetactive(self._wtReddot, false)
end

-- Original source @CommonCheckTab.lua, lines 33-38.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:OnInitExtraData]
CommonCheckTab.CommonCheckTab_OnInitExtraData = function(self, btnText, styleIdx, fCallBack)
  self:SetTabTextByCode(true)
  self:SetText(btnText)
  self:SetTabStyle(styleIdx)
  self:SetCallback(fCallBack)
end

-- Original source @CommonCheckTab.lua, lines 42-54.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:SetBtnState]
CommonCheckTab.CommonCheckTab_SetBtnState = function(self, bBtnState)
  if bBtnState then
    if self._wtCheckBox then
      self._wtCheckBox:SetVisibility(ESlateVisibility.HitTestInvisible)
    end
    self:SetCppValue("bHandleClick", true)
  else
    if self._wtCheckBox then
      self._wtCheckBox:SetVisibility(ESlateVisibility.Visible)
    end
    self:SetCppValue("bHandleClick", false)
  end
end

-- Original source @CommonCheckTab.lua, lines 56-62.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:OnClicked]
CommonCheckTab.CommonCheckTab_OnClicked = function(self)
  local bIsChecked = self:GetIsChecked()
  self:SetIsChecked(not bIsChecked, true)
  if self._wtCheckBox then
    self._wtCheckBox:_OnCheckStateChanged(not bIsChecked, true)
  end
end

-- Original source @CommonCheckTab.lua, lines 66-70.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:InitGroup]
CommonCheckTab.CommonCheckTab_InitGroup = function(self, groupId, groupIdx)
  if self._wtCheckBox then
    self._wtCheckBox:InitGroup(groupId, groupIdx)
  end
end

-- Original source @CommonCheckTab.lua, lines 76-80.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:SetCanBeChecked]
CommonCheckTab.CommonCheckTab_SetCanBeChecked = function(self, fConditionFunc, inst)
  if self._wtCheckBox then
    self._wtCheckBox:SetCanBeChecked(fConditionFunc, inst)
  end
end

-- Original source @CommonCheckTab.lua, lines 83-88.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:IsCanBeChecked]
CommonCheckTab.CommonCheckTab_IsCanBeChecked = function(self)
  if self._wtCheckBox then
    return self._wtCheckBox:IsCanBeChecked()
  end
  return true
end

-- Original source @CommonCheckTab.lua, lines 94-98.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:SetCallback]
CommonCheckTab.CommonCheckTab_SetCallback = function(self, fCallback, inst)
  if self._wtCheckBox then
    self._wtCheckBox:SetCallback(fCallback, inst)
  end
end

-- Original source @CommonCheckTab.lua, lines 103-113.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:SetIsChecked]
CommonCheckTab.CommonCheckTab_SetIsChecked = function(self, bIsChecked, bTriggerCallback)
  bIsChecked = setdefault(bIsChecked, false)
  if self._wtCheckBox then
    self._wtCheckBox:SetIsChecked(bIsChecked, bTriggerCallback)
  end
  if bIsChecked then
    self:BpUpdateCheckBoxStyle(ECheckBoxState.Checked)
  else
    self:BpUpdateCheckBoxStyle(ECheckBoxState.Unchecked)
  end
end

-- Original source @CommonCheckTab.lua, lines 116-118.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:GetIsChecked]
CommonCheckTab.CommonCheckTab_GetIsChecked = function(self)
  return self._wtCheckBox and self._wtCheckBox:GetIsChecked()
end

-- Original source @CommonCheckTab.lua, lines 121-124.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:SetTabTextByCode]
CommonCheckTab.CommonCheckTab_SetTabTextByCode = function(self, bTabTextSetByCode)
  bTabTextSetByCode = setdefault(bTabTextSetByCode, false)
  self:SetCppValue("IsTabTextSetByCode", bTabTextSetByCode)
end

-- Original source @CommonCheckTab.lua, lines 126-131.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:SetText]
CommonCheckTab.CommonCheckTab_SetText = function(self, btnText)
  if self._wtNameText and btnText then
    self._btnText = btnText
    self._wtNameText:SetText(btnText)
  end
end

-- Original source @CommonCheckTab.lua, lines 133-138.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:GetText]
CommonCheckTab.CommonCheckTab_GetText = function(self)
  if self._btnText == "" and self._wtNameText then
    self._btnText = self._wtNameText:GetText()
  end
  return self._btnText
end

-- Original source @CommonCheckTab.lua, lines 142-144.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:SetTabStyle]
CommonCheckTab.CommonCheckTab_SetTabStyle = function(self, styleIdx)
  self:SetCppValue("CheckBoxStyle", styleIdx or 0)
end

-- Original source @CommonCheckTab.lua, lines 148-156.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:ShowReddot]
CommonCheckTab.CommonCheckTab_ShowReddot = function(self, show)
  if self._wtReddot then
    if show then
      self._wtReddot:Visible()
    else
      self._wtReddot:Collapsed()
    end
  end
end

-- Original source @CommonCheckTab.lua, lines 159-163.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:SetLockState]
CommonCheckTab.CommonCheckTab_SetLockState = function(self, bLock)
  if self.BP_SetIsLocked then
    self:BP_SetIsLocked(bLock)
  end
end

-- Original source @CommonCheckTab.lua, lines 166-168.
-- First live path: PRIMARY._G[string:CommonCheckTab][string:SetLockInfo]
CommonCheckTab.CommonCheckTab_SetLockInfo = function(self, bLock)
  self:SetCppValue("Lock", bLock)
end

return CommonCheckTab
