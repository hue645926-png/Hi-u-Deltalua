-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UICheckBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UICheckBox = {}

-- Original source @UICheckBox.lua, lines 18-34.
-- First live path: PRIMARY._G[string:UICheckBox][string:Ctor]
UICheckBox.UICheckBox_Ctor = function(self)
  self._switcher = self:ClassWnd(UE.WidgetSwitcher, UIWidgetSwitcher)
  self._checkBoxIns = self
  if issubclass(LAI.GetObjectClass(self), UE.CheckBox) == false then
    self._checkBoxIns = self:ClassWnd(UE.CheckBox, UICheckBox)
  end
  self._bChecked = false
  self._groupId = 0
  self._groupIdx = 0
  self._fCanBeCheckCondition = nil
  self._canBeCheckConditionCaller = nil
  self._fCallbackIns = nil
  self:_AddEventListener()
end

-- Original source @UICheckBox.lua, lines 37-44.
-- First live path: PRIMARY._G[string:UICheckBox][string:Destroy]
UICheckBox.UICheckBox_Destroy = function(self)
  self._checkBoxIns = nil
  self._fCanBeCheckCondition = nil
  self._canBeCheckConditionCaller = nil
  self._fCallbackIns = nil
  self:_RemoveEventListener()
end

-- Original source @UICheckBox.lua, lines 47-53.
-- First live path: PRIMARY._G[string:UICheckBox][string:_OnCheckStateChanged]
UICheckBox.UICheckBox_OnCheckStateChanged = function(self, bIsChecked, bTriggerCallback)
  if self._groupId == 0 then
    self:_ChangedCheckState(bIsChecked, bTriggerCallback)
  else
    self:_ChangedGroupCheckState(bIsChecked, bTriggerCallback)
  end
end

-- Original source @UICheckBox.lua, lines 56-61.
-- First live path: PRIMARY._G[string:UICheckBox][string:_AddEventListener]
UICheckBox.UICheckBox_AddEventListener = function(self)
  if self._checkBoxIns == nil then
    return
  end
  self._checkBoxIns:Event("OnCheckStateChanged", self._OnCheckStateChanged, self)
end

-- Original source @UICheckBox.lua, lines 63-68.
-- First live path: PRIMARY._G[string:UICheckBox][string:_RemoveEventListener]
UICheckBox.UICheckBox_RemoveEventListener = function(self)
  if self._checkBoxIns == nil then
    return
  end
  self._checkBoxIns:RemoveAllLuaEvent()
end

-- Original source @UICheckBox.lua, lines 71-82.
-- First live path: PRIMARY._G[string:UICheckBox][string:_ChangedCheckStateWithoutCheck]
UICheckBox.UICheckBox_ChangedCheckStateWithoutCheck = function(self, bIsChecked, bTriggerCallback)
  self._bChecked = bIsChecked
  bTriggerCallback = setdefault(bTriggerCallback, true)
  self:_UpdateSwitcher(bIsChecked)
  if bTriggerCallback and self._fCallbackIns then
    self._fCallbackIns(bIsChecked)
    if self._groupId == 0 then
      Facade.SoundManager:PlayUIAudioEvent(GlobalUIAudioRes.UIClick)
    end
  end
end

-- Original source @UICheckBox.lua, lines 84-90.
-- First live path: PRIMARY._G[string:UICheckBox][string:_ChangedCheckState]
UICheckBox.UICheckBox_ChangedCheckState = function(self, bIsChecked, bTriggerCallback)
  if self:IsCanBeChecked() then
    self:_ChangedCheckStateWithoutCheck(bIsChecked, bTriggerCallback)
  elseif bIsChecked then
    self:GetCppInst():SetIsChecked(false)
  end
end

-- Original source @UICheckBox.lua, lines 93-98.
-- First live path: PRIMARY._G[string:UICheckBox][string:_ChangedGroupCheckState]
UICheckBox.UICheckBox_ChangedGroupCheckState = function(self, bIsChecked, bTriggerCallback)
  bTriggerCallback = setdefault(bTriggerCallback, true)
  if bTriggerCallback and self._groupId > 0 and 0 < self._groupIdx then
    UIGroupBox.GroupEvts[self._groupId]:Invoke(self._groupIdx, bIsChecked)
  end
end

-- Original source @UICheckBox.lua, lines 102-110.
-- First live path: PRIMARY._G[string:UICheckBox][string:_UpdateSwitcher]
UICheckBox.UICheckBox_UpdateSwitcher = function(self, bIsChecked)
  if self._switcher then
    if bIsChecked then
      self._switcher:SetActiveWidgetIndex(1)
    else
      self._switcher:SetActiveWidgetIndex(0)
    end
  end
end

-- Original source @UICheckBox.lua, lines 114-117.
-- First live path: PRIMARY._G[string:UICheckBox][string:InitGroup]
UICheckBox.UICheckBox_InitGroup = function(self, groupId, groupIdx)
  self._groupId = groupId
  self._groupIdx = groupIdx
end

-- Original source @UICheckBox.lua, lines 123-126.
-- First live path: PRIMARY._G[string:UICheckBox][string:SetCanBeChecked]
UICheckBox.UICheckBox_SetCanBeChecked = function(self, fConditionFunc, inst)
  self._fCanBeCheckCondition = fConditionFunc
  self._canBeCheckConditionCaller = inst
end

-- Original source @UICheckBox.lua, lines 129-138.
-- First live path: PRIMARY._G[string:UICheckBox][string:IsCanBeChecked]
UICheckBox.UICheckBox_IsCanBeChecked = function(self)
  if self._fCanBeCheckCondition then
    if self._canBeCheckConditionCaller then
      return self._fCanBeCheckCondition(self._canBeCheckConditionCaller, self._groupIdx)
    else
      return self._fCanBeCheckCondition(self._groupIdx)
    end
  end
  return true
end

-- Original source @UICheckBox.lua, lines 144-148.
-- First live path: PRIMARY._G[string:UICheckBox][string:SetCallback]
UICheckBox.UICheckBox_SetCallback = function(self, fCallback, inst)
  if fCallback then
    self._fCallbackIns = SafeCallBack(fCallback, inst)
  end
end

-- Original source @UICheckBox.lua, lines 153-160.
-- First live path: PRIMARY._G[string:UICheckBox][string:SetIsChecked]
UICheckBox.UICheckBox_SetIsChecked = function(self, bIsChecked, bTriggerCallback)
  bIsChecked = setdefault(bIsChecked, false)
  local checkBoxIns = self:GetCppInst()
  if checkBoxIns then
    checkBoxIns:SetIsChecked(bIsChecked)
  end
  self:_ChangedCheckStateWithoutCheck(bIsChecked, bTriggerCallback)
end

-- Original source @UICheckBox.lua, lines 163-167.
-- First live path: PRIMARY._G[string:UICheckBox][string:SelfClick]
UICheckBox.UICheckBox_SelfClick = function(self)
  if IsHD() and self._checkBoxIns then
    self._checkBoxIns:NavigationClick()
  end
end

-- Original source @UICheckBox.lua, lines 171-173.
-- First live path: PRIMARY._G[string:UICheckBox][string:GetIsChecked]
UICheckBox.UICheckBox_GetIsChecked = function(self)
  return self._bChecked
end

-- Original source @UICheckBox.lua, lines 176-181.
-- First live path: PRIMARY._G[string:UICheckBox][string:ClearSound]
UICheckBox.UICheckBox_ClearSound = function(self)
  if self.__cppinst then
    self.__cppinst.UncheckedSoundName = "None"
    self.__cppinst.CheckedSoundName = "None"
  end
end

return UICheckBox
