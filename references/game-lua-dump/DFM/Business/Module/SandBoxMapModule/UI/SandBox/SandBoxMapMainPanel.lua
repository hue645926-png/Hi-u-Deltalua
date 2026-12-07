-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel
-- Debug sources: @SandBoxMapMainPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapMainPanel = {}

-- Original source @SandBoxMapMainPanel.lua, lines 17-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:Ctor]
SandBoxMapMainPanel.Ctor = function(self)
  self._wtParentCanvas = self:Wnd("DFCanvasPanel_Parent", UIWidgetBase)
  self._wtMainCanvas = self:Wnd("DFCanvasPanel_MainMap", UIWidgetBase)
  self._wtTargetItemPanel = self:Wnd("Panel_Info", UIWidgetBase)
  self._wtUIMeshWidget = self:Wnd("DFCanvasPanel_UIMeshWidget", UIWidgetBase)
  self._wtBgBlur = self:Wnd("DFBackgroundBlur_FX_Bg", UIWidgetBase)
  self._wtFloodEffectPanel = self:Wnd("WBP_Common_ScaleBg_Flooding", UIWidgetBase)
  self._wtBossEffectPanel = self:Wnd("Panel_RedOwlHunting", UIWidgetBase)
  self._wtBossEffectPanel1 = self:Wnd("WBP_Common_ScaleBg_RedOwlHunting", UIWidgetBase)
  self._wtBossEffectPanel2 = self:Wnd("DFCanvasPanel_177", UIWidgetBase)
  self._wtTargetItem0 = self:Wnd("WBP_StrategicSelection_Scenario_Item_1", SandBoxMapTargetItem)
  self._wtTargetItem1 = self:Wnd("WBP_StrategicSelection_Scenario_Item_C_4", SandBoxMapTargetItem)
  self._wtTargetItem2 = self:Wnd("WBP_StrategicSelection_Scenario_Item", SandBoxMapTargetItem)
  self._wtTargetItem3 = self:Wnd("WBP_StrategicSelection_Scenario_Item_C_2", SandBoxMapTargetItem)
  self._wtTargetItem4 = self:Wnd("WBP_StrategicSelection_Scenario_Item_C", SandBoxMapTargetItem)
  self._wtTargetItem5 = self:Wnd("WBP_StrategicSelection_Scenario_Item_2", SandBoxMapTargetItem)
  self._wtTargetItem6 = self:Wnd("WBP_StrategicSelection_Scenario_Item_C_1", SandBoxMapTargetItem)
  self._wtTargetItem7 = self:Wnd("WBP_StrategicSelection_Scenario_Item_C_3", SandBoxMapTargetItem)
  self._wtTargetItem8 = self:Wnd("WBP_StrategicSelection_Scenario_Item_C_5", SandBoxMapTargetItem)
  self._wtTargetItems = {
    self._wtTargetItem0,
    self._wtTargetItem1,
    self._wtTargetItem2,
    self._wtTargetItem3,
    self._wtTargetItem4,
    self._wtTargetItem5,
    self._wtTargetItem6,
    self._wtTargetItem7,
    self._wtTargetItem8
  }
  self._curveAnimDuration = 0.7
  self._bStartCurveAnim = false
  self._duration = 0
  self._maxScale = 1.4400000000000002
  self._curModeType = Module.SandBoxMap.Config.EModeType.SOL
  self._preModeType = Module.SandBoxMap.Config.EModeType.None
  self._bCanPlayHighlightAnim = true
  self._bFocus = false
  self._bNeedFocusDefault = true
  self._bNeedFocusTarget = false
  self._needFocusIndex = -1
end

-- Original source @SandBoxMapMainPanel.lua, lines 51-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:OnOpen]
SandBoxMapMainPanel.OnOpen = function(self)
  loginfo("[SandBoxMapMainPanel] OnOpen")
  self:AddLuaEvent(Module.SandBoxMap.Config.evtOnPlayGuideAnimChanged, self.OnPlayGuideAnim, self)
end

-- Original source @SandBoxMapMainPanel.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:OnClose]
SandBoxMapMainPanel.OnClose = function(self)
  loginfo("[SandBoxMapMainPanel] OnClose")
  self._wtTargetItems = nil
  self:RemoveAllLuaEvent()
end

-- Original source @SandBoxMapMainPanel.lua, lines 62-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:OnPlayGuideAnim]
SandBoxMapMainPanel.OnPlayGuideAnim = function(self, bPlay, index)
  loginfo("[SandBoxMapMainPanel] OnPlayGuideAnim", bPlay, index)
  if bPlay then
    if self._bFocus then
      if self._wtNavGroup then
        loginfo("[SandBoxMapMainPanel] OnPlayGuideAnim try focus target")
        if self._wtTargetItems[index] then
          WidgetUtil.SetUserFocusToWidget(self._wtTargetItems[index], true)
        else
          logerror("[SandBoxMapMainPanel] OnPlayGuideAnim focus target failed!")
        end
      else
        loginfo("[SandBoxMapMainPanel] OnPlayGuideAnim focus target failed by group not exist")
      end
    else
      self:SetNeedFocusTarget(bPlay, index)
    end
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 83-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:OnShowBegin]
SandBoxMapMainPanel.OnShowBegin = function(self)
  loginfo("[SandBoxMapMainPanel] OnShowBegin")
end

-- Original source @SandBoxMapMainPanel.lua, lines 88-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:OnHideBegin]
SandBoxMapMainPanel.OnHideBegin = function(self)
  loginfo("[SandBoxMapMainPanel] OnHideBegin")
  if IsHD() then
    self:_EnableNavigation(false)
    self:FocusPanel(false)
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 98-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:OnShow]
SandBoxMapMainPanel.OnShow = function(self)
  loginfo("[SandBoxMapMainPanel] OnShow")
  if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_In) then
    self:SkipAnimation(self.WBP_StrategicSelection_Scenario_In)
  end
  LuaTickController:Get():RegisterTick(self)
end

-- Original source @SandBoxMapMainPanel.lua, lines 106-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:OnHide]
SandBoxMapMainPanel.OnHide = function(self)
  loginfo("[SandBoxMapMainPanel] OnHide")
  self._bStartCurveAnim = false
  if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_dituloop) then
    self:StopAnimation(self.WBP_StrategicSelection_Scenario_dituloop)
  end
  LuaTickController:Get():RemoveTick(self)
end

-- Original source @SandBoxMapMainPanel.lua, lines 116-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:OnAnimFinished]
SandBoxMapMainPanel.OnAnimFinished = function(self, anim)
  if self.WBP_StrategicSelection_Scenario_qiehuanin == anim then
    self._wtTargetItemPanel:Collapsed()
  elseif self.WBP_StrategicSelection_Scenario_qiehuanout == anim then
  elseif self.WBP_StrategicSelection_Scenario_In == anim then
    loginfo("[SandBoxMapMainPanel] play WBP_StrategicSelection_Scenario_In finish")
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_dituloop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  elseif anim == self.WBP_StrategicSelection_Scenario_RedOwlHunting_in then
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_RedOwlHunting_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 128-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:InitTargetItemUI]
SandBoxMapMainPanel.InitTargetItemUI = function(self)
  local worldEntCfgDataTable = Facade.TableManager:GetTable("WorldEntranceConfig")
  local cfgIDList = Module.SandBoxMap.Field:GetCfgIDList()
  for index, cfgID in ipairs(cfgIDList) do
    local worldEntranceCfg = worldEntCfgDataTable[cfgID]
    self._wtTargetItems[index]:Init(worldEntranceCfg, index)
    if not Module.SandBoxMap.Field:CheckGroupIsHide(index - 1) then
      Module.SandBoxMap.Field:ShowTextActor(index - 1)
    end
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:GetTargetItems]
SandBoxMapMainPanel.GetTargetItems = function(self)
  return self._wtTargetItems
end

-- Original source @SandBoxMapMainPanel.lua, lines 144-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SelectTargetItem]
SandBoxMapMainPanel.SelectTargetItem = function(self, index, preIndex)
  self._selectIndex = index
  if index == -1 then
    return
  end
  if self._curModeType == Module.SandBoxMap.Config.EModeType.Boss then
    self._wtBossEffectPanel2:Collapsed()
  end
  self._duration = 0
  self._targetScale = FVector2D(self._maxScale, self._maxScale)
  if preIndex == -1 then
    self._originScale = FVector2D(1, 1)
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_tuij, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self._originScale = FVector2D(self._maxScale, self._maxScale)
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_pingyi, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  preIndex = setdefault(preIndex, -1)
  local startPos = FVector2D(0, 0)
  local CanvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtMainCanvas)
  local mainWidgetGeom = self._wtMainCanvas:GetCachedGeometry()
  local uiScale = mainWidgetGeom.Scale
  self._originOffsets = CanvasSlot:GetOffsets()
  local pointGeom = self._wtTargetItems[index]:GetCachedGeometry()
  local pointSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtTargetItems[index])
  local targetOffsets = pointSlot:GetOffsets()
  local scale = self._maxScale
  if not IsHD() then
    scale = scale * 0.67
  else
    targetOffsets.Left = targetOffsets.Left + 380 * uiScale
  end
  self._targetOffsets = FMargin(-targetOffsets.Left * scale, -targetOffsets.Top * scale, self._originOffsets.Right, self._originOffsets.Bottom)
  if 0 < self.ZoomIn_Time then
    self._curveAnimDuration = self.ZoomIn_Time
  end
  self._bStartCurveAnim = true
end

-- Original source @SandBoxMapMainPanel.lua, lines 183-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:UnselectTargetItem]
SandBoxMapMainPanel.UnselectTargetItem = function(self, index)
  if index == -1 then
    return
  end
  if self._curModeType == Module.SandBoxMap.Config.EModeType.Boss then
    self._wtBossEffectPanel2:SelfHitTestInvisible()
  end
  self:PlayAnimation(self.WBP_StrategicSelection_Scenario_lj, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self._duration = 0
  self._targetScale = FVector2D(1, 1)
  self._originScale = FVector2D(self._maxScale, self._maxScale)
  local CanvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtMainCanvas)
  self._originOffsets = CanvasSlot:GetOffsets()
  self._targetOffsets = FMargin(0, 0, self._originOffsets.Right, self._originOffsets.Bottom)
  if 0 < self.ZoomOut_Time then
    self._curveAnimDuration = self.ZoomOut_Time
  end
  self._bStartCurveAnim = true
end

-- Original source @SandBoxMapMainPanel.lua, lines 203-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:Update]
SandBoxMapMainPanel.Update = function(self, dt)
  if not self._bStartCurveAnim then
    return
  end
  self._duration = self._duration + dt
  local percent = self._duration / self._curveAnimDuration
  if 1 <= percent then
    self._bStartCurveAnim = false
    percent = 1
  end
  local y = FTweenEaseEquations.ComputeFloatEasing(EUITweenEaseType.EaseOutQuint, percent, 0, 1, 1)
  local CanvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtMainCanvas)
  CanvasSlot:SetOffsets(self._originOffsets + (self._targetOffsets - self._originOffsets) * y)
  local tempScale = self._originScale + (self._targetScale - self._originScale) * y
  self._wtMainCanvas:SetRenderScale(tempScale)
end

-- Original source @SandBoxMapMainPanel.lua, lines 220-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SelectSOL]
SandBoxMapMainPanel.SelectSOL = function(self, bNeedPlayChangeAnim)
  loginfo("[SandBoxMapMainPanel] SelectSOL")
  self:IsNightFight(false)
  self:IsFlood(false)
  self:IsBoss(false)
  if self._wtBgBlur then
    self._wtBgBlur:SelfHitTestInvisible()
  end
  local config = Module.SandBoxMap.Config
  local bPlayHighlightAnim = true
  if self._curModeType == config.EModeType.SOL then
    bPlayHighlightAnim = false
  end
  for key, value in pairs(self._wtTargetItems) do
    local modeType = value:GetModeType()
    if modeType == config.EModeType.SOL then
      value:SetGrey(false, self._bCanPlayHighlightAnim and bPlayHighlightAnim)
    elseif modeType ~= config.EModeType.SafeHouse then
      value:SetGrey(true)
    end
  end
  if bNeedPlayChangeAnim then
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_qiehuanin) then
      self:StopAnimation(self.WBP_StrategicSelection_Scenario_qiehuanin)
    end
    self._wtTargetItemPanel:SelfHitTestInvisible()
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_qiehuanout, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  self._preModeType = self._curModeType
  self._curModeType = config.EModeType.SOL
  self:_EnableNavigation(true)
end

-- Original source @SandBoxMapMainPanel.lua, lines 253-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SelectRaid]
SandBoxMapMainPanel.SelectRaid = function(self, bNeedPlayAnim)
  loginfo("[SandBoxMapMainPanel] SelectRaid")
  self:IsNightFight(false)
  self:IsFlood(false)
  self:IsBoss(false)
  if self._wtBgBlur then
    self._wtBgBlur:SelfHitTestInvisible()
  end
  local config = Module.SandBoxMap.Config
  local bPlayHighlightAnim = true
  if self._curModeType == config.EModeType.Raid then
    bPlayHighlightAnim = false
  end
  for key, value in pairs(self._wtTargetItems) do
    local modeType = value:GetModeType()
    if modeType == config.EModeType.Raid then
      value:SetGrey(false, self._bCanPlayHighlightAnim and bPlayHighlightAnim)
    elseif modeType ~= config.EModeType.SafeHouse then
      value:SetGrey(true)
    end
  end
  if bNeedPlayAnim then
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_qiehuanin) then
      self:StopAnimation(self.WBP_StrategicSelection_Scenario_qiehuanin)
    end
    self._wtTargetItemPanel:SelfHitTestInvisible()
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_qiehuanout, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  self._preModeType = self._curModeType
  self._curModeType = config.EModeType.Raid
  self:_EnableNavigation(true)
end

-- Original source @SandBoxMapMainPanel.lua, lines 286-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SelectNight]
SandBoxMapMainPanel.SelectNight = function(self, bNeedPlayChangeAnim)
  loginfo("[SandBoxMapMainPanel] SelectNight")
  self:PlayAnimation(self.WBP_StrategicSelection_Scenario_night, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self:IsNightFight(true)
  self:IsFlood(false)
  self:IsBoss(false)
  if self._wtBgBlur then
    self._wtBgBlur:SelfHitTestInvisible()
    UIPerfGearTool.HandlePerfGear_SandBoxMapMainPanel(self._wtBgBlur, self._wtUIMeshWidget)
  end
  local config = Module.SandBoxMap.Config
  local bPlayHighlightAnim = true
  if self._curModeType == config.EModeType.Night then
    bPlayHighlightAnim = false
  end
  for key, value in pairs(self._wtTargetItems) do
    local modeType = value:GetModeType()
    if modeType == config.EModeType.Night then
      value:SetGrey(false, self._bCanPlayHighlightAnim and bPlayHighlightAnim)
    elseif modeType ~= config.EModeType.SafeHouse then
      value:SetGrey(true)
    end
  end
  if bNeedPlayChangeAnim then
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_qiehuanin) then
      self:StopAnimation(self.WBP_StrategicSelection_Scenario_qiehuanin)
    end
    self._wtTargetItemPanel:SelfHitTestInvisible()
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_qiehuanout, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  self._preModeType = self._curModeType
  self._curModeType = config.EModeType.Night
  self:_EnableNavigation(true)
end

-- Original source @SandBoxMapMainPanel.lua, lines 323-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SelectFlood]
SandBoxMapMainPanel.SelectFlood = function(self, bNeedPlayChangeAnim)
  loginfo("[SandBoxMapMainPanel] SelectFlood")
  self:PlayAnimation(self.WBP_StrategicSelection_Scenario_flooding, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self:IsNightFight(false)
  self:IsFlood(true)
  self:IsBoss(false)
  if self._wtBgBlur then
    self._wtBgBlur:SelfHitTestInvisible()
  end
  local config = Module.SandBoxMap.Config
  local bPlayHighlightAnim = true
  if self._curModeType == config.EModeType.Flood then
    bPlayHighlightAnim = false
  end
  for key, value in pairs(self._wtTargetItems) do
    local modeType = value:GetModeType()
    if modeType == config.EModeType.Flood then
      value:SetGrey(false, self._bCanPlayHighlightAnim and bPlayHighlightAnim)
    elseif modeType ~= config.EModeType.SafeHouse then
      value:SetGrey(true)
    end
  end
  if bNeedPlayChangeAnim then
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_qiehuanin) then
      self:StopAnimation(self.WBP_StrategicSelection_Scenario_qiehuanin)
    end
    self._wtTargetItemPanel:SelfHitTestInvisible()
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_qiehuanout, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  self._preModeType = self._curModeType
  self._curModeType = config.EModeType.Flood
  self:_EnableNavigation(true)
end

-- Original source @SandBoxMapMainPanel.lua, lines 357-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SelectPoison]
SandBoxMapMainPanel.SelectPoison = function(self, bNeedPlayChangeAnim)
  loginfo("[SandBoxMapMainPanel] SelectPoison")
  self:IsNightFight(false)
  self:IsFlood(false)
  self:IsBoss(false)
  if self._wtBgBlur then
    self._wtBgBlur:SelfHitTestInvisible()
  end
  local config = Module.SandBoxMap.Config
  local bPlayHighlightAnim = true
  if self._curModeType == config.EModeType.Poison then
    bPlayHighlightAnim = false
  end
  for key, value in pairs(self._wtTargetItems) do
    local modeType = value:GetModeType()
    if modeType == config.EModeType.Poison then
      value:SetGrey(false, self._bCanPlayHighlightAnim and bPlayHighlightAnim)
    elseif modeType ~= config.EModeType.SafeHouse then
      value:SetGrey(true)
    end
  end
  if bNeedPlayChangeAnim then
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_qiehuanin) then
      self:StopAnimation(self.WBP_StrategicSelection_Scenario_qiehuanin)
    end
    self._wtTargetItemPanel:SelfHitTestInvisible()
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_qiehuanout, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  self._preModeType = self._curModeType
  self._curModeType = config.EModeType.Poison
  self:_EnableNavigation(true)
end

-- Original source @SandBoxMapMainPanel.lua, lines 390-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SelectBoss]
SandBoxMapMainPanel.SelectBoss = function(self, bNeedPlayChangeAnim)
  loginfo("[SandBoxMapMainPanel] SelectBoss")
  self:IsNightFight(false)
  self:IsFlood(false)
  self:IsBoss(true)
  if self._wtBgBlur then
    self._wtBgBlur:SelfHitTestInvisible()
  end
  local config = Module.SandBoxMap.Config
  local bPlayHighlightAnim = true
  if self._curModeType == config.EModeType.Boss then
    bPlayHighlightAnim = false
  end
  for key, value in pairs(self._wtTargetItems) do
    local modeType = value:GetModeType()
    if modeType == config.EModeType.Boss then
      value:SetGrey(false, self._bCanPlayHighlightAnim and bPlayHighlightAnim)
    elseif modeType ~= config.EModeType.SafeHouse then
      value:SetGrey(true)
    end
  end
  if bNeedPlayChangeAnim then
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_qiehuanin) then
      self:StopAnimation(self.WBP_StrategicSelection_Scenario_qiehuanin)
    end
    self._wtTargetItemPanel:SelfHitTestInvisible()
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_qiehuanout, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  self._preModeType = self._curModeType
  self._curModeType = config.EModeType.Boss
  self:_EnableNavigation(true)
end

-- Original source @SandBoxMapMainPanel.lua, lines 423-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SelectArena]
SandBoxMapMainPanel.SelectArena = function(self)
  loginfo("[SandBoxMapMainPanel] SelectArena")
  self._preModeType = self._curModeType
  self._curModeType = Module.SandBoxMap.Config.EModeType.Arena
  self:_EnableNavigation(false)
end

-- Original source @SandBoxMapMainPanel.lua, lines 430-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SelectSOLChallenge]
SandBoxMapMainPanel.SelectSOLChallenge = function(self)
  loginfo("[SandBoxMapMainPanel] SelectSOLChallenge")
  self._preModeType = self._curModeType
  self._curModeType = Module.SandBoxMap.Config.EModeType.SOLChallenge
  self:_EnableNavigation(false)
end

-- Original source @SandBoxMapMainPanel.lua, lines 437-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SelectPeakRank]
SandBoxMapMainPanel.SelectPeakRank = function(self)
  loginfo("[SandBoxMapMainPanel] SelectPeakRank")
  self._preModeType = self._curModeType
  self._curModeType = Module.SandBoxMap.Config.EModeType.PeakRank
  self:_EnableNavigation(false)
end

-- Original source @SandBoxMapMainPanel.lua, lines 444-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:IsFlood]
SandBoxMapMainPanel.IsFlood = function(self, bFlood)
  bFlood = setdefault(bFlood, true)
  self:IsWaterBarrage(bFlood)
  if bFlood then
    self._wtFloodEffectPanel:SelfHitTestInvisible()
    for key, value in pairs(self._wtTargetItems) do
      local modeType = value:GetModeType()
      if modeType == Module.SandBoxMap.Config.EModeType.Flood then
        value:PlayFloodAnimation()
      else
        value:StopFloodAnimation()
      end
    end
  else
    self._wtFloodEffectPanel:Collapsed()
    for key, value in pairs(self._wtTargetItems) do
      value:StopFloodAnimation()
    end
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 465-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:IsBoss]
SandBoxMapMainPanel.IsBoss = function(self, bIsBoss)
  bIsBoss = setdefault(bIsBoss, true)
  if bIsBoss then
    self._wtBossEffectPanel:SelfHitTestInvisible()
    self._wtBossEffectPanel1:SelfHitTestInvisible()
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_RedOwlHunting_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_RedOwlHunting_in) then
      self:StopAnimation(self.WBP_StrategicSelection_Scenario_RedOwlHunting_in)
    end
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_RedOwlHunting_loop) then
      self:StopAnimation(self.WBP_StrategicSelection_Scenario_RedOwlHunting_loop)
    end
    self._wtBossEffectPanel:Collapsed()
    self._wtBossEffectPanel1:Collapsed()
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 483-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:PlayEnterMapAnim]
SandBoxMapMainPanel.PlayEnterMapAnim = function(self, bPlayInAnim)
  bPlayInAnim = setdefault(bPlayInAnim, true)
  self:SetCanPlayHighlight(false)
  loginfo("[SandBoxMapMainPanel] PlayEnterMapAnim:", bPlayInAnim)
  self:ResetMap()
  if bPlayInAnim then
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_In, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_dituloop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 495-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:ResetMap]
SandBoxMapMainPanel.ResetMap = function(self)
  loginfo("[SandBoxMapMainPanel] ResetMap")
  local CanvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtMainCanvas)
  local offsets = CanvasSlot:GetOffsets()
  CanvasSlot:SetOffsets(FMargin(0, 0, offsets.Right, offsets.Bottom))
  self._wtMainCanvas:SetRenderScale(FVector2D(1, 1))
end

-- Original source @SandBoxMapMainPanel.lua, lines 503-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SetCanPlayHighlight]
SandBoxMapMainPanel.SetCanPlayHighlight = function(self, bCanPlay)
  loginfo("[SandBoxMapMainPanel] SetCanPlayHighlight:", bCanPlay)
  self._bCanPlayHighlightAnim = bCanPlay
end

-- Original source @SandBoxMapMainPanel.lua, lines 509-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SetOwnerWidget]
SandBoxMapMainPanel.SetOwnerWidget = function(self, widget)
  if not IsHD() or widget == nil then
    return
  end
  self._wtNavOwnerWidget = widget
  self:_EnableNavigation(false)
  self:_EnableNavigation(true)
end

-- Original source @SandBoxMapMainPanel.lua, lines 518-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:_EnableNavigation]
SandBoxMapMainPanel.EnableNavigation = function(self, bEnable)
  if not IsHD() then
    return
  end
  loginfo("[SandBoxMap] _OnNavGroup mainpanel _EnableNavigation:", bEnable)
  if bEnable then
    if not self._wtNavGroup then
      self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtTargetItemPanel, self._wtNavOwnerWidget, "Hittest")
      self._wtNavGroup:AddNavWidgetToArray(self._wtTargetItemPanel)
      self._bNeedFocusDefault = true
    end
    if not self._OnFocusNavGroupReceivedHandle then
      self._OnFocusNavGroupReceivedHandle = self._wtNavGroup.OnNavGroupFocusReceivedEvent:Add(CreateCPlusCallBack(self._OnNavGroupReceived, self))
    end
  else
    if self._OnFocusNavGroupReceivedHandle and self._wtNavGroup then
      self._wtNavGroup.OnNavGroupFocusReceivedEvent:Remove(self._OnFocusNavGroupReceivedHandle)
      self._OnFocusNavGroupReceivedHandle = nil
    end
    if self._wtNavGroup then
      WidgetUtil.RemoveOneNavigationGroup(self._wtNavGroup)
      self._wtNavGroup = nil
    end
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 555-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SetNeedFocusTarget]
SandBoxMapMainPanel.SetNeedFocusTarget = function(self, bFocus, focusIndex)
  loginfo("[SandBoxMap] _OnNavGroup SetNeedFocusTarget:", bFocus, focusIndex)
  self._bNeedFocusTarget = bFocus
  self._needFocusIndex = focusIndex
end

-- Original source @SandBoxMapMainPanel.lua, lines 561-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:FocusPanel]
SandBoxMapMainPanel.FocusPanel = function(self, bFocus)
  if not IsHD() then
    return
  end
  loginfo("[SandBoxMap] _OnNavGroup mainpanel FocusMainPanel:", bFocus)
  if bFocus then
    if not self._bFocus then
      if self._wtNavGroup then
        loginfo("[SandBoxMap] _OnNavGroup mainpanel FocusMainPanel success")
        if self._bNeedFocusDefault then
          self._bNeedFocusDefault = false
          WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
        else
          self._wtNavGroup:RestoreFocus()
        end
      else
        loginfo("[SandBoxMap] _OnNavGroup mainpanel FocusMainPanel failed")
      end
    else
      loginfo("[SandBoxMap] _OnNavGroup mainpanel FocusMainPanel already")
    end
  else
    Module.SandBoxMap.Field:SetFocusNavGroup(nil)
  end
  self._bFocus = bFocus
end

-- Original source @SandBoxMapMainPanel.lua, lines 589-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:_OnNavGroupReceived]
SandBoxMapMainPanel.OnNavGroupReceived = function(self, navGroup)
  loginfo("[SandBoxMap] _OnNavGroupReceived SandBoxMapMainPanel")
  if self._wtNavGroup then
    if self._bNeedFocusTarget then
      self._bNeedFocusTarget = false
      if self._wtTargetItems[self._needFocusIndex] then
        WidgetUtil.SetUserFocusToWidget(self._wtTargetItems[self._needFocusIndex], true)
      end
    end
    if self._wtNavGroup == navGroup and navGroup ~= Module.SandBoxMap.Field:GetFocusNavGroup() then
      loginfo("[SandBoxMap] _OnNavGroupReceived SandBoxMapMainPanel success")
      Module.SandBoxMap.Field:SetFocusNavGroup(navGroup)
      Module.SandBoxMap.Config.evtOnNavGroupFocusChanged:Invoke(navGroup)
    end
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 608-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SwitchSOLToNight]
SandBoxMapMainPanel.SwitchSOLToNight = function(self)
  loginfo("[SandBoxMapMainPanel] SwitchSOLToNight")
  for key, value in pairs(self._wtTargetItems) do
    if value:CheckPointHasNight() then
      value:UpdateModeType(Module.SandBoxMap.Config.EModeType.Night)
    elseif value:CheckPointHasSOL() then
      value:UpdateModeType(Module.SandBoxMap.Config.EModeType.SOL)
    end
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 620-629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SwitchSOLToFlood]
SandBoxMapMainPanel.SwitchSOLToFlood = function(self)
  loginfo("[SandBoxMapMainPanel] SwitchSOLToFlood")
  for key, value in pairs(self._wtTargetItems) do
    if value:CheckPointHasFlood() then
      value:UpdateModeType(Module.SandBoxMap.Config.EModeType.Flood)
    elseif value:CheckPointHasSOL() then
      value:UpdateModeType(Module.SandBoxMap.Config.EModeType.SOL)
    end
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 632-641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SwitchSOLToPoison]
SandBoxMapMainPanel.SwitchSOLToPoison = function(self)
  loginfo("[SandBoxMapMainPanel] SwitchSOLToPoison")
  for key, value in pairs(self._wtTargetItems) do
    if value:CheckPointHasPoison() then
      value:UpdateModeType(Module.SandBoxMap.Config.EModeType.Poison)
    elseif value:CheckPointHasSOL() then
      value:UpdateModeType(Module.SandBoxMap.Config.EModeType.SOL)
    end
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 644-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SwitchSOLToNormal]
SandBoxMapMainPanel.SwitchSOLToNormal = function(self)
  loginfo("[SandBoxMapMainPanel] SwitchSOLToNormal")
  for key, value in pairs(self._wtTargetItems) do
    if value:CheckPointHasSOL() then
      value:UpdateModeType(Module.SandBoxMap.Config.EModeType.SOL)
    end
  end
end

-- Original source @SandBoxMapMainPanel.lua, lines 654-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapMainPanel][string:SwitchSOLToBoss]
SandBoxMapMainPanel.SwitchSOLToBoss = function(self)
  loginfo("[SandBoxMapMainPanel] SwitchSOLToBoss")
  for key, value in pairs(self._wtTargetItems) do
    if value:CheckPointHasBoss() then
      value:UpdateModeType(Module.SandBoxMap.Config.EModeType.Boss)
    elseif value:CheckPointHasSOL() then
      value:UpdateModeType(Module.SandBoxMap.Config.EModeType.SOL)
    end
  end
end

return SandBoxMapMainPanel
