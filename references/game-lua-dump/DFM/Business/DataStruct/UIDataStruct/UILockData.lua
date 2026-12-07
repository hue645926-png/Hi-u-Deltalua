-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.UIDataStruct.UILockData
-- Debug source: @UILockData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/UIDataStruct/UILockData.lua
-- Native chunk: module_bytecode/000123_UILockData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local UILockData = class("UILockData", LuaObject)
local ELockType = {
  None = 1,
  Lock = 2,
  Hide = 3
}

function UILockData:Ctor(inWidget, firstLockID, secondLockID, uiNavID, fFailedCallback, failedCallbackCaller, fCustomLockChecker, customLockCheckerCaller)
  self._switchSystemID = firstLockID
  self._uiNavID = uiNavID
  self._switchModuleID = secondLockID
  if fFailedCallback then
    self._failedCallback = SafeCallBack(fFailedCallback, failedCallbackCaller)
  end
  if fCustomLockChecker then
    self._customChecker = SafeCallBack(fCustomLockChecker, customLockCheckerCaller)
  end
  if inWidget then
    self:BindWidget(inWidget)
  end
end

function UILockData:IsLocked()
  if self._customChecker then
    local locked = self._customChecker({bShowTip = false})
    if locked then
      return true, ELockType.Lock
    else
      return false, ELockType.None
    end
  end
  if self._switchSystemID then
    local checkResult = Module.ModuleSwitcher:CheckModuleSwitcher(self._switchSystemID, self._uiNavID)
    if checkResult == EFirstLockResult.Close_Lock then
      return true, ELockType.Lock
    elseif checkResult == EFirstLockResult.Disappear then
      return true, ELockType.Hide
    end
  end
  if self._switchModuleID then
    local moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(self._switchModuleID)
    if moduleUnlockInfo and not moduleUnlockInfo.bIsUnlocked then
      return true, ELockType.Lock
    end
  end
  return false, ELockType.None
end

function UILockData:IsUnlocked()
  local bLocked, lockType = self:IsLocked()
  return not bLocked, lockType
end

function UILockData:HandleFailure()
  if self._failedCallback then
    self._failedCallback()
  else
    self:TryShowLockTips()
  end
end

function UILockData:TryShowLockTips()
  if self._customChecker and self._customChecker({bShowTip = true}) then
    return
  end
  if self._switchSystemID then
    local checkResult = Module.ModuleSwitcher:CheckModuleSwitcher(self._switchSystemID, self._uiNavID, nil, true)
    if checkResult == EFirstLockResult.Close_Lock then
      return
    end
  end
  if self._switchModuleID then
    local moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(self._switchModuleID)
    if moduleUnlockInfo and not moduleUnlockInfo.bIsUnlocked then
      Module.CommonTips:ShowSimpleTip(moduleUnlockInfo.unlocktips)
      return
    end
  end
end

function UILockData:UpdateWidgetState()
  if self._widget then
    local widget = getfromweak(self._widget)
    if widget then
      local bLocked, lockType = self:IsLocked()
      if widget.SetIsLocked then
        widget:SetIsLocked(bLocked)
      end
      if widget.BP_SetIsLocked then
        widget:BP_SetIsLocked(bLocked)
      end
      if lockType == ELockType.Hide then
        logwarning("UILockData Collapsed switchSystemID：", self._switchSystemID, "switchModuleID:", self._switchModuleID, "customChecker:", self._customChecker)
        if widget.SetVisibility then
          widget:SetVisibility(ESlateVisibility.Collapsed)
        end
      else
        logwarning("UILockData Visible switchSystemID：", self._switchSystemID, "switchModuleID:", self._switchModuleID, "customChecker:", self._customChecker)
        if widget.SetVisibility then
          widget:SetVisibility(ESlateVisibility.Visible)
        end
      end
    end
  end
end

function UILockData:_AddEventListeners()
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self.UpdateWidgetState, self)
  self:AddLuaEvent(Module.ModuleUnlock.Config.evtOnUnlockStateChanged, self.UpdateWidgetState, self)
  self:AddLuaEvent(Module.LobbySOLChallenge.Config.Events.evtOnAdvanceSettleStateChanged, self.UpdateWidgetState, self)
end

function UILockData:_RemoveEventListeners()
  self:RemoveAllLuaEvent()
end

function UILockData:GetBindWidget()
  local widget = getfromweak(self._widget)
  return widget
end

function UILockData:BindWidget(inWidget)
  self._widget = makeweak(inWidget)
  if inWidget == nil then
    logerror("UILockData:BindWidget(inWidget) inWidget == nil")
    return
  end
  if inWidget.SetCanBeChecked then
    inWidget:SetCanBeChecked(self.IsUnlocked, self)
  end
  if inWidget.SetCanBeClicked then
    inWidget:SetCanBeClicked(self.IsUnlocked, self)
  end
  if inWidget.SetCheckFailedHandler then
    inWidget:SetCheckFailedHandler(self.HandleFailure, self)
  end
  if inWidget.SetClickFailedHandler then
    inWidget:SetClickFailedHandler(self.HandleFailure, self)
  end
  self:UpdateWidgetState()
  self:_AddEventListeners()
end

function UILockData:UnbindWidget()
  if self._widget then
    local widget = getfromweak(self._widget)
    if widget then
      if widget.SetIsLocked then
        widget:SetIsLocked(false)
      end
      if widget.BP_SetIsLocked then
        widget:BP_SetIsLocked(false)
      end
      if widget.SetVisibility then
        widget:SetVisibility(ESlateVisibility.Visible)
      end
      if widget.SetCanBeChecked then
        widget:SetCanBeChecked()
      end
      if widget.SetCanBeClicked then
        widget:SetCanBeClicked()
      end
      if widget.SetCheckFailedHandler then
        widget:SetCheckFailedHandler()
      end
      if widget.SetClickFailedHandler then
        widget:SetClickFailedHandler()
      end
    end
  end
  self._widget = nil
  self:_RemoveEventListeners()
end

function UILockData:Destroy()
  self:UnbindWidget()
end

return UILockData
