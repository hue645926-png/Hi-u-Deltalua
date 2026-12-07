-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.CommonWidgetModule
-- Debug sources: @CommonWidgetModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonWidgetModule = {}

-- Original source @CommonWidgetModule.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateSubTabLiveS2].<upvalue:log>
CommonWidgetModule.CreateSubTabLiveS2 = function(...)
  loginfo("[CommonWidgetModule]", ...)
end

-- Original source @CommonWidgetModule.lua, lines 46-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:Ctor]
CommonWidgetModule.Ctor = function(self)
end

-- Original source @CommonWidgetModule.lua, lines 49-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:OnLoadModule]
CommonWidgetModule.OnLoadModule = function(self)
  logwarning("CommonWidgetModule:OnLoadModule()")
  CommonWidgetLogic.BindCppEvents()
  CommonWidgetLogic.BindModuleEvents()
  CommonDragDropLogic.BindDragDropEvent()
  local loadingUIIdList = {
    UIName2ID.CommonCheckTab,
    UIName2ID.CommonCheckTabS1,
    UIName2ID.CommonEmptyContent,
    UIName2ID.ItemSimpleView,
    UIName2ID.CommonValidBox,
    UIName2ID.CommonInValidBox,
    UIName2ID.CommonMainTabLiveS2,
    UIName2ID.CommonSubTabLiveS2,
    UIName2ID.CommonMainTabLiveS2V1,
    UIName2ID.CommonSubTabLiveS2V1,
    UIName2ID.CommonTipsPlayerBtn,
    UIName2ID.CommonTipsPlayerBtn,
    UIName2ID.DragItemPreview,
    UIName2ID.CommonWeaponSkinMissionProgressItem
  }
  Facade.UIManager:PreloadPermanentUIAssetList(loadingUIIdList)
  if DFHD_LUA == 1 and UGPUINavigationUtils.IsNavigationEnabled() then
    local loadingHDUIIdList = {
      UIName2ID.CommonNavigationSelectorHD
    }
    Facade.UIManager:PreloadPermanentUIAssetList(loadingHDUIIdList)
    Facade.UIManager:RegisterNavigationSelectorUI(UIName2ID.CommonNavigationSelectorHD)
  end
end

-- Original source @CommonWidgetModule.lua, lines 94-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:OnUnloadModule]
CommonWidgetModule.OnUnloadModule = function(self)
  logwarning("CommonWidgetModule:OnUnloadModule()")
  CommonWidgetLogic.UnBindCppEvents()
  CommonWidgetLogic.UnBindModuleEvents()
  CommonDragDropLogic.UnbindDragDropEvent()
end

-- Original source @CommonWidgetModule.lua, lines 105-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:OnGameFlowChangeEnter]
CommonWidgetModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    Facade.UIManager.Events.evtStackUIChanged:AddListener(CommonDragDropLogic.ProcessOnStackUIPop)
    self:FetchMediaCDNMapping("", nil)
  end
  if IsHD() or not Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    if Module.CommonWidget.Config.ClickFeedbackImpl == 1 then
      self:SwitchCommonClickFeedBackListener(false)
    end
    self:SwitchCommonClickFeedBack(false)
  else
    self:SwitchCommonClickFeedBack(true)
    if Module.CommonWidget.Config.ClickFeedbackImpl == 1 then
      self:SwitchCommonClickFeedBackListener(true)
    end
  end
end

-- Original source @CommonWidgetModule.lua, lines 125-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:OnGameFlowChangeLeave]
CommonWidgetModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  self.Field:ClearDragItemView()
  CommonWidgetLogic.RemoveItemScrollCmd()
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    Facade.UIManager.Events.evtStackUIChanged:RemoveListener(CommonDragDropLogic.ProcessOnStackUIPop)
  end
end

-- Original source @CommonWidgetModule.lua, lines 139-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateCommonCheckTabS1]
CommonWidgetModule.CreateCommonCheckTabS1 = function(self, owner, parent, instanceId, btnText, styleInt, fCallBack)
  log("CommonWidgetModule:CreateCommonCheckTabS1")
  return Facade.UIManager:AddSubUI(owner, UIName2ID.CommonCheckTabS1, parent, instanceId, btnText, styleInt, fCallBack)
end

-- Original source @CommonWidgetModule.lua, lines 149-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateTabComponent]
CommonWidgetModule.CreateTabComponent = function(self, params)
  log("CommonWidgetModule:CreateTabComponent")
  return CommonTabLogic.CreateTabComponentProcess(params)
end

-- Original source @CommonWidgetModule.lua, lines 156-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateCommonTab]
CommonWidgetModule.CreateCommonTab = function(self, params)
  log("CommonWidgetModule:CreateCommonTab")
  return CommonTabLogic.CreateCommonTabProcess(params)
end

-- Original source @CommonWidgetModule.lua, lines 162-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateNumSlider]
CommonWidgetModule.CreateNumSlider = function(self, params)
  log("CommonWidgetModule:CreateNumSlider")
  return NumComponentLogic.CreateNumSliderProcess(params)
end

-- Original source @CommonWidgetModule.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateScrollComponent]
CommonWidgetModule.CreateScrollComponent = function(self, params, parent)
  return AutoScrollLogic.CreateScrollComponentProcess(params, parent)
end

-- Original source @CommonWidgetModule.lua, lines 176-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateMainTabLiveS2]
CommonWidgetModule.CreateMainTabLiveS2 = function(self, owner, parent, instanceId, ...)
  log("CommonWidgetModule:CreateMainTabLiveS2")
  return Facade.UIManager:AddSubUI(owner, UIName2ID.CommonMainTabLiveS2, parent, instanceId, ...)
end

-- Original source @CommonWidgetModule.lua, lines 181-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateSubTabLiveS2]
CommonWidgetModule.CreateSubTabLiveS2__L181_184 = function(self, owner, parent, instanceId, ...)
  log("CommonWidgetModule:CreateSubTabLiveS2")
  return Facade.UIManager:AddSubUI(owner, UIName2ID.CommonSubTabLiveS2, parent, instanceId, ...)
end

-- Original source @CommonWidgetModule.lua, lines 186-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateMainTabLiveS2V1]
CommonWidgetModule.CreateMainTabLiveS2V1 = function(self, owner, parent, instanceId, ...)
  log("CommonWidgetModule:CreateMainTabLiveS2V1")
  return Facade.UIManager:AddSubUI(owner, UIName2ID.CommonMainTabLiveS2V1, parent, instanceId, ...)
end

-- Original source @CommonWidgetModule.lua, lines 191-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateSubTabLiveS2V1]
CommonWidgetModule.CreateSubTabLiveS2V1 = function(self, owner, parent, instanceId, ...)
  log("CommonWidgetModule:CreateSubTabLiveS2V1")
  return Facade.UIManager:AddSubUI(owner, UIName2ID.CommonSubTabLiveS2V1, parent, instanceId, ...)
end

-- Original source @CommonWidgetModule.lua, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateSimpleItemView]
CommonWidgetModule.CreateSimpleItemView = function(self, owner, parent, instanceId, info)
  return Facade.UIManager:AddSubUI(owner, UIName2ID.ItemSimpleView, parent, instanceId, info)
end

-- Original source @CommonWidgetModule.lua, lines 214-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateSimpleItemView_CustomClick]
CommonWidgetModule.CreateSimpleItemView_CustomClick = function(self, owner, parent, instanceId, info, callback, caller)
  local weakUIIns, instanceId = Facade.UIManager:AddSubUI(owner, UIName2ID.ItemSimpleView, parent, instanceId, info)
  local itemViewIns = getfromweak(weakUIIns)
  itemViewIns:AddCustomHandler(callback, caller)
  return weakUIIns, instanceId
end

-- Original source @CommonWidgetModule.lua, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetItemOperMode]
CommonWidgetModule.SetItemOperMode = function(self, operaMode)
  ItemViewLogic.SetItemOperMode(operaMode)
end

-- Original source @CommonWidgetModule.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsSwitchWeightMode]
CommonWidgetModule.IsSwitchWeightMode = function(self)
  return self.Field:IsSwitchWeightMode()
end

-- Original source @CommonWidgetModule.lua, lines 229-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ResetSwitchWeightMode]
CommonWidgetModule.ResetSwitchWeightMode = function(self)
  self.Field:ResetSwitchWeightMode()
end

-- Original source @CommonWidgetModule.lua, lines 233-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SwitchWeightState]
CommonWidgetModule.SwitchWeightState = function(self, bSwitch)
  return self.Field:SwitchWeightState(bSwitch)
end

-- Original source @CommonWidgetModule.lua, lines 237-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetItemOperMode]
CommonWidgetModule.GetItemOperMode = function(self)
  return self.Field:GetItemOperMode()
end

-- Original source @CommonWidgetModule.lua, lines 241-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ResetAllItemSelection]
CommonWidgetModule.ResetAllItemSelection = function(self)
  self.Field:SetSingleSelectedItem(nil)
  self.Field:ResetMultiSelectedItem()
end

-- Original source @CommonWidgetModule.lua, lines 246-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetIsItemSellMode]
CommonWidgetModule.GetIsItemSellMode = function(self)
  return self.Field:GetItemOperMode() == EItemOperaMode.SellMode
end

-- Original source @CommonWidgetModule.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetIsItemGiftMode]
CommonWidgetModule.GetIsItemGiftMode = function(self)
  return self.Field:GetItemOperMode() == EItemOperaMode.GiftMode
end

-- Original source @CommonWidgetModule.lua, lines 258-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SingleSelectItem]
CommonWidgetModule.SingleSelectItem = function(self, item, bForceSelected)
  ItemViewLogic.SingleSelectItem(item, bForceSelected)
end

-- Original source @CommonWidgetModule.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CancelItemSingleSelect]
CommonWidgetModule.CancelItemSingleSelect = function(self)
  ItemViewLogic.CancelItemSingleSelect()
end

-- Original source @CommonWidgetModule.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CheckItemSingleSelect]
CommonWidgetModule.CheckItemSingleSelect = function(self, item)
  return self.Field:GetSingleSelectedItem() == item
end

-- Original source @CommonWidgetModule.lua, lines 270-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetItemSelected]
CommonWidgetModule.GetItemSelected = function(self)
  return self.Field:GetSingleSelectedItem()
end

-- Original source @CommonWidgetModule.lua, lines 274-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetInGameSelectedItem]
CommonWidgetModule.GetInGameSelectedItem = function(self)
  return self.Field:GetInGameSelectedItem()
end

-- Original source @CommonWidgetModule.lua, lines 278-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetInGameSelectedItem]
CommonWidgetModule.SetInGameSelectedItem = function(self, inGameSelectedItem)
  return self.Field:SetInGameSelectedItem(inGameSelectedItem)
end

-- Original source @CommonWidgetModule.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CheckItemInGameSelect]
CommonWidgetModule.CheckItemInGameSelect = function(self, inGameSelectedItem)
  return self.Field:CheckItemInGameSelect(inGameSelectedItem)
end

-- Original source @CommonWidgetModule.lua, lines 286-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ToggleDragItemSpin]
CommonWidgetModule.ToggleDragItemSpin = function(self)
  CommonWidgetConfig.Events.evtToggleDragItemSpin:Invoke()
end

-- Original source @CommonWidgetModule.lua, lines 294-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetSelectedMode]
CommonWidgetModule.SetSelectedMode = function(self, bInMultipleMode)
  ItemViewLogic.SetSelectedMode(bInMultipleMode)
end

-- Original source @CommonWidgetModule.lua, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetItemMultiSelected]
CommonWidgetModule.SetItemMultiSelected = function(self, item, bSelected, bFromOnClick)
  ItemViewLogic.SetItemMultiSelected(item, bSelected)
end

-- Original source @CommonWidgetModule.lua, lines 302-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ResetItemMultiSelection]
CommonWidgetModule.ResetItemMultiSelection = function(self)
  ItemViewLogic.ResetItemMultiSelection()
end

-- Original source @CommonWidgetModule.lua, lines 306-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CheckItemMultiSelected]
CommonWidgetModule.CheckItemMultiSelected = function(self, item)
  return ItemViewLogic.CheckItemMultiSelected(item)
end

-- Original source @CommonWidgetModule.lua, lines 311-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetSelectedItems]
CommonWidgetModule.GetSelectedItems = function(self)
  return table.keys(self.Field:GetMultiSelectedItems())
end

-- Original source @CommonWidgetModule.lua, lines 316-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetMultiSelectedItems]
CommonWidgetModule.GetMultiSelectedItems = function(self)
  return self.Field:GetMultiSelectedItems()
end

-- Original source @CommonWidgetModule.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsInMultiSelectedMode]
CommonWidgetModule.IsInMultiSelectedMode = function(self)
  return self.Field:GetInMultiSelectedMode()
end

-- Original source @CommonWidgetModule.lua, lines 329-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:StartGrab]
CommonWidgetModule.StartGrab = function(self, grabItemView)
  ItemViewLogic.StartGrabLogic(grabItemView)
end

-- Original source @CommonWidgetModule.lua, lines 333-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:StopGrab]
CommonWidgetModule.StopGrab = function(self)
  ItemViewLogic.StopGrabLogic()
end

-- Original source @CommonWidgetModule.lua, lines 337-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsInGrabMode]
CommonWidgetModule.IsInGrabMode = function(self)
  return self.Field:GetInGrabMode()
end

-- Original source @CommonWidgetModule.lua, lines 341-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetCurGrabItem]
CommonWidgetModule.GetCurGrabItem = function(self)
  return self.Field:GetCurGrabItem()
end

-- Original source @CommonWidgetModule.lua, lines 348-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetIsItemShowPrice]
CommonWidgetModule.GetIsItemShowPrice = function(self)
  return self.Field:GetGlobalItemShowPrice()
end

-- Original source @CommonWidgetModule.lua, lines 352-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetIsItemShowWeight]
CommonWidgetModule.GetIsItemShowWeight = function(self)
  return self.Field:GetGlobalItemShowWeigth()
end

-- Original source @CommonWidgetModule.lua, lines 356-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetIsItemShowDoubleClickHint]
CommonWidgetModule.GetIsItemShowDoubleClickHint = function(self)
  return self.Field:GetGlobalItemShowDoubleClickHint()
end

-- Original source @CommonWidgetModule.lua, lines 360-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetDebugBlankItemEnabled]
CommonWidgetModule.SetDebugBlankItemEnabled = function(self, bEnable)
  if type(bEnable) == "string" then
    local lowerText = string.lower(bEnable)
    bEnable = lowerText == "1" or lowerText == "true"
  elseif type(bEnable) == "number" then
    bEnable = bEnable ~= 0
  else
    bEnable = bEnable == true
  end
  self.Field:SetDebugBlankItemEnabled(bEnable)
end

-- Original source @CommonWidgetModule.lua, lines 372-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetDebugBlankItemEnabled]
CommonWidgetModule.GetDebugBlankItemEnabled = function(self)
  return self.Field:GetDebugBlankItemEnabled()
end

-- Original source @CommonWidgetModule.lua, lines 376-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetAuctionMode]
CommonWidgetModule.SetAuctionMode = function(self, bInAuctionMode)
  return self.Field:SetAuctionMode(bInAuctionMode)
end

-- Original source @CommonWidgetModule.lua, lines 380-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsAuctionMode]
CommonWidgetModule.IsAuctionMode = function(self)
  return self.Field:IsAuctionMode()
end

-- Original source @CommonWidgetModule.lua, lines 384-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsSettlementMode]
CommonWidgetModule.IsSettlementMode = function(self)
  return self.Field:IsSettlementMode()
end

-- Original source @CommonWidgetModule.lua, lines 391-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetMaxDragPointSampleNum]
CommonWidgetModule.GetMaxDragPointSampleNum = function(self)
  return self.Field:GetMaxDragPointSampleNum()
end

-- Original source @CommonWidgetModule.lua, lines 395-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetMaxDragPointSampleNum]
CommonWidgetModule.SetMaxDragPointSampleNum = function(self, maxDragPointSampleNum)
  if type(maxDragPointSampleNum) == "string" then
    maxDragPointSampleNum = tonumber(maxDragPointSampleNum)
  end
  if type(maxDragPointSampleNum) == "number" and 0 < maxDragPointSampleNum then
    self.Field:SetMaxDragPointSampleNum(maxDragPointSampleNum)
  end
end

-- Original source @CommonWidgetModule.lua, lines 405-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetDragAngle]
CommonWidgetModule.GetDragAngle = function(self)
  return self.Field:GetDragAngle()
end

-- Original source @CommonWidgetModule.lua, lines 409-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetDragAngle]
CommonWidgetModule.SetDragAngle = function(self, dragAngle)
  if type(dragAngle) == "string" then
    dragAngle = tonumber(dragAngle)
  end
  if type(dragAngle) == "number" and 0 < dragAngle then
    self.Field:SetDragAngle(dragAngle)
  end
end

-- Original source @CommonWidgetModule.lua, lines 419-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetFastDragAngle]
CommonWidgetModule.GetFastDragAngle = function(self)
  return self.Field:GetFastDragAngle()
end

-- Original source @CommonWidgetModule.lua, lines 423-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetFastDragAngle]
CommonWidgetModule.SetFastDragAngle = function(self, fastDragAngle)
  if type(fastDragAngle) == "string" then
    fastDragAngle = tonumber(fastDragAngle)
  end
  if type(fastDragAngle) == "number" and 0 < fastDragAngle then
    self.Field:SetFastDragAngle(fastDragAngle)
  end
end

-- Original source @CommonWidgetModule.lua, lines 433-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetFastDragThreshold]
CommonWidgetModule.GetFastDragThreshold = function(self)
  return self.Field:GetFastDragThreshold()
end

-- Original source @CommonWidgetModule.lua, lines 437-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetFastDragThreshold]
CommonWidgetModule.SetFastDragThreshold = function(self, fastDragThreshold)
  if type(fastDragThreshold) == "string" then
    fastDragThreshold = tonumber(fastDragThreshold)
  end
  if type(fastDragThreshold) == "number" and 0 < fastDragThreshold then
    self.Field:SetFastDragThreshold(fastDragThreshold)
  end
end

-- Original source @CommonWidgetModule.lua, lines 449-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetCurHoverItem]
CommonWidgetModule.GetCurHoverItem = function(self)
  return self.Field:GetCurHoverItem()
end

-- Original source @CommonWidgetModule.lua, lines 453-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetCurDragingItem]
CommonWidgetModule.GetCurDragingItem = function(self)
  return self.Field:GetCurDragingItem()
end

-- Original source @CommonWidgetModule.lua, lines 457-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetCurDragDropInfo]
CommonWidgetModule.GetCurDragDropInfo = function(self)
  return self.Field:GetCurDragDropInfo()
end

-- Original source @CommonWidgetModule.lua, lines 462-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetOrCreateDragItemView]
CommonWidgetModule.GetOrCreateDragItemView = function(self)
  return self.Field:GetOrCreateDragItemView()
end

-- Original source @CommonWidgetModule.lua, lines 465-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ClearDragItemView]
CommonWidgetModule.ClearDragItemView = function(self)
  return self.Field:ClearDragItemView()
end

-- Original source @CommonWidgetModule.lua, lines 468-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:PostNotifyDragEnter]
CommonWidgetModule.PostNotifyDragEnter = function(self, enterView, inGeometry, inDragDropEvent, operation)
  CommonWidgetConfig.Events.evtGlobalItemPostDragEnter:Invoke(enterView, inGeometry, inDragDropEvent, operation)
end

-- Original source @CommonWidgetModule.lua, lines 472-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:PostNotifyDragLeave]
CommonWidgetModule.PostNotifyDragLeave = function(self, leaveView, inDragDropEvent, operation)
  CommonWidgetConfig.Events.evtGlobalItemPostDragLeave:Invoke(leaveView, inDragDropEvent, operation)
end

-- Original source @CommonWidgetModule.lua, lines 476-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsUseCustomDragEnterTrigger]
CommonWidgetModule.IsUseCustomDragEnterTrigger = function(self)
  return self.Field.bUseCustomDragEnterTrigger
end

-- Original source @CommonWidgetModule.lua, lines 480-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetUseCustomDragEnterTrigger]
CommonWidgetModule.SetUseCustomDragEnterTrigger = function(self, bUseCustomDragEnterTrigger)
  self.Field.bUseCustomDragEnterTrigger = bUseCustomDragEnterTrigger
end

-- Original source @CommonWidgetModule.lua, lines 484-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetCustomDragEnterTrigger]
CommonWidgetModule.SetCustomDragEnterTrigger = function(self, bCustomDragEnterTrigger, view)
  if bCustomDragEnterTrigger ~= self.Field.bCustomDragEnterTrigger then
    self.Field.bCustomDragEnterTrigger = bCustomDragEnterTrigger
    Module.CommonWidget.Config.Events.evtCustomDragEnterOrLeave:Invoke(bCustomDragEnterTrigger, view)
  end
end

-- Original source @CommonWidgetModule.lua, lines 491-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsCustomDragEnterTrigger]
CommonWidgetModule.IsCustomDragEnterTrigger = function(self)
  return self.Field.bCustomDragEnterTrigger
end

-- Original source @CommonWidgetModule.lua, lines 495-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:RegisterCommonDragDrop]
CommonWidgetModule.RegisterCommonDragDrop = function(self, view)
  CommonDragDropLogic.RegisterView(view)
end

-- Original source @CommonWidgetModule.lua, lines 499-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:UnregisterCommonDragDrop]
CommonWidgetModule.UnregisterCommonDragDrop = function(self, view)
  CommonDragDropLogic.UnregisterView(view)
end

-- Original source @CommonWidgetModule.lua, lines 503-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:RegisterAutoSnapArea]
CommonWidgetModule.RegisterAutoSnapArea = function(self, area)
  CommonDragDropLogic.RegisterAutoSnapArea(area)
end

-- Original source @CommonWidgetModule.lua, lines 507-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:UnregisterAutoSnapArea]
CommonWidgetModule.UnregisterAutoSnapArea = function(self, area)
  CommonDragDropLogic.UnregisterAutoSnapArea(area)
end

-- Original source @CommonWidgetModule.lua, lines 511-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ForceEnableDragDropBehavior]
CommonWidgetModule.ForceEnableDragDropBehavior = function(self, bEnable)
  CommonDragDropLogic.ForceEnableDragDropBehavior(bEnable)
end

-- Original source @CommonWidgetModule.lua, lines 515-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CancelDragDrop]
CommonWidgetModule.CancelDragDrop = function(self)
  CommonDragDropLogic.CancelDragDrop()
end

-- Original source @CommonWidgetModule.lua, lines 519-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetAutoSnapEnabled]
CommonWidgetModule.SetAutoSnapEnabled = function(self, bEnable)
  self.Field:SetAutoSnapEnabled(bEnable)
end

-- Original source @CommonWidgetModule.lua, lines 523-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:NotifyItemMoveFail]
CommonWidgetModule.NotifyItemMoveFail = function(self, item, bShowFailAnim)
  CommonDragDropLogic.NotifyItemMoveFail(item, bShowFailAnim)
end

-- Original source @CommonWidgetModule.lua, lines 528-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:InitCommonDragConfig]
CommonWidgetModule.InitCommonDragConfig = function(self, ui, slotType)
  CommonDragDropLogic.InitCommonDragConfig(ui, slotType)
end

-- Original source @CommonWidgetModule.lua, lines 532-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:LuaCall_OnItemDragged]
CommonWidgetModule.LuaCall_OnItemDragged = function(self, pointerEvent, operation)
  CommonDragDropLogic.LuaCall_OnItemDragged(pointerEvent, operation)
end

-- Original source @CommonWidgetModule.lua, lines 536-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:LuaCall_OnItemDrop]
CommonWidgetModule.LuaCall_OnItemDrop = function(self, pointerEvent, operation)
  CommonDragDropLogic.LuaCall_OnItemDrop(pointerEvent, operation)
end

-- Original source @CommonWidgetModule.lua, lines 540-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:LuaCall_OnItemDragCancelled]
CommonWidgetModule.LuaCall_OnItemDragCancelled = function(self, pointerEvent, operation)
  CommonDragDropLogic.LuaCall_OnItemDragCancelled(pointerEvent, operation)
end

-- Original source @CommonWidgetModule.lua, lines 549-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:InitReorderableList]
CommonWidgetModule.InitReorderableList = function(self, params)
  local newComponent = ReorderableList:New()
  newComponent:InitComponent(params)
  return newComponent
end

-- Original source @CommonWidgetModule.lua, lines 555-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetDragAreaClass]
CommonWidgetModule.GetDragAreaClass = function(self)
  return ReorderableListDragArea
end

-- Original source @CommonWidgetModule.lua, lines 559-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateTipsPlayer]
CommonWidgetModule.CreateTipsPlayer = function(self, callBack, info, parent, btnTbl, friendSource, teamSource)
  Facade.UIManager:AsyncShowUI(UIName2ID.CommonTipsPlayer, callBack, nil, info, parent, btnTbl, friendSource, teamSource)
end

-- Original source @CommonWidgetModule.lua, lines 569-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ObtainWarehouseIVFromPool]
CommonWidgetModule.ObtainWarehouseIVFromPool = function(self)
  return self.Field:ObtainWarehouseIV()
end

-- Original source @CommonWidgetModule.lua, lines 573-575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:FreeWarehouseIVToPool]
CommonWidgetModule.FreeWarehouseIVToPool = function(self, warehouseIV)
  self.Field:FreeWarehouseIV(warehouseIV)
end

-- Original source @CommonWidgetModule.lua, lines 577-585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:PreloadWarehouseIV]
CommonWidgetModule.PreloadWarehouseIV = function(self, num, bFraming, task)
  if Facade.UIManager:GetIsLowMemoryState() then
    logwarning("CommonWidgetModule:PreloadWarehouseIV discard in low memory device.")
    return
  end
  self:PreLoadGlobalRegisterUI()
  self.Field:PreloadWarehouseIV(num, bFraming, task)
end

-- Original source @CommonWidgetModule.lua, lines 587-589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CleanWarehouseIVPool]
CommonWidgetModule.CleanWarehouseIVPool = function(self)
  self.Field:CleanWarehouseIVPool()
end

-- Original source @CommonWidgetModule.lua, lines 591-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ObtainIVComp]
CommonWidgetModule.ObtainIVComp = function(self, compNavID)
  return self.Field:ObtainIVComp(compNavID)
end

-- Original source @CommonWidgetModule.lua, lines 595-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:FreeIVComp]
CommonWidgetModule.FreeIVComp = function(self, IVComp, compNavID)
  return self.Field:FreeIVComp(IVComp, compNavID)
end

-- Original source @CommonWidgetModule.lua, lines 599-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:PreloadIVComponent]
CommonWidgetModule.PreloadIVComponent = function(self, IVComp, num, bFraming, task)
  if Facade.UIManager:GetIsLowMemoryState() then
    logwarning("CommonWidgetModule:PreloadIVComponent discard in low memory device.")
    return
  end
  self:PreLoadGlobalRegisterUI()
  self.Field:PreloadIVComp(IVComp, num, bFraming, task)
end

-- Original source @CommonWidgetModule.lua, lines 609-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CleanAllIVCompPools]
CommonWidgetModule.CleanAllIVCompPools = function(self)
  self.Field:CleanAllIVCompPools()
end

-- Original source @CommonWidgetModule.lua, lines 615-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateIVWarehouseTemplate]
CommonWidgetModule.CreateIVWarehouseTemplate = function(self, owner, parent, instanceId, warehouseTemplateParams)
  return Facade.UIManager:AddSubUI(owner, UIName2ID.IVWarehouseTemplate, parent, instanceId, warehouseTemplateParams)
end

-- Original source @CommonWidgetModule.lua, lines 620-622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateIVCommonItemTemplate]
CommonWidgetModule.CreateIVCommonItemTemplate = function(self, owner, parent, instanceId)
  return Facade.UIManager:AddSubUI(owner, UIName2ID.IVCommonItemTemplate, parent, instanceId)
end

-- Original source @CommonWidgetModule.lua, lines 626-628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateIVCommonItemTemplateMini]
CommonWidgetModule.CreateIVCommonItemTemplateMini = function(self, owner, parent, instanceId)
  return Facade.UIManager:AddSubUI(owner, UIName2ID.IVCommonItemTemplateMini, parent, instanceId)
end

-- Original source @CommonWidgetModule.lua, lines 630-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ClearIVCommonItemTemplateMini]
CommonWidgetModule.ClearIVCommonItemTemplateMini = function(self)
  return Facade.UIManager:ClearReuseUIList(UIName2ID.IVCommonItemTemplateMini)
end

-- Original source @CommonWidgetModule.lua, lines 634-640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateIVCommonItemTemplateBySize]
CommonWidgetModule.CreateIVCommonItemTemplateBySize = function(self, owner, parent, instanceId, sizeX, sizeY)
  local weakUIIns, instanceId = Facade.UIManager:AddSubUI(owner, UIName2ID.IVCommonItemTemplate, parent, instanceId)
  local commonitem = getfromweak(weakUIIns)
  commonitem:SetRootSize(sizeX, sizeY)
  return weakUIIns, instanceId
end

-- Original source @CommonWidgetModule.lua, lines 642-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateIVCommonItemTemplateBindOwnerBySize]
CommonWidgetModule.CreateIVCommonItemTemplateBindOwnerBySize = function(self, owner, sizeX, sizeY)
  local commonitem = Facade.UIManager:CreateSubUIBindOwner(owner, UIName2ID.IVCommonItemTemplate)
  commonitem:SetRootSize(sizeX, sizeY)
  return commonitem
end

-- Original source @CommonWidgetModule.lua, lines 652-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateIVWarehouseTemplateBindOwner]
CommonWidgetModule.CreateIVWarehouseTemplateBindOwner = function(self, owner, warehouseTemplateParams)
  return Facade.UIManager:CreateSubUIBindOwner(owner, UIName2ID.IVWarehouseTemplate, warehouseTemplateParams)
end

-- Original source @CommonWidgetModule.lua, lines 657-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetLastItemDoubleClickTimestamp]
CommonWidgetModule.GetLastItemDoubleClickTimestamp = function(self)
  return self.Field:GetLastItemDoubleClickTimestamp()
end

-- Original source @CommonWidgetModule.lua, lines 661-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetLastItemDoubleClickTimestamp]
CommonWidgetModule.SetLastItemDoubleClickTimestamp = function(self, lastItemDoubleClickTimestamp)
  self.Field:SetLastItemDoubleClickTimestamp(lastItemDoubleClickTimestamp)
end

-- Original source @CommonWidgetModule.lua, lines 665-667.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:NotifyItemHighlight]
CommonWidgetModule.NotifyItemHighlight = function(self, item)
  CommonWidgetConfig.Events.evtNotifyItemHighlight:Invoke(item)
end

-- Original source @CommonWidgetModule.lua, lines 669-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:RegisterWeaponSelection]
CommonWidgetModule.RegisterWeaponSelection = function(self, leftWeaponView, rightWeaponView)
  WeaponSelectionLogic.RegisterWeaponSelection(leftWeaponView, rightWeaponView)
end

-- Original source @CommonWidgetModule.lua, lines 673-675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:UnregisterWeaponSelection]
CommonWidgetModule.UnregisterWeaponSelection = function(self)
  WeaponSelectionLogic.UnregisterWeaponSelection()
end

-- Original source @CommonWidgetModule.lua, lines 678-680.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CheckRunWeaponSelection]
CommonWidgetModule.CheckRunWeaponSelection = function(self, item)
  return WeaponSelectionLogic.CheckRunWeaponSelection(item)
end

-- Original source @CommonWidgetModule.lua, lines 682-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetItemViewMode]
CommonWidgetModule.SetItemViewMode = function(self, itemviewStyle)
  Module.CommonWidget.Field:SetItemViewStyle(itemviewStyle)
end

-- Original source @CommonWidgetModule.lua, lines 693-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:OpenSimpleBtnListPanel]
CommonWidgetModule.OpenSimpleBtnListPanel = function(self, itemStruct, btnInfoList, fLoadCallback, fOnBgClickCallback, alignPosition, fOnCloseCallback, ...)
  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonRightclick, fLoadCallback, nil, itemStruct, btnInfoList, fOnBgClickCallback, alignPosition, fOnCloseCallback, ...)
  return handle
end

-- Original source @CommonWidgetModule.lua, lines 700-707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:OpenTransferItemBtnListPanel]
CommonWidgetModule.OpenTransferItemBtnListPanel = function(self, itemStruct, btnInfoList, fLoadCallback, fOnBgClickCallback, alignPosition, fOnCloseCallback, ...)
  if not IsHD() then
    return nil
  end
  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonTransferItemPanel, fLoadCallback, nil, itemStruct, btnInfoList, fOnBgClickCallback, alignPosition, fOnCloseCallback, ...)
  return handle
end

-- Original source @CommonWidgetModule.lua, lines 710-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:OpenBattleFieldItemBtnListPanel]
CommonWidgetModule.OpenBattleFieldItemBtnListPanel = function(self, btnIndexList, btnNameList, btnEnableList, btnRightIconList, alignPosition, casterUin, operateUin)
  local handle = Module.CommonWidget.Field:GetSimpleBtnPanelHandle()
  if handle then
    Facade.UIManager:CloseUIByHandle(handle)
  end
  local btnTypeList = {}
  for i, btnName in ipairs(btnNameList) do
    local newBtnInfo = {}
    
    local function fOnClick()
      local index = btnIndexList[i]
      if not UGameplayStatics then
        return
      end
      local gameState = UGameplayStatics.GetGameState(GetWorld())
      if not gameState then
        return
      end
      if gameState.GetCommanderComponent == nil then
        return
      end
      local battleFieldCommanderDataComponent = gameState:GetCommanderComponent()
      if not battleFieldCommanderDataComponent then
        return
      end
      loginfo("CommonWidgetModule:OpenBattleFieldItemBtnListPanel Operated", index)
      battleFieldCommanderDataComponent:OnCommanderPanelOperate(index, casterUin, operateUin)
      CommonWidgetModule.CloseBattleFieldItemBtnListPanel()
    end
    
    newBtnInfo.btnType = CommonWidgetConfig.ESimpleBtnPanelItemType.Text
    newBtnInfo.pcRightIcon = CommonWidgetConfig.pcRightIconList[btnRightIconList[i]]
    newBtnInfo.txt = btnName
    newBtnInfo.bEnable = btnEnableList[i]
    newBtnInfo.fOnClick = fOnClick
    newBtnInfo.bBtnGrey = not btnEnableList[i]
    newBtnInfo.exParams = {}
    table.insert(btnTypeList, newBtnInfo)
  end

  local function onBgClickCallback()
    CommonWidgetModule.CloseBattleFieldItemBtnListPanel()
    if not UGameplayStatics then
      return
    end
    local gameState = UGameplayStatics.GetGameState(GetWorld())
    if not gameState then
      return
    end
    if gameState.GetCommanderComponent == nil then
      return
    end
    local battleFieldCommanderDataComponent = gameState:GetCommanderComponent()
    if not battleFieldCommanderDataComponent then
      return
    end
    battleFieldCommanderDataComponent:OnCommanderPanelOperate(-1, 0, 0)
  end

  loginfo("CommonWidgetModule:OpenBattleFieldItemBtnListPanel")
  handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonRightclick, nil, nil, nil, btnTypeList, onBgClickCallback, alignPosition, nil)
  Module.CommonWidget.Field:SetSimpleBtnPanelHandle(handle)
end

-- Original source @CommonWidgetModule.lua, lines 772-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CreateTipsPlayerSimple]
CommonWidgetModule.CreateTipsPlayerSimple = function(self, btnIndexList, operateUin, parent, textNames, btnRightIconList)
  local info = {
    player_id = operateUin,
    nick_name = "",
    report_type = 3
  }
  local btnTblIngame = {
    HeadButtonType.IngameSilence,
    HeadButtonType.IngameGiveLeader,
    HeadButtonType.IngameGetLeader,
    HeadButtonType.IngameImpeachLeader,
    HeadButtonType.IngameGetCommander,
    HeadButtonType.IngameImpeachCommander,
    HeadButtonType.IngameAddFriend,
    HeadButtonType.IngameReport,
    HeadButtonType.IngameCommanderChannel
  }
  local btnTbl = {}
  for i, btnIndex in ipairs(btnIndexList) do
    if btnTblIngame[btnIndex + 1] ~= nil then
      table.insert(btnTbl, btnTblIngame[btnIndex + 1])
    end
  end

  local function onBgClickCallback()
    CommonWidgetModule.CloseBattleFieldItemBtnListPanel()
    if not UGameplayStatics then
      return
    end
    local gameState = UGameplayStatics.GetGameState(GetWorld())
    if not gameState then
      return
    end
    if gameState.GetCommanderComponent == nil then
      return
    end
    local battleFieldCommanderDataComponent = gameState:GetCommanderComponent()
    if not battleFieldCommanderDataComponent then
      return
    end
    battleFieldCommanderDataComponent:OnCommanderPanelOperate(-1, 0, 0)
  end

  loginfo("CommonWidgetModule:CreateTipsPlayerSimple")
  logtable(btnTbl, true)
  logtable(textNames, true)
  Module.CommonWidget.Field:SetRegisteredBtnTextNames(textNames, btnRightIconList)
  handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonTipsPlayerSimple, nil, nil, info, parent, btnTbl, FriendApplySource.RecentPlayApply, nil, "", true, nil, SafeCallBack(onBgClickCallback, self))
  Module.CommonWidget.Field:SetSimpleBtnPanelHandle(handle)
end

-- Original source @CommonWidgetModule.lua, lines 823-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CloseBattleFieldItemBtnListPanel]
CommonWidgetModule.CloseBattleFieldItemBtnListPanel = function()
  local handle = Module.CommonWidget.Field:GetSimpleBtnPanelHandle()
  if handle then
    Facade.UIManager:CloseUIByHandle(handle)
  end
  Module.CommonWidget.Field:SetSimpleBtnPanelHandle(nil)
end

-- Original source @CommonWidgetModule.lua, lines 831-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CloseBattleFieldBtnListPanelWithDelegate]
CommonWidgetModule.CloseBattleFieldBtnListPanelWithDelegate = function()
  CommonWidgetModule:CloseBattleFieldItemBtnListPanel()
  if not UGameplayStatics then
    return
  end
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if not gameState then
    return
  end
  if gameState.GetCommanderComponent == nil then
    return
  end
  local battleFieldCommanderDataComponent = gameState:GetCommanderComponent()
  if not battleFieldCommanderDataComponent then
    return
  end
  battleFieldCommanderDataComponent:OnCommanderPanelOperate(-1, 0, 0)
end

-- Original source @CommonWidgetModule.lua, lines 850-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CppShowCommonMessageWithAnchor]
CommonWidgetModule.CppShowCommonMessageWithAnchor = function(self, textArg, tipsAnchor)
  local handle = Module.CommonWidget.Field:GetCppHoverTipHandle()
  local content = {}
  table.insert(content, {textContent = textArg})
  if handle ~= nil then
    self:CppRemoveCommonMessageWithAnchor(tipsAnchor)
  end
  handle = Module.CommonTips:ShowCommonMessagesWithAnchor(content, tipsAnchor)
  Module.CommonWidget.Field:SetCppHoverTipHandle(handle)
end

-- Original source @CommonWidgetModule.lua, lines 861-868.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CppRemoveCommonMessageWithAnchor]
CommonWidgetModule.CppRemoveCommonMessageWithAnchor = function(self, tipsAnchor)
  local handle = Module.CommonWidget.Field:GetCppHoverTipHandle()
  if handle ~= nil then
    Module.CommonTips:RemoveCommonMessageWithAnchor(handle, tipsAnchor)
    Module.CommonWidget.Field:SetCppHoverTipHandle(nil)
  end
  return nil
end

-- Original source @CommonWidgetModule.lua, lines 871-877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetDefaultDragMode]
CommonWidgetModule.GetDefaultDragMode = function(self)
  if IsHD() then
    return EViewDragMode.Normal
  else
    return EViewDragMode.InverseValidateAngle
  end
end

-- Original source @CommonWidgetModule.lua, lines 879-881.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:RegisterItemView]
CommonWidgetModule.RegisterItemView = function(self, itemView)
  return CommonDragDropLogic.RegisterItemView(itemView)
end

-- Original source @CommonWidgetModule.lua, lines 883-885.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:UnregisterItemView]
CommonWidgetModule.UnregisterItemView = function(self, itemView)
  return CommonDragDropLogic.UnregisterItemView(itemView)
end

-- Original source @CommonWidgetModule.lua, lines 887-890.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetFlagDisableOpForGuide]
CommonWidgetModule.SetFlagDisableOpForGuide = function(self, bDisableItemOp)
  loginfo("CommonWidgetModule:SetFlagDisableOpForGuide", bDisableItemOp)
  self.Field.flagDisableOpForGuide = bDisableItemOp
end

-- Original source @CommonWidgetModule.lua, lines 905-936.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ShowFullScreenVideoView]
CommonWidgetModule.ShowFullScreenVideoView = function(self, rowName, needProgressBar, needSkipBtn, fOnMediaPlayEnd, caller, defaultShowSkipDelay, skipShowTime, bAutoClose, fGetVideoLength, fOnMediaPlayBegin)
  local enablePlayFullScreenCG = UDFCommonMediaView.EnableCGMediaPlay()
  if not enablePlayFullScreenCG then
    logerror("[CommonWidgetModule:ShowFullScreenVideoView] Device not allowed CG play!")
    if fOnMediaPlayEnd then
      fOnMediaPlayEnd(caller)
    end
    return false
  end
  local videoConfigData = Module.CommonWidget.Field:GetVideoConfigData(rowName)
  if not videoConfigData then
    Module.CommonTips:ShowSimpleTip(string.format(Module.CommonWidget.Config.Loc.VideoConfigError, rowName), 3)
    if fOnMediaPlayEnd then
      loginfo("CommonWidgetModule:ShowFullScreenVideoView VideoConfigData Invalid!", rowName)
      fOnMediaPlayEnd(caller)
    end
    return false
  end
  if not CommonVideoLogic.CheckDataValid(videoConfigData) then
    if fOnMediaPlayEnd then
      loginfo("CommonWidgetModule:ShowFullScreenVideoView VideoConfig Movie Data Invalid!", rowName)
      fOnMediaPlayEnd(caller)
    end
    return false
  end
  local uiHandle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonVideoFullScreenView, nil, nil, rowName, needProgressBar, needSkipBtn, fOnMediaPlayEnd, caller, defaultShowSkipDelay, skipShowTime, bAutoClose, fGetVideoLength, fOnMediaPlayBegin)
  return true, uiHandle
end

-- Original source @CommonWidgetModule.lua, lines 941-954.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsMediaFileValid]
CommonWidgetModule.IsMediaFileValid = function(self, inRowName)
  local enablePlayFullScreenCG = UDFCommonMediaView.EnableCGMediaPlay()
  if not enablePlayFullScreenCG then
    logerror("[CommonWidgetModule:IsMediaResValid] Device not allowed CG play!")
    return false
  end
  local videoConfigData = Module.CommonWidget.Field:GetVideoConfigData(inRowName)
  if not videoConfigData then
    return false
  end
  return CommonVideoLogic.CheckDataValid(videoConfigData, true)
end

-- Original source @CommonWidgetModule.lua, lines 962-984.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ShowVideoPopView]
CommonWidgetModule.ShowVideoPopView = function(self, rowName, needProgressBar, fOnMediaPlayEnd, fOnMediaPlayBegin, caller)
  local videoConfigData = Module.CommonWidget.Field:GetVideoConfigData(rowName)
  if not videoConfigData then
    Module.CommonTips:ShowSimpleTip(string.format(Module.CommonWidget.Config.Loc.VideoConfigError, rowName), 3)
    if fOnMediaPlayEnd then
      loginfo("CommonWidgetModule:ShowFullScreenVideoView VideoConfigData Invalid!", rowName)
      fOnMediaPlayEnd(caller)
    end
    return
  end
  if not CommonVideoLogic.CheckDataValid(videoConfigData) then
    if fOnMediaPlayEnd then
      loginfo("CommonWidgetModule:ShowFullScreenVideoView VideoConfig Movie Data Invalid!", rowName)
      fOnMediaPlayEnd(caller)
    end
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.CommonVideoPopView, nil, nil, rowName, needProgressBar, fOnMediaPlayEnd, fOnMediaPlayBegin, caller)
end

-- Original source @CommonWidgetModule.lua, lines 986-988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetDisableHover]
CommonWidgetModule.SetDisableHover = function(self, bDisable)
  self.Field.bDisableHover = bDisable
end

-- Original source @CommonWidgetModule.lua, lines 991-993.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:BindCommonIVInputLogic]
CommonWidgetModule.BindCommonIVInputLogic = function(self)
  CommonIVInputLogic.BindEvents()
end

-- Original source @CommonWidgetModule.lua, lines 995-997.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:UnbindCommonIVInputLogic]
CommonWidgetModule.UnbindCommonIVInputLogic = function(self)
  CommonIVInputLogic.UnbindEvents()
end

-- Original source @CommonWidgetModule.lua, lines 999-1001.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetHoverItem]
CommonWidgetModule.GetHoverItem = function(self)
  return CommonIVInputLogic.GetHoverItem()
end

-- Original source @CommonWidgetModule.lua, lines 1004-1006.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:BindHoverViewDisplayInput]
CommonWidgetModule.BindHoverViewDisplayInput = function(self)
  CommonIVInputLogic.BindHoverViewDisplayInput()
end

-- Original source @CommonWidgetModule.lua, lines 1008-1010.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:UnBindHoverViewDisplayInput]
CommonWidgetModule.UnBindHoverViewDisplayInput = function(self)
  CommonIVInputLogic.UnBindHoverViewDisplayInput()
end

-- Original source @CommonWidgetModule.lua, lines 1015-1017.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetAssignedItemView]
CommonWidgetModule.GetAssignedItemView = function(self, Item)
  return CommonWidgetLogic.GetAssignedItemView(Item)
end

-- Original source @CommonWidgetModule.lua, lines 1019-1028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetLongPressTriggerDuration]
CommonWidgetModule.SetLongPressTriggerDuration = function(self, value)
  if VersionUtil.IsShipping() then
    return
  end
  if type(value) == "number" and 0 < value then
    ULuaItemDragConfigUtil.SetLongPressTriggerDuration(value)
    return
  end
  logerror("CommonWidgetModule:SetLongPressTriggerDuration invalid value", tostring(value))
end

-- Original source @CommonWidgetModule.lua, lines 1031-1033.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:PreLoadGlobalRegisterUI]
CommonWidgetModule.PreLoadGlobalRegisterUI = function(self)
  Facade.UIRegisterManager:PreLoadGlobalRegisterUI()
end

-- Original source @CommonWidgetModule.lua, lines 1035-1037.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetItemScrollCmd]
CommonWidgetModule.SetItemScrollCmd = function(self, itemMoveInfo, scrollBox)
  CommonWidgetLogic.SetItemScrollCmd(itemMoveInfo, scrollBox)
end

-- Original source @CommonWidgetModule.lua, lines 1039-1041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetItemScrollCmd_ForceScrollTo]
CommonWidgetModule.SetItemScrollCmd_ForceScrollTo = function(self, item, scrollBox)
  CommonWidgetLogic.SetItemScrollCmd_Internal(item, scrollBox)
end

-- Original source @CommonWidgetModule.lua, lines 1043-1045.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetScrollEndHandle]
CommonWidgetModule.SetScrollEndHandle = function(self, onScrollEndHandle)
  CommonWidgetLogic.SetScrollEndHandle(onScrollEndHandle)
end

-- Original source @CommonWidgetModule.lua, lines 1047-1049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:RemoveItemScrollCmd]
CommonWidgetModule.RemoveItemScrollCmd = function(self)
  CommonWidgetLogic.RemoveItemScrollCmd()
end

-- Original source @CommonWidgetModule.lua, lines 1051-1053.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetItemScrollCmd]
CommonWidgetModule.GetItemScrollCmd = function(self)
  return CommonWidgetLogic.GetItemScrollCmd()
end

-- Original source @CommonWidgetModule.lua, lines 1055-1058.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CheckDelayHighLight]
CommonWidgetModule.CheckDelayHighLight = function(self, item)
  local itemToScroll, _ = self:GetItemScrollCmd()
  return itemToScroll == item
end

-- Original source @CommonWidgetModule.lua, lines 1060-1062.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SimulateDragOrCancel]
CommonWidgetModule.SimulateDragOrCancel = function(self, item, bDragOrCancel)
  CommonDragDropLogic.SimulateDragOrCancel(item, bDragOrCancel)
end

-- Original source @CommonWidgetModule.lua, lines 1064-1066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CancelSimulateDrag]
CommonWidgetModule.CancelSimulateDrag = function(self)
  CommonDragDropLogic.CancelSimulateDrag()
end

-- Original source @CommonWidgetModule.lua, lines 1068-1070.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetIsDragging]
CommonWidgetModule.GetIsDragging = function(self)
  return self.Field:GetIsDragging()
end

-- Original source @CommonWidgetModule.lua, lines 1072-1081.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetSingleClickItem]
CommonWidgetModule.SetSingleClickItem = function(self, item)
  if item ~= nil then
    local singleClickCmd = self.Field.singleClickCmd
    singleClickCmd.item = item
    singleClickCmd.time = TimeUtil.GetCurrentTimeMillis()
    singleClickCmd.bRespond = false
  else
    self.Field.singleClickCmd = {}
  end
end

-- Original source @CommonWidgetModule.lua, lines 1083-1092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsSingleClickItemResponded]
CommonWidgetModule.IsSingleClickItemResponded = function(self, item)
  local singleClickCmd = self.Field.singleClickCmd
  if item and singleClickCmd and item == singleClickCmd.item and singleClickCmd.time and singleClickCmd.bRespond then
    local currentTime = TimeUtil.GetCurrentTimeMillis()
    if currentTime - singleClickCmd.time < 0.3 then
      return true
    end
  end
  return false
end

-- Original source @CommonWidgetModule.lua, lines 1094-1103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:PopSingleClickItem]
CommonWidgetModule.PopSingleClickItem = function(self)
  local singleClickCmd = self.Field.singleClickCmd
  if singleClickCmd and singleClickCmd.item and singleClickCmd.time and not singleClickCmd.bRespond then
    singleClickCmd.bRespond = true
    local currentTime = TimeUtil.GetCurrentTimeMillis()
    if currentTime - singleClickCmd.time < 0.5 then
      return singleClickCmd.item
    end
  end
end

-- Original source @CommonWidgetModule.lua, lines 1110-1136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetGamepadSwapItem]
CommonWidgetModule.SetGamepadSwapItem = function(self, bInSwapItem, swapWidget, swapItem)
  if not IsHD() then
    return
  end
  local _field = self.Field
  if bInSwapItem then
    self:StopFocusItemView()
    if WidgetUtil.IsGamepad() == false then
      return
    end
    if swapWidget ~= nil and WidgetUtil.TrySimulateMouseDrag(swapWidget) == true then
      _field.SelectedSwapItem = swapItem
    end
  else
    _field.SelectedSwapItem = nil
    Module.CommonWidget:CancelDragDrop()
    WidgetUtil.StopSimulateMouseDrag()
  end
end

-- Original source @CommonWidgetModule.lua, lines 1138-1144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:EnableGamepadSwapItem]
CommonWidgetModule.EnableGamepadSwapItem = function(self, bEnableSwapItem)
  if not IsHD() then
    return
  end
  local _field = self.Field
  _field.bEnableGamepadSwapItem = bEnableSwapItem
end

-- Original source @CommonWidgetModule.lua, lines 1145-1155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsEnableGamepadSwapItem]
CommonWidgetModule.IsEnableGamepadSwapItem = function(self)
  if not IsHD() then
    return false
  end
  if not self then
    logerror("CommonWidgetModule:IsEnableGamepadSwapItem self is nil")
    return false
  end
  local _field = self.Field
  return _field.bEnableGamepadSwapItem
end

-- Original source @CommonWidgetModule.lua, lines 1157-1164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:EnableGamepadItemShortcutKey]
CommonWidgetModule.EnableGamepadItemShortcutKey = function(self, bEnable)
  if not IsHD() then
    return
  end
  local _field = self.Field
  _field.bEnableGamepadItemShortcutKey = bEnable
end

-- Original source @CommonWidgetModule.lua, lines 1166-1176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsEnableGamepadItemShortcutKey]
CommonWidgetModule.IsEnableGamepadItemShortcutKey = function(self)
  if not IsHD() then
    return false
  end
  if not self then
    logerror("CommonWidgetModule:IsEnableGamepadItemShortcutKey self is nil")
    return false
  end
  local _field = self.Field
  return _field.bEnableGamepadItemShortcutKey
end

-- Original source @CommonWidgetModule.lua, lines 1178-1184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsInSwapingItem]
CommonWidgetModule.IsInSwapingItem = function(self)
  if not IsHD() then
    return false
  end
  return WidgetUtil.IsOnSimulatedMouseDraging()
end

-- Original source @CommonWidgetModule.lua, lines 1186-1193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetSelectedSwapItem]
CommonWidgetModule.GetSelectedSwapItem = function(self)
  if not IsHD() then
    return nil
  end
  local _field = self.Field
  return _field.SelectedSwapItem
end

-- Original source @CommonWidgetModule.lua, lines 1195-1202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetShouldTryFocusPostDrag]
CommonWidgetModule.SetShouldTryFocusPostDrag = function(self, bShould)
  if not IsHD() then
    return
  end
  local _field = self.Field
  _field.bShouldTryFocusPostDrag = bShould
end

-- Original source @CommonWidgetModule.lua, lines 1204-1211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ShouldTryFocusPostDrag]
CommonWidgetModule.ShouldTryFocusPostDrag = function(self)
  if not IsHD() then
    return false
  end
  local _field = self.Field
  return _field.bShouldTryFocusPostDrag
end

-- Original source @CommonWidgetModule.lua, lines 1213-1224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:BeginToFocusItemView]
CommonWidgetModule.BeginToFocusItemView = function(self, waitToFocusItem)
  if not IsHD() then
    return nil
  end
  local _field = self.Field
  if waitToFocusItem then
    _field.waitToFocusItem = waitToFocusItem
    _field.bInGamepadToFocusItemView = true
    _field.TryToFocusItemViewCount = 0
  end
end

-- Original source @CommonWidgetModule.lua, lines 1226-1235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:StopFocusItemView]
CommonWidgetModule.StopFocusItemView = function(self)
  if not IsHD() then
    return nil
  end
  local _field = self.Field
  _field.bInGamepadToFocusItemView = false
  _field.TryToFocusItemViewCount = 0
  _field.bShouldTryFocusPostDrag = false
end

-- Original source @CommonWidgetModule.lua, lines 1237-1250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:CheckCanTryFocusItemView]
CommonWidgetModule.CheckCanTryFocusItemView = function(self)
  if not IsHD() then
    return false
  end
  local _field = self.Field
  _field.TryToFocusItemViewCount = _field.TryToFocusItemViewCount + 1
  if _field.TryToFocusItemViewCount > 2 then
    return false
  end
  return true
end

-- Original source @CommonWidgetModule.lua, lines 1252-1259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsInTryFocusItemView]
CommonWidgetModule.IsInTryFocusItemView = function(self)
  if not IsHD() then
    return false
  end
  local _field = self.Field
  return _field.bInGamepadToFocusItemView
end

-- Original source @CommonWidgetModule.lua, lines 1261-1268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetWaitToFocusItem]
CommonWidgetModule.GetWaitToFocusItem = function(self)
  if not IsHD() then
    return nil
  end
  local _field = self.Field
  return _field.waitToFocusItem
end

-- Original source @CommonWidgetModule.lua, lines 1270-1285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SetOpenedPopItemView]
CommonWidgetModule.SetOpenedPopItemView = function(self, ItemView, Item)
  if not IsHD() then
    return
  end
  local _field = self.Field
  if _field.bEnableGamepadCarryItemFromPop == false then
    _field.OpenedPopItemView = nil
    _field.OpenedPopItem = nil
    return
  end
  _field.OpenedPopItemView = ItemView
  _field.OpenedPopItem = Item
end

-- Original source @CommonWidgetModule.lua, lines 1287-1298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetOpenedPopItemView]
CommonWidgetModule.GetOpenedPopItemView = function(self)
  if not IsHD() then
    return nil
  end
  local _field = self.Field
  if _field.bEnableGamepadCarryItemFromPop == false then
    return nil
  end
  return _field.OpenedPopItemView
end

-- Original source @CommonWidgetModule.lua, lines 1300-1311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetOpenedPopItem]
CommonWidgetModule.GetOpenedPopItem = function(self)
  if not IsHD() then
    return nil
  end
  local _field = self.Field
  if _field.bEnableGamepadCarryItemFromPop == false then
    return nil
  end
  return _field.OpenedPopItem
end

-- Original source @CommonWidgetModule.lua, lines 1313-1324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:EnableGamepadCarryItemFromPop]
CommonWidgetModule.EnableGamepadCarryItemFromPop = function(self, bEnableCarryItem)
  if not IsHD() then
    return
  end
  local _field = self.Field
  _field.bEnableGamepadCarryItemFromPop = bEnableCarryItem
  if bEnableCarryItem == false then
    _field.OpenedPopItemView = nil
    _field.OpenedPopItem = nil
  end
end

-- Original source @CommonWidgetModule.lua, lines 1325-1331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsEnableGamepadCarryItemFromPop]
CommonWidgetModule.IsEnableGamepadCarryItemFromPop = function(self)
  if not IsHD() then
    return false
  end
  local _field = self.Field
  return _field.bEnableGamepadCarryItemFromPop
end

-- Original source @CommonWidgetModule.lua, lines 1334-1348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsItemEnableUse]
CommonWidgetModule.IsItemEnableUse = function(self, item)
  if item and item:IsUsableItem() then
    local itemFeature = item:GetFeature()
    local itemFeatureType = itemFeature:GetFeatureType()
    if itemFeatureType == EFeatureType.Key then
      return false
    else
      return true
    end
  end
  return false
end

-- Original source @CommonWidgetModule.lua, lines 1351-1368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetItemNeedTransferType]
CommonWidgetModule.GetItemNeedTransferType = function(self, item)
  if item then
    local itemFeatureType = item:GetFeatureType()
    if itemFeatureType == EFeatureType.Equipment or itemFeatureType == EFeatureType.Weapon and item.itemSubType == ItemConfig.EWeaponItemType.Pistol then
      local itemInSlot = item.InSlot
      local bItemInPlayerSlot = itemInSlot ~= nil and itemInSlot:GetSlotGroup() == ESlotGroup.Player or false
      local bItemEquipped = item:IsEquipped()
      if bItemEquipped == false or bItemInPlayerSlot == false then
        return CommonWidgetConfig.EItemTransferType.FastEquipOrReplace
      end
    else
      return CommonWidgetConfig.EItemTransferType.TransferItemPanel
    end
  end
  return CommonWidgetConfig.EItemTransferType.None
end

-- Original source @CommonWidgetModule.lua, lines 1375-1377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ShowCommonPopWindowV2Scroll]
CommonWidgetModule.ShowCommonPopWindowV2Scroll = function(self, fOnLoadCallback, caller, windowTitleStr, richTextStr)
  return Facade.UIManager:AsyncShowUI(UIName2ID.CommonPopWindowV2Scroll, fOnLoadCallback, caller, windowTitleStr, richTextStr)
end

-- Original source @CommonWidgetModule.lua, lines 1379-1381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ShowCommonPopWindowV2Waterfall]
CommonWidgetModule.ShowCommonPopWindowV2Waterfall = function(self, fOnLoadCallback, caller, windowTitleStr, contentTitleText, itemDescDataList, bShowTitle)
  return Facade.UIManager:AsyncShowUI(UIName2ID.CommonPopWindowV2Waterfall, fOnLoadCallback, caller, windowTitleStr, contentTitleText, itemDescDataList, bShowTitle)
end

-- Original source @CommonWidgetModule.lua, lines 1383-1385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:ShowCommonPopWindowV2Confirm]
CommonWidgetModule.ShowCommonPopWindowV2Confirm = function(self, fOnLoadCallback, caller, textContentInfo)
  return Facade.UIManager:AsyncShowUI(UIName2ID.CommonPopWindowsRichText, fOnLoadCallback, caller, textContentInfo)
end

-- Original source @CommonWidgetModule.lua, lines 1389-1409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SwitchCommonClickFeedBack]
CommonWidgetModule.SwitchCommonClickFeedBack = function(self, on)
  assert(on ~= nil, "CommonTipsModule:SwitchCommonClickFeedBack on is nil")
  local handle = self.Field.commonClickFeedBackHandle
  if on then
    if handle and not handle:IsRelease() then
      return
    else
      local handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonClickFeedback)
      self.Field.commonClickFeedBackHandle = handle
      loginfo("CommonWidgetModule:SwitchCommonClickFeedBack show feedback", handle)
    end
  else
    if not handle or handle:IsRelease() then
      loginfo("CommonWidgetModule:SwitchCommonClickFeedBack no handle to close")
      return
    end
    Facade.UIManager:CloseUIByHandle(handle)
    self.Field.commonClickFeedBackHandle = nil
  end
end

-- Original source @CommonWidgetModule.lua, lines 1411-1456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:SwitchCommonClickFeedBackListener]
CommonWidgetModule.SwitchCommonClickFeedBackListener = function(self, on)
  assert(on ~= nil, "CommonTipsModule:SwitchCommonClickFeedBackListener on is nil")
  local handle = self.Field.commonClickFeedBackListenerHandle
  if on then
    if handle and not handle:IsRelease() then
      return
    else
      local handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonClickFeedbackListener)
      self.Field.commonClickFeedBackListenerHandle = handle
      loginfo("CommonWidgetModule:SwitchCommonClickFeedBackListener show feedback listener", handle)
    end
  else
    if not handle or handle:IsRelease() then
      loginfo("CommonWidgetModule:SwitchCommonClickFeedBackListener no handle to close")
      return
    end
    Facade.UIManager:CloseUIByHandle(handle)
    self.Field.commonClickFeedBackListenerHandle = nil
  end
  return false
end

-- Original source @CommonWidgetModule.lua, lines 1458-1460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:IsInteractableWidget]
CommonWidgetModule.IsInteractableWidget = function(self, swidgetTypeName, visibily)
  return false
end

-- Original source @CommonWidgetModule.lua, lines 1463-1465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:OpenRenamePopUI]
CommonWidgetModule.OpenRenamePopUI = function(self, fOnLoadCallback, caller, renameUIParam)
  return Facade.UIManager:AsyncShowUI(UIName2ID.CommonRenamePopWindows, fLoadFinCallback, caller, renameUIParam)
end

-- Original source @CommonWidgetModule.lua, lines 1473-1492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:FetchMediaCDNMapping]
CommonWidgetModule.FetchMediaCDNMapping = function(self, module, fCallback)
  if not rawget(Server, "ShopServer") then
    logerror("CommonWidgetModule:FetchMediaCDNMapping Server.ShopServer not init!!!")
    if fCallback then
      fCallback(false, {})
    end
    return
  end
  Server.ShopServer:FetchMediaCDNMapping(module, function(bSuccess, mappings)
    if bSuccess then
      self.Field:SetMediaCDNMappings(mappings)
    end
    if fCallback then
      fCallback(bSuccess, mappings)
    end
  end)
end

-- Original source @CommonWidgetModule.lua, lines 1497-1499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetModule][string:GetMediaCDNPath]
CommonWidgetModule.GetMediaCDNPath = function(self, encryptedName)
  return self.Field:GetMediaCDNPath(encryptedName)
end

return CommonWidgetModule
