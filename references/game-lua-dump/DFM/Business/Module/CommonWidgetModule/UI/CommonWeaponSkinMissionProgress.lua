-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress
-- Debug sources: @CommonWeaponSkinMissionProgress.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonWeaponSkinMissionProgress = {}

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 14-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:Ctor]
CommonWeaponSkinMissionProgress.Ctor = function(self)
  self._wtChallengeTitleText = self:Wnd("wtChallengeTitleText", UITextBlock)
  self._wtTipCheckBtn = self:Wnd("wtTipCheckBtn", DFCheckBoxOnly)
  self._wtTipCheckBtn:Event("OnCheckStateChanged", self._OnShowTipCheckBoxStateChanged, self)
  self._wtTipAnchor = UIUtil.WndTipsAnchor(self, "wtTipAnchor")
  self._wtSkinUnlockConditionBox = self:Wnd("wtSkinUnlockConditionBox", UIWidgetBase)
  self._wtUnlockItem = self:Wnd("wtUnlockItem", CommonWeaponSkinMissionProgressItem)
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:OnOpen]
CommonWeaponSkinMissionProgress.OnOpen = function(self)
  self:Collapsed()
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 30-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:OnClose]
CommonWeaponSkinMissionProgress.OnClose = function(self)
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 33-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:OnShow]
CommonWeaponSkinMissionProgress.OnShow = function(self)
  if not self._buttonUpHandle then
    local gameInst = GetGameInstance()
    self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  end
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 40-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:OnHide]
CommonWeaponSkinMissionProgress.OnHide = function(self)
  if self._buttonUpHandle then
    local gameInst = GetGameInstance()
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
    self._buttonUpHandle = nil
  end
  self:_OnHideInstruction()
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 49-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:OnAnimFinished]
CommonWeaponSkinMissionProgress.OnAnimFinished = function(self, anim)
  if anim == self.WBP_DFCommon_MissionUnlocked_unlock and not hasdestroy(self._wtUnlockItem) and self._patternId > 0 then
    if Server.CollectionServer:CheckIsActivatedCamouflageById(self._patternId) then
      self._wtUnlockItem:SetRenderOpacity(1)
    else
      self._wtUnlockItem:SetRenderOpacity(0.5)
    end
  end
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 59-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:CheckIsRewardSkin]
CommonWeaponSkinMissionProgress.CheckIsRewardSkin = function(self, skinId)
  local GunSkinRewardsConfig = Facade.TableManager:GetTable("WeaponSkin/GunSkinRewards")
  if GunSkinRewardsConfig ~= nil then
    for key, rewardConfigRow in pairs(GunSkinRewardsConfig) do
      if rewardConfigRow.GunSkinRewards == skinId then
        return true, rewardConfigRow.SkinPatternID or 0, false
      end
    end
  end
  local MasterGunSkinRewardsConfig = Facade.TableManager:GetTable("WeaponSkin/MasterGunSkinRewards")
  if MasterGunSkinRewardsConfig ~= nil then
    for key, rewardConfigRow in pairs(MasterGunSkinRewardsConfig) do
      if table.contains(rewardConfigRow.RewardSkinIDs, skinId) then
        return true, rewardConfigRow.PatternID or 0, true
      end
    end
  end
  return false, 0, false
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 80-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:LoadWeaponSkinProgress]
CommonWeaponSkinMissionProgress.LoadWeaponSkinProgress = function(self, skinId, statusCallback)
  self._skinId = skinId
  self:Collapsed()
  self._wtUnlockItem:Collapsed()
  self._wtTipCheckBtn:Collapsed()
  self._wtTipCheckBtn:SetRenderOpacity(0)
  self._wtUnlockItem:SetRenderOpacity(0)
  local bIsRewardSkin, patternId, bIsMasterChallenge = self:CheckIsRewardSkin(self._skinId)
  self._bIsMasterChallenge = bIsMasterChallenge
  self._patternId = patternId
  if bIsRewardSkin then
    self._statusCallback = statusCallback
    if 0 < self._patternId then
      local skinTaskInfo = Server.CollectionServer:GetSkinTaskInfoBySkinId(skinId)
      if skinTaskInfo then
        self:_OnLoadWeaponSkinUnlockProgress(nil, skinId, skinTaskInfo)
      else
        if self._statusCallback then
          self._statusCallback(self._skinId, false, true, self._bIsMasterChallenge)
        end
        local camouflageStatusInfoCallback = CreateCallBack(self._OnLoadCamouflageStatusInfo, self)
        Server.CollectionServer:FetchCamouflageStatusInfo(camouflageStatusInfoCallback)
      end
    else
      if self._statusCallback then
        self._statusCallback(self._skinId, false)
      end
      local weaponSkinProgressCallback = CreateCallBack(self._OnLoadWeaponSkinUnlockProgress, self)
      Server.CollectionServer:LoadWeaponSkinProgress(self._skinId, weaponSkinProgressCallback)
    end
    if IsHD() then
      self.OpenUnlockWeaponTip = true
    end
  end
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 118-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:_OnLoadCamouflageStatusInfo]
CommonWeaponSkinMissionProgress.OnLoadCamouflageStatusInfo = function(self)
  if self._skinId then
    local skinTaskInfo = Server.CollectionServer:GetSkinTaskInfoBySkinId(self._skinId)
    if skinTaskInfo then
      self:_OnLoadWeaponSkinUnlockProgress(nil, self._skinId, skinTaskInfo)
    end
  end
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 127-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:_OnLoadWeaponSkinUnlockProgress]
CommonWeaponSkinMissionProgress.OnLoadWeaponSkinUnlockProgress = function(self, res, skinId, skinTaskInfo)
  if self._skinId ~= skinId then
    return
  end
  self._skinTaskInfo = skinTaskInfo
  local bCanRetrieve = false
  if self._skinTaskInfo then
    local bHasTaskInfo = false
    bCanRetrieve = self._skinTaskInfo.MP_TaskInfo.bFinished == true or self._skinTaskInfo.SOL_TaskInfo.bFinished == true
    local skinTaskInfoOfMode = CommonWidgetLogic.IsInMp() == true and self._skinTaskInfo.MP_TaskInfo or self._skinTaskInfo.SOL_TaskInfo
    if skinTaskInfoOfMode.bUnlocked == true then
      if self._bIsMasterChallenge then
        table.sort(skinTaskInfoOfMode.tasks, function(a, b)
          return a.curValue / a.maxValue > b.curValue / b.maxValue
        end)
      end
      for index, taskInfo in ipairs(skinTaskInfoOfMode.tasks) do
        bHasTaskInfo = true
        self._wtUnlockItem:SetInfo(taskInfo, false)
        if taskInfo.curValue == taskInfo.maxValue then
          self._wtUnlockItem:SetStyle(1)
          break
        end
        self._wtUnlockItem:SetStyle(0)
        break
      end
    elseif self._bIsMasterChallenge then
      if skinTaskInfoOfMode.pre_CamouflageTask then
        bHasTaskInfo = true
        self._wtUnlockItem:SetInfo(skinTaskInfoOfMode.pre_CamouflageTask, false, true)
        if skinTaskInfoOfMode.pre_CamouflageTask.curValue == skinTaskInfoOfMode.pre_CamouflageTask.maxValue then
          self._wtUnlockItem:SetStyle(1)
        else
          self._wtUnlockItem:SetStyle(0)
        end
      end
    else
      for index, taskInfo in ipairs(skinTaskInfoOfMode.pre_Tasks) do
        bHasTaskInfo = true
        self._wtUnlockItem:SetInfo(taskInfo, false, self._bIsMasterChallenge)
        if taskInfo.curValue == taskInfo.maxValue then
          self._wtUnlockItem:SetStyle(1)
          break
        end
        self._wtUnlockItem:SetStyle(0)
        break
      end
    end
    if self._patternId == 0 or Server.CollectionServer:CheckIsActivatedCamouflageById(self._patternId) then
      if self._bIsMasterChallenge then
        self._wtChallengeTitleText:SetText(StringUtil.Key2StrFormat(CommonWidgetConfig.Loc.MasterChallengeProgress, {
          currentNum = tostring(skinTaskInfoOfMode.finishedTaskNum),
          maxNum = tostring(skinTaskInfoOfMode.totalTaskNum)
        }))
      else
        self._wtChallengeTitleText:SetText(StringUtil.Key2StrFormat(CommonWidgetConfig.Loc.AppearanceChallengeProgress, {
          currentNum = tostring(skinTaskInfoOfMode.finishedTaskNum),
          maxNum = tostring(skinTaskInfoOfMode.totalTaskNum)
        }))
      end
      self._wtUnlockItem:SetRenderOpacity(1)
    else
      self._wtChallengeTitleText:SetText(CommonWidgetConfig.Loc.ChallengeNotActivated)
      self._wtUnlockItem:SetRenderOpacity(0.5)
    end
    self._wtChallengeTitleText:SelfHitTestInvisible()
    if not bHasTaskInfo then
      self._wtUnlockItem:Collapsed()
    else
      self._wtUnlockItem:SelfHitTestInvisible()
    end
    self._wtTipCheckBtn:Visible()
    if not Server.CollectionServer:IsOwnedWeaponSkin(skinId) then
      self:SelfHitTestInvisible()
      self:PlayAnimation(self.WBP_DFCommon_MissionUnlocked_unlock, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  end
  if self._statusCallback then
    self._statusCallback(skinId, bCanRetrieve, 0 < self._patternId, self._bIsMasterChallenge)
  end
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 209-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:_OnShowTipCheckBoxStateChanged]
CommonWeaponSkinMissionProgress.OnShowTipCheckBoxStateChanged = function(self, bChecked)
  if self._bIsMasterChallenge then
    if bChecked then
      self:_OnShowInstruction()
    else
      self:_OnHideInstruction()
    end
  else
    if bChecked then
      Facade.UIManager:AsyncShowUI(UIName2ID.CommonWeaponSkinMissionOverview, nil, self, self._skinTaskInfo)
      self._wtTipCheckBtn:SetSelectState(false, false)
    end
    self:_OnHideInstruction()
  end
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 225-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:_OnShowInstruction]
CommonWeaponSkinMissionProgress.OnShowInstruction = function(self)
  self:_OnHideInstruction()
  local datas = {}
  table.insert(datas, {
    textContent = Module.Collection.Config.Loc.MasterChallengeTip,
    styleRowId = "C000"
  })
  self._tipHandle = Module.CommonTips:ShowCommonMessagesWithAnchor(datas, self._wtTipAnchor)
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 235-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:_OnHideInstruction]
CommonWeaponSkinMissionProgress.OnHideInstruction = function(self, reason)
  if self._tipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtTipAnchor)
    self._tipHandle = nil
    if reason ~= ETipsTriggerReason.Click then
      self._wtTipCheckBtn:SetSelectState(false, false)
    end
  end
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:_OnHandleMouseButtonUpEvent]
CommonWeaponSkinMissionProgress.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  self:_OnHideInstruction()
end

-- Original source @CommonWeaponSkinMissionProgress.lua, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgress][string:HideTip]
CommonWeaponSkinMissionProgress.HideTip = function(self)
  self:_OnHideInstruction()
end

return CommonWeaponSkinMissionProgress
