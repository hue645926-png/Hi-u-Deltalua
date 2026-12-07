-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel
-- Debug sources: @AssemblyRentalMainPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyRentalMainPanel = {}

-- Original source @AssemblyRentalMainPanel.lua, lines 17-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:Ctor]
AssemblyRentalMainPanel.Ctor = function(self)
  self._curIndex = 1
  self._curType = PropType.PROP_TYPE_COMMON_EQUIPMENT_RENTAL
  self._customRentalVouchers = {}
  self._selectedPos = -1
  self._selectedCell = nil
  self._mapSlotGroup2RentalItems = {}
  local propType = PropType.PROP_TYPE_COMMON_EQUIPMENT_RENTAL
  for i = 1, 3 do
    local container = self:Wnd("WBP_AssemblyPanel_" .. i, UIWidgetBase)
    local curSlotGroup = ESlotGroup.MainRental + i
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.AssemblyRentalItem, container, nil, curSlotGroup)
    local rentalItem = getfromweak(weakUIIns)
    if rentalItem then
      declare_if_nil(self._mapSlotGroup2RentalItems, propType, {})
      self._mapSlotGroup2RentalItems[propType][curSlotGroup] = rentalItem
      rentalItem:SetRentalDataType(propType)
    end
  end
  self._wtVoucherNumText = {}
  for i = 1, 4 do
    local wtVoucherNum = self:Wnd("wtVoucherNum_" .. i, UITextBlock)
    self._wtVoucherNumText[Module.ArmedForce.Config.RentalConsumableID[i]] = wtVoucherNum
  end
  self._wtWaterfallList = UIUtil.WndWaterfallScrollBox(self, "DFWaterfallScrollView_519", self._OnWaterfallCount, self._OnWaterfallWidget)
  self._wtNotAnything = self:Wnd("WBP_Common_NoAnything_1", UIWidgetBase)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._ShowTips, self._CloseTips)
  self._wtDFTipsAnchor2 = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_54", self._ShowTips2, self._CloseTips2)
  self._wtCustomPanel = self:Wnd("DFScrollBox_145", UIWidgetBase)
  self._defaultSelectPos = nil
  self._bUsedDirectly = false
  self._defaultSlotIdx = 1
end

-- Original source @AssemblyRentalMainPanel.lua, lines 64-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:OnShowBegin]
AssemblyRentalMainPanel.OnShowBegin = function(self)
  Module.CommonBar:BindBackHandler(self.CloseMainPanel, self)
  Server.CollectionServer:CSCollectionAutoDistributionReq(true)
  Module.Inventory:RegisterCommonClickBehavior()
  Module.ArmedForce.Field:SetApplyRentalProcessing(false)
  Module.Inventory:UpdateItemUnitSize(130)
  self:AddListeners()
  Module.ArmedForce.Config.evtAssemblyRentalMainPanelOnShowBegin:Invoke()
end

-- Original source @AssemblyRentalMainPanel.lua, lines 75-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:OnHideBegin]
AssemblyRentalMainPanel.OnHideBegin = function(self)
  Module.ArmedForce.Config.evtAssemblyRentalMainPanelOnHideBegin:Invoke()
  Module.Inventory:UnregisterCommonClickBehavior()
  Module.Inventory:InitBaseItemSize()
  self:_ReleaseTimer()
  self:_ReleaseTimer2()
  self:RemoveAllLuaEvent()
end

-- Original source @AssemblyRentalMainPanel.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:OnActivate]
AssemblyRentalMainPanel.OnActivate = function(self)
end

-- Original source @AssemblyRentalMainPanel.lua, lines 88-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:OnDeactivate]
AssemblyRentalMainPanel.OnDeactivate = function(self)
  for index, groupId in ipairs({
    ESlotGroup.Rental_1,
    ESlotGroup.Rental_2,
    ESlotGroup.Rental_3
  }) do
    Server.InventoryServer:ClearSlotGroup(groupId)
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 94-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:OnClose]
AssemblyRentalMainPanel.OnClose = function(self)
  for index, groupId in ipairs({
    ESlotGroup.Rental_1,
    ESlotGroup.Rental_2,
    ESlotGroup.Rental_3
  }) do
    Server.InventoryServer:ClearSlotGroup(groupId)
  end
  Facade.UIManager:ClearAllSubUI(self)
end

-- Original source @AssemblyRentalMainPanel.lua, lines 101-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:OnInitExtraData]
AssemblyRentalMainPanel.OnInitExtraData = function(self, jumpIndex, consumableId, bUsed, slotIdx, weapon_group_id, equip_group_id)
  logwarning("AssemblyHDRentalMainPanel:OnInitExtraData", jumpIndex, consumableId, bUsed, slotIdx, weapon_group_id, equip_group_id)
  Module.CommonBar:RegStackUITopBarTitle(self, Module.ArmedForce.Config.Loc.EquipmentRentalTitle)
  local defaultIndex = self:_Inference_UsedTab(jumpIndex)
  local topTabGroupRegInfo = self:GetCommonBarRegInfo(defaultIndex)
  self._defaultSelectPos = self:_Inference_DefaultSelectedPos(consumableId, weapon_group_id, equip_group_id)
  if self._defaultSelectPos == nil then
    if bUsed then
      logwarning("AssemblyHDRentalMainPanel:OnInitExtraData", "self._bUsedDirectly set false! self._defaultSelectPos == nil", consumableId, weapon_group_id, equip_group_id)
    end
    self._bUsedDirectly = false
  else
    self._bUsedDirectly = bUsed or false
  end
  self._defaultSlotIdx = slotIdx or 1
  Module.CommonBar:RegStackUITopBarTabGroupRegInfo(self, topTabGroupRegInfo)
end

-- Original source @AssemblyRentalMainPanel.lua, lines 119-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:AddListeners]
AssemblyRentalMainPanel.AddListeners = function(self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtArmedForceGetRentalFinished, self._RefreshView, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtRentalApplySuccess, self._OnRentalApplySuccess, self)
  self:AddLuaEvent(Server.CollectionServer.Events.evtUpdateCollectionData, self._OnUpdateCollectionData, self)
  self:AddLuaEvent(Server.CollectionServer.Events.evtCollectionAutoDistributionReqSucess, self._RefreshRentalVoucherNum, self)
end

-- Original source @AssemblyRentalMainPanel.lua, lines 126-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:CloseMainPanel]
AssemblyRentalMainPanel.CloseMainPanel = function(self)
  if Module.ArmedForce.Field:CheckApplyRentalProcessing() then
    return
  else
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 134-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_OnTabIndexChanged]
AssemblyRentalMainPanel.OnTabIndexChanged = function(self, curIndex, lastIndex)
  Module.ItemDetail:CloseAllPopUI()
  self._curIndex = curIndex
  self._curType = self._curIndex <= 4 and PropType.PROP_TYPE_COMMON_EQUIPMENT_RENTAL or PropType.PROP_TYPE_UNIQUE_EQUIPMENT_RENTAL
  self:_SwitchType()
end

-- Original source @AssemblyRentalMainPanel.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:GetCurType]
AssemblyRentalMainPanel.GetCurType = function(self)
  return self._curType
end

-- Original source @AssemblyRentalMainPanel.lua, lines 145-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_RefreshView]
AssemblyRentalMainPanel.RefreshView = function(self, bTimeIsUp)
  self._wtNotAnything:Collapsed()
  local bShowNotAnything = true
  self:_ReleaseTimer()
  local nextRefreshTime = Server.ArmedForceServer:GetCurRentalInfo_NextRefreshTime()
  local senconds = TimeUtil.GetServerRemainTime2Seconds(nextRefreshTime)
  if senconds < 3600 then
    self._inTimerHandle = Timer.DelayCall(senconds, function()
      if self._curType == PropType.PROP_TYPE_COMMON_EQUIPMENT_RENTAL then
        Module.ArmedForce:ReqRentalDatas(Module.ArmedForce.Config.RentalConsumableID[self._curIndex], true)
      elseif self._curType == PropType.PROP_TYPE_UNIQUE_EQUIPMENT_RENTAL then
        local item = self._customRentalVouchers[self._selectedPos]
        if item then
          local weapon_bullet_id, equip_item_id = RentalDataLogic.GetItemWeaponBulletGroupIdAndEquipGroupId(item)
          Module.ArmedForce:ReqRentalDatas(item.id, true, nil, weapon_bullet_id, equip_item_id)
        end
      end
    end, self)
  end
  local defaultRentalItem
  self:_InitUniqueRentalItems()
  for i = 1, 3 do
    local rentalItem = self._mapSlotGroup2RentalItems[self._curType][ESlotGroup.MainRental + i]
    if rentalItem then
      if self._curType == PropType.PROP_TYPE_COMMON_EQUIPMENT_RENTAL then
        local consumableID = Module.ArmedForce.Config.RentalConsumableID[self._curIndex]
        local rentalData = Server.ArmedForceServer:GetCurRentalInfo_RentalData(consumableID, i)
        if rentalData then
          rentalItem:SelfHitTestInvisible()
          rentalItem:SetRentalData(rentalData)
          if bTimeIsUp then
            rentalItem:PlayAnimation(rentalItem.Anim_refresh, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
          else
            rentalItem:PlayAnimation(rentalItem.WBP_Assembly_RentalPlan_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
          end
          bShowNotAnything = false
        else
          rentalItem:Collapsed()
        end
      elseif self._curType == PropType.PROP_TYPE_UNIQUE_EQUIPMENT_RENTAL then
        local item = self._customRentalVouchers[self._selectedPos]
        if item then
          local weapon_bullet_id, equip_item_id = RentalDataLogic.GetItemWeaponBulletGroupIdAndEquipGroupId(item)
          local rentalData = Server.ArmedForceServer:GetCurRentalInfo_RentalData(item.id, i, weapon_bullet_id, equip_item_id)
          if rentalData then
            rentalItem:SelfHitTestInvisible()
            rentalItem:SetRentalData(rentalData)
            if bTimeIsUp then
              rentalItem:PlayAnimation(rentalItem.Anim_refresh, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
            else
              rentalItem:PlayAnimation(rentalItem.WBP_Assembly_RentalPlan_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
            end
            bShowNotAnything = false
          else
            rentalItem:Collapsed()
          end
        else
          rentalItem:Collapsed()
        end
      end
    end
    if self._defaultSlotIdx and self._defaultSlotIdx == i then
      defaultRentalItem = rentalItem
    end
  end
  if bShowNotAnything then
    self._wtNotAnything:SelfHitTestInvisible()
  end
  self:_RefreshRentalVoucherNum()
  if self._bUsedDirectly and defaultRentalItem then
    self._bUsedDirectly = false
    local rentalData = defaultRentalItem._rentalData
    if rentalData and Server.ArmedForceServer:CheckRentalDataUsed(rentalData) then
      loginfo("AssemblyHDRentalMainPanel:_RefreshView 已装备相同的装备券，跳过自动使用", rentalData.consumable_id)
    elseif defaultRentalItem then
      defaultRentalItem:ExecuteApplyBtnClicked()
    end
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 240-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_ReleaseTimer]
AssemblyRentalMainPanel.ReleaseTimer = function(self)
  if self._inTimerHandle then
    Timer.CancelDelay(self._inTimerHandle)
    self._inTimerHandle = nil
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 247-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_ReleaseTimer2]
AssemblyRentalMainPanel.ReleaseTimer2 = function(self)
  if self._timerHandle then
    self._timerHandle:Release()
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 253-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_OnRentalApplySuccess]
AssemblyRentalMainPanel.OnRentalApplySuccess = function(self, rentalData)
  if rentalData then
    Module.ArmedForce.Field:SetApplyRentalProcessing(false)
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 260-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_OnUpdateCollectionData]
AssemblyRentalMainPanel.OnUpdateCollectionData = function(self)
  self:_RefreshRentalVoucherNum()
  local topTabGroupRegInfo = self:GetCommonBarRegInfo(self._curIndex)
  self:_SwitchType()
  Module.CommonBar:SetTopTabGroup(topTabGroupRegInfo, 2)
end

-- Original source @AssemblyRentalMainPanel.lua, lines 268-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:GetCommonBarRegInfo]
AssemblyRentalMainPanel.GetCommonBarRegInfo = function(self, defaultIndex)
  defaultIndex = setdefault(defaultIndex, -1)
  local imagePath = Module.ArmedForce.Config.RentalImgPathList
  local tabTxtList = {}
  local tabSecondaryTxt = {}
  for index, id in ipairs(Module.ArmedForce.Config.RentalConsumableID) do
    local name = Module.ArmedForce.Config.RentalTabTxtList[id]
    local bCanApply = Module.ArmedForce:CheckConsumableIDCanBeApply(id)
    local rentalVoucherNum = Server.CollectionServer:GetCollectionItemsNumById(id)
    local count = 0
    if bCanApply then
      count = StringUtil.Key2StrFormat("<customstyle color=\"Color_Highlight02\">({Count})</>", {Count = rentalVoucherNum})
    else
      count = StringUtil.Key2StrFormat("({Count})", {Count = rentalVoucherNum})
    end
    table.insert(tabTxtList, name)
    table.insert(tabSecondaryTxt, count)
    if defaultIndex == -1 and bCanApply then
      defaultIndex = index
    end
  end
  self._customRentalVouchers = RentalDataLogic.GetRentalVoucherCollectionItemsByFunction(function(v, k)
    return not RentalDataLogic.CheckCommonConsumableId(v.id)
  end)
  table.sort(self._customRentalVouchers, function(a, b)
    local a_bCanApply = Module.ArmedForce:CheckConsumableIDCanBeApply(a.id)
    local b_bCanApply = Module.ArmedForce:CheckConsumableIDCanBeApply(b.id)
    if a_bCanApply ~= b_bCanApply then
      return a_bCanApply
    end
    local a_RawExpireInfo = Server.CollectionServer:GetPropExpireInfo(a.id)
    local b_RawExpireInfo = Server.CollectionServer:GetPropExpireInfo(b.id)
    local a_isLimited = a_RawExpireInfo ~= nil
    local b_isLimited = b_RawExpireInfo ~= nil
    if a_isLimited and b_isLimited then
      if a_RawExpireInfo[1].expireTime ~= b_RawExpireInfo[1].expireTime then
        return a_RawExpireInfo[1].expireTime < b_RawExpireInfo[1].expireTime
      end
      return a.id < b.id
    elseif not a_isLimited and not b_isLimited then
      return a.id < b.id
    else
      return a_isLimited
    end
  end)
  local name = Module.ArmedForce.Config.RentalTabTxtList[0]
  local rentalVoucherNum = 0
  local bCustomRentalVouchersCanApply = false
  table.walk(self._customRentalVouchers, function(v, k)
    rentalVoucherNum = rentalVoucherNum + v.num
    local bCanApply = Module.ArmedForce:CheckConsumableIDCanBeApply(v.id)
    if defaultIndex == -1 and bCanApply then
      defaultIndex = 5
    end
    if not bCustomRentalVouchersCanApply and bCanApply then
      bCustomRentalVouchersCanApply = true
    end
  end)
  local count = 0
  if bCustomRentalVouchersCanApply then
    count = StringUtil.Key2StrFormat("<customstyle color=\"Color_Highlight02\">({Count})</>", {Count = rentalVoucherNum})
  else
    count = StringUtil.Key2StrFormat("({Count})", {Count = rentalVoucherNum})
  end
  table.insert(tabTxtList, name)
  table.insert(tabSecondaryTxt, count)
  if defaultIndex == -1 then
    self._curIndex = 1
  else
    self._curIndex = defaultIndex
  end
  local info = {
    uiNavId = UIName2ID.AssemblyRentalMainPanel,
    tabTxtList = tabTxtList,
    tabSecondaryTxt = tabSecondaryTxt,
    imgPathList = imagePath,
    fCallbackIns = SafeCallBack(self._OnTabIndexChanged, self),
    defalutIdx = self._curIndex,
    bTriggerCallback = true,
    bReInitChildWidgets = false,
    bNewReddotTrie = true
  }
  return info
end

-- Original source @AssemblyRentalMainPanel.lua, lines 380-423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_RefreshRentalVoucherNum]
AssemblyRentalMainPanel.RefreshRentalVoucherNum = function(self)
  self:_ReleaseTimer2()
  for index, id in pairs(Module.ArmedForce.Config.RentalConsumableID) do
    local rentalVoucherNum = Server.CollectionServer:GetCollectionItemsNumById(id)
    local quality = ItemConfigTool.GetItemQuality(id)
    local rentalID2RichIconTxt = ""
    if ItemConfig.ERentalQuality2RichIconTxt[quality] then
      rentalID2RichIconTxt = string.format(ItemConfig.ERentalQuality2RichIconTxt[quality], 48, 48)
    end
    local maxNum = ItemConfigTool.GetMaxStacksNumById(id)
    local voucherNumTxt = StringUtil.Key2StrFormat(Module.ArmedForce.Config.Loc.RentalVoucherNum, {
      RichIconTxt = rentalID2RichIconTxt,
      CurNum = rentalVoucherNum,
      MaxNum = maxNum
    })
    if id == Module.ArmedForce.Config.RentalConsumableID[1] and rentalVoucherNum < maxNum then
      local nextRefreshTime = Server.CollectionServer:GetLowRentalNextDistributeTs()
      
      local function fGetRentalNextDistributeTsStr(voucherNumTxt)
        if 0 < nextRefreshTime then
          local senconds = TimeUtil.GetLocalRemainTime2Seconds(nextRefreshTime)
          local countdownTime = TimeUtil.GetSecondsFormatHHMMSSString(senconds)
          local countdownTimeStr = string.format(" <customstyle color=\"C002\">(%s)</>", countdownTime)
          return voucherNumTxt .. countdownTimeStr
        else
          return voucherNumTxt
        end
      end
      
      local voucherNumStr = fGetRentalNextDistributeTsStr(voucherNumTxt)
      self._wtVoucherNumText[id]:SetText(voucherNumStr)
      local equipmentPresetLimitLevel = DFMGlobalConst.GetGlobalConstNumber("EquipmentPresetLimitLevel", 2)
      if equipmentPresetLimitLevel <= Server.RoleInfoServer.seasonLevel and 0 < nextRefreshTime then
        self._timerHandle = Timer:NewIns(0.5, 0)
        self._timerHandle:AddListener(function()
          local lowRentalNextDistributeTs = Server.CollectionServer:GetLowRentalNextDistributeTs()
          if lowRentalNextDistributeTs < Facade.ClockManager:GetLocalTimestamp() then
            Server.CollectionServer:CSCollectionAutoDistributionReq(true)
          end
          local voucherNumStr = fGetRentalNextDistributeTsStr(voucherNumTxt)
          self._wtVoucherNumText[id]:SetText(voucherNumStr)
        end, self)
        self._timerHandle:Start()
      end
    else
      self._wtVoucherNumText[id]:SetText(voucherNumTxt)
    end
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 425-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_ShowTips]
AssemblyRentalMainPanel.ShowTips = function(self)
  if self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState() then
    return
  end
  local datas = {}
  table.insert(datas, {
    textContent = Module.ArmedForce.Config.Loc.RentalViewRefreshTips_Mobile,
    styleRowId = "C002"
  })
  self._tipHandle = Module.CommonTips:ShowCommonMessagesWithAnchor(datas, self._wtDFTipsAnchor)
end

-- Original source @AssemblyRentalMainPanel.lua, lines 437-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_CloseTips]
AssemblyRentalMainPanel.CloseTips = function(self)
  if self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState() then
    return
  end
  if self._tipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtDFTipsAnchor)
    self._tipHandle = nil
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 447-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_ShowTips2]
AssemblyRentalMainPanel.ShowTips2 = function(self)
  if self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState() then
    return
  end
  local datas = {}
  for index, consumableID in ipairs(Module.ArmedForce.Config.RentalConsumableID) do
    table.insert(datas, {
      id = UIName2ID.Assembled_CommonMessageTips_V7,
      data = {
        itemId = consumableID,
        textDesc = desc
      }
    })
  end
  local tipsWidth = self:GetTipsWidth()
  if not tipsWidth then
    logerror("AssemblyRentalMainPanel:_ShowTips2() tipsWidth is nil!!!")
    tipsWidth = 0
  end
  self._tipHandle2 = Module.CommonTips:ShowAssembledTips(datas, self._wtDFTipsAnchor2, tipsWidth)
end

-- Original source @AssemblyRentalMainPanel.lua, lines 463-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_CloseTips2]
AssemblyRentalMainPanel.CloseTips2 = function(self)
  if self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState() then
    return
  end
  if self._tipHandle2 then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle2, self._wtDFTipsAnchor2)
    self._tipHandle2 = nil
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 475-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_SwitchType]
AssemblyRentalMainPanel.SwitchType = function(self)
  self:BPSetType(self._curType - 1)
  self:_InitUniqueRentalItems()
  for i = 1, 3 do
    local rentalItem = self._mapSlotGroup2RentalItems[self._curType][ESlotGroup.MainRental + i]
    if rentalItem then
      rentalItem:Collapsed()
    end
  end
  if self._curType == PropType.PROP_TYPE_COMMON_EQUIPMENT_RENTAL then
    self._wtWaterfallList:Collapsed()
    Module.ArmedForce:ReqRentalDatas(Module.ArmedForce.Config.RentalConsumableID[self._curIndex], false)
  elseif self._curType == PropType.PROP_TYPE_UNIQUE_EQUIPMENT_RENTAL then
    self._selectedPos = self:_Inference_UsedSelectedPos(self._defaultSelectPos)
    self._defaultSelectPos = nil
    self._selectedCell = nil
    self._wtNotAnything:SelfHitTestInvisible()
    self._wtWaterfallList:Visible()
    self._wtWaterfallList:RefreshAllItems()
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 500-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_InitUniqueRentalItems]
AssemblyRentalMainPanel.InitUniqueRentalItems = function(self)
  loginfo("AssemblyRentalMainPanel:_InitUniqueRentalItems Check!")
  if self._curType == PropType.PROP_TYPE_UNIQUE_EQUIPMENT_RENTAL and self._mapSlotGroup2RentalItems[self._curType] == nil then
    loginfo("AssemblyRentalMainPanel:_InitUniqueRentalItems Execute!")
    local propType = PropType.PROP_TYPE_UNIQUE_EQUIPMENT_RENTAL
    for i = 1, 3 do
      local curSlotGroup = ESlotGroup.MainRental + i
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.AssemblyRentalItem, self._wtCustomPanel, nil, curSlotGroup)
      local rentalItem = getfromweak(weakUIIns)
      if rentalItem then
        declare_if_nil(self._mapSlotGroup2RentalItems, propType, {})
        self._mapSlotGroup2RentalItems[propType][curSlotGroup] = rentalItem
        rentalItem:SetRentalDataType(propType)
      end
    end
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 519-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_OnWaterfallCount]
AssemblyRentalMainPanel.OnWaterfallCount = function(self)
  local count = 0
  if self._customRentalVouchers and not table.isempty(self._customRentalVouchers) then
    return table.nums(self._customRentalVouchers)
  end
  return count
end

-- Original source @AssemblyRentalMainPanel.lua, lines 527-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_OnWaterfallWidget]
AssemblyRentalMainPanel.OnWaterfallWidget = function(self, position, itemWidget)
  local item = self._customRentalVouchers[position]
  if item then
    local bCanApply = Module.ArmedForce:CheckConsumableIDCanBeApply(item.id)
    itemWidget:ChangeDefaultMode(EIVItemViewMode.ListItemView)
    local nameComp = itemWidget:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
    local maskLockComp = itemWidget:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer)
    if maskLockComp then
      maskLockComp:SetDescText(Module.ArmedForce.Config.Loc.UnavailableMaskStr)
      maskLockComp:EnableComponent(not bCanApply)
      maskLockComp:IsShowLockIcon(false)
    else
      logerror("AssemblyRentalMainPanel:_OnWaterfallWidget itemWidget maskLockComp is nil !!!!!")
    end
    itemWidget:InitItem(item)
    local fClickCb = CreateCallBack(self._OnCustomRentalVouchersClicked, self, itemWidget, position)
    itemWidget:BindCustomOnClicked(fClickCb)
    local expireInfo = Module.Collection:GetProcessedPropExpireInfo(item.id)
    if expireInfo and 0 < #expireInfo then
      local expirationHintComp = itemWidget:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
      expirationHintComp:ShowIconAndText("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_ItemProp_Icon_0011.Common_ItemProp_Icon_0011'", expireInfo[1].timeLeftText)
      expirationHintComp:SetCornerStyle()
      expirationHintComp._wtMainIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Highlight01"))
      expirationHintComp:SetTextColorAndOpacity(Facade.ColorManager:GetSlateColor("Highlight01"))
    end
    itemWidget:EnableComponent(EComp.BottomLeftIconText, expireInfo ~= nil and expireInfo[1] ~= nil)
  end
  itemWidget:SetAnchorIfOverFlow()
  itemWidget:SetSelected(item, self._selectedPos == position)
  if self._selectedPos == position and not self._selectedCell then
    self._selectedCell = itemWidget
    self:_OnCustomRentalVouchersClicked(itemWidget, position, true)
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 566-585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_OnCustomRentalVouchersClicked]
AssemblyRentalMainPanel.OnCustomRentalVouchersClicked = function(self, itemWidget, position, bForce)
  Module.ItemDetail:CloseAllPopUI()
  if self._selectedPos ~= position or bForce then
    local item = self._customRentalVouchers[position]
    if item then
      if self._selectedCell and self._selectedPos > 0 then
        local preItem = self._customRentalVouchers[self._selectedPos]
        if preItem then
          self._selectedCell:SetSelected(preItem, false)
        end
      end
      self._selectedCell = itemWidget
      self._selectedCell:SetSelected(item, true)
      self._selectedPos = position
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
      local weapon_bullet_id, equip_item_id = RentalDataLogic.GetItemWeaponBulletGroupIdAndEquipGroupId(item)
      Module.ArmedForce:ReqRentalDatas(item.id, false, nil, weapon_bullet_id, equip_item_id)
    end
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 588-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_Inference_UsedTab]
AssemblyRentalMainPanel.Inference_UsedTab = function(self, jumpIndex)
  if jumpIndex ~= nil and 0 < jumpIndex and jumpIndex <= 5 then
    return jumpIndex
  end
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    local curRentalPlanConsumableID = Server.ArmedForceServer:GetCurRentalPlan_ConsumableID()
    if 0 < curRentalPlanConsumableID then
      for index, consumableID in ipairs(Module.ArmedForce.Config.RentalConsumableID) do
        if curRentalPlanConsumableID == consumableID then
          return index
        end
      end
      return 5
    end
  end
  return nil
end

-- Original source @AssemblyRentalMainPanel.lua, lines 607-622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_Inference_DefaultSelectedPos]
AssemblyRentalMainPanel.Inference_DefaultSelectedPos = function(self, consumableId, weapon_group_id, equip_group_id)
  if consumableId == nil then
    return nil
  end
  for idx, item in ipairs(self._customRentalVouchers) do
    if consumableId == item.id then
      if weapon_group_id == nil and equip_group_id == nil then
        return idx
      end
      local itemWeaponGroupId, itemEquipGroupId = RentalDataLogic.GetItemWeaponBulletGroupIdAndEquipGroupId(item)
      if itemWeaponGroupId == weapon_group_id and itemEquipGroupId == equip_group_id then
        return idx
      end
    end
  end
end

-- Original source @AssemblyRentalMainPanel.lua, lines 624-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Rental.Mobile.AssemblyRentalMainPanel][string:_Inference_UsedSelectedPos]
AssemblyRentalMainPanel.Inference_UsedSelectedPos = function(self, selectPos)
  if selectPos ~= nil and 0 < selectPos and selectPos <= self:_OnWaterfallCount() then
    return selectPos
  end
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    local curRentalPlanConsumableID = Server.ArmedForceServer:GetCurRentalPlan_ConsumableID()
    if 0 < curRentalPlanConsumableID and not RentalDataLogic.CheckCommonConsumableId(curRentalPlanConsumableID) and self._customRentalVouchers and not table.isempty(self._customRentalVouchers) then
      for pos, item in pairs(self._customRentalVouchers) do
        if item.id == curRentalPlanConsumableID then
          return pos
        end
      end
    end
  end
  return 1
end

return AssemblyRentalMainPanel
