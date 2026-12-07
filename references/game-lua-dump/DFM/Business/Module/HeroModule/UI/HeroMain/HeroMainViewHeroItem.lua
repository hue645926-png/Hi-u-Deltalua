-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem
-- Debug sources: @HeroMainViewHeroItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroMainViewHeroItem = {}

-- Original source @HeroMainViewHeroItem.lua, lines 28-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:Ctor]
HeroMainViewHeroItem.Ctor = function(self)
  self._wtClickAnimName = "WBP_Hero_HeroItem01_click"
  self._wtUnclickAnimName = "WBP_Hero_HeroItem01_unclick"
  self:SetCppValue("bHandleClickR", true)
  self:SetCppValue("bHandleClick", true)
  self:SetCppValue("bHandleHover", true)
  self:SetCppValue("bSwallowClick", false)
  self._wtBtn = self:Wnd("Button_112", UIButton)
  self._wtBtn:Event("OnClicked", self.OnClicked, self)
  self._wtBtn:Event("OnHovered", self._OnMouseEnter, self)
  self._wtBtn:Event("OnUnhovered", self._OnMouseLeave, self)
  self._wtIconImage = self:Wnd("Image_Man", UIImage)
  self._wtArmedIcon = self:Wnd("Img_ArmedIcon", UIImage)
  self._wtOperateImage = self:Wnd("DFImage_154", UIImage)
  self._wtOperateImage:Collapsed()
  self._wtSelectImg = self:Wnd("Img_Select", UIWidgetBase)
  self._wtCompSelected = self:Wnd("WBP_SlotCompSelected", UIWidgetBase)
  self._wtCompSelected:SetCppValue("bSwallowClick", false)
  self._wtCompSelected:Collapsed()
  self:SetIsSelected(false)
  self._wtUnlockImage = self:Wnd("WBP_SlotCompMaskSmallLock", UIWidgetBase)
  self._wtUnlockImage:Collapsed()
  self._wtImageMask = self:Wnd("Image_Bg", UIImage)
  self._wtImageMask:Collapsed()
  self._wtTempLockIcon = self:Wnd("DFImage_129", UIImage)
  self._wtMainContentPanel = self:Wnd("CanvasPanel_36", UIWidgetBase)
  self._wtCountdown = self:Wnd("WBP_Store_Countdown_70", UIWidgetBase)
  self._wtCybercafebtn = self:Wnd("DFButton_Cybercafe", UIButton)
  self._wtCybercafeimg = self:Wnd("Img_Cybercafe", UIImage)
  self._wtCurUseTipsAnchor = self:Wnd("DFTipsAnchor_206", UIWidgetBase)
  self._wtSOLChallengeFrame = self:Wnd("WBP_SOLChallenge_Frame", UIWidgetBase)
  if self._wtSOLChallengeFrame then
    self._wtSOLChallengeFrame:Collapsed()
  end
  if IsHD() then
    self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor", self._ShowHeroGetMethodTips, self._HideHeroGetMethodTips)
  end
  self._wtBorders = {
    self:Wnd("DFImage_U", UIWidgetBase),
    self:Wnd("DFImage_R", UIWidgetBase),
    self:Wnd("DFImage_L", UIWidgetBase),
    self:Wnd("DFImage_D", UIWidgetBase)
  }
  if self._wtCountdown then
    self._overflowAnchorMin = FVector2D(0, 0)
    self._overflowAnchorMax = FVector2D(1, 0)
    self._overflowMargin = FMargin(0, 0, 0, 36)
    self._normalAnchorMin = nil
    self._normalAnchorMax = nil
    self._normalMargin = nil
    local compSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtCountdown)
    if compSlot then
      self._normalMargin = compSlot:GetOffsets()
      local anchors = compSlot:GetAnchors()
      if anchors then
        self._normalAnchorMin = anchors.Minimum
        self._normalAnchorMax = anchors.Maximum
      end
    end
  end
  if IsHD() then
    self:Event("OnFocusReceivedEvent", self.OnNavClicked, self)
    self._bIsOpenNavClick = false
  end
  self._isHide = false
end

-- Original source @HeroMainViewHeroItem.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnClose]
HeroMainViewHeroItem.OnClose = function(self)
  self:UnRegisterReddot()
end

-- Original source @HeroMainViewHeroItem.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnShowBegin]
HeroMainViewHeroItem.OnShowBegin = function(self)
  self:RefreshView()
end

-- Original source @HeroMainViewHeroItem.lua, lines 138-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnHideBegin]
HeroMainViewHeroItem.OnHideBegin = function(self)
  if IsHD() then
    self._wtDFTipsAnchor:HideTipsManually()
  end
  self._isHide = true
end

-- Original source @HeroMainViewHeroItem.lua, lines 145-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnAnimStarted]
HeroMainViewHeroItem.OnAnimStarted = function(self, anim)
  local needBorderAnim = {
    self:_GetAnimation(self._wtClickAnimName),
    self:_GetAnimation(self._wtUnclickAnimName)
  }
  if table.contains(needBorderAnim, anim) then
    self:_SetBorderVisible(true)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 157-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnAnimFinished]
HeroMainViewHeroItem.OnAnimFinished = function(self, anim)
  if anim == self:_GetAnimation(self._wtUnclickAnimName) then
    self:_SetBorderVisible(false)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 164-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_TriggerUnlockAnim]
HeroMainViewHeroItem.TriggerUnlockAnim = function(self)
  local lock = self._wtUnlockImage
  if lock then
    self:ToggleLockMask(true)
    lock:PlayAnimation(lock.WBP_SlotCompMaskSmallLock_Unlock, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    Server.HeroServer:DoReadHero(self._heroId)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 174-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnShow]
HeroMainViewHeroItem.OnShow = function(self)
  self:_AddAllEvent()
  self:RegisterReddot()
end

-- Original source @HeroMainViewHeroItem.lua, lines 179-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnHide]
HeroMainViewHeroItem.OnHide = function(self)
  self:_RemoveAllEvent()
  self:UnRegisterReddot()
end

-- Original source @HeroMainViewHeroItem.lua, lines 186-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:RefreshView]
HeroMainViewHeroItem.RefreshView = function(self)
  if not self._heroId then
    return
  end
  local heroInfo = HeroDataTable[tostring(self._heroId)]
  if heroInfo then
    if heroInfo.Icon then
      self._wtIconImage:AsyncSetImagePath(heroInfo.Icon)
    end
    local armIcon = Module.Hero.Config.ArmedForceIconMapping[heroInfo.ArmedForceId]
    if armIcon then
      self._wtArmedIcon:AsyncSetImagePath(armIcon)
    end
    self._wtArmedIcon:SetColorAndOpacity(heroSkillColor.unselect)
    if self._bHideArmedForceIcon then
      self._wtArmedIcon:Collapsed()
    end
  end
  local topBannerContent, topBannerStyle
  local LimitedTime = Server.HeroServer:GetHeroLimitedTime(self._heroId)
  if LimitedTime then
    topBannerContent = Module.Hero.Config.Loc.HeroLimitedTimeOpening
    topBannerStyle = EHeroMainViewHeroItemTopBarnerType.Yellow
  end
  if self._bShowRecruitmentInfo and Server.HeroServer:IsHeroRecruiting(self._heroId) then
    topBannerContent = Module.Hero.Config.Loc.HeroRecruiting
    topBannerStyle = EHeroMainViewHeroItemTopBarnerType.Green
  end
  if topBannerContent then
    self:_SetTopBannerContent(topBannerStyle, topBannerContent)
  else
    self:_SetTopBannerContent()
  end
  self:SetInternetBar()
  local bIsUnlock = Server.HeroServer:IsOwningHero(self._heroId)
  local bIsReaded = Server.HeroServer:IsReadedHero(self._heroId)
  local lock = self._wtUnlockImage
  local reason = Server.ExperienceDataServer:GetExDataReasonByItemId(self._heroId)
  if reason ~= nil and reason ~= EExperienceReasonType.None then
    self:ToggleLockMask(false)
  elseif bIsUnlock and lock then
    if bIsReaded then
      self:ToggleLockMask(false)
    else
      self:ToggleLockMask(true)
      self:_TriggerUnlockAnim()
    end
  else
    self:ToggleLockMask(true)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 250-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnClicked]
HeroMainViewHeroItem.OnClicked = function(self)
  local ret
  if self._fCallback then
    ret = self._fCallback(self)
  end
  if DFHD_LUA ~= 1 and not self._abandonDefaultSelect and ret ~= false then
    self:SetIsSelected(true)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 263-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnNavClicked]
HeroMainViewHeroItem.OnNavClicked = function(self)
  if IsHD() and self._bIsOpenNavClick then
    self:OnClicked()
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 272-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnCurrencyHovered]
HeroMainViewHeroItem.OnCurrencyHovered = function(self)
  if DFHD_LUA == 1 and self._fHoverCallback then
    self._fHoverCallback(self)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 281-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnNativeOnMouseButtonDown]
HeroMainViewHeroItem.OnNativeOnMouseButtonDown = function(self, inGeometry, inGestureEvent)
end

-- Original source @HeroMainViewHeroItem.lua, lines 294-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnClickedR]
HeroMainViewHeroItem.OnClickedR = function(self)
  if DFHD_LUA == 1 and self._fRightButtonCallback then
    self._fRightButtonCallback(self)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 302-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_OnMouseEnter]
HeroMainViewHeroItem.OnMouseEnter = function(self, _, _)
  if DFHD_LUA == 1 then
    if self._fEnterCallback then
      self._fEnterCallback(self)
    end
    self:PlayWidgetAnimAt(self.UnhoverAni, self.UnhoverAni:GetEndTime())
    self:PlayWidgetAnim(self.HoverAni)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 312-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:SetAbandonDefaultSelect]
HeroMainViewHeroItem.SetAbandonDefaultSelect = function(self, abandonDefaultSelect)
  loginfo("HeroMainViewHeroItem:SetAbandonDefaultSelect", abandonDefaultSelect)
  self._abandonDefaultSelect = abandonDefaultSelect
end

-- Original source @HeroMainViewHeroItem.lua, lines 317-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:GetCurUseTipsAnchor]
HeroMainViewHeroItem.GetCurUseTipsAnchor = function(self)
  return self._wtCurUseTipsAnchor
end

-- Original source @HeroMainViewHeroItem.lua, lines 321-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:SwitchClickAnimWidgetsVisibility]
HeroMainViewHeroItem.SwitchClickAnimWidgetsVisibility = function(self, bVisible)
  local imgU = self:Wnd("DFImage_U", UIImage)
  local imgR = self:Wnd("DFImage_R", UIImage)
  local imgL = self:Wnd("DFImage_L", UIImage)
  local imgD = self:Wnd("DFImage_D", UIImage)
  local imgHover = self:Wnd("wtHover", UIImage)
  if imgU then
    if bVisible then
      imgU:SelfHitTestInvisible()
    else
      imgU:Collapsed()
    end
  end
  if imgR then
    if bVisible then
      imgR:SelfHitTestInvisible()
    else
      imgR:Collapsed()
    end
  end
  if imgL then
    if bVisible then
      imgL:SelfHitTestInvisible()
    else
      imgL:Collapsed()
    end
  end
  if imgD then
    if bVisible then
      imgD:SelfHitTestInvisible()
    else
      imgD:Collapsed()
    end
  end
  if imgHover then
    if bVisible then
      imgHover:SelfHitTestInvisible()
    else
      imgHover:Collapsed()
    end
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 365-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:SetIsSelected]
HeroMainViewHeroItem.SetIsSelected = function(self, bSelected)
  if bSelected then
    self._wtSelectImg:SetVisibility(ESlateVisibility.HitTestInvisible)
    self._wtCompSelected:SelfHitTestInvisible()
    self._wtCompSelected:PlayWidgetAnim(self._wtCompSelected.selected)
    self:_StopWidgetAnim(self._wtUnclickAnimName)
    self:_PlayWidgetAnimAt(self._wtClickAnimName, 0)
  else
    self._wtSelectImg:SetVisibility(ESlateVisibility.Collapsed)
    self._wtCompSelected:StopWidgetAnim(self._wtCompSelected.selected)
    self._wtCompSelected:Collapsed()
    self:_StopWidgetAnim(self._wtClickAnimName)
    self:_PlayWidgetAnimAt(self._wtUnclickAnimName, 0)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 383-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_OnMouseLeave]
HeroMainViewHeroItem.OnMouseLeave = function(self, _, _)
  if DFHD_LUA == 1 then
    if self._fLeaveCallback and not self._isHide then
      self._fLeaveCallback(self)
    end
    self:PlayWidgetAnimAt(self.HoverAni, self.HoverAni:GetEndTime())
    self:PlayWidgetAnim(self.UnhoverAni)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 402-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:InitData]
HeroMainViewHeroItem.InitData = function(self, data, bNotShowReddot)
  self._heroId = data.heroId
  self._insId = data.insId
  self._fCallback = data.fCallback
  self._fHoverCallback = data.fHoverCallback
  self._fEnterCallback = data.fEnterCallback
  self._fLeaveCallback = data.fLeaveCallback
  self._fRightButtonCallback = data.fRightButtonCallback
  self._itemIndex = data.index
  self._useSelectColor = data.useSelectColor
  self._bNotShowReddot = bNotShowReddot or false
  self._bShowGetMethodTips = data.bShowGetMethodTips or false
  self._bShowRecruitmentInfo = data.bShowRecruitmentInfo or false
  self._bHideArmedForceIcon = data.bHideArmedForceIcon or false
  self:RefreshView()
  self:RegisterReddot()
end

-- Original source @HeroMainViewHeroItem.lua, lines 420-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:InitPlayerIndexWidget]
HeroMainViewHeroItem.InitPlayerIndexWidget = function(self)
end

-- Original source @HeroMainViewHeroItem.lua, lines 424-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:RefreshPlayerIndexDisplay]
HeroMainViewHeroItem.RefreshPlayerIndexDisplay = function(self, playerIdx)
  if not self._wtSOLChallengeFrame then
    return
  end
  if playerIdx < 0 then
    self._wtSOLChallengeFrame:Collapsed()
    return
  end
  self._wtSOLChallengeFrame:SelfHitTestInvisible()
  if self._wtSOLChallengeFrame.SetType then
    self._wtSOLChallengeFrame:SetType(tonumber(playerIdx))
    if self._wtSOLChallengeFrame.idx ~= playerIdx then
      self._wtSOLChallengeFrame.idx = playerIdx
      self._wtSOLChallengeFrame:PlayWidgetAnim(self._wtSOLChallengeFrame.WBP_SOLChallenge_Number_in)
    end
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 441-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:RegisterReddot]
HeroMainViewHeroItem.RegisterReddot = function(self)
  if not self.reddot and not self._bNotShowReddot and self._heroId then
    local heroTakeRewardKey = string.format("CanTakeRewards_Hero%s", self._heroId)
    local heroTakeRewardData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Hero, heroTakeRewardKey)
    local heroGeneralRedPointKey = string.format("GeneralRedPoint_Hero%s", self._heroId)
    local heroGeneralRedPointData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Hero, heroGeneralRedPointKey)
    local heroCustomizationKey = string.format("NewUnlockCommerceItem_Customization%s", self._heroId)
    local heroCustomizationData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Hero, heroCustomizationKey)
    local validDataList = {}
    if heroFileData then
      table.insert(validDataList, heroFileData)
      loginfo("HeroMainViewHeroItem:RegisterReddot heroFileData=", heroFileData.reddotFlag)
    end
    if heroTakeRewardData then
      table.insert(validDataList, heroTakeRewardData)
      loginfo("HeroMainViewHeroItem:RegisterReddot heroTakeRewardData=", heroTakeRewardData.reddotFlag)
    end
    if heroCustomizationData then
      table.insert(validDataList, heroCustomizationData)
      loginfo("HeroMainViewHeroItem:RegisterReddot heroCustomizationData=", heroCustomizationData.reddotFlag)
    end
    if heroGeneralRedPointData then
      table.insert(validDataList, heroGeneralRedPointData)
      loginfo("HeroMainViewHeroItem:RegisterReddot heroGeneralRedPointData=", heroGeneralRedPointData.reddotFlag)
    end
    if 0 < #validDataList then
      local reddotDataWithStyleList = {}
      local placeOffset = DFHD_LUA == 1 and FVector2D(-1, 17) or FVector2D(-1, 6)
      for _, data in pairs(validDataList) do
        table.insert(reddotDataWithStyleList, {
          reddotData = data,
          reddotStyle = {
            zOrder = 3,
            placeMode = EReddotPlaceMode.Custom,
            placeOffset = placeOffset
          }
        })
      end
      self.reddot = Module.ReddotTrie:RegisterStaticReddotDot(self, reddotDataWithStyleList)
    end
  end
  if self._bNotShowReddot and self.reddot then
    loginfo("self._bNotShowReddot and self.reddot 不显示红点")
    self:UnRegisterReddot()
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 487-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:UnRegisterReddot]
HeroMainViewHeroItem.UnRegisterReddot = function(self)
  if self.reddot then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self.reddot)
    self.reddot = nil
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 494-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:GetIndex]
HeroMainViewHeroItem.GetIndex = function(self)
  return self._itemIndex
end

-- Original source @HeroMainViewHeroItem.lua, lines 498-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:GetHeroId]
HeroMainViewHeroItem.GetHeroId = function(self)
  return self._heroId
end

-- Original source @HeroMainViewHeroItem.lua, lines 502-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:GetInsId]
HeroMainViewHeroItem.GetInsId = function(self)
  return self._insId
end

-- Original source @HeroMainViewHeroItem.lua, lines 506-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:InvokeClick]
HeroMainViewHeroItem.InvokeClick = function(self)
  if self._fCallback then
    self._fCallback(self)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 512-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnUnSelect]
HeroMainViewHeroItem.OnUnSelect = function(self)
  self:SetIsSelected(false)
  self._wtArmedIcon:SetColorAndOpacity(heroSkillColor.unselect)
end

-- Original source @HeroMainViewHeroItem.lua, lines 519-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnSelect]
HeroMainViewHeroItem.OnSelect = function(self)
  self:SetIsSelected(true)
  self._wtArmedIcon:SetColorAndOpacity(heroSkillColor.select)
end

-- Original source @HeroMainViewHeroItem.lua, lines 525-527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnOperated]
HeroMainViewHeroItem.OnOperated = function(self)
  self._wtOperateImage:SetVisibility(ESlateVisibility.Visible)
end

-- Original source @HeroMainViewHeroItem.lua, lines 529-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:OnUnOperated]
HeroMainViewHeroItem.OnUnOperated = function(self)
  self._wtOperateImage:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @HeroMainViewHeroItem.lua, lines 533-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:SetSelectedExpertIcon]
HeroMainViewHeroItem.SetSelectedExpertIcon = function(self, armId)
  self._wtArmedIcon:AsyncSetImagePath(Module.Hero.Config.ExpertIconMapping[armId])
end

-- Original source @HeroMainViewHeroItem.lua, lines 537-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:SetTempLockIcon]
HeroMainViewHeroItem.SetTempLockIcon = function(self, Id)
  self._wtMainContentPanel:Collapsed()
  self._wtTempLockIcon:HitTestInvisible()
  self._wtTempLockIcon:AsyncSetImagePath(Module.Hero.Config.LockHeroIcon[Id])
end

-- Original source @HeroMainViewHeroItem.lua, lines 543-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:PlayHideAnim]
HeroMainViewHeroItem.PlayHideAnim = function(self, time)
  self:StopWidgetAnim(self.WBP_Hero_HeroItem01_in_0)
  Timer.DelayCall(time, function(self)
    self:SetRenderOpacity(1)
    self:SelfHitTestInvisible()
    self:PlayAnimationForward(self.WBP_Hero_HeroItem01_out_0, 1.0, false)
  end, self)
end

-- Original source @HeroMainViewHeroItem.lua, lines 552-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:PlayShowAnim]
HeroMainViewHeroItem.PlayShowAnim = function(self, time)
  self:StopWidgetAnim(self.WBP_Hero_HeroItem01_out_0)
  self:Collapsed()
  Timer.DelayCall(time, function(self)
    self:SetRenderOpacity(1)
    self:SelfHitTestInvisible()
    self:PlayAnimationForward(self.WBP_Hero_HeroItem01_in_0, 1.0, false)
  end, self)
end

-- Original source @HeroMainViewHeroItem.lua, lines 562-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:ToggleLockMask]
HeroMainViewHeroItem.ToggleLockMask = function(self, bLocked)
  if bLocked then
    self._wtUnlockImage:SelfHitTestInvisible()
  else
    self._wtUnlockImage:Collapsed()
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 573-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_GetCybercafeImg]
HeroMainViewHeroItem.GetCybercafeImg = function(reasonType)
  if reasonType == nil or reasonType == EExperienceReasonType.None then
    return
  end
  return "PaperSprite'/Game/UI/UIAtlas/System/Hall/BakedSprite/Hall_Icon_34.Hall_Icon_34'"
end

-- Original source @HeroMainViewHeroItem.lua, lines 582-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:SetInternetBar]
HeroMainViewHeroItem.SetInternetBar = function(self)
  local reason = Server.ExperienceDataServer:GetExDataReasonByItemId(self._heroId)
  loginfo("HeroMainViewHeroItem:SetInternetBar reason ", reason)
  if reason ~= nil and reason ~= EExperienceReasonType.None then
    self._wtCybercafebtn:Visible()
  else
    self._wtCybercafebtn:Collapsed()
  end
  local reasonImgPath = self._GetCybercafeImg(reason)
  if reasonImgPath ~= nil and reasonImgPath ~= "" then
    self._wtCybercafeimg:AsyncSetImagePath(reasonImgPath, true)
    self._wtCybercafeimg:Visible()
  else
    self._wtCybercafeimg:Collapsed()
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 629-707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_ShowHeroGetMethodTips]
HeroMainViewHeroItem.ShowHeroGetMethodTips = function(self)
  if not self._bShowGetMethodTips then
    return
  end
  self:_HideHeroGetMethodTips()
  local showHeroId = self:GetHeroId()
  local bIsUnlock = Server.HeroServer:IsOwningHero(showHeroId)
  local unlockInfos = HeroHelperTool.GetHeroUnlock()
  if bIsUnlock then
    self:_HideHeroGetMethodTips()
    return
  end
  local showTipsContent
  local lastGetType = 999
  local reason = Server.ExperienceDataServer:GetExDataReasonByItemId(self._heroId)
  if reason ~= nil and reason ~= EExperienceReasonType.None then
    local bIsCoffeeNet = reason & EExperienceReasonType.CoffeeNet == EExperienceReasonType.CoffeeNet
    local bIsUniversity = reason & EExperienceReasonType.University == EExperienceReasonType.University
    logwarning("HeroMainViewHeroItem:_ShowHeroGetMethodTips Cybercafe / University Privileges ", self._heroId, " CoffeeNet:", bIsCoffeeNet, " University:", bIsUniversity)
    if bIsCoffeeNet and bIsUniversity then
      showTipsContent = Module.Hero.Config.Loc.HeroUnlockPrivilegesTips
    elseif bIsCoffeeNet then
      showTipsContent = Module.Hero.Config.Loc.HeroUnlockNetbarPrivileges
    elseif bIsUniversity then
      showTipsContent = Module.Hero.Config.Loc.HeroUnlockUniversityPrivileges
    else
      logerror("HeroMainViewHeroItem:_ShowHeroGetMethodTips reason not supported:", reason, self._heroId)
    end
  else
    for _, info in ipairs(unlockInfos or {}) do
      if info.HeroId == tonumber(showHeroId) then
        local Parameter = info.Parameter
        if info.GetType ~= 4 and Parameter and tonumber(Parameter) then
          if info.GetType == 7 and HeroHelperTool.IsRecruitableHero(tonumber(showHeroId)) then
            showTipsContent = info.Name
            break
          end
          if lastGetType > info.GetType then
            if info.GetType == 1 then
              local Goods = Server.StoreServer:GetMallGiftDataByGoodsID(tonumber(Parameter))
              if Goods then
                lastGetType = info.GetType
                showTipsContent = info.Name
              end
            end
            if info.GetType == 3 then
              local isBool = Server.BattlePassServer:IsRewardIDExist(tonumber(showHeroId))
              if isBool then
                lastGetType = info.GetType
                showTipsContent = info.Name
              end
            end
            if info.GetType == 6 then
              local isBool = Server.ActivityServer:CheckActivityExistsByID(tonumber(Parameter))
              if isBool then
                lastGetType = info.GetType
                showTipsContent = info.Name
              end
            end
          end
        end
      end
    end
  end
  if showTipsContent == nil then
    self:_HideHeroGetMethodTips()
  else
    self._tipsHandle = Module.CommonTips:ShowCommonMessagesWithAnchor({
      {textContent = showTipsContent, styleRowId = "C000"}
    }, self._wtDFTipsAnchor)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 709-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_HideHeroGetMethodTips]
HeroMainViewHeroItem.HideHeroGetMethodTips = function(self)
  if self._tipsHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipsHandle, self._wtDFTipsAnchor)
    self._tipsHandle = nil
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 716-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_SetTopBannerContent]
HeroMainViewHeroItem.SetTopBannerContent = function(self, inTopBannerType, inContent)
  if inContent then
    if self._wtCountdown.BP_SetType then
      self._wtCountdown:BP_SetType(inTopBannerType)
    end
    self._wtCountdown:Visible()
    self._wtCountdown:SetTitle(inContent)
    self:_SetCountdownAnchorIfOverFlow()
  else
    self._wtCountdown:Collapsed()
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 730-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_SetCountdownAnchorIfOverFlow]
HeroMainViewHeroItem.SetCountdownAnchorIfOverFlow = function(self)
  if not self._wtCountdown or not self._wtCountdown.DFTextBlock_42 then
    return
  end
  Timer.DelayCall(0.05, function()
    local maxWidth
    if self.GetCachedGeometry then
      local widgetGeometry = self:GetCachedGeometry()
      maxWidth = widgetGeometry and widgetGeometry:GetLocalSize().X
    else
      return
    end
    local nameCompSize
    if self._wtCountdown.GetCachedGeometry then
      local compWidgetGeometry = self._wtCountdown:GetCachedGeometry()
      nameCompSize = compWidgetGeometry and compWidgetGeometry:GetLocalSize().X
    else
      return
    end
    local compSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtCountdown)
    if not compSlot then
      return
    end
    local anchors = compSlot:GetAnchors()
    if maxWidth < nameCompSize then
      anchors.Minimum = self._overflowAnchorMin
      anchors.Maximum = self._overflowAnchorMax
      compSlot:SetAnchors(anchors)
      compSlot:SetOffsets(self._overflowMargin)
      if self._wtCountdown.DFTextBlock_42.SetTextOverflowAutoEllipse then
        self._wtCountdown.DFTextBlock_42:SetTextOverflowAutoEllipse(ETextOverflowPolicy.Ellipsis)
      end
    else
      if self._normalAnchorMin and self._normalAnchorMax and self._normalMargin then
        anchors.Minimum = self._normalAnchorMin
        anchors.Maximum = self._normalAnchorMax
        compSlot:SetAnchors(anchors)
        compSlot:SetOffsets(self._normalMargin)
      end
      if self._wtCountdown.DFTextBlock_42.SetTextOverflowAutoEllipse then
        self._wtCountdown.DFTextBlock_42:SetTextOverflowAutoEllipse(ETextOverflowPolicy.Default)
      end
    end
  end)
end

-- Original source @HeroMainViewHeroItem.lua, lines 783-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_AddAllEvent]
HeroMainViewHeroItem.AddAllEvent = function(self)
  self:AddLuaEvent(Server.HeroServer.Events.evtHeroUnlockNtf, self.RefreshView, self)
end

-- Original source @HeroMainViewHeroItem.lua, lines 788-790.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_RemoveAllEvent]
HeroMainViewHeroItem.RemoveAllEvent = function(self)
  self:RemoveLuaEvent(Server.HeroServer.Events.evtHeroUnlockNtf)
end

-- Original source @HeroMainViewHeroItem.lua, lines 794-800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_SetBorderVisible]
HeroMainViewHeroItem.SetBorderVisible = function(self, bVisible)
  local visibleFlag = bVisible and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed
  for _, wtBorder in ipairs(self._wtBorders) do
    wtBorder:SetVisibility(visibleFlag)
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 804-806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_GetAnimation]
HeroMainViewHeroItem.GetAnimation = function(self, animName)
  return animName and self[animName]
end

-- Original source @HeroMainViewHeroItem.lua, lines 811-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_GetAnimEndTime]
HeroMainViewHeroItem.GetAnimEndTime = function(self, animName)
  local wtAnim = self:_GetAnimation(animName)
  return wtAnim and wtAnim:GetEndTime() or 0
end

-- Original source @HeroMainViewHeroItem.lua, lines 819-826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_PlayWidgetAnimAt]
HeroMainViewHeroItem.PlayWidgetAnimAt = function(self, animName, startTime, ...)
  local wtAnim = self:_GetAnimation(animName)
  if wtAnim then
    self:PlayWidgetAnimAt(wtAnim, startTime, ...)
  else
    logerror("HeroMainViewHeroItem PlayWidgetAnimAt [", tostring(animName), "] no found")
  end
end

-- Original source @HeroMainViewHeroItem.lua, lines 830-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroItem][string:_StopWidgetAnim]
HeroMainViewHeroItem.StopWidgetAnim = function(self, animName)
  local wtAnim = self:_GetAnimation(animName)
  if wtAnim then
    self:StopWidgetAnim(wtAnim)
  else
    logerror("HeroMainViewHeroItem StopWidgetAnim [", tostring(animName), "] no found")
  end
end

return HeroMainViewHeroItem
