-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2
-- Debug sources: @SelectionAssemblyDeposCellV2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SelectionAssemblyDeposCellV2 = {}

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 47-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:Ctor]
SelectionAssemblyDeposCellV2.Ctor = function(self)
  self._wtTypeTitle = self:Wnd("DFTextBlock_113", UITextBlock)
  self._wtWeaponTypeTitle = self:Wnd("DFTextBlock_119", UITextBlock)
  self._wtWeaponTitle = self:Wnd("DFTextBlock", UITextBlock)
  self._wtBulletCapacity = self:Wnd("DFTextBlock_105", UITextBlock)
  self._wtWeaponIcon = self:Wnd("DFImage_264", UIImage)
  self._wtlimitGroupTips = self:Wnd("DFImage_1", UIImage)
  self._wtWeaponBtn = self:Wnd("DFButton_0", UIButton)
  self._wtWeaponSlotCompSelected = self:Wnd("WBP_SlotCompSelected", UIWidgetBase)
  self:SetWeaponSlotCompSelected(false)
  self._wtWeaponBtn:Event("OnClicked", self.OnWeaponClicked, self)
  self._wtWeaponBtn:Event("OnFocusReceivedEvent", self._InitShortCuts, self)
  self._wtWeaponBtn:Event("OnFocusLostEvent", self._UninitShortCuts, self)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnWeaponHovered, self._OnWeaponUnhovered)
  self._wtAbnormalBtn = self:Wnd("DFButton_174", UIButton)
  self._wtAbnormalTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_78", self._OnAbnormalHovered, self._OnAbnormalUnhovered)
  if IsHD() then
    self._wtWrapBoxRoot = self:Wnd("wtWrapBox_PC", UIWidgetBase)
  else
    self._wtWrapBoxRoot = self:Wnd("wtWrapBox_Mobile", UIWidgetBase)
  end
  self._wtSubAmmoBorder = self:Wnd("DFBorder_1", UIWidgetBase)
  self._wtSubAmmo = self:Wnd("DFTextBlock_1", UITextBlock)
  self._type = nil
  self._fitIds = {}
  self._wtItemView = {}
  self._hRemoveWeaponBullet = nil
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:OnOpen]
SelectionAssemblyDeposCellV2.OnOpen = function(self)
  self._wtWrapBoxRoot:ClearChildren()
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 92-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:OnClose]
SelectionAssemblyDeposCellV2.OnClose = function(self)
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 95-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:OnShow]
SelectionAssemblyDeposCellV2.OnShow = function(self)
  if self:Super().OnShow then
    self:Super().OnShow(self)
  end
  local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wtWeaponBtn, mousePos)
  if bInside then
    self:_OnWeaponHovered()
  else
    self:_OnWeaponUnhovered()
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 107-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:OnHide]
SelectionAssemblyDeposCellV2.OnHide = function(self)
  Module.ArmedForce:RemoveAssembledTips(self)
  if self:Super().OnHide then
    self:Super().OnHide(self)
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 114-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:OnShowBegin]
SelectionAssemblyDeposCellV2.OnShowBegin = function(self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtQuickOperationDataInfoChanged, self._UpdateItemView, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtWeaponBulletDataChanged, self._RefreshWeaponBulletData, self)
  self:AddLuaEvent(Server.AuctionServer.Events.evtOnCSAuctionGetSaleListBatchRes, self._OnCSAuctionGetSaleListBatchRes, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtLimitGroupDataChanged, self._OnTheLimitHasBeenReached, self)
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 122-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:OnHideBegin]
SelectionAssemblyDeposCellV2.OnHideBegin = function(self)
  self:RemoveAllLuaEvent()
  for id, itemView in pairs(self._wtItemView) do
    if itemView.OnHide then
      itemView:OnHide()
    end
    ArmedForceField:RecycleCellV2ItemViewUIIns(itemView)
  end
  self._wtWrapBoxRoot:ClearChildren()
  self._wtItemView = {}
  self._wtWeaponBtn:SetIsEnabled(false)
  self._focusItemView = nil
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 146-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:SetData]
SelectionAssemblyDeposCellV2.SetData = function(self, type, subViewType)
  self._type = type
  self._subViewType = subViewType
  self:_InitData()
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 158-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_InitData]
SelectionAssemblyDeposCellV2.InitData = function(self)
  self._wtItemView = {}
  self._fitIds = {}
  self._wtWrapBoxRoot:ClearChildren()
  self._wtWeaponBtn:SetIsEnabled(false)
  Timer.DelayCall(0.02, function()
    self._wtWeaponBtn:SetIsEnabled(true)
  end)
  if self._subViewType == Module.ArmedForce.Config.ESubViewType.Medicine then
    self:_ProcessMedicineData()
  elseif self._subViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
    self:_ProcessBulletData()
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 176-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:SetItemViewOperationLogic]
SelectionAssemblyDeposCellV2.SetItemViewOperationLogic = function(self, itemView)
  local function fOnClickCallback()
    Module.ArmedForce.Config.evtOnOperationItemAddClicked:Invoke(self._type, itemView)
  end

  itemView:BindCustomOnClicked(fOnClickCallback)
  if not IsHD() then
    local defaultLongPressTriggerDuration = DFMGlobalConst.GetDepositConstNumber("LongPressTriggerDuration", 0.25)
    itemView:SetCppValue("LongPressInterval", defaultLongPressTriggerDuration)
    itemView:SetCppValue("bHandleLongPress", true)
    
    function itemView.OnLongPressed(uiIns)
      Module.ItemDetail:OpenItemDetailPanel(uiIns.item, uiIns)
    end
  end

  function itemView.ReleaseLongPress()
    if itemView._bLongPress then
      itemView._autoAddTimerHandle:Release()
      itemView._autoAddTimerHandle = nil
      itemView._bLongPress = false
    end
  end

  function itemView.OnNativeOnTouchEnded(uiIns, inGeometry, inGestureEvent)
  end

  function itemView._OnHandleMouseButtonUpEvent(uiIns)
  end

  self:SetHovered(itemView)
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 235-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:SetHovered]
SelectionAssemblyDeposCellV2.SetHovered = function(self, itemView)
  if IsHD() then
    local function ShowCommonHoverTipsHD(bHovered)
      if IsHD() then
        if bHovered then
          if itemView.item then
            local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(itemView.item.id)
            
            local contents = {}
            if self._subViewType == Module.ArmedForce.Config.ESubViewType.Medicine then
              local healthFeature = itemView.item:GetFeature(EFeatureType.Health)
              local drugEffectStr
              local curDurability, maxDurability = healthFeature:GetDurabilityValue()
              if healthFeature:IsArmorMedicine() then
                drugEffectStr = string.format(Module.ArmedForce.Config.Loc.DrugEffectStr[EDispensingMedicineType.Armor], curDurability, maxDurability)
              elseif healthFeature:IsDragMedicine() then
                drugEffectStr = string.format(Module.ArmedForce.Config.Loc.DrugEffectStr[EDispensingMedicineType.HP], curDurability, maxDurability)
              elseif healthFeature:IsBUFFMedicine() then
                drugEffectStr = string.format(Module.ArmedForce.Config.Loc.DrugEffectStr[EDispensingMedicineType.BUFF], curDurability, maxDurability)
              end
              table.insert(contents, {
                id = UIName2ID.Assembled_CommonMessageTips_V1,
                data = {
                  textContent = itemView.item.name,
                  styleRowId = "C001"
                }
              })
              table.insert(contents, {
                id = UIName2ID.Assembled_CommonMessageTips_DrugOccupancy,
                data = {
                  textContent = string.format(Module.ArmedForce.Config.Loc.DrugOccupancyStr, itemView.item.width, itemView.item.length),
                  item = itemView.item
                }
              })
              if drugEffectStr then
                table.insert(contents, {
                  id = UIName2ID.Assembled_CommonMessageTips_V2,
                  data = {textContent = drugEffectStr, styleRowId = "C002"}
                })
              end
              table.insert(contents, {
                id = UIName2ID.Assembled_CommonMessageTips_V2,
                data = {
                  textContent = itemView.item.description,
                  styleRowId = "C002"
                }
              })
              if not WidgetUtil.IsGamepad() then
                table.insert(contents, {
                  id = UIName2ID.Assembled_CommonKeyTips_V2,
                  data = {
                    summaryList = {
                      {
                        actionName = "AssemblyQuickOperation_Add"
                      }
                    }
                  }
                })
              end
              Module.ArmedForce:ShowAssembledTips(contents, itemView)
            elseif self._subViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
              local slot = Server.InventoryServer:GetSlot(self._type, ESlotGroup.Preset)
              if not slot then
                logerror("SelectionAssemblyDeposCellV2:SetHovered() ==> slot is nil!", self._type)
                return
              end
              local weapon = slot:GetEquipItem()
              contents = QuickOperationLogic.GetBulletHoverTipsContents(weapon, itemView.item)
              if not table.isempty(contents) then
                local tipsContents = {}
                table.insert(tipsContents, {
                  id = UIName2ID.Assembled_CommonMessageTips_V1,
                  data = {
                    textContent = itemView.item.name,
                    styleRowId = "C001"
                  }
                })
                for index, str in ipairs(contents) do
                  table.insert(tipsContents, {
                    id = UIName2ID.Assembled_CommonMessageTips_V2,
                    data = {textContent = str, styleRowId = "C002"}
                  })
                end
                if not WidgetUtil.IsGamepad() then
                  table.insert(tipsContents, {
                    id = UIName2ID.Assembled_CommonKeyTips_V2,
                    data = {
                      summaryList = {
                        {
                          actionName = "AssemblyQuickOperation_Add"
                        }
                      }
                    }
                  })
                end
                Module.ArmedForce:ShowAssembledTips(tipsContents, itemView)
              end
            end
          end
        else
          Module.ArmedForce:RemoveAssembledTips(itemView)
        end
      end
    end
    
    function itemView.OnHide(itemView)
      Module.ArmedForce:RemoveAssembledTips(itemView)
      if itemView:Super().OnHide then
        itemView:Super().OnHide(itemView)
      end
    end
    
    function itemView.OnShow(itemView)
      if itemView:Super().OnShow then
        itemView:Super().OnShow(itemView)
      end
      local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
      local bInside = UIUtil.CheckAbsolutePointInsideWidget(itemView, mousePos)
      if bInside then
        ShowCommonHoverTipsHD(true)
      else
        ShowCommonHoverTipsHD(false)
      end
    end
    
    function itemView.ShowTip(itemView)
      if itemView:IsInHideBeginState() or itemView:IsInHideState() or itemView:IsInShowBeginState() then
        return
      end
      ShowCommonHoverTipsHD(true)
    end
    
    function itemView.HideTip(itemView)
      if itemView:IsInHideBeginState() or itemView:IsInHideState() or itemView:IsInShowBeginState() then
        return
      end
      ShowCommonHoverTipsHD(false)
    end
    
    itemView:SetCppValue("bHandleHover", true)
    itemView:Event("OnFocusReceivedEvent", self._OnFocusReceived, self, itemView)
    itemView:Event("OnFocusLostEvent", self._OnFocusLost, self, itemView)
  else
    itemView:SetCppValue("bHandleHover", false)
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 367-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_OnFocusReceived]
SelectionAssemblyDeposCellV2.OnFocusReceived = function(self, itemView)
  self._focusItemView = itemView
  self:_CheckInputSummary(itemView)
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 372-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_OnFocusLost]
SelectionAssemblyDeposCellV2.OnFocusLost = function(self, itemView)
  if itemView then
    Module.ArmedForce.Config.evtInputSummaryListChanged:Invoke()
  end
  self._focusItemView = nil
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 379-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_CheckInputSummary]
SelectionAssemblyDeposCellV2.CheckInputSummary = function(self, itemView)
  if itemView then
    local inputSummaryList = {}
    table.insert(inputSummaryList, {
      actionName = "AssemblyQuickOperation_Add_Gamepad",
      func = CreateCallBack(function()
        Module.ArmedForce.Config.evtOnOperationItemAddClicked:Invoke(self._type, itemView)
      end, self),
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    local dispensingComp = itemView:GetComponent(EComp.TopRightIconText)
    if dispensingComp and dispensingComp:IsEnabled() then
      table.insert(inputSummaryList, {
        actionName = "AssemblyQuickOperation_Remove_Gamepad",
        func = CreateCallBack(function()
          Module.ArmedForce.Config.evtOnOperationItemViewDecreaseClicked:Invoke(itemView)
        end, self),
        caller = self,
        bUIOnly = false,
        bHideIcon = false
      })
    end
    Module.ArmedForce.Config.evtInputSummaryListChanged:Invoke(inputSummaryList)
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 413-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_ReFreshItemView]
SelectionAssemblyDeposCellV2.ReFreshItemView = function(self, item)
  if not item or not self._wtItemView[item.id] then
    return
  end
  local itemView = self._wtItemView[item.id]
  itemView:InitItem(item)
  itemView:SetAnchorIfOverFlow()
  self:_RefreshTimeLimitIcon(itemView, item)
  self:_UpdateItemView(item.id)
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 428-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_RefreshTimeLimitIcon]
SelectionAssemblyDeposCellV2.RefreshTimeLimitIcon = function(self, itemView, item)
  if ArmedForceExpiredLogic.CheckIsTimeLimited(item) then
    local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(item.id)
    local depositoryTotalNum = quickOperationDataInfo and quickOperationDataInfo:GetDepositoryNum() or 0
    if 0 < depositoryTotalNum then
      local expireIconComp = itemView:GetComponent(EComp.BottomLeftExpireIcon)
      itemView:EnableComponent(EComp.BottomLeftExpireIcon, true)
      if expireIconComp and expireIconComp:IsVisible() then
        expireIconComp:SetRenderTranslation(FVector2D(0, -52))
      end
    else
      itemView:EnableComponent(EComp.BottomLeftExpireIcon, false)
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 447-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_UpdateItemView]
SelectionAssemblyDeposCellV2.UpdateItemView = function(self, itemId)
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if slotGroupId == ESlotGroup.OutFit then
    self:_UpdateOutfitItemView(itemId)
  else
    self:_UpdatePlayerItemView(itemId)
  end
  local itemView = self._wtItemView[itemId]
  if itemView and self._focusItemView == itemView then
    self:_CheckInputSummary(itemView)
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 464-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_OnTheLimitHasBeenReached]
SelectionAssemblyDeposCellV2.OnTheLimitHasBeenReached = function(self, inArenaShopLimitType)
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    for id, itemView in pairs(self._wtItemView) do
      local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(id)
      if quickOperationDataInfo then
        local arenaShopLimitType = quickOperationDataInfo:GetArenaShopLimitType()
        if 0 < arenaShopLimitType and arenaShopLimitType == inArenaShopLimitType then
          local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
          local depositoryTotalNum = quickOperationDataInfo:GetDepositoryNum()
          self:_RefreshItemViewGoodsData(itemView)
          local bIsSufficient = goods:GetIsSufficient()
          if bIsSufficient then
            local limitGroupData = Module.ArmedForce.Field:GetlimitGroupDataByType(arenaShopLimitType)
            if limitGroupData then
              local curUsedLimitNum = limitGroupData.usedLimitNum
              local curTotalLimitNum = limitGroupData.totalLimitNum
              if curUsedLimitNum == curTotalLimitNum then
                bIsSufficient = false
              end
            else
              logerror("SelectionAssemblyDeposCellV2:_OnTheLimitHasBeenReached找不到限购data，数据有问题", arenaShopLimitType, id)
            end
          end
          if not goods:GetIsUnlock() then
            if 0 < depositoryTotalNum then
              itemView:EnableComponent(EComp.GreyMask, false)
            else
              itemView:EnableComponent(EComp.GreyMask, true)
            end
          elseif not bIsSufficient then
            local maskLockComp = itemView:GetComponent(EComp.GreyMask)
            if maskLockComp then
              maskLockComp:SetShowDesc(true)
              maskLockComp:SetDescText(Module.ArmedForce.Config.Loc.HasReachedLimit)
              itemView:EnableComponent(EComp.GreyMask, true)
            end
          end
        end
      end
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 515-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_UpdatePlayerItemView]
SelectionAssemblyDeposCellV2.UpdatePlayerItemView = function(self, itemId)
  local itemView = self._wtItemView[itemId]
  local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(itemId)
  if itemView and quickOperationDataInfo then
    local item = itemView.item
    local depositoryTotalNum = quickOperationDataInfo:GetDepositoryNum()
    local buyNum = quickOperationDataInfo:GetBuyNum()
    local moveNum = quickOperationDataInfo:GetMoveNum()
    local operateNum = quickOperationDataInfo:GetOperationNum()
    self:_RefreshTimeLimitIcon(itemView, itemView.item)
    if 0 < depositoryTotalNum then
      local depositoryTotalNumComp = itemView:GetComponent(EComp.BottomLeftIconText)
      if depositoryTotalNumComp then
        depositoryTotalNumComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Custom)
        local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_SafeRoom3D_Icon_0002.CommonHall_SafeRoom3D_Icon_0002'"
        itemView:EnableComponent(EComp.BottomLeftIconText, true)
        depositoryTotalNumComp:RefreshComponent()
        depositoryTotalNumComp:ShowIconAndText(iconPath, depositoryTotalNum)
      end
    else
      itemView:EnableComponent(EComp.BottomLeftIconText, false)
    end
    local dispensingComp = itemView:GetComponent(EComp.TopRightIconText)
    if 0 < operateNum then
      itemView:EnableComponent(EComp.TopRightIconText, true)
    else
      itemView:EnableComponent(EComp.TopRightIconText, false)
    end
    if dispensingComp then
      dispensingComp:SetNum(operateNum)
      local bShowError = false
      if Module.LobbySOLChallenge:CheckInSOLChallengeMode() and 0 < buyNum then
        local arenaShopLimitType = quickOperationDataInfo:GetArenaShopLimitType()
        if 0 < arenaShopLimitType then
          local limitGroupData = Module.ArmedForce.Field:GetlimitGroupDataByType(arenaShopLimitType)
          if limitGroupData then
            if 0 < limitGroupData.buyNum then
              bShowError = true
            end
          else
            logerror("SelectionAssemblyDeposCellV2:_UpdatePlayerItemView找不到限购data，数据有问题", arenaShopLimitType, itemId)
          end
        end
      end
      if bShowError then
        local wtErrorCanvasPanel = dispensingComp:GetErrorCanvasPanel()
        local bFlash = wtErrorCanvasPanel:GetVisibility() == ESlateVisibility.Collapsed or dispensingComp:GetVisibility() == ESlateVisibility.Collapsed
        dispensingComp:ShowErrorTips()
        if bFlash then
          dispensingComp:PlayFlashAni()
        end
      else
        dispensingComp:CloseErrorTips()
      end
    end
    local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(itemId)
    self:_RefreshItemViewGoodsData(itemView)
    if goods then
      if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
        local bIsSufficient = goods:GetIsSufficient()
        if bIsSufficient then
          local arenaShopLimitType = quickOperationDataInfo:GetArenaShopLimitType()
          if 0 < arenaShopLimitType then
            local limitGroupData = Module.ArmedForce.Field:GetlimitGroupDataByType(arenaShopLimitType)
            if limitGroupData then
              local curUsedLimitNum = limitGroupData.usedLimitNum
              local curTotalLimitNum = limitGroupData.totalLimitNum
              if curUsedLimitNum == curTotalLimitNum then
                bIsSufficient = false
              end
            else
              logerror("SelectionAssemblyDeposCellV2:_UpdatePlayerItemView找不到限购data，数据有问题", arenaShopLimitType, itemId)
            end
          end
        end
        if not goods:GetIsUnlock() then
          if 0 < depositoryTotalNum then
            itemView:EnableComponent(EComp.GreyMask, false)
          else
            itemView:EnableComponent(EComp.GreyMask, true)
          end
        elseif not bIsSufficient then
          if 0 < depositoryTotalNum then
            itemView:EnableComponent(EComp.GreyMask, false)
          else
            local maskLockComp = itemView:GetComponent(EComp.GreyMask)
            if maskLockComp then
              maskLockComp:SetDescText(Module.ArmedForce.Config.Loc.HasReachedLimit)
              itemView:EnableComponent(EComp.GreyMask, true)
            end
          end
        end
      elseif not goods:GetIsUnlock() or not goods:GetIsSufficient() then
        if 0 < depositoryTotalNum then
          itemView:EnableComponent(EComp.GreyMask, false)
        else
          itemView:EnableComponent(EComp.GreyMask, true)
        end
      end
    elseif not goods then
      if 0 < depositoryTotalNum then
        itemView:EnableComponent(EComp.GreyMask, false)
      else
        local maskLockComp = itemView:GetComponent(EComp.GreyMask)
        if maskLockComp then
          maskLockComp:SetDescText(Module.ArmedForce.Config.Loc.ShopItemNoPurchase)
          itemView:EnableComponent(EComp.GreyMask, true)
        end
      end
    end
  end
  if self._subViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
    self:CheckBulletAbnormal()
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 679-739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_UpdateOutfitItemView]
SelectionAssemblyDeposCellV2.UpdateOutfitItemView = function(self, itemId)
  local itemView = self._wtItemView[itemId]
  local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(itemId)
  if itemView and quickOperationDataInfo then
    local item = itemView.item
    local operateNum = quickOperationDataInfo:GetOperationNum()
    itemView:EnableComponent(EComp.BottomLeftIconText, false)
    local dispensingComp = itemView:GetComponent(EComp.TopRightIconText)
    if 0 < operateNum then
      itemView:EnableComponent(EComp.TopRightIconText, true)
    else
      itemView:EnableComponent(EComp.TopRightIconText, false)
    end
    if dispensingComp then
      dispensingComp:SetNum(operateNum)
    end
    itemView:EnableComponent(EComp.BottomRightIconText, false)
    local maskLockComp = itemView:GetComponent(EComp.GreyMask)
    local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(itemId)
    if goods and maskLockComp then
      if goods:GetIsUnlock() then
        maskLockComp:EnableComponent(false)
      else
        maskLockComp:EnableComponent(true)
        maskLockComp._wtDesc:Collapsed()
        maskLockComp._wtIcon:SelfHitTestInvisible()
      end
    end
  end
  if self._subViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
    self:CheckBulletAbnormal()
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 741-745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_RefreshALLItemViewGoodsData]
SelectionAssemblyDeposCellV2.RefreshALLItemViewGoodsData = function(self)
  for id, itemView in pairs(self._wtItemView) do
    self:_UpdateItemView(id)
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 747-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_RefreshItemViewGoodsData]
SelectionAssemblyDeposCellV2.RefreshItemViewGoodsData = function(self, itemView)
  local id = itemView.item.id
  local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(id)
  if quickOperationDataInfo then
    local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
    local cheapBuyChannel, minPrice, currencyClientType = goods:GetMinPrice()
    local iconTextPriceComp = itemView:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
    local priceStr = "--"
    if minPrice and 0 < minPrice then
      priceStr = CurrencyHelperTool.GetCurrencyNumFormatStr(minPrice, CurrencyHelperTool.EKMThousandsType.None)
    end
    local iconPath = ECurrencyClientType2ImgPath[currencyClientType]
    iconTextPriceComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Custom)
    itemView:EnableComponent(EComp.BottomRightIconText, true)
    iconTextPriceComp:RefreshComponent()
    iconTextPriceComp:ShowIconAndText(iconPath, priceStr)
    local maskLockComp = itemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
    maskLockComp:BindGoods(goods)
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 771-773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_OnCSAuctionGetSaleListBatchRes]
SelectionAssemblyDeposCellV2.OnCSAuctionGetSaleListBatchRes = function(self, res)
  self:_RefreshALLItemViewGoodsData()
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 777-810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_SortMedicineData]
SelectionAssemblyDeposCellV2.SortMedicineData = function(a, b)
  local itemSubTypeA = ItemHelperTool.GetSubTypeById(a)
  local itemSubTypeB = ItemHelperTool.GetSubTypeById(b)
  if itemSubTypeA ~= itemSubTypeB then
    return itemSubTypeA == EMedicineType.HemostasisMedicine or itemSubTypeB ~= EMedicineType.HemostasisMedicine and itemSubTypeA < itemSubTypeB
  end
  local qualityA = ItemConfigTool.GetItemQuality(a)
  local qualityB = ItemConfigTool.GetItemQuality(b)
  if qualityA ~= qualityB then
    return qualityA < qualityB
  end
  local configA = ItemConfigTool.GetItemConfigById(a)
  local configB = ItemConfigTool.GetItemConfigById(b)
  if configA and configB and configA.InitialGuidePrice ~= configB.InitialGuidePrice then
    return configA.InitialGuidePrice < configB.InitialGuidePrice
  end
  local cheapBuyChannelA, minPriceA, currencyClientTypeA = Module.ComparePrice:SimpleComparePrice(a)
  local cheapBuyChannelB, minPriceB, currencyClientTypeB = Module.ComparePrice:SimpleComparePrice(b)
  minPriceA = minPriceA or 0
  minPriceB = minPriceB or 0
  if minPriceA ~= minPriceB then
    return minPriceA < minPriceB
  else
    return a < b
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 812-872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_ProcessMedicineData]
SelectionAssemblyDeposCellV2.ProcessMedicineData = function(self)
  local title = Module.ArmedForce.Config.Loc.MedicineTypeString[self._type]
  self:SetType(0)
  self._wtTypeTitle:SetText(title)
  local allQuickOperationDataInfo = ArmedForceField:GetAllQuickOperationDataInfo()
  self._fitIds = {}
  local itemHealthtab = Module.ArmedForce.Config.itemHealthtab
  for _, quickOperationDataInfo in pairs(allQuickOperationDataInfo) do
    local id = quickOperationDataInfo:GetItemId()
    local healthRow = itemHealthtab[id]
    if healthRow.MedicineType == self._type then
      table.insert(self._fitIds, id)
    end
  end
  table.sort(self._fitIds, self._SortMedicineData)
  for _, id in ipairs(self._fitIds) do
    local quickOperationDataInfo = allQuickOperationDataInfo[id]
    if quickOperationDataInfo then
      local itemView = ArmedForceField:GetCellV2ItemViewUIInsPool()
      self._wtWrapBoxRoot:AddChild(itemView)
      if IsHD() then
        if self.PCSize then
          itemView:SetRootSize(self.PCSize.X, self.PCSize.Y)
        end
      elseif self.MobileSize then
        itemView:SetRootSize(self.MobileSize.X, self.MobileSize.Y)
      end
      self._wtItemView[id] = itemView
      local dispensingComp = itemView:GetComponent(EComp.TopRightIconText)
      
      local function fDispensingBtnClicked()
        Module.ArmedForce.Config.evtOnOperationItemViewDecreaseClicked:Invoke(itemView)
      end
      
      if dispensingComp then
        dispensingComp:BindDispensingBtnClickedCallback(fDispensingBtnClicked)
      end
      self:SetItemViewOperationLogic(itemView)
      self:_ReFreshItemView(quickOperationDataInfo:GetItem())
      if id == Module.Guide.Config.TakeItemAddHealth then
        Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyMedicineItem1, itemView)
      elseif id == Module.Guide.Config.TakeItemAddRecover then
        Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyMedicineItem2, itemView)
      end
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 879-895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_SortBulletData]
SelectionAssemblyDeposCellV2.SortBulletData = function(a, b)
  local qualityA = ItemConfigTool.GetItemQuality(a)
  local qualityB = ItemConfigTool.GetItemQuality(b)
  if qualityA ~= qualityB then
    return qualityA < qualityB
  end
  local cheapBuyChannelA, minPriceA, currencyClientTypeA = Module.ComparePrice:SimpleComparePrice(a)
  local cheapBuyChannelB, minPriceB, currencyClientTypeB = Module.ComparePrice:SimpleComparePrice(b)
  minPriceA = minPriceA or 0
  minPriceB = minPriceB or 0
  if minPriceA ~= minPriceB then
    return minPriceA < minPriceB
  else
    return a < b
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 897-971.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_ProcessBulletData]
SelectionAssemblyDeposCellV2.ProcessBulletData = function(self)
  self._bCanCheckBulletAbnormal = false
  self._wtAbnormalBtn:Collapsed()
  local slot = Server.InventoryServer:GetSlot(self._type, ESlotGroup.Preset)
  if not slot then
    logerror("SelectionAssemblyDeposCellV2:_ProcessBulletData() ==> slot is nil!", self._type)
    return
  end
  local equipItem = slot:GetEquipItem()
  if equipItem then
    self:SetType(1)
    self:_RefreshWeaponBulletData(self._type)
    local allQuickOperationDataInfo = ArmedForceField:GetAllQuickOperationDataInfo()
    self._fitIds = {}
    for _, quickOperationDataInfo in pairs(allQuickOperationDataInfo) do
      local id = quickOperationDataInfo:GetItemId()
      if ammoMgr:IsMatchWeapon(equipItem.id, id) then
        table.insert(self._fitIds, id)
      end
    end
    table.sort(self._fitIds, self._SortBulletData)
    for _, id in ipairs(self._fitIds) do
      local quickOperationDataInfo = allQuickOperationDataInfo[id]
      if quickOperationDataInfo then
        local itemView = ArmedForceField:GetCellV2ItemViewUIInsPool()
        self._wtWrapBoxRoot:AddChild(itemView)
        if IsHD() then
          if self.PCSize then
            itemView:SetRootSize(self.PCSize.X, self.PCSize.Y)
          end
        elseif self.MobileSize then
          itemView:SetRootSize(self.MobileSize.X, self.MobileSize.Y)
        end
        self._wtItemView[id] = itemView
        local dispensingComp = itemView:GetComponent(EComp.TopRightIconText)
        
        local function fDispensingBtnClicked()
          Module.ArmedForce.Config.evtOnOperationItemViewDecreaseClicked:Invoke(itemView)
        end
        
        if dispensingComp then
          dispensingComp:BindDispensingBtnClickedCallback(fDispensingBtnClicked)
        end
        if IsHD() and itemView.BindDispensingBtnTriggeredCallback then
          itemView:BindDispensingBtnTriggeredCallback(fDispensingBtnClicked)
        end
        self:SetItemViewOperationLogic(itemView)
        self:_ReFreshItemView(quickOperationDataInfo:GetItem())
        local targetQuality = 2
        if ItemConfigTool.GetItemQuality(id) == targetQuality and quickOperationDataInfo:GetDepositoryNum() > 0 then
          if self._type == ESlotType.MainWeaponLeft then
            Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyBulletMainSlot, itemView)
          elseif self._type == ESlotType.MainWeaponRight then
            Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyBulletSubSlot, itemView)
          end
        end
      end
    end
  end
  Timer.DelayCall(0.2, function()
    self._bCanCheckBulletAbnormal = true
    self:CheckBulletAbnormal()
  end, self)
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 974-1063.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_RefreshWeaponBulletData]
SelectionAssemblyDeposCellV2.RefreshWeaponBulletData = function(self, type, bPlayAnim)
  if type == self._type then
    local slot = Server.InventoryServer:GetSlot(self._type, ESlotGroup.Preset)
    local equipItem = slot:GetEquipItem()
    if equipItem then
      RuntimeIconTool.SetItemIcon(equipItem, self._wtWeaponIcon)
      local title = Module.Inventory.Config.SlotNameMapping[self._type]
      self._wtWeaponTypeTitle:SetText(title)
      self._wtWeaponTitle:SetText(equipItem.name)
      local propInfo = equipItem:GetRawPropInfo()
      local currentBulletNum, capacity = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(propInfo)
      if WeaponHelperTool.IsDualClipMag(propInfo) then
        currentBulletNum = currentBulletNum or 0
        capacity = capacity or 0
        local singleCapacity = math.floor(capacity / 2)
        local mainCurNum = currentBulletNum >= singleCapacity and singleCapacity or currentBulletNum
        local subCurNum = math.max(currentBulletNum - singleCapacity, 0)
        local mainParam = {countNum = mainCurNum, maxNum = singleCapacity}
        local subParam = {countNum = subCurNum, maxNum = singleCapacity}
        self._wtBulletCapacity:SetText(StringUtil.Key2StrFormat(Module.ArmedForce.Config.Loc.NumFormat, mainParam))
        self._wtSubAmmo:SetText(StringUtil.Key2StrFormat(Module.ArmedForce.Config.Loc.NumFormat, subParam))
        self._wtSubAmmoBorder:Visible()
        local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
        if table.isempty(bullets) then
          self:BP_SetQuality(0)
          self:BP_SetSubQuality(0)
        else
          local subShowBullet = 0 < subCurNum and bullets[#bullets] or nil
          local mainShowBullet
          if 0 < mainCurNum then
            local accNum = 0
            for _, bulletInfo in ipairs(bullets) do
              accNum = accNum + bulletInfo.num
              if mainCurNum <= accNum then
                mainShowBullet = bulletInfo
                break
              end
            end
          end
          local mainQuality = mainShowBullet and ItemConfigTool.GetItemQuality(mainShowBullet.id) or 1
          local subQuality = subShowBullet and ItemConfigTool.GetItemQuality(subShowBullet.id) or 1
          self:BP_SetQuality(mainQuality - 1)
          self:BP_SetSubQuality(subQuality - 1)
        end
      else
        local param = {countNum = currentBulletNum, maxNum = capacity}
        self._wtBulletCapacity:SetText(StringUtil.Key2StrFormat(Module.ArmedForce.Config.Loc.NumFormat, param))
        self._wtSubAmmoBorder:Collapsed()
        local curShowBullet = WeaponAssemblyTool.GetCurShowWeaponBullet(propInfo)
        if curShowBullet then
          local quality = ItemConfigTool.GetItemQuality(curShowBullet.id)
          self:BP_SetQuality(quality - 1)
        else
          self:BP_SetQuality(0)
        end
      end
      if bPlayAnim then
        self:PlayWidgetAnim(self.WBP_SelectionAssemblyDeposCell_V2_HighLight)
      end
      self:CheckBulletAbnormal()
      self:CheckBulletLimitGroupTips(equipItem)
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1065-1071.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_OnWeaponHovered]
SelectionAssemblyDeposCellV2.OnWeaponHovered = function(self)
  if self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState() then
    return
  end
  self:ShowCommonHoverTipsHDByWeapon(true)
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1073-1079.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_OnWeaponUnhovered]
SelectionAssemblyDeposCellV2.OnWeaponUnhovered = function(self)
  if self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState() then
    return
  end
  self:ShowCommonHoverTipsHDByWeapon(false)
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1081-1106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:OnWeaponClicked]
SelectionAssemblyDeposCellV2.OnWeaponClicked = function(self)
  if not IsHD() then
    local slot = Server.InventoryServer:GetSlot(self._type, ESlotGroup.Preset)
    if not slot then
      logerror("SelectionAssemblyDeposCellV2:OnWeaponClicked() ==> slot is nil!", self._type)
      return
    end
    local equipItem = slot:GetEquipItem()
    if equipItem then
      local function func()
        Module.ArmedForce.Config.evtRemoveWeaponBullet:Invoke(self._type)
        
        Module.ItemDetail:CloseItemDetailPanel()
      end
      
      local function fOnLoadCallback(detailIns)
        detailIns:SetAssemblyQuickOperationInfo(func)
      end
      
      local function fOnCloseCallback()
        self._itemDetailPanelHandle = nil
        self:SetWeaponSlotCompSelected(false)
      end
      
      self:SetWeaponSlotCompSelected(true)
      Module.ItemDetail:OpenItemDetailPanel(equipItem, self._wtWeaponBtn, nil, nil, nil, nil, fOnLoadCallback, nil, nil, fOnCloseCallback)
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1108-1165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:ShowCommonHoverTipsHDByWeapon]
SelectionAssemblyDeposCellV2.ShowCommonHoverTipsHDByWeapon = function(self, bHovered)
  if IsHD() then
    if bHovered then
      self._bShowAbnormal = false
      local slot = Server.InventoryServer:GetSlot(self._type, ESlotGroup.Preset)
      if not slot then
        logerror("SelectionAssemblyDeposCellV2:ShowCommonHoverTipsHDByWeapon() ==> slot is nil!", self._type)
        return
      end
      local equipItem = slot:GetEquipItem()
      if equipItem then
        local curShowBullet = WeaponAssemblyTool.GetCurShowWeaponBullet(equipItem:GetRawPropInfo())
        if curShowBullet then
          local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(curShowBullet.id)
          if quickOperationDataInfo then
            local bulletItem = quickOperationDataInfo:GetItem()
            local contents = QuickOperationLogic.GetBulletHoverTipsContents(equipItem, bulletItem)
            if not table.isempty(contents) then
              local tipsContents = {}
              table.insert(tipsContents, {
                id = UIName2ID.Assembled_CommonMessageTips_V1,
                data = {
                  textContent = bulletItem.name,
                  styleRowId = "C001"
                }
              })
              for index, str in ipairs(contents) do
                table.insert(tipsContents, {
                  id = UIName2ID.Assembled_CommonMessageTips_V2,
                  data = {textContent = str, styleRowId = "C002"}
                })
              end
              if not WidgetUtil.IsGamepad() then
                table.insert(tipsContents, {
                  id = UIName2ID.Assembled_CommonKeyTips_V2,
                  data = {
                    summaryList = {
                      {
                        actionName = "AssemblyQuickOperation_RemoveToBody"
                      }
                    }
                  }
                })
              end
              Module.ArmedForce:ShowAssembledTips(tipsContents, self)
            end
          end
        end
      end
    else
      Module.ArmedForce:RemoveAssembledTips(self)
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1167-1203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_InitShortCuts]
SelectionAssemblyDeposCellV2.InitShortCuts = function(self)
  local slot = Server.InventoryServer:GetSlot(self._type, ESlotGroup.Preset)
  if not slot then
    logerror("SelectionAssemblyDeposCellV2:_InitShortCuts() ==> slot is nil!", self._type)
    return
  end
  local equipItem = slot:GetEquipItem()
  if equipItem then
    local curShowBullet = WeaponAssemblyTool.GetCurShowWeaponBullet(equipItem:GetRawPropInfo())
    if curShowBullet then
      local inputSummaryList = {}
      table.insert(inputSummaryList, {
        actionName = "AssemblyQuickOperation_RemoveToBody",
        func = CreateCallBack(function()
          self:_UninitShortCuts()
          Module.ArmedForce.Config.evtRemoveWeaponBullet:Invoke(self._type)
        end, self),
        caller = self,
        bUIOnly = false,
        bHideIcon = false
      })
      Module.ArmedForce.Config.evtInputSummaryListChanged:Invoke(inputSummaryList)
    end
  end
  local actionName = "AssemblyQuickOperation_Remove"
  self._hRemoveWeaponBullet = self:AddInputActionBinding(actionName, EInputEvent.IE_Pressed, self._RemoveWeaponBullet, self, EDisplayInputActionPriority.UI_Tip)
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1205-1211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_UninitShortCuts]
SelectionAssemblyDeposCellV2.UninitShortCuts = function(self)
  if self._hRemoveWeaponBullet then
    self:RemoveInputActionBinding(self._hRemoveWeaponBullet)
    self._hRemoveWeaponBullet = nil
  end
  Module.ArmedForce.Config.evtInputSummaryListChanged:Invoke()
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1213-1228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_RemoveWeaponBullet]
SelectionAssemblyDeposCellV2.RemoveWeaponBullet = function(self)
  local slot = Server.InventoryServer:GetSlot(self._type, ESlotGroup.Preset)
  if not slot then
    logerror("SelectionAssemblyDeposCellV2:_RemoveWeaponBullet() ==> slot is nil!", self._type)
    return
  end
  self:ShowCommonHoverTipsHDByWeapon(false)
  local equipItem = slot:GetEquipItem()
  if equipItem then
    local curShowBullet = WeaponAssemblyTool.GetCurShowWeaponBullet(equipItem:GetRawPropInfo())
    if curShowBullet then
      Module.ArmedForce.Config.evtRemoveWeaponBullet:Invoke(self._type)
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1230-1232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:GetHoverWidget]
SelectionAssemblyDeposCellV2.GetHoverWidget = function(self)
  return self._wtWeaponBtn
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1234-1240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:GetTipsAnchor]
SelectionAssemblyDeposCellV2.GetTipsAnchor = function(self)
  if self._bShowAbnormal then
    return self._wtAbnormalTipsAnchor
  else
    return self._wtDFTipsAnchor
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1242-1247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_OnAbnormalHovered]
SelectionAssemblyDeposCellV2.OnAbnormalHovered = function(self)
  if self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState() then
    return
  end
  self:ShowCommonHoverTipsHD(true)
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1249-1254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_OnAbnormalUnhovered]
SelectionAssemblyDeposCellV2.OnAbnormalUnhovered = function(self)
  if self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState() then
    return
  end
  self:ShowCommonHoverTipsHD(false)
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1256-1272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:ShowCommonHoverTipsHD]
SelectionAssemblyDeposCellV2.ShowCommonHoverTipsHD = function(self, bHovered)
  self._bShowAbnormal = false
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  local curOutfitID = Module.ArmedForce.Field:GetCurOperationOutfitID()
  if bHovered then
    if self._abnormalStr then
      self._bShowAbnormal = true
      local contents = {}
      table.insert(contents, {
        id = UIName2ID.Assembled_CommonMessageTips_V2,
        data = {
          textContent = self._abnormalStr,
          styleRowId = "C001"
        }
      })
      Module.ArmedForce:ShowAssembledTips(contents, self)
    end
  else
    Module.ArmedForce:RemoveAssembledTips(self)
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1274-1305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:CheckBulletAbnormal]
SelectionAssemblyDeposCellV2.CheckBulletAbnormal = function(self)
  if self._bCanCheckBulletAbnormal then
    local slot = Server.InventoryServer:GetSlot(self._type, ESlotGroup.Preset)
    local weaponItem = slot:GetEquipItem()
    if weaponItem then
      local type = ItemHelperTool.GetSubTypeById(weaponItem.id)
      local checkData = Module.ArmedForce.Field:GetEquipmentCheckData(Module.ArmedForce.Config.EAbnormalType.LackBullet, type)
      if checkData and checkData.switch and checkData.checkValue then
        local value = MathUtil.GetRoundingNum(checkData.checkValue)
        local totalNum = 0
        for id, itemView in pairs(self._wtItemView) do
          local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(id)
          if quickOperationDataInfo then
            local operateNum = quickOperationDataInfo:GetOperationNum()
            totalNum = totalNum + operateNum
          end
        end
        local currentBulletNum, capacity = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(weaponItem:GetRawPropInfo())
        totalNum = totalNum + currentBulletNum
        if value > totalNum then
          local slotTypeName = Module.Inventory.Config.SlotNameMapping[self._type]
          self._abnormalStr = string.format(Module.ArmedForce.Config.Loc.AbnormalHoveredBulletTips, slotTypeName)
          self._wtAbnormalBtn:Visible()
        else
          self._abnormalStr = nil
          self._wtAbnormalBtn:Collapsed()
        end
      end
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1307-1336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:CheckBulletLimitGroupTips]
SelectionAssemblyDeposCellV2.CheckBulletLimitGroupTips = function(self, weaponItem)
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() and weaponItem then
    local bullets = WeaponAssemblyTool.GetWeaponBullets(weaponItem:GetRawPropInfo())
    if bullets and not table.isempty(bullets) then
      for _, bulletPropInfo in ipairs(bullets) do
        local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(bulletPropInfo.id)
        if quickOperationDataInfo then
          local arenaShopLimitType = quickOperationDataInfo:GetArenaShopLimitType()
          if 0 < arenaShopLimitType then
            local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(weaponItem.gid)
            if quickOperationItemData then
              local buyNum = quickOperationItemData.buyNum
              if 0 < buyNum then
                local limitGroupData = Module.ArmedForce.Field:GetlimitGroupDataByType(arenaShopLimitType)
                if limitGroupData and 0 < limitGroupData.buyNum then
                  self._wtlimitGroupTips:SelfHitTestInvisible()
                  return
                end
              end
            end
          end
        end
      end
    end
  end
  self._wtlimitGroupTips:Collapsed()
end

-- Original source @SelectionAssemblyDeposCellV2.lua, lines 1338-1347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:SetWeaponSlotCompSelected]
SelectionAssemblyDeposCellV2.SetWeaponSlotCompSelected = function(self, bSelected)
  self._bWeaponSelected = bSelected
  if bSelected then
    self._wtWeaponBtn:SelfHitTestInvisible()
    self._wtWeaponSlotCompSelected:SelfHitTestInvisible()
  else
    self._wtWeaponBtn:Visible()
    self._wtWeaponSlotCompSelected:Collapsed()
  end
end

return SelectionAssemblyDeposCellV2
