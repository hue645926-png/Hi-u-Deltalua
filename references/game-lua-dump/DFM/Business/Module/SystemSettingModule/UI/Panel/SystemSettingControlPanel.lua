-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingControlPanel
-- Debug sources: @SystemSettingControlPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingControlPanel = {}

-- Original source @SystemSettingControlPanel.lua, lines 18-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingControlPanel][string:Ctor]
SystemSettingControlPanel.Ctor = function(self)
  self._clientControlSetting = ClientControlSetting.Get(GetWorld())
  self._wtControlTabTbl = {}
  self._bIsAllModeChange = true
  self._indexTbl = {
    [0] = {
      EDFMGamePlayMode.GamePlayMode_SOL
    },
    [1] = {
      EDFMGamePlayMode.GamePlayMode_Breakthrough,
      EDFMGamePlayMode.GamePlayMode_Conquest
    }
  }
  self._TextTbl = {
    [EDFMGamePlayMode.GamePlayMode_SOL] = Module.SystemSetting.Config.Loc.SolMode,
    [EDFMGamePlayMode.GamePlayMode_Raid] = Module.SystemSetting.Config.Loc.SolMode,
    [EDFMGamePlayMode.GamePlayMode_Breakthrough] = Module.SystemSetting.Config.Loc.BreakthroughMode,
    [EDFMGamePlayMode.GamePlayMode_Conquest] = Module.SystemSetting.Config.Loc.BreakthroughMode
  }
  self._GameMode2Rule = {
    [EDFMGamePlayMode.GamePlayMode_SOL] = MatchGameRule.SOLGameRule,
    [EDFMGamePlayMode.GamePlayMode_Raid] = MatchGameRule.SOLGameRule,
    [EDFMGamePlayMode.GamePlayMode_Breakthrough] = MatchGameRule.TDMODGameRule,
    [EDFMGamePlayMode.GamePlayMode_Conquest] = MatchGameRule.TDMODGameRule
  }
  for index = 1, 3 do
    self._wtControlTabTbl[index] = self:Wnd("wtControl_" .. index, UIWidgetBase)
    self._wtControlTabTbl[index]:Wnd("Button_1", UIButton):Event("OnClicked", self._SetControlByIndex, self, index)
    self._wtControlTabTbl[index]:Wnd("WBP_CommonButtonV2S1", UIButton):Event("OnClicked", self._OnOpenCustomPanelClick, self)
  end
  self._wtControlTabTbl[2]:Wnd("TextBlock", UITextBlock):SetText(Module.SystemSetting.Config.Loc.SettingMiaoFire)
  self:InitIndex()
end

-- Original source @SystemSettingControlPanel.lua, lines 55-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingControlPanel][string:OnInitExtraData]
SystemSettingControlPanel.OnInitExtraData = function(self)
  self._TabTbl = {}
  self._bIsFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  self._gameState = UGameplayStatics.GetGameState(GetWorld())
  if self._bIsFrontEnd then
    self._TabTbl = {
      {
        keyText = Module.SystemSetting.Config.Loc.SolMode
      },
      {
        keyText = Module.SystemSetting.Config.Loc.BreakthroughMode
      }
    }
  elseif self._gameState and self._TextTbl[self._gameState.DFMGamePlayerMode] then
    logwarning("SetControl MoveRunModeMap Mode：", self._gameState.DFMGamePlayerMode)
    self._TabTbl = {
      {
        keyText = self._TextTbl[self._gameState.DFMGamePlayerMode]
      }
    }
    self._bIsAllModeChange = false
  else
    self._TabTbl = {
      {
        keyText = Module.SystemSetting.Config.Loc.SolMode
      },
      {
        keyText = Module.SystemSetting.Config.Loc.BreakthroughMode
      }
    }
  end
  self._wtGroupTab = UIUtil.WndTabGroupBox(self, "wtGroupBox", self.GetItemCount, self.ProcessWidget, self._SetCheckByIndex)
  self._wtGroupTab.SetTabIndex(self._wtGroupTab, self._index)
end

-- Original source @SystemSettingControlPanel.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingControlPanel][string:GetItemCount]
SystemSettingControlPanel.GetItemCount = function(self)
  return #self._TabTbl
end

-- Original source @SystemSettingControlPanel.lua, lines 87-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingControlPanel][string:ProcessWidget]
SystemSettingControlPanel.ProcessWidget = function(self, position, topTabItem)
  local dataIdx = position + 1
  local topTabData = self._TabTbl[dataIdx]
  if not topTabData then
    return
  end
  topTabItem.DFCommonCheckButton:SetMainTitleText4AllState(topTabData.keyText)
end

-- Original source @SystemSettingControlPanel.lua, lines 96-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingControlPanel][string:_SetCheckByIndex]
SystemSettingControlPanel.SetCheckByIndex = function(self, index, isPlayAni)
  isPlayAni = setdefault(isPlayAni, true)
  self._index = index
  if self._bIsAllModeChange then
    self._index = index
    self._modeIndexTable = self._indexTbl[index]
    if not self._clientControlSetting.MoveRunModeMap then
      return
    end
    self:_SetControlTabType(self._clientControlSetting.MoveRunModeMap:Get(self._modeIndexTable[1]) + 1)
    Module.SystemSetting.Field:SetGameRule(EIndex2Gamerule[index + 1])
    if isPlayAni then
      self:PlayAnimation(self.WBP_SetUp_Control_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  elseif self._gameState then
    logwarning("SetControl MoveRunModeMap Mode：", self._gameState.DFMGamePlayerMode)
    self:_SetControlTabType(self._clientControlSetting.MoveRunModeMap:Get(self._gameState.DFMGamePlayerMode) + 1)
    Module.SystemSetting.Field:SetGameRule(self._GameMode2Rule[self._gameState.DFMGamePlayerMode])
  end
end

-- Original source @SystemSettingControlPanel.lua, lines 119-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingControlPanel][string:_SetControlByIndex]
SystemSettingControlPanel.SetControlByIndex = function(self, index)
  if not self._bIsAllModeChange and self._gameState then
    ControlSettingLogic.ProcessMoveRunMode({
      self._gameState.DFMGamePlayerMode
    }, index - 1)
  else
    ControlSettingLogic.ProcessMoveRunMode(self._modeIndexTable, index - 1)
  end
  self:_SetControlTabType(index)
end

-- Original source @SystemSettingControlPanel.lua, lines 128-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingControlPanel][string:_SetControlTabType]
SystemSettingControlPanel.SetControlTabType = function(self, index)
  for i = 1, 3 do
    if index == i then
      self._wtControlTabTbl[i]:SetCppValue("Select", true)
    else
      self._wtControlTabTbl[i]:SetCppValue("Select", false)
    end
    self._wtControlTabTbl[i]:SetType()
  end
end

-- Original source @SystemSettingControlPanel.lua, lines 139-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingControlPanel][string:_OnOpenCustomPanelClick]
SystemSettingControlPanel.OnOpenCustomPanelClick = function(self)
  if Module.Guide:IsInNewPlayerMatch() then
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(GuideConfig.Loc.guideTipsControlPanel, nil)
    LogAnalysisTool.DoSendClientCommonEventLog(GuideConfig.ESpecCommonEventLogId.CustomControlPanelClicked)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.CustomLayoutMain, nil, nil, self._index)
  end
end

-- Original source @SystemSettingControlPanel.lua, lines 148-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingControlPanel][string:InitIndex]
SystemSettingControlPanel.InitIndex = function(self)
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local bIsMP = gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Breakthrough or gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Conquest
  if bIsMP or curGameFlow == EGameFlowStageType.Lobby then
    self._index = 1
  else
    self._index = 0
  end
end

-- Original source @SystemSettingControlPanel.lua, lines 159-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingControlPanel][string:OnOpen]
SystemSettingControlPanel.OnOpen = function(self)
end

-- Original source @SystemSettingControlPanel.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingControlPanel][string:OnClose]
SystemSettingControlPanel.OnClose = function(self)
  self._wtControlTabTbl = {}
end

return SystemSettingControlPanel
