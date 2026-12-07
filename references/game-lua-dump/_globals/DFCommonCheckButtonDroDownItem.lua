-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCommonCheckButtonDroDownItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCommonCheckButtonDroDownItem = {}

-- Original source @DFCommonCheckButtonDroDownItem.lua, lines 21-26.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonDroDownItem][string:Ctor]
DFCommonCheckButtonDroDownItem.DFCommonCheckButtonDroDownItem_Ctor = function(self)
  logwarning("DFCommonCheckButtonDroDownItem:Ctor()")
  self.wtCommonCheckBtn = self:Wnd("DFCommonCheckButton", UIWidgetBase)
  UIThemeUtil.CheckIfAutoApplyTheme(self.wtCommonCheckBtn)
end

-- Original source @DFCommonCheckButtonDroDownItem.lua, lines 28-35.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonDroDownItem][string:Event]
DFCommonCheckButtonDroDownItem.DFCommonCheckButtonDroDownItem_Event = function(self, delegateName, fCallback, caller, ...)
  if self.wtCommonCheckBtn then
    logframe("Start binding!!! DFCommonCheckButtonDroDownItem:Event(delegateName, fCallback, caller, ...)", delegateName, fCallback, caller)
    self.wtCommonCheckBtn:Event(delegateName, fCallback, caller, ...)
  else
    logerror("Cant find Btn named [DFCommonCheckButton], Failed to DFCommonCheckButtonDroDownItem:Event(delegateName, fCallback, caller, ...)")
  end
end

-- Original source @DFCommonCheckButtonDroDownItem.lua, lines 37-44.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonDroDownItem][string:RemoveEvent]
DFCommonCheckButtonDroDownItem.DFCommonCheckButtonDroDownItem_RemoveEvent = function(self, delegateName, ...)
  if self.wtCommonCheckBtn then
    logframe("Start removing!!! DFCommonCheckButtonDroDownItem:RemoveEvent(delegateName, ...)", delegateName)
    self.wtCommonCheckBtn:RemoveEvent(delegateName, ...)
  else
    logerror("Cant find Btn named [DFCommonCheckButton], Failed to DFCommonCheckButtonDroDownItem:RemoveEvent(delegateName, ...)")
  end
end

-- Original source @DFCommonCheckButtonDroDownItem.lua, lines 46-53.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonDroDownItem][string:InitDroItem]
DFCommonCheckButtonDroDownItem.DFCommonCheckButtonDroDownItem_InitDroItem = function(self, droDownData, idx)
  logwarning("DFCommonCheckButtonDroDownItem:InitDroItem(droDownData, idx)", droDownData, idx)
  self.idx = idx
  self:BP_SetKeyText(droDownData.keyText or Module.CommonUILibrary.Config.Loc.NoParam)
  self:BP_SetRightText(droDownData.rightText or idx)
  droDownData.bShowRightText = setdefault(droDownData.bShowRightText, true)
  self:BP_SetIsShowRightText(droDownData.bShowRightText)
end

-- Original source @DFCommonCheckButtonDroDownItem.lua, lines 55-66.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonDroDownItem][string:SetIsChecked]
DFCommonCheckButtonDroDownItem.DFCommonCheckButtonDroDownItem_SetIsChecked = function(self, bChecked)
  if self.wtCommonCheckBtn then
    logframe("self.wtCommonCheckBtn:SetIsChecked(bChecked)", bChecked)
    if bChecked then
      self.wtCommonCheckBtn:ManuelSetCheckButtonState(ECheckButtonState.Checked)
    else
      self.wtCommonCheckBtn:ManuelSetCheckButtonState(ECheckButtonState.Unchecked)
    end
  else
    logerror("Cant find Btn named [DFCommonCheckButton], Failed to DFCommonCheckButtonDroDownItem:SetIsChecked(bChecked)", bChecked)
  end
end

-- Original source @DFCommonCheckButtonDroDownItem.lua, lines 68-69.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonDroDownItem][string:OnClose]
DFCommonCheckButtonDroDownItem.DFCommonCheckButtonDroDownItem_OnClose = function(self)
end

return DFCommonCheckButtonDroDownItem
