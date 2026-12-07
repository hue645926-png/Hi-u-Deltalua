-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.HUDModule
-- Debug sources: @HUDModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HUDModule = {}

-- Original source @HUDModule.lua, lines 20-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:Ctor]
HUDModule.Ctor = function(self)
end

-- Original source @HUDModule.lua, lines 23-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:OnInitModule]
HUDModule.OnInitModule = function(self)
  self:AddLuaEvent(Server.MatchServer.Events.evtMatchInfoUpdate, self.ProcessGameRuleChange, self)
  self:AddLuaEvent(Server.ChatServer.evtChatElectionUpdated, self.OnChatDSGet, self)
  local PerfGearPipeline = import("PerfGearPipeline")
  local perfGearPipeline = PerfGearPipeline.Get()
  if isvalid(perfGearPipeline) then
    self._OnQualityChangedHandle = perfGearPipeline.OnQualityChanged:Add(self.OnQualityChange, self)
    self.electionChatText = 0
  end
end

-- Original source @HUDModule.lua, lines 55-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:OnDestroyModule]
HUDModule.OnDestroyModule = function(self)
  if self._OnQualityChangedHandle then
    local PerfGearPipeline = import("PerfGearPipeline")
    local perfGearPipeline = PerfGearPipeline.Get()
    if isvalid(perfGearPipeline) then
      self._OnQualityChangedHandle = perfGearPipeline.OnQualityChanged:Remove(self._OnQualityChangedHandle)
    end
    self._OnQualityChangedHandle = nil
  end
  InGameEquipmentRentalLogic.RemoveListeners()
end

-- Original source @HUDModule.lua, lines 68-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:OnGameFlowChangeEnter]
HUDModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    BanViewLogic.AddListeners()
    InGameEquipmentRentalLogic.AddListeners()
  end
end

-- Original source @HUDModule.lua, lines 93-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:OnGameFlowChangeLeave]
HUDModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    BanViewLogic.RemoveListeners()
    InGameEquipmentRentalLogic.RemoveListeners()
  end
end

-- Original source @HUDModule.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:OnLoadingLogin2Frontend]
HUDModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  HUDLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @HUDModule.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:OnLoadingGame2Frontend]
HUDModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  HUDLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @HUDModule.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:OnLoadingFrontend2Game]
HUDModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  HUDLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @HUDModule.lua, lines 122-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:ProcessGameRuleChange]
HUDModule.ProcessGameRuleChange = function(self, mode)
  ControlSettingLogic.UpdateBaseLayout(mode.game_rule)
end

-- Original source @HUDModule.lua, lines 127-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:UpdateBaseLayout]
HUDModule.UpdateBaseLayout = function(self, gameRule)
  ControlSettingLogic.UpdateBaseLayout(gameRule)
end

-- Original source @HUDModule.lua, lines 132-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:ShowUsingTips]
HUDModule.ShowUsingTips = function(self, bShow)
  local handle = Module.HUD.Field:GetUsingTipHandle()
  if handle then
    local ui = handle:GetUIIns()
    if ui then
      if bShow then
        ui:Show()
      else
        ui:Hide()
      end
    end
  elseif bShow then
    if DFHD_LUA == 1 then
      handle = Facade.UIManager:AsyncShowUI(UIName2ID.UsingItemTipsHudView_PC)
    else
      handle = Facade.UIManager:AsyncShowUI(UIName2ID.UsingItemTipsHudView)
    end
  end
end

-- Original source @HUDModule.lua, lines 156-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:ClientAddTgLog_SOLMapOperate]
HUDModule.ClientAddTgLog_SOLMapOperate = function(self, BigMapTLogDataType)
  local tglogData = pb.DsSOLMapOperate:New()
  tglogData.RoomId = Server.MatchServer.DSRoomIDForSync
  tglogData.OperateType = BigMapTLogDataType
  LogAnalysisTool.AddTglog(tglogData)
end

-- Original source @HUDModule.lua, lines 164-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:ClientAddTgLog_SeamlessEntryHUDOperate]
HUDModule.ClientAddTgLog_SeamlessEntryHUDOperate = function(self, OpType, OpTime)
  local tglogData = pb.SeamlessEntryOperate:New()
  tglogData.OperateType = OpType
  tglogData.OpTime = OpTime
  tglogData.RoomId = Server.MatchServer.DSRoomIDForSync
  LogAnalysisTool.AddTglog(tglogData)
end

-- Original source @HUDModule.lua, lines 173-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:ClientAddTgLog_PeakRanksButtonDataFlow]
HUDModule.ClientAddTgLog_PeakRanksButtonDataFlow = function(self, ButtonType, LocalTeamID, MapID, EventTime)
  local tglogData = pb.PeakRanksButtonDataFlow:New()
  tglogData.ButtonType = ButtonType
  tglogData.RoomId = Server.MatchServer.DSRoomIDForSync
  tglogData.MapId = MapID
  tglogData.TeamID = LocalTeamID
  tglogData.DtEventTime = EventTime
  LogAnalysisTool.AddTglog(tglogData)
end

-- Original source @HUDModule.lua, lines 183-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:IsEquipRentalPanelVisible]
HUDModule.IsEquipRentalPanelVisible = function(self)
  local equipRentalPanel = self.Field:GetEquipRentalPanel()
  if equipRentalPanel and equipRentalPanel:GetVisibility() ~= ESlateVisibility.Collapsed and equipRentalPanel:GetVisibility() ~= ESlateVisibility.Hidden then
    return true
  end
  return false
end

-- Original source @HUDModule.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:PreCreateArenaEquipRentalUI]
HUDModule.PreCreateArenaEquipRentalUI = function(self, task)
  InGameEquipmentRentalLogic.PreCreateUIs(task)
end

-- Original source @HUDModule.lua, lines 200-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:OnChatDSGet]
HUDModule.OnChatDSGet = function(self, ChatInfo)
  loginfo("HUDModule:OnChatDSGet")
  self.electionChatText = ChatInfo
  Timer.DelayCall(0.05, self.ProcessChatHistory, self)
end

-- Original source @HUDModule.lua, lines 206-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:ProcessChatHistory]
HUDModule.ProcessChatHistory = function(self)
  loginfo("HUDModule:ProcessChatHistory")
  local inGameController = InGameController:Get()
  if not inGameController then
    return
  end
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if not gameState then
    loginfo("HUDModule: No gamestate")
    return
  end
  if gameState.GetCommanderComponent == nil then
    loginfo("HUDModule: No CommanderComponent")
    return
  end
  local battleFieldCommanderDataComponent = gameState:GetCommanderComponent()
  if not battleFieldCommanderDataComponent then
    loginfo("HUDModule: No BattleFieldCommanderDataComponent")
    return
  end
  local chatListSrc = self.electionChatText
  local chatMsgStruct = FElectionChatInfo()
  if chatListSrc ~= 0 then
    chatMsgStruct.ChatType = chatListSrc.chatType
    chatMsgStruct.SenderId = chatListSrc.senderId
    chatMsgStruct.Message = chatListSrc.content
    loginfo("HUDModule: ElectionText ChatInfo send")
    battleFieldCommanderDataComponent:OnClientChatInfoGet(chatMsgStruct)
  end
  loginfo("HUDModule: ProcessChatHistory end")
end

-- Original source @HUDModule.lua, lines 242-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDModule][string:ImpeachShowConfirmWindow]
HUDModule.ImpeachShowConfirmWindow = function(self, TipsText)
  local inGameController = InGameController:Get()
  if not inGameController then
    return
  end
  local gameState = inGameController:GetGameState()
  if not gameState then
    loginfo("HUDModule:ImpeachShowConfirmWindow error no gamestate")
    return
  end
  if gameState.GetCommanderComponent == nil then
    return
  end
  local battleFieldCommanderDataComponent = gameState:GetCommanderComponent()
  if not battleFieldCommanderDataComponent then
    loginfo("HUDModule:ImpeachShowConfirmWindow error no CommanderComponent")
    return
  end
  loginfo("HUDModule:ImpeachShowConfirmWindow")
  Module.CommonTips:ShowConfirmWindow(TipsText, function()
    if isvalid(battleFieldCommanderDataComponent) then
      battleFieldCommanderDataComponent:OnImpeachButtonClicked()
    end
  end, nil, Module.CommonTips.Config.Loc.BtnCancel, Module.CommonTips.Config.Loc.BtnConfirm)
end

return HUDModule
