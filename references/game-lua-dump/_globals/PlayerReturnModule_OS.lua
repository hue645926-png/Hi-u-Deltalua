-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PlayerReturnModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnModule_OS = {}

-- Original source @PlayerReturnModule_OS.lua, lines 29-34.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:ShowMainPanel].<upvalue:SubTypeLabel>
PlayerReturnModule_OS.PlayerReturnModule_ShowMainPanel = function(v)
  if v == nil then
    return "nil"
  end
  return SUBTYPE_LABEL[v] or "?" .. tostring(v)
end

-- Original source @PlayerReturnModule_OS.lua, lines 36-40.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:ShowMainPanel].<upvalue:StackSnapshot>
PlayerReturnModule_OS.PlayerReturnModule_ShowMainPanel__L36_40 = function()
  local stackCount = Facade.UIManager:GetStackUICount()
  local top = getfromweak(Facade.UIManager:GetCurrentStackUI())
  return stackCount, top and top._cname or "nil"
end

-- Original source @PlayerReturnModule_OS.lua, lines 42-44.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnInitModule].<upvalue:ReflowTrace>
PlayerReturnModule_OS.PlayerReturnModule_OnInitModule = function(step, ...)
  loginfo("[ReflowTrace]", step, ...)
end

-- Original source @PlayerReturnModule_OS.lua, lines 46-49.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:CloseLobbyPopup].<upvalue:ReflowTraceStack>
PlayerReturnModule_OS.PlayerReturnModule_CloseLobbyPopup = function(step, extraMsg)
  local stackCount, topName = StackSnapshot()
  ReflowTrace(step, extraMsg or "", "stack=", stackCount, "top=", topName)
end

-- Original source @PlayerReturnModule_OS.lua, lines 53-64.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:RefreshLobbyEntrance]
PlayerReturnModule_OS.PlayerReturnModule_RefreshLobbyEntrance = function(self)
  local ins = self.Field._lobbyEntranceUiIns
  if ins and not hasdestroy(ins) and ins.RefreshLobbyVisibility then
    ReflowTrace("RefreshLobbyEntrance.embedded")
    ins:RefreshLobbyVisibility()
    return
  end
  ReflowTrace("RefreshLobbyEntrance.overseaTable")
  if OverseaHallUITable.RefreshLobbyReflowEntrance then
    OverseaHallUITable.RefreshLobbyReflowEntrance()
  end
end

-- Original source @PlayerReturnModule_OS.lua, lines 76-89.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:GetCountdownText]
PlayerReturnModule_OS.PlayerReturnModule_GetCountdownText = function(self, bExcludeMinute)
  if not OverseaHallUITable.IsLoginV2() then
    return _origGetCountdownText(self, bExcludeMinute)
  end
  local loc = PlayerReturnConfig.Localization
  if not loc then
    return _origGetCountdownText(self, bExcludeMinute)
  end
  local orig = loc.CountDownDHFmtStr
  loc.CountDownDHFmtStr = _COUNTDOWN_DH_FMT_V2
  local txt = _origGetCountdownText(self, bExcludeMinute)
  loc.CountDownDHFmtStr = orig
  return txt
end

-- Original source @PlayerReturnModule_OS.lua, lines 98-255.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnInitModule].<upvalue:_InstallMainPanelBackPatchesDeferred>
PlayerReturnModule_OS.PlayerReturnModule_OnInitModule__L98_255 = function()
  local Panel = require("DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel")
  if Panel._OS_BackPatched then
    return
  end

  function Panel:OnBack()
    local stackCount, topName = StackSnapshot()
    local onMain = self._currPanelSubType == nil or self._currPanelSubType == ReturnActivityType.ReturnActivityTypeMainPage
    ReflowTrace("MainPanel.OnBack", "subType=", SubTypeLabel(self._currPanelSubType), "action=", onMain and "CloseUI" or "SwitchMainPage", "stack=", stackCount, "top=", topName)
    if onMain then
      Facade.UIManager:CloseUI(self)
    else
      self:SwitchPanel(ReturnActivityType.ReturnActivityTypeMainPage, true)
    end
  end

  function Panel:_OnHdBackPressed()
    ReflowTrace("MainPanel.HdBackPressed")
    self:OnBack()
  end

  function Panel:_OnPersistentBackPressed()
    ReflowTrace("MainPanel.PersistentBackPressed")
    self:OnBack()
  end

  function Panel:OnNavBack()
    ReflowTrace("MainPanel.OnNavBack")
    self:OnBack()
    return false
  end

  function Panel:_IsStackTopAndVisible()
    if not self.IsVisible or not self:IsVisible() then
      return false
    end
    local cur = getfromweak(Facade.UIManager:GetCurrentStackUI())
    return cur == self
  end

  function Panel:_BindEscHandlers()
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

  function Panel:_UnbindEscHandlers()
    ReflowTraceStack("MainPanel.UnbindEsc", "hadHandle=" .. tostring(self._hdBackInputHandle ~= nil))
    if self._hdBackInputHandle then
      self:RemoveInputActionBinding(self._hdBackInputHandle)
      self._hdBackInputHandle = nil
    end
    Module.CommonBar:BindPersistentBackHandler()
  end

  function Panel:_RebindBackHandlersIfNeeded(source)
    if not self:_IsStackTopAndVisible() then
      ReflowTrace("MainPanel.RebindSkip", "source=", source or "?", "reason=notStackTopOrHidden")
      return
    end
    ReflowTraceStack("MainPanel.Rebind", "source=" .. tostring(source or "?"))
    self:_BindEscHandlers()
  end

  function Panel:_OnBackRefreshNeeded(source)
    ReflowTrace("MainPanel.BackRefreshEvent", "source=", source or "?")
    self:_RebindBackHandlersIfNeeded(source)
  end

  local _origOnInitExtraData = Panel.OnInitExtraData

  function Panel:OnInitExtraData(enterPanelSubType, bIsFromLobbyEntrance)
    ReflowTrace("MainPanel.OnInitExtraData", "enter=", SubTypeLabel(enterPanelSubType), "fromLobby=", bIsFromLobbyEntrance)
    _origOnInitExtraData(self, enterPanelSubType, bIsFromLobbyEntrance)
  end

  local _origSwitchPanel = Panel.SwitchPanel

  function Panel:SwitchPanel(targetSubType, bWithAnim)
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

  local _origCtor = Panel.Ctor

  function Panel:Ctor()
    _origCtor(self)
    Module.CommonBar:RegStackUIDefaultEsc(self, true)
    ReflowTrace("MainPanel.Ctor")
  end

  local _origOnOpen = Panel.OnOpen

  function Panel:OnOpen()
    ReflowTraceStack("MainPanel.OnOpen")
    _origOnOpen(self)
  end

  local _origOnShowBegin = Panel.OnShowBegin

  function Panel:OnShowBegin()
    ReflowTrace("MainPanel.OnShowBegin", "enterPending=", SubTypeLabel(self._enterPanelSubType), "curr=", SubTypeLabel(self._currPanelSubType))
    _origOnShowBegin(self)
    ReflowTraceStack("MainPanel.OnShowBegin.DONE", "curr=" .. SubTypeLabel(self._currPanelSubType))
  end

  local _origOnHideBegin = Panel.OnHideBegin

  function Panel:OnHideBegin()
    ReflowTraceStack("MainPanel.OnHideBegin", "curr=" .. SubTypeLabel(self._currPanelSubType))
    _origOnHideBegin(self)
  end

  local _origOnClose = Panel.OnClose

  function Panel:OnClose()
    ReflowTraceStack("MainPanel.OnClose", "curr=" .. SubTypeLabel(self._currPanelSubType))
    _origOnClose(self)
  end

  Panel._OS_BackPatched = true
  ReflowTrace("Install.MainPanelBackPatch")
end

-- Original source @PlayerReturnModule_OS.lua, lines 319-323.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:CloseLobbyPopup]
PlayerReturnModule_OS.PlayerReturnModule_CloseLobbyPopup__L319_323 = function(self)
  ReflowTraceStack("CloseLobbyPopup")
  _origCloseLobbyPopup(self)
  self:RefreshLobbyEntrance()
end

-- Original source @PlayerReturnModule_OS.lua, lines 326-329.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:CloseMainPanel]
PlayerReturnModule_OS.PlayerReturnModule_CloseMainPanel = function(self, opt_bClearSavedSubPanelSelection)
  ReflowTraceStack("CloseMainPanel", "clearSubPanelSel=" .. tostring(opt_bClearSavedSubPanelSelection))
  return _origCloseMainPanel(self, opt_bClearSavedSubPanelSelection)
end

-- Original source @PlayerReturnModule_OS.lua, lines 334-377.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:ShowMainPanel]
PlayerReturnModule_OS.PlayerReturnModule_ShowMainPanel__L334_377 = function(self, bIsFromLobbyEntrance, enterPanel)
  local field = self.Field
  local existing = field._mainPanelUiIns
  local existingVisible = existing and not hasdestroy(existing) and existing.IsVisible and existing:IsVisible()
  if existingVisible then
    if existing._RebindBackHandlersIfNeeded then
      existing:_RebindBackHandlersIfNeeded("ShowMainPanel dedup")
    end
    ReflowTraceStack("ShowMainPanel.DEDUP", "enter=" .. SubTypeLabel(enterPanel) .. " fromLobby=" .. tostring(bIsFromLobbyEntrance))
    return
  end
  local stackCount, topName = StackSnapshot()
  ReflowTrace("ShowMainPanel.PUSH", "enter=", SubTypeLabel(enterPanel), "fromLobby=", bIsFromLobbyEntrance, "stack=", stackCount, "top=", topName, "\n", debug.traceback_lite and debug.traceback_lite() or "(no traceback_lite)")
  if not self:IsActive() then
    ReflowTrace("ShowMainPanel.SKIP", "reason=notActive")
    return
  end
  Server.ActivityServer:InitActivityInfo(nil, nil)
  Facade.UIManager:AsyncShowUI(UIName2ID.PlayerReturnMainPanel, function(ins)
    field._mainPanelUiIns = ins
    ReflowTraceStack("ShowMainPanel.LOADED", "enter=" .. SubTypeLabel(enterPanel) .. " curr=" .. SubTypeLabel(ins._currPanelSubType) .. " pending=" .. SubTypeLabel(ins._enterPanelSubType))
  end, nil, enterPanel, bIsFromLobbyEntrance)
  if bIsFromLobbyEntrance then
    PlayerReturnStatistics:TrackEnteredActivityFromLobbyEntrance()
  end
end

-- Original source @PlayerReturnModule_OS.lua, lines 392-396.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnInitModule]
PlayerReturnModule_OS.PlayerReturnModule_OnInitModule__L392_396 = function(self)
  trunkOnInitModule(self)
  _InstallMainPanelBackPatchesDeferred()
  ReflowTrace("Install.OnInitModule.done")
end

return PlayerReturnModule_OS
