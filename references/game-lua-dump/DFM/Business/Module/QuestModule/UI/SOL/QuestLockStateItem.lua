-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.UI.SOL.QuestLockStateItem
-- Debug sources: @QuestLockStateItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestLockStateItem = {}

-- Original source @QuestLockStateItem.lua, lines 11-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestLockStateItem][string:Ctor]
QuestLockStateItem.Ctor = function(self)
  self._wtCheckBox = self:Wnd("CheckBox_01", UICheckBox)
  self._wtQuestUnlockTxt = self:Wnd("wQuestUnlockTxt", UITextBlock)
  self._questId = 0
  self._openLevel = 0
  self._bLockedType = false
  self._questInfo = nil
end

-- Original source @QuestLockStateItem.lua, lines 21-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestLockStateItem][string:OnInitExtraData]
QuestLockStateItem.OnInitExtraData = function(self, LockedInfo, bLockedType)
  self._bLockedType = bLockedType
  if self._bLockedType then
    self._questId = LockedInfo
    self._questInfo = Server.QuestServer:GetQuestInfoById(self._questId)
  else
    self._openLevel = LockedInfo
  end
end

-- Original source @QuestLockStateItem.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestLockStateItem][string:OnOpen]
QuestLockStateItem.OnOpen = function(self)
  self:_AddEventListener()
  self:SetPointVisible(false)
end

-- Original source @QuestLockStateItem.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestLockStateItem][string:OnClose]
QuestLockStateItem.OnClose = function(self)
  self:_RemoveEventListener()
end

-- Original source @QuestLockStateItem.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestLockStateItem][string:OnShowBegin]
QuestLockStateItem.OnShowBegin = function(self)
  self:_UpdateQuestLockState(self._bLockedType)
end

-- Original source @QuestLockStateItem.lua, lines 46-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestLockStateItem][string:_OnQuestStateUpdate]
QuestLockStateItem.OnQuestStateUpdate = function(self, questId)
  if self._questId and self._questId == questId and self._bLockedType then
    self:_UpdateQuestLockState(self._bLockedType)
  end
end

-- Original source @QuestLockStateItem.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestLockStateItem][string:_OnSeasonLevelUpdate]
QuestLockStateItem.OnSeasonLevelUpdate = function(self)
  if Server.RoleInfoServer.seasonLevel >= self._openLevel and not self._bLockedType then
    self:_UpdateQuestLockState(self._bLockedType)
  end
end

-- Original source @QuestLockStateItem.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestLockStateItem][string:_AddEventListener]
QuestLockStateItem.AddEventListener = function(self)
  self:AddLuaEvent(Server.QuestServer.Events.evtUpdateQuestState, self._OnQuestStateUpdate, self)
  self:AddLuaEvent(Server.QuestServer.Events.evtUpdateSeasonLevel, self._OnSeasonLevelUpdate, self)
end

-- Original source @QuestLockStateItem.lua, lines 63-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestLockStateItem][string:_RemoveEventListener]
QuestLockStateItem.RemoveEventListener = function(self)
  self:RemoveLuaEvent(Server.QuestServer.Events.evtUpdateQuestState)
  self:RemoveLuaEvent(Server.QuestServer.Events.evtUpdateSeasonLevel)
end

-- Original source @QuestLockStateItem.lua, lines 68-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestLockStateItem][string:_UpdateQuestLockState]
QuestLockStateItem.UpdateQuestLockState = function(self, bLockType)
  if bLockType then
    if self._questInfo.state >= QuestState.Completed then
      self._wtQuestUnlockTxt:SetText(string.format(Module.Quest.Config.Loc.FinishQuestFormat2, self._questInfo.name))
      self:BpSetTextStyle(1)
    else
      if _WITH_EDITOR == 1 then
        self._wtQuestUnlockTxt:SetText(string.format(Module.Quest.Config.Loc.FinishQuestFormat1, self._questInfo.name) .. string.format(Module.Quest.Config.Loc.questId, self._questInfo.id))
      else
        self._wtQuestUnlockTxt:SetText(string.format(Module.Quest.Config.Loc.FinishQuestFormat1, self._questInfo.name))
      end
      self:BpSetTextStyle(0)
    end
  elseif Server.RoleInfoServer.seasonLevel >= self._openLevel then
    self._wtQuestUnlockTxt:SetText(string.format(Module.Quest.Config.Loc.OpenLimitFormat2, self._openLevel))
    self:BpSetTextStyle(1)
  else
    self._wtQuestUnlockTxt:SetText(string.format(Module.Quest.Config.Loc.OpenLimitFormat1, self._openLevel))
    self:BpSetTextStyle(0)
  end
end

return QuestLockStateItem
