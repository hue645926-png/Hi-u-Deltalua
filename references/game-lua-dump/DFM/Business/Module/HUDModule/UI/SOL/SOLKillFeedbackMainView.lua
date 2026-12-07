-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView
-- Debug sources: @SOLKillFeedbackMainView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLKillFeedbackMainView = {}

-- Original source @SOLKillFeedbackMainView.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnSOLStatisticsNtf].<upvalue:log>
SOLKillFeedbackMainView.OnSOLStatisticsNtf = function(...)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnSOLStatisticsNtf].<upvalue:GetInGameController>
SOLKillFeedbackMainView.OnSOLStatisticsNtf__L28_30 = function()
  return InGameController:Get()
end

-- Original source @SOLKillFeedbackMainView.lua, lines 58-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:Ctor]
SOLKillFeedbackMainView.Ctor = function(self)
  Config.CreateIconInterval = self.CreateIconInterval
  Config.InfoShowingTime = self.InfoShowingTime
  self:_InitInVisibleGameHudState()
  self.KillEventIconQueue = Queue.new()
  self.KillEventInfoQueue = Queue.new()
  self.IsFlickerForInfoView = false
  self.CurrentKillEventIcon = nil
  self.CurrentKillEventInfo = nil
  self.CurrentBehaviorStateForIcon = Behavior.Idle
  self.CurrentBehaviorStateInfo = Behavior.Idle
  self.TimeStamp = 0
  self.IconViewList = {}
  self.LastIconView = nil
  self.LastIconCreateTimeStamp = 0
  self.NeedMoveX = 0
  self.MoveSpeedMultiply = 1
  self.SpecialInfoViewList = {}
  self.LastSpecialInfoView = nil
  self.CurrentKillEventIconIndex = 0
  self.Panel = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  self.SOLKillFeedbackInfoView = self:Wnd("WBP_KillFeedBackDetailed", UIWidgetBase)
  if self.SOLKillFeedbackInfoView then
    self.SOLKillFeedbackInfoView:SetShowKeepTime(self.InfoShowKeepTime)
  end
  self.PosSetting_PC = {
    IconYOffset = self.IconYOffset_PC,
    InfoYOffset = self.InfoYOffset_PC,
    SpecialInfoYOffset = self.SpecialInfoYOffset_PC,
    ScaleToMobile = self.ScaleToMobile_PC,
    FontScaleToMobile = self.FontScaleToMobile_PC
  }
  self.PosSetting_Mobile = {
    IconYOffset = self.IconYOffset_Mobile,
    InfoYOffset = self.InfoYOffset_Mobile,
    SpecialInfoYOffset = self.SpecialInfoYOffset_Mobile
  }
  if DFHD_LUA == 1 then
    self.PosSetting = self.PosSetting_PC
    local scale = self.PosSetting.ScaleToMobile * self.PosSetting.FontScaleToMobile
    self.SOLKillFeedbackInfoView:SetRenderScale(FVector2D(scale, scale))
  else
    self.PosSetting = self.PosSetting_Mobile
  end
  self.SOLKillFeedbackInfoView:SetPosition(FVector2D(0, self.PosSetting.InfoYOffset))
  self.CustomCachedIconViewNum = self.CachedIconViewNum or 10
  self.CachedIconViewList = {}
  self.CachedIconViewIndex = 0
  for Idx = 1, self.CustomCachedIconViewNum do
    local CachedIconView = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.SOLKillFeedbackIconView)
    if isvalid(CachedIconView) then
      CachedIconView:Collapsed()
      table.insert(self.CachedIconViewList, CachedIconView)
    end
  end
  self.CachedSpecialInfoViewList = {}
  self.CachedSpecialInfoViewIndex = 0
  for Idx = 1, self.CachedSpecialInfoViewNum do
    local CachedSpecialInfoView = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.SOLKillFeedbackSpecialInfoView)
    if isvalid(CachedSpecialInfoView) then
      CachedSpecialInfoView:Collapsed()
      table.insert(self.CachedSpecialInfoViewList, CachedSpecialInfoView)
    end
  end
  self.TestBtn1 = self:Wnd("Button_73", UIButton)
  self.TestBtn1:Event("OnClicked", self.OnClickButton, self)
  self.TestBtn2 = self:Wnd("Button", UIButton)
  self.TestBtn2:Event("OnClicked", self.OnKillDownAClick, self)
  self.TestBtn3 = self:Wnd("Button_1", UIButton)
  self.TestBtn3:Event("OnClicked", self.OnKillAClick, self)
  self.TestBtn4 = self:Wnd("Button_2", UIButton)
  self.TestBtn4:Event("OnClicked", self.OnAssistKillDownAClick, self)
  self.TestBtn5 = self:Wnd("Button_3", UIButton)
  self.TestBtn5:Event("OnClicked", self.OnAssistKillAClick, self)
  self.TestBtn6 = self:Wnd("Button_4", UIButton)
  self.TestBtn6:Event("OnClicked", self.OnRescueAClick, self)
  self.TestBtn7 = self:Wnd("Button_7", UIButton)
  self.TestBtn7:Event("OnClicked", self.OnKillDownBClick, self)
  self.TestBtn8 = self:Wnd("Button_5", UIButton)
  self.TestBtn8:Event("OnClicked", self.OnKillBClick, self)
  self.TestBtn9 = self:Wnd("Button_6", UIButton)
  self.TestBtn9:Event("OnClicked", self.OnAssistKillDownBClick, self)
  self.TestBtn10 = self:Wnd("Button_8", UIButton)
  self.TestBtn10:Event("OnClicked", self.OnAssistKillBClick, self)
  self.TestBtn11 = self:Wnd("Button_9", UIButton)
  self.TestBtn11:Event("OnClicked", self.OnRescueBClick, self)
  self.KillEventConfig = {
    [ESOLScoreName.ENormalKnockDown] = {
      PlayerName = "111",
      PlayerID = 111,
      WeaponName = "1111"
    },
    [ESOLScoreName.EHeadKnockDown] = {
      PlayerName = "222",
      PlayerID = 222,
      WeaponName = "2222"
    },
    [ESOLScoreName.ENormalKill] = {
      PlayerName = "333",
      PlayerID = 333,
      WeaponName = "3333"
    },
    [ESOLScoreName.EHeadKill] = {
      PlayerName = "444",
      PlayerID = 444,
      WeaponName = "4444"
    },
    [ESOLScoreName.EAssistKnockDown] = {
      PlayerName = "555",
      PlayerID = 555,
      WeaponName = "5555"
    },
    [ESOLScoreName.EAssistKill] = {
      "666",
      PlayerID = 666,
      WeaponName = "6666"
    },
    [ESOLScoreName.ERescue] = {
      PlayerName = "777",
      PlayerID = 777,
      WeaponName = "7777"
    }
  }
end

-- Original source @SOLKillFeedbackMainView.lua, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:GetUseCached]
SOLKillFeedbackMainView.GetUseCached = function(self)
  return self.CustomCachedIconViewNum > 0 and 0 < self.CachedSpecialInfoViewNum
end

-- Original source @SOLKillFeedbackMainView.lua, lines 210-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:GetNewCachedIconView]
SOLKillFeedbackMainView.GetNewCachedIconView = function(self)
  if self:GetUseCached() then
    self.CachedIconViewIndex = self.CachedIconViewIndex + 1
    if self.CachedIconViewIndex >= 1 and self.CachedIconViewIndex <= self.CustomCachedIconViewNum then
      return self.CachedIconViewList[self.CachedIconViewIndex]
    else
      self.CachedIconViewIndex = 1
      return self.CachedIconViewList[self.CachedIconViewIndex]
    end
  else
    return Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.SOLKillFeedbackIconView)
  end
end

-- Original source @SOLKillFeedbackMainView.lua, lines 224-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:GetNewCachedSpecialInfoView]
SOLKillFeedbackMainView.GetNewCachedSpecialInfoView = function(self)
  if self:GetUseCached() then
    self.CachedSpecialInfoViewIndex = self.CachedSpecialInfoViewIndex + 1
    if self.CachedSpecialInfoViewIndex >= 1 and self.CachedSpecialInfoViewIndex <= self.CachedSpecialInfoViewNum then
      return self.CachedSpecialInfoViewList[self.CachedSpecialInfoViewIndex]
    else
      self.CachedSpecialInfoViewIndex = 1
      return self.CachedSpecialInfoViewList[self.CachedSpecialInfoViewIndex]
    end
  else
    return Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.SOLKillFeedbackSpecialInfoView)
  end
end

-- Original source @SOLKillFeedbackMainView.lua, lines 249-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:GetRandomDis]
SOLKillFeedbackMainView.GetRandomDis = function(self)
  local idx = math.random(1, #disList)
  return disList[idx]
end

-- Original source @SOLKillFeedbackMainView.lua, lines 255-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:GetRandomWeaponName]
SOLKillFeedbackMainView.GetRandomWeaponName = function(self)
  local idx = math.random(1, #weaponList)
  return weaponList[idx]
end

-- Original source @SOLKillFeedbackMainView.lua, lines 261-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:GetRandomIsKillTeam]
SOLKillFeedbackMainView.GetRandomIsKillTeam = function(self)
  local idx = math.random(1, #IsKillTeamList)
  return IsKillTeamList[idx]
end

-- Original source @SOLKillFeedbackMainView.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnKillDownAClick]
SOLKillFeedbackMainView.OnKillDownAClick = function(self)
  self:OnSOLStatisticsNtf(ESOLScoreName.ENormalKnockDown, self:GetRandomDis(), PlayerNameA, PlayerIDA, self:GetRandomWeaponName(), false)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnKillAClick]
SOLKillFeedbackMainView.OnKillAClick = function(self)
  self:OnSOLStatisticsNtf(ESOLScoreName.EHeadKill, self:GetRandomDis(), PlayerNameA, PlayerIDA, self:GetRandomWeaponName(), self:GetRandomIsKillTeam())
end

-- Original source @SOLKillFeedbackMainView.lua, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnAssistKillDownAClick]
SOLKillFeedbackMainView.OnAssistKillDownAClick = function(self)
  self:OnSOLStatisticsNtf(ESOLScoreName.EAssistKnockDown, self:GetRandomDis(), PlayerNameA, PlayerIDA, self:GetRandomWeaponName(), false)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 279-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnAssistKillAClick]
SOLKillFeedbackMainView.OnAssistKillAClick = function(self)
  self:OnSOLStatisticsNtf(ESOLScoreName.EAssistKill, self:GetRandomDis(), PlayerNameA, PlayerIDA, self:GetRandomWeaponName(), false)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 283-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnRescueAClick]
SOLKillFeedbackMainView.OnRescueAClick = function(self)
  self:OnSOLStatisticsNtf(ESOLScoreName.ERescue, self:GetRandomDis(), PlayerNameA, PlayerIDA, self:GetRandomWeaponName(), false)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnKillDownBClick]
SOLKillFeedbackMainView.OnKillDownBClick = function(self)
  self:OnSOLStatisticsNtf(ESOLScoreName.ENormalKnockDown, self:GetRandomDis(), PlayerNameB, PlayerIDB, self:GetRandomWeaponName(), false)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 291-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnKillBClick]
SOLKillFeedbackMainView.OnKillBClick = function(self)
  self:OnSOLStatisticsNtf(ESOLScoreName.ENormalKill, self:GetRandomDis(), PlayerNameB, PlayerIDB, self:GetRandomWeaponName(), self:GetRandomIsKillTeam())
end

-- Original source @SOLKillFeedbackMainView.lua, lines 295-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnAssistKillDownBClick]
SOLKillFeedbackMainView.OnAssistKillDownBClick = function(self)
  self:OnSOLStatisticsNtf(ESOLScoreName.EAssistKnockDown, self:GetRandomDis(), PlayerNameB, PlayerIDB, self:GetRandomWeaponName(), false)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 299-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnAssistKillBClick]
SOLKillFeedbackMainView.OnAssistKillBClick = function(self)
  self:OnSOLStatisticsNtf(ESOLScoreName.EAssistKill, self:GetRandomDis(), PlayerNameB, PlayerIDB, self:GetRandomWeaponName(), false)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 303-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnRescueBClick]
SOLKillFeedbackMainView.OnRescueBClick = function(self)
  self:OnSOLStatisticsNtf(ESOLScoreName.ERescue, self:GetRandomDis(), PlayerNameB, PlayerIDB, self:GetRandomWeaponName(), false)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 307-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnClickButton]
SOLKillFeedbackMainView.OnClickButton = function(self)
  for key, value in pairs(self.KillEventConfig) do
    self:OnSOLStatisticsNtf(key, 1234567, value.PlayerName, value.PlayerID, value.WeaponName)
  end
end

-- Original source @SOLKillFeedbackMainView.lua, lines 313-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnOpen]
SOLKillFeedbackMainView.OnOpen = function(self)
  log("[muxinzhao] OnOpen")
  self.delegatesHandler = UDFMGameHudDelegates.Get(GetGameInstance())
  self.callbacks = {}
  self:_InitCallbacks()
  self:RegisterDelegate()
  if self.SOLKillFeedbackInfoView then
    self.SOLKillFeedbackInfoView:Hidden()
  end
end

-- Original source @SOLKillFeedbackMainView.lua, lines 329-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:RegisterDelegate]
SOLKillFeedbackMainView.RegisterDelegate = function(self)
  self.DFMGD = UDFMGameplayDelegates.Get(GetWorld())
  self.OnSOLStatisticsNtfEvent = self.DFMGD.SOLShowScoreHud:Add(self.OnSOLStatisticsNtf, self)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 334-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:RemoveDelegate]
SOLKillFeedbackMainView.RemoveDelegate = function(self)
  self.DFMGD.SOLShowScoreHud:Remove(self.OnSOLStatisticsNtf, self)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 338-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:_InitInVisibleGameHudState]
SOLKillFeedbackMainView.InitInVisibleGameHudState = function(self)
  local invisibleStates = {
    EGameHUDState.GHS_Settlement,
    EGameHUDState.GHS_OpenMap,
    EGameHUDState.GHS_PrepareTime,
    EGameHUDState.GHS_Operating3DUI,
    EGameHUDState.GHS_CutScene,
    EGameHUDState.GHS_UseTelescope,
    EGameHUDState.GHS_Monitor,
    EGameHUDState.GHS_Assassinate,
    EGameHUDState.GHS_ObserverModeFreeCamera
  }
  for Key = 1, #invisibleStates do
    self:AddStateToInVisibleGameHudState(invisibleStates[Key])
  end
end

-- Original source @SOLKillFeedbackMainView.lua, lines 356-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:_InitCallbacks]
SOLKillFeedbackMainView.InitCallbacks = function(self)
  for i = 1, #self.callbacks do
    local callback = self.callbacks[i]
    callback[3] = callback[1]:Add(CreateCallBack(callback[2], self))
  end
end

-- Original source @SOLKillFeedbackMainView.lua, lines 367-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:StartTick]
SOLKillFeedbackMainView.StartTick = function(self)
  LuaTickController:Get():RegisterTick(self)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 372-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:IsPushLeft]
SOLKillFeedbackMainView.IsPushLeft = function(self, cateGory)
  return true
end

-- Original source @SOLKillFeedbackMainView.lua, lines 377-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnSOLStatisticsNtf]
SOLKillFeedbackMainView.OnSOLStatisticsNtf__L377_437 = function(self, cateGory, distance, playerName, playerID, weaponName, bKillTeam, bCanSelfRescue)
  if self == nil then
    log("OnScoreInfoNtf self == nil")
    return
  end
  if cateGory == ESOLScoreName.ENone then
    self:SetVisibility(ESlateVisibility.Hidden)
    return
  end
  self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local gameState = GetInGameController():GetGameState()
  if gameState == nil then
    log("OnScoreInfoNtf gameState == nil")
    return
  end
  local DataRow
  local table = Facade.TableManager:GetTable("BattleField/BehaviorScoreTable")
  for _, value in pairs(table) do
    if value.ScoreName == cateGory then
      local find = false
      for _, mode in pairs(value.AvailableMode) do
        if mode == gameState.DFMGamePlayerMode then
          find = true
          break
        end
      end
      if find then
        DataRow = value
        break
      end
    end
  end
  if isinvalid(DataRow) then
    return
  end
  self:StartTick()
  local killEvent = {
    CateGory = cateGory,
    Sprite = DataRow.Icon,
    SpriteColor = DataRow.IconColor,
    Desc = DataRow.ShowText,
    DescColor = DataRow.ShowTextColor,
    Audio = DataRow.Audio,
    Distance = distance,
    PlayerName = playerName,
    PlayerNameColor = DataRow.PlayerNameColor,
    PlayerID = playerID,
    WeaponName = weaponName,
    KillTeam = bKillTeam,
    CanSelfRescue = bCanSelfRescue
  }
  if self:IsPushLeft(cateGory) then
    self.KillEventIconQueue:push_left(killEvent)
  else
    self.KillEventIconQueue:push_right(killEvent)
  end
  self.KillEventInfoQueue:push_left(killEvent)
  log("OnSOLStatisticsNtf self.KillEventIconQueue:length():", self.KillEventIconQueue:length())
end

-- Original source @SOLKillFeedbackMainView.lua, lines 440-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:UpdateInfo]
SOLKillFeedbackMainView.UpdateInfo = function(self, dt)
  if self.CurrentBehaviorStateInfo == Behavior.Idle then
    self.CurrentBehaviorStateInfo = Behavior.CheckAndPop
  end
  if self.CurrentBehaviorStateInfo == Behavior.CheckAndPop and self.KillEventInfoQueue and self.KillEventInfoQueue:length() > 0 then
    if self.CurrentKillEventInfo == nil then
      self.CurrentKillEventInfo = self.KillEventInfoQueue:pop_left()
      if self.CurrentKillEventInfo then
        self.CurrentBehaviorStateInfo = Behavior.Show
        self.IsFlickerForInfoView = false
      end
    elseif self.SOLKillFeedbackInfoView and self.SOLKillFeedbackInfoView:IsInFadeInState() == false then
      local nextKillEvent = self.KillEventInfoQueue:peek_left()
      if nextKillEvent then
        if nextKillEvent.PlayerID == self.CurrentKillEventInfo.PlayerID then
          self.CurrentKillEventInfo = self.KillEventInfoQueue:pop_left()
          self.CurrentBehaviorStateInfo = Behavior.Show
          self.IsFlickerForInfoView = true
        elseif self.SOLKillFeedbackInfoView:GetShowingTime() > 1.5 then
          self.CurrentKillEventInfo = self.KillEventInfoQueue:pop_left()
          self.CurrentBehaviorStateInfo = Behavior.Show
          self.IsFlickerForInfoView = false
        end
      else
        self.KillEventInfoQueue:pop_left()
      end
    end
  end
  if self.CurrentBehaviorStateInfo == Behavior.Show and self.CurrentKillEventInfo then
    self.SOLKillFeedbackInfoView:SetContent(self.CurrentKillEventInfo.CateGory, self.CurrentKillEventInfo.Desc, self.CurrentKillEventInfo.DescColor, self.CurrentKillEventInfo.PlayerName, self.CurrentKillEventInfo.PlayerNameColor, self.CurrentKillEventInfo.WeaponName, self.IsFlickerForInfoView)
    self.CurrentBehaviorStateInfo = Behavior.Idle
  end
  if self.SOLKillFeedbackInfoView then
    self.SOLKillFeedbackInfoView:Update(dt)
  end
end

-- Original source @SOLKillFeedbackMainView.lua, lines 488-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:CheckStopTick]
SOLKillFeedbackMainView.CheckStopTick = function(self)
  local StopInfoView = false
  if self.CurrentBehaviorStateInfo == Behavior.CheckAndPop and self.KillEventInfoQueue and self.KillEventInfoQueue:length() == 0 and self.SOLKillFeedbackInfoView and self.SOLKillFeedbackInfoView:IsInIdleState() then
    StopInfoView = true
  end
  local StopIconView = false
  if self.CurrentBehaviorStateForIcon == Behavior.Idle and self.KillEventIconQueue and self.KillEventIconQueue:length() == 0 and #self.IconViewList == 0 and #self.SpecialInfoViewList == 0 then
    StopIconView = true
  end
  return StopInfoView and StopIconView
end

-- Original source @SOLKillFeedbackMainView.lua, lines 504-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:Update]
SOLKillFeedbackMainView.Update = function(self, dt)
  self.TimeStamp = self.TimeStamp + dt
  self:UpdateIcon(dt)
  self:UpdateInfo(dt)
  if self:CheckStopTick() then
    self:StopTick()
  end
end

-- Original source @SOLKillFeedbackMainView.lua, lines 518-731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:UpdateIcon]
SOLKillFeedbackMainView.UpdateIcon = function(self, dt)
  for pos = #self.IconViewList, 1, -1 do
    if self.IconViewList[pos]:IsInExitState() then
      self.IconViewList[pos]:Collapsed()
      table.remove(self.IconViewList, pos)
    end
  end
  if #self.IconViewList >= 2 and self.IconViewList[1]:IsInFadeOutState() then
    self.NeedMoveX = self.NeedMoveX + 40
  end
  if #self.IconViewList >= 3 and self.IconViewList[2]:IsInFadeOutState() then
    self.NeedMoveX = self.NeedMoveX + 40
  end
  if #self.IconViewList >= 4 and self.IconViewList[3]:IsInFadeOutState() then
    self.NeedMoveX = self.NeedMoveX + 40
  end
  if #self.IconViewList >= 5 and self.IconViewList[4]:IsInFadeOutState() then
    self.NeedMoveX = self.NeedMoveX + 40
  end
  if #self.IconViewList >= 6 and self.IconViewList[5]:IsInFadeOutState() then
    self.NeedMoveX = self.NeedMoveX + 40
  end
  if #self.IconViewList >= 7 and self.IconViewList[6]:IsInFadeOutState() then
    self.NeedMoveX = self.NeedMoveX + 40
  end
  if #self.IconViewList >= 8 and self.IconViewList[7]:IsInFadeOutState() then
    self.NeedMoveX = self.NeedMoveX + 40
  end
  if #self.IconViewList >= 9 and self.IconViewList[8]:IsInFadeOutState() then
    self.NeedMoveX = self.NeedMoveX + 40
  end
  for pos = #self.SpecialInfoViewList, 1, -1 do
    if self.SpecialInfoViewList[pos]:IsInExitState() then
      self.SpecialInfoViewList[pos]:Collapsed()
      table.remove(self.SpecialInfoViewList, pos)
    end
  end
  if 1 < #self.SpecialInfoViewList and self.SpecialInfoViewList[#self.SpecialInfoViewList]:IsInFadeInState() then
    for i = #self.SpecialInfoViewList - 1, 1, -1 do
      self.SpecialInfoViewList[i]:Move()
    end
  end
  if self.CurrentBehaviorStateForIcon == Behavior.Idle and self.KillEventIconQueue ~= nil and self.KillEventIconQueue:length() > 0 and self.TimeStamp - self.LastIconCreateTimeStamp >= Config.CreateIconInterval then
    self.LastIconCreateTimeStamp = self.TimeStamp
    self.CurrentBehaviorStateForIcon = Behavior.Pop
  end
  if self.CurrentBehaviorStateForIcon == Behavior.Pop then
    self.CurrentKillEventIcon = self.KillEventIconQueue:peek_left()
    if self.CurrentKillEventIcon then
      self.CurrentBehaviorStateForIcon = Behavior.Show
      self.KillEventIconQueue:pop_left()
    end
  end
  if self.CurrentBehaviorStateForIcon == Behavior.Show then
    if self.CurrentKillEventIcon.Sprite ~= nil then
      local iconView = self:GetNewCachedIconView()
      if isinvalid(iconView) then
        return
      end
      self.Panel:AddChild(iconView)
      table.insert(self.IconViewList, iconView)
      iconView:InitPos(self.PosSetting_PC, self.PosSetting_Mobile)
      iconView:InitUI(self.CurrentKillEventIcon.CateGory)
      local leftIconViewPosX = 0
      if #self.IconViewList >= 2 then
        leftIconViewPosX = self.IconViewList[#self.IconViewList - 1]:GetPosX()
        local posX = leftIconViewPosX - Config.MoveDistance * 2
        iconView:SetPosX(posX)
      else
        iconView:SetPosX(0)
      end
      if #self.IconViewList >= 2 then
        if self.NeedMoveX == nil then
          self.NeedMoveX = 0
        end
        local needMoveX = self.NeedMoveX + Config.MoveDistance
        self.NeedMoveX = needMoveX
        if #self.IconViewList == 2 and (self.IconViewList[1]:IsInFadeOutState() or self.IconViewList[1]:IsInFadeOutKeepState()) then
          self.NeedMoveX = self.NeedMoveX + Config.MoveDistance
        end
      end
      iconView:SetSprite(self.CurrentKillEventIcon.Sprite, self.CurrentKillEventIcon.SpriteColor)
      self.CurrentKillEventIconIndex = self.CurrentKillEventIconIndex + 1
      iconView.Index = self.CurrentKillEventIconIndex
      Facade.SoundManager:PlayUIAudioEvent(self.CurrentKillEventIcon.Audio)
      self.LastIconView = iconView
      self.LastIconCreateTimeStamp = self.TimeStamp
    else
      self.LastIconView = nil
    end
    if self.CurrentKillEventIcon.CateGory ~= ESOLScoreName.ERescue then
      local specialInfoView = self:GetNewCachedSpecialInfoView()
      if isinvalid(specialInfoView) then
        return
      end
      self.Panel:AddChild(specialInfoView)
      specialInfoView:InitPos(self.PosSetting_PC, self.PosSetting_Mobile)
      specialInfoView:InitUI()
      specialInfoView:SetContent(self.CurrentKillEventIcon.Distance, self.CurrentKillEventIcon.KillTeam, self.CurrentKillEventIcon.CanSelfRescue)
      table.insert(self.SpecialInfoViewList, specialInfoView)
      self.LastSpecialInfoView = specialInfoView
    end
    self.CurrentBehaviorStateForIcon = Behavior.Idle
  end
  if #self.IconViewList >= 2 and self.KillEventIconQueue:length() > 0 and self.IconViewList[1]:IsInFadeOutState() then
    self.MoveSpeedMultiply = 2
  end
  if #self.IconViewList == 0 then
    self.MoveSpeedMultiply = 1
  end
  self.MoveSpeedMultiply = math.ceil(self.NeedMoveX / Config.MoveDistance)
  if #self.IconViewList >= 1 and self.NeedMoveX > 0 then
    local frameNeedMoveX = self.MoveSpeedMultiply * dt * Config.MoveDistance / Config.MoveTime
    if frameNeedMoveX > self.NeedMoveX and self.KillEventIconQueue:length() == 0 then
      frameNeedMoveX = self.NeedMoveX
      self.NeedMoveX = 0
    else
      self.NeedMoveX = self.NeedMoveX - frameNeedMoveX
    end
    for _, value in pairs(self.IconViewList) do
      value:MoveRight(frameNeedMoveX)
    end
  end
  for pos = #self.IconViewList, 1, -1 do
    self.IconViewList[pos]:Update(dt)
  end
  for pos = #self.SpecialInfoViewList, 1, -1 do
    self.SpecialInfoViewList[pos]:Update(dt)
  end
end

-- Original source @SOLKillFeedbackMainView.lua, lines 733-750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnClose]
SOLKillFeedbackMainView.OnClose = function(self)
  self:_RemoveCallbacks()
  self:RemoveDelegate()
  for pos = #self.CachedIconViewList, 1, -1 do
    if self.CachedIconViewList[pos] then
      Facade.UIManager:CloseUI(self.CachedIconViewList[pos])
    end
  end
  table.clear(self.CachedIconViewList)
  for pos = #self.CachedSpecialInfoViewList, 1, -1 do
    if self.CachedSpecialInfoViewList[pos] then
      Facade.UIManager:CloseUI(self.CachedSpecialInfoViewList[pos])
    end
  end
  table.clear(self.CachedSpecialInfoViewList)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 756-758.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:OnHide]
SOLKillFeedbackMainView.OnHide = function(self)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 760-762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:StopTick]
SOLKillFeedbackMainView.StopTick = function(self)
  LuaTickController:Get():RemoveTick(self)
end

-- Original source @SOLKillFeedbackMainView.lua, lines 764-772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackMainView][string:_RemoveCallbacks]
SOLKillFeedbackMainView.RemoveCallbacks = function(self)
  for i = 1, #self.callbacks do
    local callback = self.callbacks[i]
    if callback[3] then
      callback[1]:Remove(callback[3])
      callback[3] = nil
    end
  end
end

return SOLKillFeedbackMainView
