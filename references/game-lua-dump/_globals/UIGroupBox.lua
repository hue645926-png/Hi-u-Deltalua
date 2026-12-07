-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIGroupBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIGroupBox = {}

-- Original source @UIGroupBox.lua, lines 21-25.
-- First live path: PRIMARY._G[string:UIGroupBox][string:GroupEvts].<metatable>[string:__index]
UIGroupBox.UIGroupBox_GroupEvts_index = function(t, groupId)
  local evt = LuaEvent:NewIns("ECheckStateChangedInGroup_" .. groupId)
  UIGroupBox.GroupEvts[groupId] = evt
  return evt
end

-- Original source @UIGroupBox.lua, lines 28-31.
-- First live path: PRIMARY._G[string:GenUIGroupBoxId]
UIGroupBox.GenUIGroupBoxId = function()
  UIGroupBoxIdSeed = UIGroupBoxIdSeed + 1
  return UIGroupBoxIdSeed
end

-- Original source @UIGroupBox.lua, lines 33-46.
-- First live path: PRIMARY._G[string:UIGroupBox][string:Ctor]
UIGroupBox.UIGroupBox_Ctor = function(self)
  self.groupId = GenUIGroupBoxId()
  self._curActiveIndex = 0
  self._lastActiveIndex = 0
  self._isCanBeCheck = true
  self._noCheckTxt = nil
  self._checkBoxList = {}
  self._childTabList = {}
  self:_InitChildWidget()
  self._fCallbackIns = nil
  self:_AddEventListener()
end

-- Original source @UIGroupBox.lua, lines 48-58.
-- First live path: PRIMARY._G[string:UIGroupBox][string:Destory]
UIGroupBox.UIGroupBox_Destory = function(self)
  self._checkBoxList = {}
  self._childTabList = {}
  self._fCallbackIns = nil
  if self.groupId and UIGroupBox.GroupEvts[self.groupId] then
    local evt = UIGroupBox.GroupEvts[self.groupId]
    evt:Release()
    UIGroupBox.GroupEvts[self.groupId] = nil
  end
end

-- Original source @UIGroupBox.lua, lines 60-62.
-- First live path: PRIMARY._G[string:UIGroupBox][string:OnClose]
UIGroupBox.UIGroupBox_OnClose = function(self)
  self:_RemoveEventListener()
end

-- Original source @UIGroupBox.lua, lines 68-110.
-- First live path: PRIMARY._G[string:UIGroupBox][string:_OnGroupBoxCheckStateChanged]
UIGroupBox.UIGroupBox_OnGroupBoxCheckStateChanged = function(self, newActiveIndex, bIsChecked, bForceCallback)
  bForceCallback = setdefault(bForceCallback, false)
  local newCheckBox = self:GetBoxByIndex(newActiveIndex)
  if newCheckBox then
    if newCheckBox:IsCanBeChecked() then
      if self._curActiveIndex ~= newActiveIndex or bForceCallback then
        self._lastActiveIndex = self._curActiveIndex
        if self._lastActiveIndex ~= newActiveIndex then
          local lastCheckBox = self:GetBoxByIndex(self._lastActiveIndex)
          if not self._isCanBeCheck and lastCheckBox and self._lastActiveIndex ~= 0 then
            self:_NoCheckUpdata(newCheckBox, lastCheckBox)
            return
          end
          if lastCheckBox then
            lastCheckBox:SetIsChecked(not bIsChecked, false)
            lastCheckBox:Visible()
          end
        end
        self._curActiveIndex = newActiveIndex
        newCheckBox:SetIsChecked(bIsChecked, true)
        newCheckBox:HitTestInvisible()
        if self._fCallbackIns then
          self._fCallbackIns(self._curActiveIndex, self._lastActiveIndex)
        end
        if self._lastActiveIndex ~= 0 then
          if self.extraData and self.extraData.clickAudio then
            Facade.SoundManager:PlayUIAudioEvent(self.extraData.clickAudio)
          else
            Facade.SoundManager:PlayUIAudioEvent(GlobalUIAudioRes.UITab)
          end
          logframe("UIGroupBox:_OnGroupBoxCheckStateChanged PlayUIAudioEvent 非首次打开，触发音效", self)
        else
        end
      else
      end
    elseif bIsChecked then
      newCheckBox:SetIsChecked(false, false)
    end
  end
end

-- Original source @UIGroupBox.lua, lines 112-118.
-- First live path: PRIMARY._G[string:UIGroupBox][string:_NoCheckUpdata]
UIGroupBox.UIGroupBox_NoCheckUpdata = function(self, newCheckBox, lastCheckBox)
  if self._noCheckTxt then
    LuaGlobalEvents.evtManagerShowTip:Invoke(self._noCheckTxt)
  end
  newCheckBox:SetIsChecked(false, false)
  lastCheckBox:SetIsChecked(true, false)
end

-- Original source @UIGroupBox.lua, lines 120-133.
-- First live path: PRIMARY._G[string:UIGroupBox][string:SetCanBeCheck]
UIGroupBox.UIGroupBox_SetCanBeCheck = function(self, isOpen, tipsWhy)
  local CheckBox = self:GetBoxByIndex(self._curActiveIndex)
  self._isCanBeCheck = isOpen
  if isOpen then
    self._noCheckTxt = nil
  else
    self._noCheckTxt = tipsWhy
  end
end

-- Original source @UIGroupBox.lua, lines 136-199.
-- First live path: PRIMARY._G[string:UIGroupBox][string:_InitChildWidget]
UIGroupBox.UIGroupBox_InitChildWidget = function(self)
  self._curActiveIndex = 0
  self._lastActiveIndex = 0
  for _, checkbox in ipairs(self._checkBoxList) do
    checkbox:Release()
  end
  self._checkBoxList = {}
  local childWidgets
  if self.GetAllChildren then
    childWidgets = self:GetAllChildren()
  elseif issubclass(LAI.GetObjectClass(self), ULuaUIBaseView) or issubclass(LAI.GetObjectClass(self), UUserWidget) then
    childWidgets = self:ClassMultiWnd(UE.CheckBox)
  end
  if not childWidgets then
    logwarning("UIGroupBox Ctor : GroupBox has no child widgets.")
  end
  local groupIdx = 1
  for _, widget in ipairs(childWidgets) do
    local checkBoxObj, checkBoxInst
    local widgetClass = LAI.GetObjectClass(widget)
    if issubclass(widgetClass, UE.CheckBox) then
      checkBoxObj = widget
    elseif issubclass(widgetClass, ULuaUIBaseView) then
      if type(widget) == GlobalStr.USERDATA then
        widget = LuaUIBaseView:NewOn(widget)
      end
      if type(widget) == GlobalStr.TABLE then
        if widget._cname == "LuaUIBaseView" then
          checkBoxObj = widget:ClassWnd(UE.CheckBox)
          if not checkBoxObj then
            checkBoxObj = widget:ClassWnd(UE.DFCheckBox)
          end
        else
          checkBoxInst = widget
        end
      end
    elseif issubclass(widgetClass, UUserWidget) then
      if type(widget) == GlobalStr.USERDATA then
        widget = UIWidgetBase:NewOn(widget)
      end
      checkBoxObj = widget:ClassWnd(UE.CheckBox)
    end
    if checkBoxObj and checkBoxInst == nil then
      checkBoxInst = UICheckBox:NewOn(checkBoxObj)
    end
    if checkBoxInst then
      checkBoxInst:InitGroup(self.groupId, groupIdx)
      checkBoxInst:SetIsChecked(false, false)
      checkBoxInst:Visible()
      table.insert(self._checkBoxList, checkBoxInst)
      groupIdx = groupIdx + 1
    else
    end
  end
  self._childTabList = childWidgets
end

-- Original source @UIGroupBox.lua, lines 201-203.
-- First live path: PRIMARY._G[string:UIGroupBox][string:_AddEventListener]
UIGroupBox.UIGroupBox_AddEventListener = function(self)
  self:AddLuaEvent(UIGroupBox.GroupEvts[self.groupId], self._OnGroupBoxCheckStateChanged, self)
end

-- Original source @UIGroupBox.lua, lines 205-207.
-- First live path: PRIMARY._G[string:UIGroupBox][string:_RemoveEventListener]
UIGroupBox.UIGroupBox_RemoveEventListener = function(self)
  self:RemoveLuaEvent(UIGroupBox.GroupEvts[self.groupId])
end

-- Original source @UIGroupBox.lua, lines 217-235.
-- First live path: PRIMARY._G[string:UIGroupBox][string:InitGroup]
UIGroupBox.UIGroupBox_InitGroup = function(self, fCallback, inst, curActiveIndex, bTriggerCallback, bReInitChildWidgets, extraData)
  curActiveIndex = setdefault(curActiveIndex, 1)
  bTriggerCallback = setdefault(bTriggerCallback, true)
  bReInitChildWidgets = setdefault(bReInitChildWidgets, false)
  self.extraData = extraData
  if bReInitChildWidgets or self:BoxCount() == 0 then
    self:_InitChildWidget()
  end
  self:ClearCallback()
  if bTriggerCallback then
    self:SetCallback(fCallback, inst)
    self:_OnGroupBoxCheckStateChanged(curActiveIndex, true)
  else
    self:_OnGroupBoxCheckStateChanged(curActiveIndex, true)
    self:SetCallback(fCallback, inst)
  end
end

-- Original source @UIGroupBox.lua, lines 240-242.
-- First live path: PRIMARY._G[string:UIGroupBox][string:Check]
UIGroupBox.UIGroupBox_Check = function(self, index, bForceCallback)
  self:_OnGroupBoxCheckStateChanged(index, true, bForceCallback)
end

-- Original source @UIGroupBox.lua, lines 248-252.
-- First live path: PRIMARY._G[string:UIGroupBox][string:SetCallback]
UIGroupBox.UIGroupBox_SetCallback = function(self, fCallback, inst)
  if fCallback then
    self._fCallbackIns = SafeCallBack(fCallback, inst)
  end
end

-- Original source @UIGroupBox.lua, lines 254-256.
-- First live path: PRIMARY._G[string:UIGroupBox][string:ClearCallback]
UIGroupBox.UIGroupBox_ClearCallback = function(self)
  self._fCallbackIns = nil
end

-- Original source @UIGroupBox.lua, lines 261-267.
-- First live path: PRIMARY._G[string:UIGroupBox][string:GetBoxByIndex]
UIGroupBox.UIGroupBox_GetBoxByIndex = function(self, index)
  if index == nil or index <= 0 or index > self:BoxCount() then
    return nil
  else
    return self._checkBoxList[index]
  end
end

-- Original source @UIGroupBox.lua, lines 270-272.
-- First live path: PRIMARY._G[string:UIGroupBox][string:BoxCount]
UIGroupBox.UIGroupBox_BoxCount = function(self)
  return #self._checkBoxList
end

-- Original source @UIGroupBox.lua, lines 275-277.
-- First live path: PRIMARY._G[string:UIGroupBox][string:GetCurActiveIndex]
UIGroupBox.UIGroupBox_GetCurActiveIndex = function(self)
  return self._curActiveIndex
end

-- Original source @UIGroupBox.lua, lines 280-282.
-- First live path: PRIMARY._G[string:UIGroupBox][string:GetLastActiveIndex]
UIGroupBox.UIGroupBox_GetLastActiveIndex = function(self)
  return self._lastActiveIndex
end

-- Original source @UIGroupBox.lua, lines 288-295.
-- First live path: PRIMARY._G[string:UIGroupBox][string:GetChildTabByIndex]
UIGroupBox.UIGroupBox_GetChildTabByIndex = function(self, index)
  if index == nil or index <= 0 or index > self:BoxCount() then
    return nil
  else
    return self._childTabList[index]
  end
end

return UIGroupBox
