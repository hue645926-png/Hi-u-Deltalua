-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel
-- Debug sources: @PlayerReturnModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnMainPanel = {}

-- Original source @PlayerReturnModule_OS.lua, lines 104-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnBack]
PlayerReturnMainPanel.OnBack = function(self)
  local stackCount, topName = StackSnapshot()
  local onMain = self._currPanelSubType == nil or self._currPanelSubType == ReturnActivityType.ReturnActivityTypeMainPage
  ReflowTrace("MainPanel.OnBack", "subType=", SubTypeLabel(self._currPanelSubType), "action=", onMain and "CloseUI" or "SwitchMainPage", "stack=", stackCount, "top=", topName)
  if onMain then
    Facade.UIManager:CloseUI(self)
  else
    self:SwitchPanel(ReturnActivityType.ReturnActivityTypeMainPage, true)
  end
end

-- Original source @PlayerReturnModule_OS.lua, lines 119-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:_OnHdBackPressed]
PlayerReturnMainPanel.OnHdBackPressed = function(self)
  ReflowTrace("MainPanel.HdBackPressed")
  self:OnBack()
end

-- Original source @PlayerReturnModule_OS.lua, lines 124-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:_OnPersistentBackPressed]
PlayerReturnMainPanel.OnPersistentBackPressed = function(self)
  ReflowTrace("MainPanel.PersistentBackPressed")
  self:OnBack()
end

-- Original source @PlayerReturnModule_OS.lua, lines 129-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnNavBack]
PlayerReturnMainPanel.OnNavBack = function(self)
  ReflowTrace("MainPanel.OnNavBack")
  self:OnBack()
  return false
end

-- Original source @PlayerReturnModule_OS.lua, lines 135-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:_IsStackTopAndVisible]
PlayerReturnMainPanel.IsStackTopAndVisible = function(self)
  if not self.IsVisible or not self:IsVisible() then
    return false
  end
  local cur = getfromweak(Facade.UIManager:GetCurrentStackUI())
  return cur == self
end

-- Original source @PlayerReturnModule_OS.lua, lines 143-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:_BindEscHandlers]
PlayerReturnMainPanel.BindEscHandlers = function(self)
  Module.CommonBar:BindPersistentBackHandler(self._OnPersistentBackPressed, self)
  if not IsHD() then
    if Module.CommonBar.SetBackBtnVisible then
      Module.CommonBar:SetBackBtnVisible(true)
    end
    ReflowTraceStack("MainPanel.BindEsc", "platform=Mobile")
    return
  end
  if self._hdBackInputHandle then
    self:RemoveInputActionBinding(self._hdBackInputHandle)
    self._hdBackInputHandle = nil
  end
  self._hdBackInputHandle = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self._OnHdBackPressed, self, EDisplayInputActionPriority.UI_Pop)
  ReflowTraceStack("MainPanel.BindEsc", "platform=HD handle=" .. tostring(self._hdBackInputHandle))
end

-- Original source @PlayerReturnModule_OS.lua, lines 167-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:_UnbindEscHandlers]
PlayerReturnMainPanel.UnbindEscHandlers = function(self)
  ReflowTraceStack("MainPanel.UnbindEsc", "hadHandle=" .. tostring(self._hdBackInputHandle ~= nil))
  if self._hdBackInputHandle then
    self:RemoveInputActionBinding(self._hdBackInputHandle)
    self._hdBackInputHandle = nil
  end
  Module.CommonBar:BindPersistentBackHandler()
end

-- Original source @PlayerReturnModule_OS.lua, lines 176-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:_RebindBackHandlersIfNeeded]
PlayerReturnMainPanel.RebindBackHandlersIfNeeded = function(self, source)
  if not self:_IsStackTopAndVisible() then
    ReflowTrace("MainPanel.RebindSkip", "source=", source or "?", "reason=notStackTopOrHidden")
    return
  end
  ReflowTraceStack("MainPanel.Rebind", "source=" .. tostring(source or "?"))
  self:_BindEscHandlers()
end

-- Original source @PlayerReturnModule_OS.lua, lines 185-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:_OnBackRefreshNeeded]
PlayerReturnMainPanel.OnBackRefreshNeeded = function(self, source)
  ReflowTrace("MainPanel.BackRefreshEvent", "source=", source or "?")
  self:_RebindBackHandlersIfNeeded(source)
end

-- Original source @PlayerReturnModule_OS.lua, lines 191-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnInitExtraData]
PlayerReturnMainPanel.OnInitExtraData = function(self, enterPanelSubType, bIsFromLobbyEntrance)
  ReflowTrace("MainPanel.OnInitExtraData", "enter=", SubTypeLabel(enterPanelSubType), "fromLobby=", bIsFromLobbyEntrance)
  _origOnInitExtraData(self, enterPanelSubType, bIsFromLobbyEntrance)
end

-- Original source @PlayerReturnModule_OS.lua, lines 199-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:SwitchPanel]
PlayerReturnMainPanel.SwitchPanel = function(self, targetSubType, bWithAnim)
  local fromSubType = self._currPanelSubType
  ReflowTrace("MainPanel.SwitchPanel.REQ", "from=", SubTypeLabel(fromSubType), "to=", SubTypeLabel(targetSubType), "anim=", bWithAnim)
  _origSwitchPanel(self, targetSubType, bWithAnim)
  ReflowTrace("MainPanel.SwitchPanel.DONE", "curr=", SubTypeLabel(self._currPanelSubType))
  self:_RebindBackHandlersIfNeeded("SwitchPanel")
  local IPlayerReturnSubActivity = require("DFM.Business.Module.PlayerReturnModule.SubActivities.PlayerReturnSubActivities")
  local subType = self._currPanelSubType or ReturnActivityType.ReturnActivityTypeMainPage
  local actv = IPlayerReturnSubActivity.Get(subType, self._armedForceMode)
  if actv then
    local title = actv:GetName()
    Module.CommonBar:ChangeBackBtnText(title)
    Module.CommonBar:RegStackUITopBarTitle(self, title)
  end
end

-- Original source @PlayerReturnModule_OS.lua, lines 220-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:Ctor]
PlayerReturnMainPanel.Ctor = function(self)
  _origCtor(self)
  Module.CommonBar:RegStackUIDefaultEsc(self, true)
  ReflowTrace("MainPanel.Ctor")
end

-- Original source @PlayerReturnModule_OS.lua, lines 227-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnOpen]
PlayerReturnMainPanel.OnOpen = function(self)
  ReflowTraceStack("MainPanel.OnOpen")
  _origOnOpen(self)
end

-- Original source @PlayerReturnModule_OS.lua, lines 233-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnShowBegin]
PlayerReturnMainPanel.OnShowBegin = function(self)
  ReflowTrace("MainPanel.OnShowBegin", "enterPending=", SubTypeLabel(self._enterPanelSubType), "curr=", SubTypeLabel(self._currPanelSubType))
  _origOnShowBegin(self)
  ReflowTraceStack("MainPanel.OnShowBegin.DONE", "curr=" .. SubTypeLabel(self._currPanelSubType))
end

-- Original source @PlayerReturnModule_OS.lua, lines 242-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnHideBegin]
PlayerReturnMainPanel.OnHideBegin = function(self)
  ReflowTraceStack("MainPanel.OnHideBegin", "curr=" .. SubTypeLabel(self._currPanelSubType))
  _origOnHideBegin(self)
end

-- Original source @PlayerReturnModule_OS.lua, lines 248-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnClose]
PlayerReturnMainPanel.OnClose = function(self)
  ReflowTraceStack("MainPanel.OnClose", "curr=" .. SubTypeLabel(self._currPanelSubType))
  _origOnClose(self)
end

return PlayerReturnMainPanel
