-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.UI.Moss.ActivityFinalRewardView
-- Debug source: @ActivityFinalRewardView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ActivityModule/UI/Moss/ActivityFinalRewardView.lua
-- Native chunk: module_bytecode/000166_ActivityFinalRewardView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMWeaponAssembly)
local ActivityFinalRewardView = ui("ActivityFinalRewardView")
local ActivityLogic = require("DFM.Business.Module.ActivityModule.Logic.ActivityLogic")
local ActivityConfig = require("DFM.Business.Module.ActivityModule.ActivityConfig")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local IVCommonItemTemplate = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate")
local Promise = require("DFM.Business.DataStruct.Common.Base.Promise")
local Functional = require("DFM.Business.DataStruct.Common.Base.Functional")
local Safe = require("DFM.Business.DataStruct.Common.Base.Safe")
local Config = Module.Activity.Config

function ActivityFinalRewardView:Ctor()
  self._type = 0
  self._index = 0
  self._currencyNum = 0
  self._maxRewardNum = 0
  self._useCDNDefaultPrefix = true
  self._wtMaxRewardIcon = self:Wnd("WBP_CommonItemTemplate", IVCommonItemTemplate)
  self._wtSelected = self:Wnd("WBP_SlotCompSelected_32", UIWidgetBase)
  self._wtMaxRewardImg = self:Wnd("DFCDNImage_100", DFCDNImage)
  self._wtMaxRewardTxt = self:Wnd("DFTextBlock_357", UITextBlock)
  self._wtMaxReceivemask = self:Wnd("WBP_SlotCompGet", UIWidgetBase)
  self._wtMaxCouldReceivemask = self:Wnd("DFImage_375", UIImage)
  self._wtDescRewardTxt = self:Wnd("DFTextBlock_48", UITextBlock)
  self._wtMaxReWardNumTxt = self:Wnd("DFTextBlock_128", UITextBlock)
  local fClickIcon = CreateCallBack(self._OnMaxRewardbtnClick, self)
  self._wtMaxRewardIcon:BindCustomOnClicked(fClickIcon)
  self._wtRewardPanel = self:Wnd("DFCanvasPanel_133", UIWidgetBase)
  self._wtRewardBtn = self:Wnd("Button_64", UIButton)
  self._wtRewardBtn:Event("OnClicked", self._OnClickedClick, self)
  self._wtRewardImg = self:Wnd("DFImage_104", UIImage)
  self._wtPickRewardButton = self:Wnd("WBP_CommonIconButton", DFCommonButtonOnly)
  self._wtPickRewardButton:Event("OnClicked", self.OnPickRewardButtonClicked, self)
  self._wtPickRewardButton.wtCommonBtn.ButtonInternal:SetCppValue("IsFocusable", false)
  self._wtPickRewardButtonDarkenBgImg = self:Wnd("DFImage_256", UIImage)
  self._wtPickRewardButton:Collapsed()
  self._wtPickRewardButtonDarkenBgImg:Collapsed()
  self._wtAinmEffect = self:Wnd("CanvasPanel_2", UIWidgetBase)
  self._activityTag = EActivityTag.NONE
  self._bForceUseCustomCallback = false
end

function ActivityFinalRewardView:OnHideBegin()
  self._callBackFunc = nil
end

function ActivityFinalRewardView:_OnInitItemData(propID)
  local itemData = ItemBase:New(propID)
  local weaponFeature = itemData:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    local weaponDescription = WeaponHelperTool.GetWeaponDescriptionFromSkinID(propID)
    local propinfo = WeaponAssemblyTool.Desc_To_PropInfo(weaponDescription)
    itemData:SetRawPropInfo(propinfo)
    self._bWeapon = true
  else
    self._bWeapon = false
  end
  return itemData
end

function ActivityFinalRewardView:_OnInitRewardIcon(itemData)
  self._wtMaxRewardIcon:Visible()
  self._wtMaxRewardIcon:InitItem(itemData)
end

function ActivityFinalRewardView:_OnSetCDNImage(bShow, imgUrl)
  if bShow then
    local backImg = imgUrl
    if self._useCDNDefaultPrefix then
      backImg = ActivityLogic.GetActivityCDNUrl(backImg)
    end
    self._wtMaxRewardImg:SetCDNImage(backImg, false, Module.CDNIcon.Config.ECdnTagEnum.Activity)
    self._wtMaxRewardImg:SelfHitTestInvisible()
  else
    self._wtMaxRewardImg:Collapsed()
  end
end

function ActivityFinalRewardView:_OnSetRewardTxt(text, currencyID)
  if not text then
    self._wtMaxRewardTxt:Collapsed()
    return
  end
  local bShow = true
  local textStr = tostring(text)
  local numText = tonumber(text)
  if numText and numText <= 1 then
    bShow = false
  end
  if bShow then
    if currencyID then
      local currencyRichTxtID = Module.Currency:GetRichTxtImgByItemId(currencyID)
      if currencyRichTxtID and currencyRichTxtID ~= "" then
        textStr = string.format("<dfmrichtext type=\"img\" id=\"%s\"/>%s", currencyRichTxtID, textStr)
      end
    end
    self._wtMaxRewardTxt:SelfHitTestInvisible()
    self._wtMaxRewardTxt:SetText(textStr)
  else
    self._wtMaxRewardTxt:Collapsed()
  end
end

function ActivityFinalRewardView:_OnSetCouldReceiveMask(bShow)
  if bShow then
    self._wtAinmEffect:SelfHitTestInvisible()
    self._wtMaxCouldReceivemask:SelfHitTestInvisible()
    self:PlayAnimation(self.WBP_Activity_FinalReward_kelingqu_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, true)
  else
    self._wtAinmEffect:Collapsed()
    self._wtMaxCouldReceivemask:Collapsed()
    self:StopAnimation(self.WBP_Activity_FinalReward_kelingqu_loop)
  end
end

function ActivityFinalRewardView:_OnSetReceiveMask(bShow)
  if bShow then
    self:SetReceive(true)
  else
    self:SetReceive(false)
  end
end

function ActivityFinalRewardView:RefreshMaxIcon(activityID, currencyNum)
  self._type = 0
  self._activityID = activityID
  local milestonesReward = Server.ActivityServer:GetMilestonesRewardByIDAndTag(self._activityID, self._activityTag)
  if not milestonesReward then
    return
  end
  self._currencyNum = currencyNum or Server.ActivityServer:GetActivityInfoByActivityID(self._activityID).currency_num
  self._currencyNum = self._currencyNum or 0
  local idx = #milestonesReward
  self._index = idx
  local choiceInfo = Server.ActivityServer:GetMilestoneFinalRewardChoiceInfo(milestonesReward)
  if not choiceInfo then
    local itemID = Safe.SafeGetter(milestonesReward, {
      idx,
      "prop",
      1,
      "prop",
      "id"
    })
    if not itemID then
      return
    end
    self:_DoUpdate(itemID, milestonesReward[idx].image, milestonesReward[idx].currency_num, milestonesReward[idx].prop[1].received, self._currencyNum >= milestonesReward[idx].currency_num, milestonesReward[idx].prop[1].prop.num, false)
  else
    loginfo("[ActivityFinalRewardView] Choosable milestone: propID = ", choiceInfo.selectedProp)
    local selectedAward = choiceInfo.selectedAward
    if not selectedAward then
      return
    end
    self._choiceIdx = selectedAward.awardIdx
    self:_DoUpdate(selectedAward.item.id, selectedAward.awardInfo.image, milestonesReward[idx].currency_num, selectedAward.awardInfo.received, self._currencyNum >= milestonesReward[idx].currency_num, selectedAward.item.num, true)
  end
end

function ActivityFinalRewardView:UpdateMilestoneReward(activityID, index, item, imageURL, currency, received, canReceive, cnt, choosable)
  self._type = 0
  self._activityID = activityID
  self._index = index
  self:_DoUpdate(item, imageURL, currency, received, canReceive, cnt, choosable)
end

function ActivityFinalRewardView:_DoUpdate(item, imageURL, currency, received, canReceive, cnt, choosable)
  cnt = cnt or 1
  currency = currency or 0
  local itemData = self:_OnInitItemData(item)
  self:_OnInitRewardIcon(itemData)
  if imageURL and imageURL ~= "" then
    self:_OnSetCDNImage(true, imageURL)
  else
    self:_OnSetCDNImage(false)
  end
  self._maxRewardNum = currency
  self:_OnSetRewardTxt(self._maxRewardNum)
  self._bReceive = canReceive and not received
  self:_OnSetCouldReceiveMask(self._bReceive)
  self:_OnSetReceiveMask(received)
  self:_SetMaxReWardNum(cnt)
  if received or not choosable then
    self._wtPickRewardButton:Collapsed()
    self._wtPickRewardButtonDarkenBgImg:Collapsed()
  else
    self._wtPickRewardButton:Visible()
    self._wtPickRewardButtonDarkenBgImg:SelfHitTestInvisible()
  end
end

function ActivityFinalRewardView:_SetMaxReWardNum(num)
  if self._wtMaxReWardNumTxt == nil then
    return
  end
  if num and type(num) == "number" and 1 < num then
    local str = string.format(Module.Activity.Config.Loc.CurrencyMaxNum, num)
    self._wtMaxReWardNumTxt:SetText(str)
    self:ShowReWardNum(true)
  else
    self:ShowReWardNum(false)
  end
end

function ActivityFinalRewardView:ShowReWardNum(isBool)
  if self._wtMaxReWardNumTxt == nil then
    return
  end
  if isBool then
    self._wtMaxReWardNumTxt:SetVisibility(ESlateVisibility.HitTestSelfOnly)
  else
    self._wtMaxReWardNumTxt:Collapsed()
  end
end

function ActivityFinalRewardView:RefreshIsolateMaxIcon(activityID, finalAward, bCouldReceive)
  self._type = 1
  self._activityID = activityID
  self._noviceType = 0
  self._bReceive = false
  if finalAward and finalAward.prop and finalAward.prop.id then
    local itemData = self:_OnInitItemData(finalAward.prop.id)
    self:_OnInitRewardIcon(itemData)
    if finalAward.image and finalAward.image ~= "" then
      self:_OnSetCDNImage(true, finalAward.image)
    else
      self:_OnSetCDNImage(false)
    end
    if self._bWeapon then
      self:_OnSetRewardTxt()
    else
      local maxRewardNum = finalAward.prop.num or 0
      self:_OnSetRewardTxt(maxRewardNum, finalAward.prop.id)
    end
    self._bReceive = bCouldReceive and not finalAward.received
    self:_OnSetCouldReceiveMask(self._bReceive)
    self:_OnSetReceiveMask(finalAward.received)
  end
end

function ActivityFinalRewardView:RefreshNoviceMaxIcon(activityID, finalAward, bCouldReceive)
  self._type = 1
  self._activityID = activityID
  self._noviceType = 0
  self._bReceive = false
  if finalAward then
    self._noviceType = finalAward.final_award_type
    if finalAward.final_award and finalAward.final_award.prop and finalAward.final_award.prop.id then
      local itemData = self:_OnInitItemData(finalAward.final_award.prop.id)
      self:_OnInitRewardIcon(itemData)
      if finalAward.image and finalAward.image ~= "" then
        self:_OnSetCDNImage(true, finalAward.image)
      else
        self:_OnSetCDNImage(false)
      end
      if self._bWeapon then
        self:_OnSetRewardTxt()
      else
        local maxRewardNum = finalAward.final_award.prop.num or 0
        self:_OnSetRewardTxt(maxRewardNum, finalAward.final_award.prop.id)
      end
      self._bReceive = bCouldReceive and not finalAward.final_award.received
      self:_OnSetCouldReceiveMask(self._bReceive)
      self:_OnSetReceiveMask(finalAward.final_award.received)
    end
  end
end

function ActivityFinalRewardView:RefreshRoleSurveyMaxIcon(activityID, finalAward, bCouldReceive, desc)
  self._type = 1
  self._activityID = activityID
  self._noviceType = 0
  self._bReceive = false
  if finalAward and finalAward.prop and finalAward.prop.id then
    local itemData = self:_OnInitItemData(finalAward.prop.id)
    self:_OnInitRewardIcon(itemData)
    if finalAward.image and finalAward.image ~= "" then
      self:_OnSetCDNImage(true, finalAward.image)
    else
      self:_OnSetCDNImage(false)
    end
    if self._bWeapon then
      self:_OnSetRewardTxt()
      self:_SetMaxReWardNum()
    else
      local maxRewardNum = finalAward.prop.num or 0
      self:_SetMaxReWardNum(maxRewardNum)
      self:_OnSetRewardTxt()
    end
    self._wtDescRewardTxt:SetText(desc)
    self._bReceive = bCouldReceive and not finalAward.received
    self:_OnSetCouldReceiveMask(self._bReceive)
    self:_OnSetReceiveMask(finalAward.received)
  end
end

function ActivityFinalRewardView:SetCallBack(func, caller)
  self._callBackFunc = SafeCallBack(func, caller)
end

function ActivityFinalRewardView:SetPostReceiveCallback(func)
  self._fPostReceiveCallback = func
end

function ActivityFinalRewardView:_OnMaxRewardbtnClick()
  if self._bForceUseCustomCallback and self._callBackFunc ~= nil then
    loginfo("ActivityFinalRewardView:_OnMaxRewardbtnClick force use custom callback")
    self._callBackFunc(self._index)
    return
  end
  if Module.ItemDetail:GetItemDetailPanelUIIns() then
    self._wtSelected:Collapsed()
  elseif self._bReceive then
    if self._callBackFunc then
      self._callBackFunc(self._index)
      return
    end
    if self._type == 0 then
      Server.ActivityServer:SendActivityReceiveMilestoneAwardReq(self._activityID, self._index, self._fPostReceiveCallback)
    elseif self._type == 1 then
      Server.ActivityServer:SendActivityReceiveFinalAwardReq(self._activityID, self._noviceType, self._fPostReceiveCallback)
    end
  elseif self._wtMaxRewardIcon then
    local itemData = self._wtMaxRewardIcon.item
    if itemData then
      ActivityLogic.ShowItemDetail3D(ActivityLogic.GetWeaponSkinItem({
        id = itemData.id
      }), self._wtMaxRewardIcon)
    end
  end
end

function ActivityFinalRewardView:SetActivityTag(tag)
  self._activityTag = tag
end

function ActivityFinalRewardView:SetReceiveLoopAnim(bShow)
  self:_OnSetCouldReceiveMask(bShow)
end

function ActivityFinalRewardView:SetMaxRewardTxt(textStr)
  ActivityLogic.SetTextBlock(self._wtMaxRewardTxt, textStr)
end

function ActivityFinalRewardView:SetDetailsIcon(path)
  self._wtPickRewardButton:AsyncSetImageIconPathAllState(path or "", true)
  self._wtPickRewardButton:SetIsShowIcon(true)
  self._wtPickRewardButton:Visible()
end

function ActivityFinalRewardView:GetDetailsBtn()
  return self._wtPickRewardButton
end

function ActivityFinalRewardView:InitItemRewardIcon(itemData)
  self:_RetSetUIVisible()
  self._wtMaxRewardIcon:Visible()
  self._wtMaxRewardIcon:InitItem(itemData)
end

function ActivityFinalRewardView:SetItemRewardFunc(func, caller)
  self._wtMaxRewardIcon:Visible()
  self._wtMaxRewardIcon:UnBindCustomOnClicked()
  local fClickIcon = CreateCallBack(func, caller)
  self._wtMaxRewardIcon:BindCustomOnClicked(fClickIcon)
end

function ActivityFinalRewardView:SetRewardIcon(path)
  self:_RetSetUIVisible()
  if path then
    self._wtRewardImg:AsyncSetImagePath(path, true)
    self._wtRewardImg:SelfHitTestInvisible()
  else
    self._wtRewardImg:Collapsed()
  end
end

function ActivityFinalRewardView:PlayAvailableAnim(bShow)
  self:_OnSetCouldReceiveMask(bShow)
end

function ActivityFinalRewardView:SetCDNIcon(bShow, cdn)
  self:_RetSetUIVisible()
  self:_OnSetCDNImage(bShow, cdn or "")
end

function ActivityFinalRewardView:SetRewardFunc(func, caller)
  self._wtRewardBtn:RemoveEvent("OnClicked")
  self._wtRewardBtn:Event("OnClicked", func, caller)
  self._wtRewardBtn:Visible()
  self._wtRewardPanel:SelfHitTestInvisible()
end

function ActivityFinalRewardView:SetDetailsFunc(func, caller)
  self._wtPickRewardButton:RemoveEvent("OnClicked")
  self._wtPickRewardButton:Event("OnClicked", func, caller)
  self._wtPickRewardButton:Visible()
end

function ActivityFinalRewardView:_OnClickedClick()
  Config.evtActivitySubBetweenInteractive:Invoke(self._activityID, EActSubInteractive.Item, self._index, self._data)
end

function ActivityFinalRewardView:_RetSetUIVisible()
  ActivityLogic.SetUIVisible(self._wtMaxRewardIcon, false)
  ActivityLogic.SetUIVisible(self._wtSelected, false)
  ActivityLogic.SetUIVisible(self._wtMaxRewardImg, false)
  ActivityLogic.SetUIVisible(self._wtMaxRewardTxt, false)
  ActivityLogic.SetUIVisible(self._wtMaxReceivemask, false)
  ActivityLogic.SetUIVisible(self._wtDescRewardTxt, false)
  ActivityLogic.SetUIVisible(self._wtMaxReWardNumTxt, false)
  ActivityLogic.SetUIVisible(self._wtRewardBtn, false)
  ActivityLogic.SetUIVisible(self._wtRewardImg, false)
  ActivityLogic.SetUIVisible(self._wtAinmEffect, false)
end

function ActivityFinalRewardView:InitMaxReward(activityID, index, data)
  self:_RetSetUIVisible()
  self._activityID = activityID
  self._index = index
  self._data = data
  if data == nil then
    return
  end
  ActivityLogic.SetUIVisible(self._wtRewardBtn, true, 1)
  ActivityLogic.SetUIVisible(self._wtRewardImg, true)
  if data.url then
    ActivityLogic.SetImgByPath(self._wtRewardImg, data.url)
  end
end

function ActivityFinalRewardView:SetMaxRewardWhiteFrame(isBool)
  ActivityLogic.SetUIVisible(self._wtSelected, isBool)
end

function ActivityFinalRewardView:SetMaxRewardGet(isBool)
  ActivityLogic.SetUIVisible(self._wtMaxReceivemask, isBool)
end

function ActivityFinalRewardView:SetMaxRewardReddot(isBool)
  if self._wtBtnReddot == nil then
    self._wtBtnReddot = Module.ReddotTrie:CreateReddotIns(self._wtRewardPanel)
  end
  if self._wtBtnReddot and isBool ~= nil then
    if isBool then
      self._wtBtnReddot:SetReddotVisible(true, EReddotType.Normal)
    else
      self._wtBtnReddot:SetReddotVisible(false)
    end
  end
end

function ActivityFinalRewardView:OnClose()
  if self._wtBtnReddot then
    self._wtBtnReddot:SetReddotVisible(false)
  end
  self._wtBtnReddot = nil
end

function ActivityFinalRewardView:OnPickRewardButtonClicked()
  local activityInfo = Server.ActivityServer.AllActivityInfos[self._activityID]
  if not activityInfo then
    return
  end
  if activityInfo.return_info.type > 0 then
    local PlayerReturnStatistics = require("DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics")
    PlayerReturnStatistics:LogMilestonePickRewardPopOpened()
  end
  local choiceInfo = Server.ActivityServer:GetMilestoneFinalRewardChoiceInfo(activityInfo.milestone_award)
  if choiceInfo then
    local function OnHighFrequency()
      Module.CommonTips:ShowSimpleTip(ActivityConfig.Loc.HighFrequency)
      
      return Promise.NewRejected()
    end
    
    local fSelect = CreateCallBack(Functional.HighFrequencyFilter(self.TryPickReward, 0.3, OnHighFrequency), self)
    Facade.UIManager:AsyncShowUI(UIName2ID.ActivityPickRewardPop, nil, nil, self._activityID, choiceInfo, fSelect)
  end
end

function ActivityFinalRewardView:TryPickReward(selPropID)
  local promise = Promise.New()
  
  local function OnPickRewardRes(self, res)
    if res.result ~= 0 then
      promise:Reject()
      return
    end
    self:RefreshMaxIcon(self._activityID)
    promise:Resolve()
  end
  
  Server.ActivityServer:SendSelectFinalMilestoneAwardReq(self._activityID, selPropID, CreateCallBack(OnPickRewardRes, self))
  return promise
end

function ActivityFinalRewardView:SetUseCDNDefaultPrefix(bEnable)
  self._useCDNDefaultPrefix = setdefault(bEnable, true)
end

function ActivityFinalRewardView:SetForceUseCustomCallback(bEnable)
  self._bForceUseCustomCallback = setdefault(bEnable, false)
end

return ActivityFinalRewardView
