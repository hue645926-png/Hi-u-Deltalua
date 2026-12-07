-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.UI.Milestone.ActivityGrowthRewardList
-- Debug source: @ActivityGrowthRewardList.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ActivityModule/UI/Milestone/ActivityGrowthRewardList.lua
-- Native chunk: module_bytecode/000162_ActivityGrowthRewardList.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMActivity)
local ActivityGrowthRewardList = ui("ActivityGrowthRewardList")
local ActivityLogic = require("DFM.Business.Module.ActivityModule.Logic.ActivityLogic")
local CommonWidgetConfig = require("DFM.Business.Module.CommonWidgetModule.CommonWidgetConfig")
local EComp = CommonWidgetConfig.EIVWarehouseTempComponent
local EIVSlotPos = CommonWidgetConfig.EIVSlotPos
local EIVCompOrder = CommonWidgetConfig.EIVCompOrder
local IVCommonItemTemplate = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local FMargin = import("Margin")
local KEY_REWARD_MARK_ICON = "PaperSprite'/Game/UI/UIAtlas/System/SOLChallenge/BakedSprite/SOLChallenge_Icon_01.SOLChallenge_Icon_01'"
local Config = Module.Activity.Config

function ActivityGrowthRewardList:Ctor()
  self._activity = 0
  self._index = 0
  self._currencyNum = 0
  self._bReceived = false
  if IsHD() then
    local wtDFButton = self:Wnd("DFButton_0", UIButton)
    if wtDFButton then
      wtDFButton:SetCppValue("IsFocusable", false)
    end
  end
  self._wtStartImg = self:Wnd("PlatformPaddingBox_1", UIWidgetBase)
  self._rewardBarforward = self:Wnd("DFProgressBar", UIProgressBar)
  self._rewardBarnext = self:Wnd("DFProgressBar_145", UIProgressBar)
  self._wtRewardtxt = self:Wnd("DFTextBlock_59", UITextBlock)
  self._wtChoosemask = self:Wnd("WBP_SlotCompSelected_32", UIWidgetBase)
  self._wtRewardedMask = self:Wnd("WBP_SlotCompGet", UIWidgetBase)
  self._activityTag = EActivityTag.NONE
  self._wtItemBox = self:Wnd("DFHorizontalBox_128", UIWidgetBase)
  self._fMargin = nil
end

function ActivityGrowthRewardList:OnShowBegin()
  self:_AddEventListener(true)
end

function ActivityGrowthRewardList:OnHideBegin()
  self:_AddEventListener(false)
end

function ActivityGrowthRewardList:RefreshItemWidget(index, activityID, currencyNum, func)
  self._activity = activityID
  self._index = index
  self._callBackFunc = func
  local milestonesReward = Server.ActivityServer:GetMilestonesRewardByIDAndTag(activityID, self._activityTag)
  if milestonesReward == nil or milestonesReward[index] == nil then
    return
  end
  if currencyNum and type(currencyNum) == "number" then
    self._currencyNum = currencyNum
  else
    local activityInfo = Server.ActivityServer:GetActivityInfoByActivityIDAndTag(activityID, self._activityTag)
    if activityInfo == nil then
      return
    end
    self._currencyNum = activityInfo.currency_num or 0
  end
  local currencyPercentNum = 0
  local milestones = milestonesReward[index]
  self._rewardNum = milestones.currency_num or 0
  self._rewardBarforward:SetPercent(0)
  self._rewardBarnext:SetPercent(0)
  self._rewardBarnext:SelfHitTestInvisible()
  self._wtStartImg:Collapsed()
  if index == 1 then
    local rewardNum = 0
    if milestonesReward[index + 1] then
      rewardNum = (milestonesReward[index + 1].currency_num - self._rewardNum) / 2 + milestonesReward[index + 1].currency_num
    end
    if self._currencyNum < self._rewardNum and self._rewardNum ~= 0 then
      currencyPercentNum = self._currencyNum / self._rewardNum
      self._rewardBarforward:SetPercent(currencyPercentNum)
      self._rewardBarnext:SetPercent(0)
    elseif self._currencyNum >= self._rewardNum and self._rewardNum ~= 0 and rewardNum > self._currencyNum then
      self._rewardBarforward:SetPercent(1)
      if rewardNum ~= 0 then
        local newCurrencyNum = self._currencyNum - milestonesReward[index].currency_num
        local newRewardNum = (milestonesReward[index + 1].currency_num - milestonesReward[index].currency_num) / 2
        currencyPercentNum = newCurrencyNum / newRewardNum
        self._rewardBarnext:SetPercent(currencyPercentNum)
      end
    elseif self._currencyNum >= self._rewardNum and self._rewardNum ~= 0 and rewardNum <= self._currencyNum then
      self._rewardBarforward:SetPercent(1)
      self._rewardBarnext:SetPercent(1)
    end
    self._wtStartImg:SelfHitTestInvisible()
  elseif index == #milestonesReward then
    self._rewardBarnext:Collapsed()
    local rewardNum2 = (milestonesReward[index].currency_num - milestonesReward[index - 1].currency_num) / 2 + milestonesReward[index - 1].currency_num
    if rewardNum2 < self._currencyNum and self._currencyNum < self._rewardNum then
      local newCurrencyNum = self._currencyNum - rewardNum2
      local newRewardNum = (milestonesReward[index].currency_num - milestonesReward[index - 1].currency_num) / 2
      currencyPercentNum = newCurrencyNum / newRewardNum
      self._rewardBarforward:SetPercent(currencyPercentNum)
    elseif self._currencyNum >= self._rewardNum then
      self._rewardBarforward:SetPercent(1)
    end
  else
    local rewardNum2 = (milestonesReward[index].currency_num - milestonesReward[index - 1].currency_num) / 2 + milestonesReward[index - 1].currency_num
    if rewardNum2 <= self._currencyNum and self._currencyNum < self._rewardNum then
      local newCurrencyNum = self._currencyNum - rewardNum2
      local newRewardNum = (milestonesReward[index].currency_num - milestonesReward[index - 1].currency_num) / 2
      currencyPercentNum = newCurrencyNum / newRewardNum
      self._rewardBarforward:SetPercent(currencyPercentNum)
    elseif self._currencyNum >= self._rewardNum then
      self._rewardBarforward:SetPercent(1)
      local newCurrencyNum = self._currencyNum - milestonesReward[index].currency_num
      local newRewardNum = (milestonesReward[index + 1].currency_num - milestonesReward[index].currency_num) / 2
      currencyPercentNum = newCurrencyNum / newRewardNum
      self._rewardBarnext:SetPercent(currencyPercentNum)
    end
  end
  self._wtRewardtxt:SetText(tostring(self._rewardNum))
  self._bReceived = milestonesReward[index].prop and milestonesReward[index].prop[1] and milestonesReward[index].prop[1].received or false
  self:_CreateItem(-1)
  self._list = {}
  if milestonesReward[index] then
    self._list = milestonesReward[index].prop or {}
  end
  self._childs = {}
  for childIndex, items in ipairs(self._list or {}) do
    local itemView = self:_CreateItem(1, childIndex)
    if itemView then
      self._childs[childIndex] = itemView
      local itemData = ActivityLogic.GetWeaponSkinItem(items.prop)
      if IsHD() then
        if self._gamepadCallback then
          self._gamepadCallback(itemView)
        end
        itemView:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.CommonViewItemViewB)
        itemView:SetRootSize(256, 256)
      else
        itemView:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.CommonViewItemViewC)
        itemView:SetRootSize(192, 192)
      end
      if itemData then
        itemView:InitItem(itemData)
      end
      ActivityLogic.AddComponent(itemView, UIName2ID.IVGetMaskComponent, self._bReceived)
      if self._enableKeyRewardMark then
        if self._showKeyRewardMark then
          local topRightComp = itemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopRight, EIVCompOrder.Order1)
          if topRightComp then
            topRightComp:ShowIconOnly(KEY_REWARD_MARK_ICON)
            topRightComp:SetTextStyle(1)
          end
          itemView:EnableComponent(EComp.TopRightIconText, true)
        else
          itemView:EnableComponent(EComp.TopRightIconText, false)
        end
      end
      if not WidgetUtil.IsGamepad() then
        ActivityLogic.AddComponent(itemView, UIName2ID.IVItemSelectedComponent, self._index == self._curIndex and childIndex == self._curchildIndex)
      end
      if 1 < childIndex then
        self:SetItemPadding(itemView)
      end
      itemView:BindCustomOnClicked(CreateCallBack(self._OnRewardbtnClick, self, childIndex))
    end
  end
  if self._currencyNum >= self._rewardNum and not self._bReceived then
    self:SetReceived(false)
    self:SetStyle(true)
    self:PlayAnimation(self.WBP_Activity_MilestonePrizes_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, true)
  else
    self:SetStyle(false)
    self:SetReceived(self._bReceived)
    self:StopAnimation(self.WBP_Activity_MilestonePrizes_loop)
  end
  self:SetReceiveIcon(false)
  if self._currencyNum ~= 0 and self._currencyNum >= self._rewardNum and (index == #milestonesReward or self._currencyNum < milestonesReward[index + 1].currency_num) then
    self:SetReceiveIcon(true)
  end
end

function ActivityGrowthRewardList:BindGamepadFunc(gamepadCallback)
  self._gamepadCallback = gamepadCallback
end

function ActivityGrowthRewardList:_OnRewardbtnClick(childIndex)
  if self._currencyNum >= self._rewardNum and not self._bReceived then
    if self._callBackFunc then
      self._callBackFunc(self._index)
      return
    end
    Server.ActivityServer:SendActivityReceiveMilestoneAwardReq(self._activity, self._index)
  else
    Config.evtActivitySubBetweenInteractive:Invoke(self._activity, EActSubInteractive.Item, self._index, childIndex)
  end
end

function ActivityGrowthRewardList:_AddEventListener(isAdd)
  if isAdd then
    self:AddLuaEvent(Config.evtActivitySubBetweenInteractive, self._OnSubBetweenInteractive, self)
    self:AddLuaEvent(Module.ItemDetail.Config.evtItemDetailPanelClosed, self._OnItemDetailPanelClosed, self)
  else
    self:RemoveAllLuaEvent()
  end
end

function ActivityGrowthRewardList:_OnItemDetailPanelClosed(itemData)
  self:_OnSubBetweenInteractive(self._activity, EActSubInteractive.Item)
end

function ActivityGrowthRewardList:_OnSubBetweenInteractive(activityID, itemType, index, childIndex)
  if self._activity == activityID and itemType == EActSubInteractive.Item then
    local function func()
      self._curIndex = index
      
      self._curchildIndex = childIndex
    end
    
    if index and childIndex then
      func()
    else
      local itemDetailUi = Module.ItemDetail:GetMainPanelHandle()
      func()
    end
    for key, value in pairs(self._childs or {}) do
      self:SetFramItemView(value, self._index == index and key == childIndex)
    end
  end
end

function ActivityGrowthRewardList:_AddMouseButtonUp(isAdd)
  local gamelnst = GetGameInstance()
  if gamelnst then
    if self._handle then
      UDFMGameHudDelegates.Get(gamelnst).OnHandleMouseButtonUpEvent:Remove(self._handle)
      self._handle = nil
    end
    if isAdd then
      self._handle = UDFMGameHudDelegates.Get(gamelnst).OnHandleMouseButtonUpEvent:Add(self._OnMouseButtonUpClick, self)
    end
  end
end

function ActivityGrowthRewardList:_OnMouseButtonUpClick(mouseEvent)
  if mouseEvent then
    local sceenPos = mouseEvent:GetScreenSpacePosition()
    for key, value in pairs(self._childs or {}) do
      if value then
        local geometry = value:GetCachedGeometry()
        if geometry and sceenPos then
          local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
          if isUnder then
            return
          end
        end
      end
    end
    
    local function func()
      local itemDetailUi = Module.ItemDetail:GetMainPanelHandle()
      if itemDetailUi == nil then
        self:_OnSubBetweenInteractive(self._activity, EActSubInteractive.Item)
      end
    end
    
    Timer.DelayCall(0, func, self)
  end
end

function ActivityGrowthRewardList:SetFramItemView(itemView, isBool)
  if isBool then
    local status = ActivityLogic.ShowItemDetail3D(itemView and itemView.item, itemView)
    if status == EActivityShowItemDetailResult.Detail3D then
      ActivityLogic.AddComponent(itemView, UIName2ID.IVItemSelectedComponent, false)
    elseif status == EActivityShowItemDetailResult.DetailPop then
      ActivityLogic.AddComponent(itemView, UIName2ID.IVItemSelectedComponent, true)
    end
  else
    ActivityLogic.AddComponent(itemView, UIName2ID.IVItemSelectedComponent, false)
  end
end

function ActivityGrowthRewardList:SetActivityTag(tag)
  self._activityTag = tag
end

function ActivityGrowthRewardList:GetFirstChildItem()
  if self._childs then
    return self._childs[1]
  end
end

function ActivityGrowthRewardList:GetAllChildItem()
  return self._childs
end

function ActivityGrowthRewardList:SetPadding(left, top, right, bottom)
  self._fMargin = FMargin(left, top, right, bottom)
end

function ActivityGrowthRewardList:SetItemPadding(item)
  if item and self._fMargin and item.Slot then
    item.Slot:SetPadding(self._fMargin)
  end
end

function ActivityGrowthRewardList:_CreateItem(itemType, index)
  local uiNavID = UIName2ID.IVCommonItemTemplate
  local container = self._wtItemBox
  local instance = ActivityLogic.GetSubUiInst(self, uiNavID, container, itemType, index)
  return instance
end

function ActivityGrowthRewardList:OnClose()
  self._childs = {}
  self:_CreateItem()
end

function ActivityGrowthRewardList:SetKeyRewardMark(enableMark, showMark)
  self._enableKeyRewardMark = enableMark or false
  self._showKeyRewardMark = showMark or false
end

function ActivityGrowthRewardList:SetDefaultFocus()
  if self._childs and self._childs[1] then
    self._childs[1]:SetFocus()
  end
end

return ActivityGrowthRewardList
