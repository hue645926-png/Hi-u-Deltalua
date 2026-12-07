-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker
-- Debug sources: @ItemDetailLogic_Helper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailLogic_Linker = {}

-- Original source @ItemDetailLogic_Helper.lua, lines 30-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetBadgeAchievementRowByBadgeId]
ItemDetailLogic_Linker.GetBadgeAchievementRowByBadgeId = function(badgeId)
  if not badgeId then
    return nil
  end
  local achievementTable = Facade.TableManager:GetTable("HZAchievement") or {}
  local targetBadgeId = tonumber(badgeId)
  for _, row in pairs(achievementTable) do
    if row.BadgeId then
      for _, rowBadgeId in ipairs(row.BadgeId) do
        if tonumber(rowBadgeId) == targetBadgeId then
          return row
        end
      end
    end
  end
  return nil
end

-- Original source @ItemDetailLogic_Helper.lua, lines 51-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsUpgradableBadgeItem]
ItemDetailLogic_Linker.IsUpgradableBadgeItem = function(itemId)
  if not itemId then
    return false
  end
  if ItemHelperTool.GetMainTypeById(itemId) ~= EItemType.HeroAccessory then
    return false
  end
  if ItemHelperTool.GetSubTypeById(itemId) ~= EHeroAccessroy.Badge then
    return false
  end
  local achievementRow = ItemDetailLogic.GetBadgeAchievementRowByBadgeId(itemId)
  return achievementRow ~= nil and achievementRow.Model == Module.Hero.Config.EBadgeType.Career and table.getkeynum(achievementRow.BadgeId or {}) > 1
end

-- Original source @ItemDetailLogic_Helper.lua, lines 68-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetBadgeCheckItemId]
ItemDetailLogic_Linker.GetBadgeCheckItemId = function(itemStructOrId)
  if not itemStructOrId then
    return nil
  end
  if type(itemStructOrId) ~= "table" then
    return itemStructOrId
  end
  local itemId = itemStructOrId.id
  if ItemDetailLogic.IsUpgradableBadgeItem(itemId) then
    return itemId
  end
  local modifyParam = tonumber(itemStructOrId.modifyParam)
  if modifyParam and 0 < modifyParam and ItemDetailLogic.IsUpgradableBadgeItem(modifyParam) then
    return modifyParam
  end
  return itemId
end

-- Original source @ItemDetailLogic_Helper.lua, lines 91-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetBadgeLevelByBadgeId]
ItemDetailLogic_Linker.GetBadgeLevelByBadgeId = function(badgeId)
  local achievementRow = ItemDetailLogic.GetBadgeAchievementRowByBadgeId(badgeId)
  if not achievementRow or not achievementRow.BadgeId then
    return nil
  end
  local targetBadgeId = tonumber(badgeId)
  for level, rowBadgeId in ipairs(achievementRow.BadgeId) do
    if tonumber(rowBadgeId) == targetBadgeId then
      return level
    end
  end
  local badgeDataRow = HeroHelperTool.GetHeroBadgeDataRow(badgeId)
  return badgeDataRow and badgeDataRow.BadgeLevel or nil
end

-- Original source @ItemDetailLogic_Helper.lua, lines 110-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CreateItemDetailBtns]
ItemDetailLogic_Linker.CreateItemDetailBtns = function(itemStruct, btnTypeList)
  if btnTypeList ~= nil then
    return btnTypeList
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    logerror("ItemDetailLogic.CreateItemDetailBtns btnTypeList == nil")
    return {}
  end
  btnTypeList = {}
  local isContainerItem = false
  local isPlayerEquipment = false
  local isAdapter = false
  local isExtendItem = false
  local isBlindBox = false
  local isNarrativeProps = false
  local isTreasureMap = false
  local isWeapon = false
  local isPoorWeapon = false
  local isRandomGift = false
  local itemFeature = itemStruct:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  local isKeyBoxUnlockItem = false
  local isSafeBox = false
  local isBullet = false
  local isKeyChain = false
  if featureType == EFeatureType.Equipment then
    isPlayerEquipment = itemFeature:IsPlayerEquipment()
    isContainerItem = itemFeature:IsContainerItem()
    isExtendItem = itemFeature:IsExtendItem()
    isSafeBox = itemFeature:IsSafeBox()
    isKeyChain = itemFeature:IsKeyChain()
  elseif featureType == EFeatureType.Reward then
    isBlindBox = itemFeature:IsBlindBox()
    isRandomGift = itemFeature:IsRandomGift()
  elseif featureType == EFeatureType.Default then
    isNarrativeProps = itemFeature:IsNarrativeProps()
    isTreasureMap = itemFeature:IsTreasureMap()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
    isPoorWeapon = itemFeature:IsPoorWeapon()
  elseif featureType == EFeatureType.Adapter then
    isAdapter = itemFeature:IsAdapter()
  elseif featureType == EFeatureType.KeyBoxUnlockItem then
    isKeyBoxUnlockItem = true
  elseif featureType == EFeatureType.Bullet then
    isBullet = true
  end

  local function AddBtnTypeList(btnType)
    table.insert(btnTypeList, btnType)
  end

  if isSafeBox then
  elseif isKeyChain then
  elseif (isWeapon or isPlayerEquipment) and not isKeyChain then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell)
    if isWeapon then
      if isPoorWeapon then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Maintain)
      elseif not itemFeature:IsAirBrush() then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Assembly)
      end
    elseif isPlayerEquipment and (itemFeature:IsBreastPlate() or itemFeature:IsHelmet()) then
      local maxDurability = itemFeature:GetDurabilityMaxValue()
      local curDurability = itemFeature:GetDurabilityCurValue()
      if maxDurability <= itemFeature.MIN_CAN_REPAIR_DURABILITY or maxDurability == curDurability then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.RepairGrey)
      else
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Repair)
      end
    end
    if itemStruct:IsEquipped() then
      AddBtnTypeList(ItemDetailLogic.GetButtonType().UnEquip)
    else
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Equip)
    end
  elseif isExtendItem then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell)
    local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
    if 0 < availableDepositNum then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.EquipExtItem)
    end
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
    if 1 < curDepositNum then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.ReplaceExtItem)
    end
  elseif isAdapter then
    if itemStruct:IsAdapterInGun() then
      AddBtnTypeList(ItemDetailLogic.GetButtonType().UnEquip)
    else
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell)
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Equip)
      if itemStruct:IsInUserContainer() then
        AddBtnTypeList(ItemDetailLogic.GetButtonType().PutBack)
      else
        AddBtnTypeList(ItemDetailLogic.GetButtonType().Carry)
      end
    end
  elseif isRandomGift then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Open)
  elseif isBlindBox then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.OpenBlind)
  elseif isKeyBoxUnlockItem then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Use)
  elseif isBullet then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell)
    if 1 < itemStruct.num then
      AddBtnTypeList(ItemDetailLogic.GetButtonType().Split)
    end
    if itemStruct:IsInUserContainer() then
      AddBtnTypeList(ItemDetailLogic.GetButtonType().PutBack)
    else
      AddBtnTypeList(ItemDetailLogic.GetButtonType().Carry)
    end
  else
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell)
    if 1 < itemStruct.num then
      AddBtnTypeList(ItemDetailLogic.GetButtonType().Split)
    end
    if itemStruct:IsInUserContainer() then
      AddBtnTypeList(ItemDetailLogic.GetButtonType().PutBack)
    else
      AddBtnTypeList(ItemDetailLogic.GetButtonType().Carry)
    end
  end
  return btnTypeList
end

-- Original source @ItemDetailLogic_Helper.lua, lines 281-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CreateItemDetailBtnsUI]
ItemDetailLogic_Linker.CreateItemDetailBtnsUI = function(itemStruct, parent, parentSlot, btnTypeList, btnNavId, addtionPanelSlot, loadFinishCallback, ...)
  btnTypeList = ItemDetailLogic.CreateItemDetailBtns(itemStruct, btnTypeList)

  local function fCanvasPanelSlotFormat(uiIns)
    if uiIns then
      local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(uiIns)
      if not canvasSlot then
        return
      end
      local anchors = FAnchors()
      anchors.Minimum = FVector2D(0, 0)
      anchors.Maximum = FVector2D(1, 0)
      if canvasSlot then
        canvasSlot:SetAnchors(anchors)
        canvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
      end
      canvasSlot:SetAutoSize(true)
      parent._wtDetailViewBtnIns = uiIns
    end
  end

  local extraParams = {
    ...
  }
  if btnNavId == nil then
    btnNavId = UIName2ID.ItemDetailDFCommonButtonV3S1
    
    local function fLoadFinCallback(mapPath2ResIns)
      Facade.UIManager:RemoveSubUIByParent(parent, parentSlot)
      for k, v in ipairs(btnTypeList) do
        local weakUiIns = Facade.UIManager:AddSubUI(parent, btnNavId, parentSlot, nil, itemStruct, v, addtionPanelSlot, table.unpack(extraParams))
        if weakUiIns and getfromweak(weakUiIns) then
          local uiIns = getfromweak(weakUiIns)
          if uiIns then
            fCanvasPanelSlotFormat(uiIns)
            if loadFinishCallback then
              loadFinishCallback(uiIns)
            end
          end
        else
          logerror("ItemDetailLogic.CreateItemDetailBtns:UIManager:AddSubUI: weakUiIns is nil!")
        end
      end
    end
    
    if Facade.UIManager:CheckUIHasBeenLoaded(btnNavId) then
      Facade.UIManager:RemoveSubUIByParent(parent, parentSlot)
      for k, v in ipairs(btnTypeList) do
        local weakUiIns = Facade.UIManager:AddSubUI(parent, btnNavId, parentSlot, nil, itemStruct, v, addtionPanelSlot, table.unpack(extraParams))
        if weakUiIns and getfromweak(weakUiIns) then
          local uiIns = getfromweak(weakUiIns)
          if uiIns then
            fCanvasPanelSlotFormat(uiIns)
            if loadFinishCallback then
              loadFinishCallback(uiIns)
            end
          end
        else
          logerror("ItemDetailLogic.CreateItemDetailBtns:UIManager:AddSubUI: weakUiIns is nil!")
        end
      end
    else
      Facade.UIManager:AsyncLoadUIResOnly(btnNavId, fLoadFinCallback)
    end
  else
    local function fLoadFinCallback(mapPath2ResIns)
      Facade.UIManager:RemoveSubUIByParent(parent, parentSlot)
      
      local weakUiIns = Facade.UIManager:AddSubUI(parent, btnNavId, parentSlot, nil, itemStruct, btnTypeList, addtionPanelSlot, table.unpack(extraParams))
      if weakUiIns and getfromweak(weakUiIns) then
        local uiIns = getfromweak(weakUiIns)
        if uiIns then
          fCanvasPanelSlotFormat(uiIns)
          if loadFinishCallback then
            loadFinishCallback(uiIns)
          end
        end
      else
        logerror("ItemDetailLogic.CreateItemDetailBtns:UIManager:AddSubUI: weakUiIns is nil!")
      end
    end
    
    if Facade.UIManager:CheckUIHasBeenLoaded(btnNavId) then
      Facade.UIManager:RemoveSubUIByParent(parent, parentSlot)
      local weakUiIns = Facade.UIManager:AddSubUI(parent, btnNavId, parentSlot, nil, itemStruct, btnTypeList, addtionPanelSlot, table.unpack(extraParams))
      if weakUiIns and getfromweak(weakUiIns) then
        local uiIns = getfromweak(weakUiIns)
        if uiIns then
          fCanvasPanelSlotFormat(uiIns)
          if loadFinishCallback then
            loadFinishCallback(uiIns)
          end
        end
      else
        logerror("ItemDetailLogic.CreateItemDetailBtns:UIManager:AddSubUI: weakUiIns is nil!")
      end
    else
      Facade.UIManager:AsyncLoadUIResOnly(btnNavId, fLoadFinCallback)
    end
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 379-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:ShowItemDetailPanel]
ItemDetailLogic_Linker.ShowItemDetailPanel = function(itemStruct, parentWidget, bFastEquippable, bShowBtn, btnTypeList, btnNavId, transBtnList, fPanelLoadCallback, layerLevel, bCanDrag, closeCallback, bNeedHideUnequipBulletBtn, bOpenFoldDetail, bOnCommonPop)
  local curOpenItemDetailPanelId = LogAnalysisTool.GetCurCurHaveItemDetailUI()
  LogAnalysisTool.SetCurHaveItemDetailUI(curOpenItemDetailPanelId)
  local bInGame = not Facade.GameFlowManager:CheckIsInFrontEnd()
  layerLevel = setdefault(layerLevel, 1)
  local itemDetailPanelHandle

  local function _fPanelLoadCallback(uiIns)
    local curHandleAtLevel = Module.ItemDetail.Field:GetPanelHandleByLevel(layerLevel)
    if curHandleAtLevel ~= itemDetailPanelHandle then
      logerror("[ADAPTER_RACE] ShowItemDetailPanel _fPanelLoadCallback aborted, handle stale.", " layerLevel=", layerLevel, " expected=", tostring(itemDetailPanelHandle), " actual=", tostring(curHandleAtLevel))
      Facade.UIManager:CloseUIByHandle(itemDetailPanelHandle)
      return
    end
    if fPanelLoadCallback then
      fPanelLoadCallback(uiIns)
    end
    if Module.Guide:IsSolMainGuiding() then
      uiIns:SetSourceDescVisible(false)
      uiIns:SetUsePlaceDescVisible(false)
    end
    if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
      local uiController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
      if uiController then
        uiController:SetUIToLastPos(uiIns)
      end
    end
  end

  if Facade.GameFlowManager:IsInOBMode() then
    btnTypeList = {}
  end
  itemDetailPanelHandle = Facade.UIManager:AsyncShowUI(bInGame and UIName2ID.ItemDetailPanelInGame or UIName2ID.ItemDetailPanel, _fPanelLoadCallback, nil, itemStruct, parentWidget, bFastEquippable, bShowBtn, btnTypeList, btnNavId, transBtnList, layerLevel, bCanDrag, closeCallback, bNeedHideUnequipBulletBtn, bOpenFoldDetail, bOnCommonPop)
  Module.ItemDetail.Field:SetPanelHandleByLevel(layerLevel, itemDetailPanelHandle)
  return itemDetailPanelHandle
end

-- Original source @ItemDetailLogic_Helper.lua, lines 483-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:ShowItemDetailPanelByFold]
ItemDetailLogic_Linker.ShowItemDetailPanelByFold = function(itemStruct, parentWidget, bFastEquippable, bShowBtn, btnTypeList, btnNavId, transBtnList, fPanelLoadCallback, layerLevel, bCanDrag, closeCallback, bNeedHideUnequipBulletBtn, bOpenFoldDetail, bOnCommonPop)
  local curOpenItemDetailPanelId = LogAnalysisTool.GetCurCurHaveItemDetailUI()
  LogAnalysisTool.SetCurHaveItemDetailUI(curOpenItemDetailPanelId)
  layerLevel = setdefault(layerLevel, 1)
  local itemDetailPanelHandle

  local function _fPanelLoadCallback(uiIns)
    local curHandleAtLevel = Module.ItemDetail.Field:GetPanelHandleByLevel(layerLevel)
    if curHandleAtLevel ~= itemDetailPanelHandle then
      logerror("[ADAPTER_RACE] ShowItemDetailPanelByFold _fPanelLoadCallback aborted, handle stale.", " layerLevel=", layerLevel, " expected=", tostring(itemDetailPanelHandle), " actual=", tostring(curHandleAtLevel))
      Facade.UIManager:CloseUIByHandle(itemDetailPanelHandle)
      return
    end
    if fPanelLoadCallback then
      fPanelLoadCallback(uiIns)
    end
    if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
      local uiController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
      if uiController then
        uiController:SetUIToLastPos(uiIns)
      end
    end
  end

  if Facade.GameFlowManager:IsInOBMode() then
    btnTypeList = {}
  end
  itemDetailPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.FoldItemDetail, _fPanelLoadCallback, nil, itemStruct, parentWidget, bFastEquippable, bShowBtn, btnTypeList, btnNavId, transBtnList, layerLevel, bCanDrag, closeCallback, bNeedHideUnequipBulletBtn, bOpenFoldDetail, bOnCommonPop)
  Module.ItemDetail.Field:SetPanelHandleByLevel(layerLevel, itemDetailPanelHandle)
  return itemDetailPanelHandle
end

-- Original source @ItemDetailLogic_Helper.lua, lines 583-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CanItemDetailPanelClose]
ItemDetailLogic_Linker.CanItemDetailPanelClose = function(layerLevel, absolutePoint, bMustTop)
  layerLevel = layerLevel or 1
  local allHandle = Module.ItemDetail.Field:GetPanelHandlesGreatThanLevel(layerLevel + 1)
  if bMustTop == true and Module.ItemDetail.Field:GetIsLastClosed() then
    return false
  end
  local bCanClose = true
  local uiIns
  for _, panelHandle in ipairs(allHandle) do
    if panelHandle then
      uiIns = panelHandle:GetUIIns()
      if uiIns and uiIns:IsHit(absolutePoint) then
        bCanClose = false
        return bCanClose
      end
    end
  end
  return bCanClose
end

-- Original source @ItemDetailLogic_Helper.lua, lines 604-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CloseItemDetailPanel]
ItemDetailLogic_Linker.CloseItemDetailPanel = function(layerLevel, bOnlyTop, bCloseByShowPanel, bCloseSimpleBtnPanel)
  bCloseSimpleBtnPanel = setdefault(bCloseSimpleBtnPanel, true)
  if DFHD_LUA == 1 and bCloseSimpleBtnPanel then
    ItemDetailLogic.CloseSimpleBtnListPanel()
  end
  if bOnlyTop then
    if Module.ItemDetail.Field:GetIsLastClosed() == false then
      local topHandle = Module.ItemDetail.Field:PopTopPanelHandle()
      if topHandle then
        ItemDetailLogic._CloseItemDetailPanelHandle(topHandle)
        Module.ItemDetail.Field:SetIsLastClosed(true)
      end
      if Module.ItemDetail.Field:GetPanelHandleNum() == 0 then
        LogAnalysisTool.ClearCurHaveItemDetailUI()
      end
      return
    else
      log("ItemDetailLogic.CloseItemDetailPanel 已经关闭了最上一个ui，本帧不继续关闭", bOnlyTop, Module.ItemDetail.Field:GetPanelHandleNum())
      return
    end
  end
  local allHandle = Module.ItemDetail.Field:GetPanelHandlesGreatThanLevel(layerLevel)
  Module.ItemDetail.Field:ClearPanelHandlesGreatThanLevel(layerLevel)
  for idx = #allHandle, 1, -1 do
    local panelHandle = allHandle[idx]
    if bOnlyTop and Module.ItemDetail.Field:GetIsLastClosed() then
      return
    end
    if panelHandle then
      ItemDetailLogic._CloseItemDetailPanelHandle(panelHandle)
      Module.ItemDetail.Field:SetIsLastClosed(true)
    end
  end
  if Module.ItemDetail.Field:GetPanelHandleNum() == 0 then
    LogAnalysisTool.ClearCurHaveItemDetailUI()
  end
  if bCloseByShowPanel then
  else
    Module.Looting:CloseItemDetailForLootPanel()
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 657-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:_CloseItemDetailPanelHandle]
ItemDetailLogic_Linker.CloseItemDetailPanelHandle = function(uiHandle)
  Facade.UIManager:CloseUIByHandle(uiHandle)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 675-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CloseAllCacheItemDetailPanelHandle]
ItemDetailLogic_Linker.CloseAllCacheItemDetailPanelHandle = function()
  Module.ItemDetail.Field:CloseAllItemDetailHandle()
end

-- Original source @ItemDetailLogic_Helper.lua, lines 679-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CloseAllItemDetailSubDetailPanelHandle]
ItemDetailLogic_Linker.CloseAllItemDetailSubDetailPanelHandle = function()
  Module.ItemDetail.Field:CloseAllItemDetailSubDetailHandle()
end

-- Original source @ItemDetailLogic_Helper.lua, lines 683-689.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetItemDetailPanel]
ItemDetailLogic_Linker.GetItemDetailPanel = function()
  local itemDetailPanelHandle = Module.ItemDetail.Field:GetMainPanelHandle()
  if itemDetailPanelHandle then
    return itemDetailPanelHandle:GetUIIns()
  end
  return nil
end

-- Original source @ItemDetailLogic_Helper.lua, lines 691-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OpenItemSplitPanel]
ItemDetailLogic_Linker.OpenItemSplitPanel = function(itemStruct, parentWidget)
  if parentWidget == nil then
    return
  end

  local function OnCancel()
    ItemDetailLogic.CloseItemSplitPanel()
  end

  local function OnSplitConfirm(itemStruct, splitNum)
    if ItemOperaTool.CheckRunWarehouseLogic() then
      ItemOperaTool.DoSplitItem(itemStruct, splitNum)
    else
      Module.Looting:DoSplitItem(itemStruct, splitNum)
    end
    OnCancel()
  end

  local btnTypeList = {}
  local btnType = {
    bEnable = true,
    txt = Module.ItemDetail.Config.Loc.split,
    txtCancel = Module.ItemDetail.Config.Loc.cancel,
    fOnClick = OnSplitConfirm,
    fOnCancelClick = OnCancel
  }
  table.insert(btnTypeList, btnType)

  local function fLoadFinCallback(view)
    view:OnInitExtraData(itemStruct, btnTypeList)
    view:UpdateSplitViewPosition(parentWidget)
  end

  local bHasCache = false
  local handle = Module.ItemDetail.Field:GetItemSplitPanelHandle()
  if handle then
    local view = handle:GetUIIns()
    if view and isvalid(view:GetCppInst()) then
      fLoadFinCallback(view)
      view:Show()
      bHasCache = true
    end
  end
  if not bHasCache then
    local handle = Facade.UIManager:AsyncShowUI(UIName2ID.ItemSplitPanel, fLoadFinCallback, nil, itemStruct, btnTypeList)
    Module.ItemDetail.Field:SetItemSplitPanelHandle(handle)
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 739-748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetIsSplitPanelOpened]
ItemDetailLogic_Linker.GetIsSplitPanelOpened = function()
  local handle = Module.ItemDetail.Field:GetItemSplitPanelHandle()
  if handle then
    local view = handle:GetUIIns()
    if view and isvalid(view:GetCppInst()) and view:IsVisible() then
      return true
    end
  end
  return false
end

-- Original source @ItemDetailLogic_Helper.lua, lines 750-758.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CloseItemSplitPanel]
ItemDetailLogic_Linker.CloseItemSplitPanel = function()
  local handle = Module.ItemDetail.Field:GetItemSplitPanelHandle()
  if handle then
    local uiIns = handle:GetUIIns()
    if uiIns then
      uiIns:Hide()
    end
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 760-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CloseItemSellPanel]
ItemDetailLogic_Linker.CloseItemSellPanel = function()
  local handle = Module.ItemDetail.Field:GetItemSellPanelHandle()
  if handle then
    local uiIns = handle:GetUIIns()
    if uiIns then
      uiIns:Hide()
    end
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 770-776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetTopItemDetailPanel]
ItemDetailLogic_Linker.GetTopItemDetailPanel = function()
  local itemDetailPanelHandle = Module.ItemDetail.Field:GetTopPanelHandle()
  if itemDetailPanelHandle then
    return itemDetailPanelHandle:GetUIIns()
  end
  return nil
end

-- Original source @ItemDetailLogic_Helper.lua, lines 778-784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetItemDetailPanelByLevel]
ItemDetailLogic_Linker.GetItemDetailPanelByLevel = function(layerLevel)
  local itemDetailPanelHandle = Module.ItemDetail.Field:GetPanelHandleByLevel(layerLevel)
  if itemDetailPanelHandle then
    return itemDetailPanelHandle:GetUIIns()
  end
  return nil
end

-- Original source @ItemDetailLogic_Helper.lua, lines 786-788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:SetIsLastClosed]
ItemDetailLogic_Linker.SetIsLastClosed = function(state)
  Module.ItemDetail.Field:SetIsLastClosed(state)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 791-798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetTipsConfig]
ItemDetailLogic_Linker.GetTipsConfig = function(tipsType)
  local cfgTable = Facade.TableManager:GetTable("TipsConfig")
  local cfg = cfgTable[tipsType]
  if cfg == nil then
    logwarning("[ItemDetailTips] No Tips Cfg, Tips Id:", tipsType)
  end
  return cfg
end

-- Original source @ItemDetailLogic_Helper.lua, lines 801-808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetWeaponTipsConfig]
ItemDetailLogic_Linker.GetWeaponTipsConfig = function(tipsType)
  local cfgTable = Facade.TableManager:GetTable("WeaponTipsConfig")
  local cfg = cfgTable[tipsType]
  if cfg == nil then
    logwarning("[GetWeaponTipsConfig] No Tips Cfg, Tips Id:", tipsType)
  end
  return cfg
end

-- Original source @ItemDetailLogic_Helper.lua, lines 810-842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OpenPopTips]
ItemDetailLogic_Linker.OpenPopTips = function(parentWidget, alignWidget, tipsText, bKeepParentClickState)
  local bCloseSuccess = ItemDetailLogic.ClosePopTips()
  if bCloseSuccess then
    return nil
  end
  local itemScreenPos = parentWidget:GetCachedGeometry():GetAbsolutePositionAtCoordinates(FVector2D(0.5, 0.5))
  local viewportLocalSize = UE.WidgetLayoutLibrary.GetViewportSize(GetGameInstance())
  local viewPortScale = UE.WidgetLayoutLibrary.GetViewportScale(GetGameInstance())
  local maxSize = viewportLocalSize / viewPortScale
  local uiNavId, offsetPadding
  if itemScreenPos.X > maxSize.X * 0.5 then
    uiNavId = UIName2ID.ItemPopTipsLeft
  else
    uiNavId = UIName2ID.ItemPopTipsRight
  end
  local popTipsHandle = Facade.UIManager:AsyncShowUI(uiNavId, nil, nil, parentWidget, alignWidget, tipsText, bKeepParentClickState)
  Module.ItemDetail.Field:SetPopTipsHandle(popTipsHandle)
  if parentWidget.SetChildHandle then
    parentWidget:SetChildHandle(handle)
  end
  return popTipsHandle
end

-- Original source @ItemDetailLogic_Helper.lua, lines 844-855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:ClosePopTips]
ItemDetailLogic_Linker.ClosePopTips = function()
  local handle = Module.ItemDetail.Field:GetPopTipsHandle()
  if handle == nil then
    return false
  end
  ItemDetailLogic._CloseItemDetailPanelHandle(handle)
  Module.ItemDetail.Field:SetPopTipsHandle(nil)
  Module.ItemDetail.Field:SetIsLastClosed(true)
  return true
end

-- Original source @ItemDetailLogic_Helper.lua, lines 857-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:ProcessOnStackUIPop]
ItemDetailLogic_Linker.ProcessOnStackUIPop = function()
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @ItemDetailLogic_Helper.lua, lines 861-864.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:ProcessOnUILodChanged]
ItemDetailLogic_Linker.ProcessOnUILodChanged = function()
  Module.ItemDetail:CloseAllPopUI()
  Module.ItemDetail:CloseAllCacheItemDetailPanelHandle()
end

-- Original source @ItemDetailLogic_Helper.lua, lines 866-868.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsExpItem]
ItemDetailLogic_Linker.IsExpItem = function(itemId)
  return tonumber(itemId) == EXP_ID
end

-- Original source @ItemDetailLogic_Helper.lua, lines 870-873.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsPrestige]
ItemDetailLogic_Linker.IsPrestige = function(itemId)
  local idType = string.sub(tostring(itemId), 1, 4)
  return tonumber(idType) == 2602
end

-- Original source @ItemDetailLogic_Helper.lua, lines 875-879.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsArchiveItem]
ItemDetailLogic_Linker.IsArchiveItem = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local subType = ItemHelperTool.GetSubTypeById(itemId)
  return itemMainType == EItemType.CollectableItem and subType == ECollectableType.Archive
end

-- Original source @ItemDetailLogic_Helper.lua, lines 881-889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsCurrencyItem]
ItemDetailLogic_Linker.IsCurrencyItem = function(itemId)
  local exCurrency = {
    LuckyCoin = 17666606666,
    NormalCoin = 17888808866,
    DeltaCoin = 17888808888,
    Specialcion = 17888808886
  }
  return table.contains(ECurrencyItemId, tonumber(itemId)) or table.contains(exCurrency, tonumber(itemId))
end

-- Original source @ItemDetailLogic_Helper.lua, lines 891-894.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsActivityItem]
ItemDetailLogic_Linker.IsActivityItem = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  return itemMainType == EItemType.ActivityItem
end

-- Original source @ItemDetailLogic_Helper.lua, lines 896-903.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsUnableDecipherBrick]
ItemDetailLogic_Linker.IsUnableDecipherBrick = function(itemStruct)
  local itemFeature = itemStruct:GetFeature(EFeatureType.Reward)
  if itemFeature then
    return itemFeature:IsUnableDecipherBrick()
  else
    return false
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 905-1010.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OpenSimpleBtnListPanel]
ItemDetailLogic_Linker.OpenSimpleBtnListPanel = function(itemStruct, btnTypeList, alignPosition, customCallbackOnClose, caller, customData)
  if DFHD_LUA == 1 then
    Module.ItemDetail:CloseAllPopUI()
    local handle = Module.ItemDetail.Field:GetSimpleBtnPanelHandle()
    if handle then
      Facade.UIManager:CloseUIByHandle(handle)
    end
    local excludeBtn = {
      ItemDetailLogic.GetButtonType().Split.btnType
    }
    local tempBtnTypeList = {}
    for _, btnType in ipairs(btnTypeList) do
      if not table.contains(excludeBtn, btnType.btnType) then
        table.insert(tempBtnTypeList, btnType)
      end
    end
    btnTypeList = tempBtnTypeList
    table.sort(btnTypeList, function(a, b)
      if a == b or a == nil or b == nil then
        return false
      end
      local aOrderAtTheBegin = table.orderfindkey(Module.ItemDetail.Config.ButtonAtTheBegin, a.btnType)
      local bOrderAtTheBegin = table.orderfindkey(Module.ItemDetail.Config.ButtonAtTheBegin, b.btnType)
      if IsConsole() then
        aOrderAtTheBegin = table.orderfindkey(Module.ItemDetail.Config.ButtonAtTheBeginConsole, a.btnType)
        bOrderAtTheBegin = table.orderfindkey(Module.ItemDetail.Config.ButtonAtTheBeginConsole, b.btnType)
      end
      if aOrderAtTheBegin or bOrderAtTheBegin then
        if aOrderAtTheBegin and bOrderAtTheBegin then
          return aOrderAtTheBegin < bOrderAtTheBegin
        end
        return aOrderAtTheBegin ~= false
      end
      local aOrderAtTheEnd = table.orderfindkey(Module.ItemDetail.Config.ButtonAtTheEnd, a.btnType)
      local bOrderAtTheEnd = table.orderfindkey(Module.ItemDetail.Config.ButtonAtTheEnd, b.btnType)
      if aOrderAtTheEnd or bOrderAtTheEnd then
        if aOrderAtTheEnd and bOrderAtTheEnd then
          return aOrderAtTheEnd < bOrderAtTheEnd
        end
        return aOrderAtTheEnd == false
      end
      if a.btnType ~= nil and b.btnType ~= nil and a.btnType ~= b.btnType then
        return a.btnType < b.btnType
      end
      return false
    end)
    local finalBtnInfoList = {}
    for _, btnInfo in ipairs(btnTypeList) do
      local function fOnClick()
        if btnInfo.fOnClick then
          LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_SimpleList)
          
          btnInfo.fOnClick(itemStruct, customData)
          ItemDetailLogic.CloseSimpleBtnListPanel()
        end
      end
      
      local function fGetSelectState()
        if btnInfo.fGetSelectState then
          return btnInfo.fGetSelectState(itemStruct)
        end
        return false
      end
      
      local function fGetTxt()
        if type(btnInfo.txt) == GlobalStr.FUNCTION then
          return btnInfo.txt(itemStruct)
        else
          return btnInfo.txt
        end
      end
      
      local newBtnInfo = {}
      newBtnInfo.btnType = btnInfo.simpleBtnType
      newBtnInfo.txt = fGetTxt()
      newBtnInfo.pcRightIcon = btnInfo.pcRightIcon
      newBtnInfo.fOnClick = fOnClick
      newBtnInfo.exParams = {}
      newBtnInfo.exParams.fGetSelectState = fGetSelectState
      table.insert(finalBtnInfoList, newBtnInfo)
    end
    local customCallback
    if customCallbackOnClose then
      customCallback = SafeCallBack(customCallbackOnClose, caller)
    end
    
    local function onBgClickCallback()
      ItemDetailLogic.CloseSimpleBtnListPanel()
    end
    
    local function onCloseCallback()
      if customCallback then
        customCallback()
      end
    end
    
    handle = Module.CommonWidget:OpenSimpleBtnListPanel(itemStruct, finalBtnInfoList, nil, onBgClickCallback, alignPosition, onCloseCallback)
    Module.ItemDetail.Field:SetSimpleBtnPanelHandle(handle)
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1012-1020.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CloseSimpleBtnListPanel]
ItemDetailLogic_Linker.CloseSimpleBtnListPanel = function()
  if DFHD_LUA == 1 then
    local handle = Module.ItemDetail.Field:GetSimpleBtnPanelHandle()
    if handle then
      Facade.UIManager:CloseUIByHandle(handle)
      Module.ItemDetail.Field:SetSimpleBtnPanelHandle(nil)
    end
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1023-1079.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OpenTransferItemBtnListPanel]
ItemDetailLogic_Linker.OpenTransferItemBtnListPanel = function(itemStruct, btnTypeList, alignPosition, customCallbackOnClose, caller, customData)
  if DFHD_LUA == 1 then
    Module.ItemDetail:CloseAllPopUI()
    local handle = Module.ItemDetail.Field:GetTransferItemBtnPanelHandle()
    if handle then
      Facade.UIManager:CloseUIByHandle(handle)
    end
    local finalBtnInfoList = {}
    for _, btnInfo in ipairs(btnTypeList) do
      local function fOnClick()
        if btnInfo.fOnClick then
          LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_SimpleList)
          
          btnInfo.fOnClick(itemStruct, customData)
          ItemDetailLogic.CloseTransferItemBtnListPanel()
        end
      end
      
      local function fGetSelectState()
        if btnInfo.fGetSelectState then
          return btnInfo.fGetSelectState(itemStruct)
        end
        return false
      end
      
      local function fGetTxt()
        if type(btnInfo.txt) == GlobalStr.FUNCTION then
          return btnInfo.txt(itemStruct)
        else
          return btnInfo.txt
        end
      end
      
      local newBtnInfo = {}
      newBtnInfo.btnType = btnInfo.simpleBtnType
      newBtnInfo.txt = fGetTxt()
      newBtnInfo.pcRightIcon = btnInfo.pcRightIcon
      newBtnInfo.fOnClick = fOnClick
      newBtnInfo.exParams = {}
      newBtnInfo.exParams.fGetSelectState = fGetSelectState
      table.insert(finalBtnInfoList, newBtnInfo)
    end
    local customCallback
    if customCallbackOnClose then
      customCallback = SafeCallBack(customCallbackOnClose, caller)
    end
    
    local function onBgClickCallback()
      ItemDetailLogic.CloseTransferItemBtnListPanel()
    end
    
    local function onCloseCallback()
      if customCallback then
        customCallback()
      end
    end
    
    handle = Module.CommonWidget:OpenTransferItemBtnListPanel(itemStruct, finalBtnInfoList, nil, onBgClickCallback, alignPosition, onCloseCallback)
    Module.ItemDetail.Field:SetTransferItemBtnPanelHandle(handle)
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1081-1089.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CloseTransferItemBtnListPanel]
ItemDetailLogic_Linker.CloseTransferItemBtnListPanel = function()
  if DFHD_LUA == 1 then
    local handle = Module.ItemDetail.Field:GetTransferItemBtnPanelHandle()
    if handle then
      Facade.UIManager:CloseUIByHandle(handle)
    end
    Module.ItemDetail.Field:SetTransferItemBtnPanelHandle(nil)
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1092-1124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsShowLabelMarkBtn]
ItemDetailLogic_Linker.IsShowLabelMarkBtn = function(itemStruct)
  local ItemDetailConfig = require("DFM.Business.Module.ItemDetailModule.ItemDetailConfig")
  local itemFeature = itemStruct:GetFeature()
  local bCollectionItem, bPermissionItem
  if itemFeature.IsCollecionItem and itemFeature:IsCollecionItem() then
    bCollectionItem = true
  end
  if itemFeature.IsPermissionItem and itemFeature:IsPermissionItem() then
    bPermissionItem = true
  end
  if itemFeature:GetFeatureType() == EFeatureType.Weapon or ItemDetailLogic.IsExpItem(itemStruct.id) or bPermissionItem or ItemDetailLogic.IsCurrencyItem(itemStruct.id) or bCollectionItem or itemFeature:GetFeatureType() == EFeatureType.Weapon then
    return false
  end
  if ItemDetailLogic.IsActivityItem(itemStruct.id) or ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.SocialAppearance or ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.HeroAccessory or ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.Hero or ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.Fashion or ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.VehicleSkin or ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.Adapter and ItemHelperTool.GetSubTypeById(itemStruct.id) == ItemConfig.EAdapterItemType.Pendant or ItemDetailLogic.IsPrestige(itemStruct.id) or ItemDetailLogic.IsArchiveItem(itemStruct.id) then
    return false
  end
  if itemFeature:GetFeatureType() == EFeatureType.Reward and itemFeature:IsUnableDecipherBrick() then
    return false
  end
  if not table.contains(ItemDetailConfig.ProcessedMarkAndPriceItemType, ItemHelperTool.GetMainTypeById(itemStruct.id)) then
    return false
  end
  return true
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1126-1158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsShowPrice]
ItemDetailLogic_Linker.IsShowPrice = function(itemStruct)
  local ItemDetailConfig = require("DFM.Business.Module.ItemDetailModule.ItemDetailConfig")
  local itemFeature = itemStruct:GetFeature()
  local bIsHongBao = itemFeature.IsHongBao and itemFeature:IsHongBao()
  local bIsRedEnvelope = itemFeature.IsRedEnvelope and itemFeature:IsRedEnvelope()
  if itemFeature.IsCollecionItem and itemFeature:IsCollecionItem() then
    return false
  elseif ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.WeaponSkin or ItemDetailLogic.IsCurrencyItem(itemStruct.id) or ItemDetailLogic.IsExpItem(itemStruct.id) or ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.VehicleSkin or ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.Adapter and ItemHelperTool.GetSubTypeById(itemStruct.id) == ItemConfig.EAdapterItemType.Pendant or ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.Equipment and ItemHelperTool.GetSubTypeById(itemStruct.id) == EEquipmentType.SafeBox or ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.Equipment and ItemHelperTool.GetSubTypeById(itemStruct.id) == EEquipmentType.KeyChain or ItemDetailLogic.IsActivityItem(itemStruct.id) or ItemDetailLogic.IsPrestige(itemStruct.id) then
    return false
  elseif ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.Receiver and ItemHelperTool.GetSubTypeById(itemStruct.id) == ItemConfig.EWeaponItemType.Melee then
    return false
  elseif itemFeature.IsUndecipheredBrick and itemFeature:IsUndecipheredBrick() or itemFeature.IsUnableDecipherBrick and itemFeature:IsUnableDecipherBrick() or itemFeature.IsDecipheredBrick and itemFeature:IsDecipheredBrick() then
    return false
  elseif ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.SocialAppearance then
    return false
  elseif ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.HeroAccessory then
    return false
  elseif not table.contains(ItemDetailConfig.ProcessedMarkAndPriceItemType, ItemHelperTool.GetMainTypeById(itemStruct.id)) then
    return false
  elseif bIsHongBao or bIsRedEnvelope then
    local bShowPrice = (not bIsHongBao or not ItemConfigTool.GetCannotRecycle(itemStruct.id)) and (not itemStruct.IsUnreceivedRedEnvelope or not itemStruct:IsUnreceivedRedEnvelope())
    return bShowPrice
  end
  return true
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1160-1200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsCommercializeItem]
ItemDetailLogic_Linker.IsCommercializeItem = function(itemStruct)
  local ItemDetailConfig = require("DFM.Business.Module.ItemDetailModule.ItemDetailConfig")
  local itemMainType = ItemHelperTool.GetMainTypeById(itemStruct.id)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemStruct.id)
  if itemMainType == EItemType.HeroAccessory then
    if itemSubType == EHeroAccessroy.Card then
      return true, ItemDetailConfig.Loc.Card
    elseif itemSubType == EHeroAccessroy.SparyPaint then
      return true, ItemDetailConfig.Loc.SparyPaint
    elseif itemSubType == EHeroAccessroy.AnimShow then
      return true, ItemDetailConfig.Loc.AnimShow
    elseif itemSubType == EHeroAccessroy.Gesture then
      return true, ItemDetailConfig.Loc.Gesture
    elseif itemSubType == EHeroAccessroy.Lines then
      return true, ItemDetailConfig.Loc.Lines
    elseif itemSubType == EHeroAccessroy.Execution then
      return true, ItemDetailConfig.Loc.Execution
    elseif itemSubType == EHeroAccessroy.Watch then
      return true, ItemDetailConfig.Loc.Watch
    elseif itemSubType == EHeroAccessroy.Badge then
      return true, ItemDetailConfig.Loc.Badge
    elseif itemSubType == EHeroAccessroy.RoleTitle then
      return true, ItemDetailConfig.Loc.RoleTitle
    elseif itemSubType == EHeroAccessroy.KillaLines then
      return true, ItemDetailConfig.Loc.KillaLines
    elseif itemSubType == EHeroAccessroy.SoldierProp then
      return true, ItemDetailConfig.Loc.SoldierProp
    end
  elseif itemMainType == EItemType.SocialAppearance then
    if itemSubType == ESocialAppearanceType.SocialAvatarTab then
      return true, ItemDetailConfig.Loc.SocialAvatarTab
    elseif itemSubType == ESocialAppearanceType.SocialMilitaryTab then
      return true, ItemDetailConfig.Loc.SocialMilitaryTab
    elseif itemSubType == ESocialAppearanceType.Title then
      return true, ItemDetailConfig.Loc.Title
    end
  elseif itemMainType == EItemType.Adapter and itemSubType == ItemConfig.EAdapterItemType.Pendant then
    return true, ItemDetailConfig.Loc.Pendant
  end
  return false, ""
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1203-1223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CloseLastPopUI]
ItemDetailLogic_Linker.CloseLastPopUI = function()
  if DFHD_LUA == 1 then
    local handle = Module.ItemDetail.Field:GetSimpleBtnPanelHandle()
    if handle then
      Facade.UIManager:CloseUIByHandle(handle)
    end
    Module.ItemDetail.Field:SetSimpleBtnPanelHandle(nil)
    ItemDetailLogic.CloseTransferItemBtnListPanel()
  end
  ItemDetailLogic.ClosePopTips()
  ItemDetailLogic.CloseItemDetailPanel(nil, true)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1226-1227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:SendDataToSafeHouse]
ItemDetailLogic_Linker.SendDataToSafeHouse = function(itemStruct, btnType, itemId)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1230-1265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:isShowSourceAndUsePlace]
ItemDetailLogic_Linker.isShowSourceAndUsePlace = function(itemInfo)
  local itemId = itemInfo.id
  local weaponFeature = itemInfo:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsShowPoorWeapon() then
    itemId = weaponFeature:GetPoorWeaponId()
  end
  if ItemDetailLogic.IsExpItem(itemId) or ItemDetailLogic.IsCurrencyItem(itemId) then
    return false
  end
  if ItemHelperTool.IsArmedForceUniquePropByItem(itemInfo) then
    return false
  end
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    return false
  end
  local itemFeature = itemInfo:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Equipment and itemFeature:IsExtendItem() and not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return false
  end
  if featureType == EFeatureType.Default and itemFeature.IsPokerBoxItem and itemFeature:IsPokerBoxItem() then
    return false
  end
  return true
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1268-1627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:InitSource]
ItemDetailLogic_Linker.InitSource = function(itemInfo, allSourceInfo)
  if not ItemDetailLogic.isShowSourceAndUsePlace(itemInfo) then
    return
  end
  local ItemDetailConfig = require("DFM.Business.Module.ItemDetailModule.ItemDetailConfig")
  local ShopHelperTool = require("DFM.StandaloneLua.BusinessTool.ShopHelperTool")
  local JumpConfig = require("DFM.Business.Module.JumpModule.JumpConfig")
  local ShopTable = Facade.TableManager:GetTable("Trader")
  local itemId = itemInfo.id
  local weaponFeature = itemInfo:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsShowPoorWeapon() then
    itemId = weaponFeature:GetPoorWeaponId()
  end
  local recId
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  if itemMainType == EItemType.Weapon then
    recId = weaponFeature:GetWeaponRecId()
  end
  local defaultPresetId
  if itemMainType == EItemType.Receiver then
    local recRowData = URecFunctionTableManager.Get():GetRow(itemId)
    if recRowData then
      defaultPresetId = recRowData.DefaultPreset
    end
  end
  local sourceList, usageList, canBeBuild = Module.BlackSite:GetJumpInfoByItemId(defaultPresetId or itemId)
  local gotoMapCallback = SafeCallBack(function(caller, data)
    LogAnalysisTool.DoSendJumpItemSourceUILog(ItemDetailConfig.EItemSourceDetail.Loot)
    if Server.TeamServer:IsMember() then
      Module.CommonTips:ShowSimpleTip(ItemDetailConfig.Loc.cantChooseMap)
      return
    end
    Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.SandBoxMap, data.jumpArgs)
  end)
  local gotoAuctionCallback = SafeCallBack(function(caller, data)
    Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.Auction, data.jumpArgs)
    LogAnalysisTool.DoSendJumpItemSourceUILog(ItemDetailConfig.EItemSourceDetail.Auction)
  end)
  local gotoSourceSafeHouseCallback = SafeCallBack(function(caller, data)
    Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.BlackSite, data.jumpArgs)
    LogAnalysisTool.DoSendJumpItemSourceUILog(ItemDetailConfig.EItemSourceDetail.SafeHouseProduce)
  end)
  local gotoUsePlaceSafeHouseCallback = SafeCallBack(function(caller, data)
    Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.BlackSite, data.jumpArgs)
    LogAnalysisTool.DoSendJumpItemSourceUILog(ItemDetailConfig.EItemUsePlace.Produce)
  end)
  local gotoShopExchangeCallback = SafeCallBack(function(caller, data)
    local function jumpCallback(exchangeId)
      return Module.Shop:JumpToShopItemViewByExchangeId(exchangeId, itemInfo.gid)
    end
    
    Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.Shop, data.jumpArgs, jumpCallback)
    LogAnalysisTool.DoSendJumpItemUsePlaceUILog(ItemDetailConfig.EItemUsePlace.Exchange)
  end)
  local bIsChallenge = ItemOperaTool.CheckRunSolChallengeMode()
  local sourceInfo = {}
  sourceInfo.dataList = {}
  local insertIDX = 0
  local itemCfg = ItemConfigTool.GetItemConfigById(itemId)
  local sandBoxMapUtil = Module.SandBoxMap:GetSandBoxMapUtil()
  if itemCfg and 0 < #itemCfg.SourceMapId then
    sourceInfo.sourceType = ItemDetailConfig.EItemSource.Loot
    sourceInfo.dataList = {}
    for idx, mapId in ipairs(itemCfg.SourceMapId) do
      if mapId ~= 0 then
        local data = {}
        local realMapId = mapId
        local mapCfg = Server.GameModeServer:GetWorldEntranceInfoByMapID(mapId)
        if mapCfg and mapCfg.EntranceIdx == -1 then
          mapCfg, realMapId = Server.GameModeServer:GetWorldEntranceInfoByMapIDPrefix(mapId)
        end
        if mapCfg then
          local bLock = sandBoxMapUtil.IsTargetPointLocked(mapCfg)
          if bLock then
            local subMode = MatchSubMode.SOLPMC
            local subModeLower = Server.GameModeServer:GetTargetLowestSubModeByMapId(mapId)
            if subModeLower then
              subMode = subModeLower
            else
              logerror("GetTargetLowestSubModeByMapId is nil! mapId:", mapId)
            end
            local reason = Server.GameModeServer:GetTargetLockReasonByMapId(mapId)
            if reason == MapBoardLockReason.MapLockByLevel then
              local level = Server.GameModeServer:GetUnlockLevelByMapId(mapId)
              if level == -1 then
                loginfo("not MatchSubMode.SOLPMC!", mapId)
                level = sandBoxMapUtil.GetTargetPointUnlockLevel(mapCfg, MatchSubMode.HighYieldSOLPMC)
              end
              data.descContent = string.format(Module.SandBoxMap.Config.Loc.UnlockLevelTip, level)
            else
              data.descContent = Module.SandBoxMap.Config.Loc.MapNotInOpenTime
            end
            data.showBtn = false
          else
            data.descContent = itemCfg.SourceMapDesc[idx]
            data.showBtn = true
            data.btnCallback = gotoMapCallback
            data.jumpArgs = realMapId
            data.btnText = ItemDetailConfig.Loc.gotoLoot
            data.canGet = true
          end
          data.title = itemCfg.SourceMapTitle[idx] or ""
          data.sortIDX = ItemDetailConfig.SourceAndUsageTypeIDX.resource
          data.insertIDX = insertIDX
          insertIDX = insertIDX + 1
          table.insert(sourceInfo.dataList, data)
        else
          logerror("itemDetail source map cfg is nil", mapId)
        end
      end
    end
    table.insert(allSourceInfo, sourceInfo)
  end
  insertIDX = 0
  sourceInfo = {}
  sourceInfo.sourceType = ItemDetailConfig.EItemSource.More
  sourceInfo.dataList = {}
  table.insert(allSourceInfo, sourceInfo)
  local jumpToShopData = Module.Shop:GetJumpBuyDataById(recId or itemId)
  if jumpToShopData then
    local itemForShop
    if recId then
      itemForShop = ItemBase:New(recId)
      local weaponDesc = WeaponAssemblyTool.PresetRow_to_Desc(itemId)
      itemForShop:SetRawDescObj(weaponDesc)
    else
      itemForShop = itemInfo
    end
    local data = {}
    local shopItem = Server.ShopServer:GetSItemDetailStructByExchangeId(jumpToShopData.exchangeId)
    if shopItem and ShopTable[shopItem.merchantId] then
      local traderTxt = ShopTable[shopItem.merchantId].TraderCenterType
      data.title = StringUtil.SequentialFormat(ItemDetailConfig.Loc.newSourceBuy, traderTxt)
      local bUnlock = shopItem:GetIsUnlock()
      local jumpFunc = SafeCallBack(function(caller, jumpData)
        Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.Shop, nil, jumpToShopData.fOnJumpCallbackIns)
        LogAnalysisTool.DoSendJumpItemSourceUILog(ItemDetailConfig.EItemSourceDetail.ShopBuy)
      end)
      data.btnCallback = jumpFunc
      if bUnlock then
        if not shopItem:GetIsSufficient() then
          data.descContent = ItemDetailConfig.Loc.saleEnd
          data.btnText = ItemDetailConfig.Loc.gotoLook
          data.canGet = false
          data.showBtn = true
          data.insertIDX = insertIDX
        else
          local descText = ItemDetailConfig.Loc.sourceBuyDesc
          descText = string.format(descText, ShopHelperTool.GetShopBuyPriceRichTextByItemV2(itemForShop, 1, false, true))
          data.moneyContent = descText
          data.showBtn = true
          data.btnText = ItemDetailConfig.Loc.gotoBuy
          data.canGet = true
          data.insertIDX = insertIDX
        end
      else
        data.btnText = ItemDetailConfig.Loc.gotoLook
        data.descContent = shopItem:GetUnlockLvText(true)
        data.showBtn = true
        data.insertIDX = insertIDX
      end
      data.sortIDX = data.canGet and ItemDetailConfig.SourceAndUsageTypeIDX.canBuy or ItemDetailConfig.SourceAndUsageTypeIDX.canNotBuy
      insertIDX = insertIDX + 1
      table.insert(sourceInfo.dataList, data)
    end
  end
  local durabilityLv = Server.AuctionServer:CheckEquipmentLevel(itemInfo)
  local weaponFeature = itemInfo:GetFeature(EFeatureType.Weapon)
  local type = ItemHelperTool.GetMainTypeById(itemId)
  local jumpToAuctionData
  local bAddAuction = not bIsChallenge
  if bAddAuction then
    if type == EItemType.Weapon then
      local itemBase = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(weaponFeature:GetWeaponRecId())
      if itemBase then
        jumpToAuctionData = Module.Auction:GetJumpInfoByItemId(itemBase.id, durabilityLv)
      end
    else
      jumpToAuctionData = Module.Auction:GetJumpInfoByItemId(itemId, durabilityLv)
    end
    if weaponFeature and type and weaponFeature:IsWeapon() and type ~= EItemType.Weapon then
      local itemBase = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(itemId)
      if itemBase then
        jumpToAuctionData = Module.Auction:GetJumpInfoByItemId(itemBase.id, durabilityLv)
      end
    end
  end
  if jumpToAuctionData then
    for _, jumpData in ipairs(jumpToAuctionData) do
      local data = {}
      data.title = ItemDetailConfig.Loc.sourceAuction
      if jumpData.bUnlock then
        if 0 >= jumpData.curNum then
          data.descContent = ItemDetailConfig.Loc.saleEnd
        elseif jumpData.averagePriceStr then
          local currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(itemInfo)
          local moneyRichText = ECurrencyClientType2RichIconTxtV2[currencyClientType] .. MathUtil.GetNumberFormatStr(itemInfo:GetSingleSellPrice())
          data.moneyContent = string.format(ItemDetailConfig.Loc.sourceAuctionDesc, moneyRichText)
        end
        data.showBtn = true
        data.btnCallback = gotoAuctionCallback
        data.jumpArgs = jumpData.jumpArgs
        if 0 < jumpData.curNum then
          data.btnText = ItemDetailConfig.Loc.gotoBuy
          data.canGet = true
          data.insertIDX = insertIDX
        else
          data.btnText = ItemDetailConfig.Loc.gotoLook
          data.canGet = false
          data.insertIDX = insertIDX
        end
      else
        data.descContent = ItemDetailConfig.Loc.curLock
        data.showBtn = false
        data.insertIDX = insertIDX
      end
      data.sortIDX = data.canGet and ItemDetailConfig.SourceAndUsageTypeIDX.canBuy or ItemDetailConfig.SourceAndUsageTypeIDX.canNotBuy
      insertIDX = insertIDX + 1
      table.insert(sourceInfo.dataList, data)
    end
  end
  insertIDX = 0
  local bAddProduce = not bIsChallenge
  if bAddProduce then
    for _, sourceData in ipairs(sourceList) do
      for formulaId, item in pairs(sourceData) do
        local data = {}
        data.title = ItemDetailConfig.Loc.newSourceSafeHouse
        if item.bUnlock then
          data.costList = item.materialList
          if item.bEnough then
            data.descContent = ItemDetailConfig.Loc.itemEnough
            data.btnText = ItemDetailConfig.Loc.gotoProduce
            data.canGet = true
            data.insertIDX = insertIDX
          else
            data.descContent = "<customstyle color=\"Color_DarkNegative\">" .. ItemDetailConfig.Loc.itemNotEnough .. "</>"
            data.btnText = ItemDetailConfig.Loc.gotoLook
            data.canGet = false
            data.insertIDX = insertIDX
          end
          data.showBtn = true
          data.btnCallback = gotoSourceSafeHouseCallback
          data.jumpArgs = formulaId
        else
          data.descContent = ItemDetailConfig.Loc.curLock
          data.descContent = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.howToLock, {
            deviceName = item.deviceName,
            unlockLv = item.Level
          })
          data.showBtn = false
          data.insertIDX = insertIDX
        end
        data.sortIDX = data.canGet and ItemDetailConfig.SourceAndUsageTypeIDX.canProduce or ItemDetailConfig.SourceAndUsageTypeIDX.canNotProduce
        insertIDX = insertIDX + 1
        table.insert(sourceInfo.dataList, data)
      end
    end
  end
  insertIDX = 0
  local jumpToExchangeData = Module.Shop:GetJumpExchangeDataListById(recId or itemId)
  if jumpToExchangeData then
    for _, jumpToShopData in ipairs(jumpToExchangeData) do
      local data = {}
      local shopItem = Server.ShopServer:GetSItemDetailStructByExchangeId(jumpToShopData.exchangeId)
      if shopItem and ShopTable[shopItem.merchantId] then
        local traderTxt = ShopTable[shopItem.merchantId].TraderCenterType
        data.title = StringUtil.SequentialFormat(ItemDetailConfig.Loc.newSourceExchange, traderTxt)
        local bUnlock = shopItem:GetIsUnlock()
        local jumpFunc = SafeCallBack(function(caller, jumpData)
          Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.Shop, nil, jumpToShopData.fOnJumpCallbackIns)
          LogAnalysisTool.DoSendJumpItemSourceUILog(ItemDetailConfig.EItemSourceDetail.ShopExchange)
        end)
        data.btnCallback = jumpFunc
        if bUnlock then
          local bEnough = shopItem:GetIsCostEnough(1)
          local bShopEnough = shopItem:GetIsSufficient()
          local costList = shopItem.priceItem:GetItemCostList()
          data.costList = costList
          if bEnough and bShopEnough then
            data.descContent = ItemDetailConfig.Loc.itemEnough
            data.btnText = ItemDetailConfig.Loc.gotoExchange
            data.canGet = true
            data.insertIDX = insertIDX
          else
            if not bShopEnough then
              data.descContent = "<customstyle color=\"Color_DarkNegative\">" .. ItemDetailConfig.Loc.canNotExchange2 .. "</>"
            else
              data.descContent = "<customstyle color=\"Color_DarkNegative\">" .. ItemDetailConfig.Loc.itemNotEnough2 .. "</>"
            end
            data.btnText = ItemDetailConfig.Loc.gotoLook
            data.canGet = false
            data.insertIDX = insertIDX
          end
          data.showBtn = true
        else
          data.btnText = ItemDetailConfig.Loc.gotoLook
          data.descContent = shopItem:GetUnlockLvText(true)
          data.showBtn = true
          data.insertIDX = insertIDX
        end
        data.sortIDX = data.canGet and ItemDetailConfig.SourceAndUsageTypeIDX.canExchange or ItemDetailConfig.SourceAndUsageTypeIDX.canNotExchange
        insertIDX = insertIDX + 1
        table.insert(sourceInfo.dataList, data)
      end
    end
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1630-1823.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:InitUsePlace]
ItemDetailLogic_Linker.InitUsePlace = function(itemInfo, allUsePlaceInfo)
  if not ItemDetailLogic.isShowSourceAndUsePlace(itemInfo) then
    return
  end
  local itemFeature = itemInfo:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Equipment and (itemFeature:IsContainerItem() or itemFeature:IsExtendItem()) then
    return
  end
  local ItemDetailConfig = require("DFM.Business.Module.ItemDetailModule.ItemDetailConfig")
  local ShopHelperTool = require("DFM.StandaloneLua.BusinessTool.ShopHelperTool")
  local JumpConfig = require("DFM.Business.Module.JumpModule.JumpConfig")
  local ShopTable = Facade.TableManager:GetTable("Trader")
  local itemId = itemInfo.id
  local weaponFeature = itemInfo:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsShowPoorWeapon() then
    itemId = weaponFeature:GetPoorWeaponId()
  end
  local recId
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  if itemMainType == EItemType.Weapon then
    recId = weaponFeature:GetWeaponRecId()
  end
  local sourceList, usageList, canBeBuild = Module.BlackSite:GetJumpInfoByItemId(itemId)
  local gotoMapCallback = SafeCallBack(function(caller, data)
    LogAnalysisTool.DoSendJumpItemSourceUILog(ItemDetailConfig.EItemSourceDetail.Loot)
    if Server.TeamServer:IsMember() then
      Module.CommonTips:ShowSimpleTip(ItemDetailConfig.Loc.cantChooseMap)
      return
    end
    Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.SandBoxMap, data.jumpArgs)
  end)
  local gotoAuctionCallback = SafeCallBack(function(caller, data)
    Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.Auction, data.jumpArgs)
    LogAnalysisTool.DoSendJumpItemSourceUILog(ItemDetailConfig.EItemSourceDetail.Auction)
  end)
  local gotoSourceSafeHouseCallback = SafeCallBack(function(caller, data)
    Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.BlackSite, data.jumpArgs)
    LogAnalysisTool.DoSendJumpItemSourceUILog(ItemDetailConfig.EItemSourceDetail.SafeHouseProduce)
  end)
  local gotoUsePlaceSafeHouseCallback = SafeCallBack(function(caller, data)
    Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.BlackSite, data.jumpArgs)
    LogAnalysisTool.DoSendJumpItemSourceUILog(ItemDetailConfig.EItemUsePlace.Produce)
  end)
  local gotoShopExchangeCallback = SafeCallBack(function(caller, data)
    local function jumpCallback(exchangeId)
      return Module.Shop:JumpToShopItemViewByExchangeId(exchangeId, itemInfo.gid)
    end
    
    Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.Shop, data.jumpArgs, jumpCallback)
    LogAnalysisTool.DoSendJumpItemUsePlaceUILog(ItemDetailConfig.EItemUsePlace.Exchange)
  end)
  local bIsChallenge = ItemOperaTool.CheckRunSolChallengeMode()
  local usePlaceInfo = {}
  usePlaceInfo.dataList = {}
  local insertIDX = 0
  local bAddBuild = not bIsChallenge
  if bAddBuild then
    usePlaceInfo.sourceType = ItemDetailConfig.EItemUsePlace.Build
    table.insert(allUsePlaceInfo, usePlaceInfo)
    if canBeBuild then
      local data = {}
      data.title = ItemDetailConfig.Loc.usePlaceBuild
      data.descContent = ItemDetailConfig.Loc.usePlaceBuildDesc
      data.showBtn = false
      data.sortIDX = ItemDetailConfig.SourceAndUsageTypeIDX.build
      table.insert(usePlaceInfo.dataList, data)
    end
  end
  usePlaceInfo = {}
  usePlaceInfo.sourceType = ItemDetailConfig.EItemUsePlace.Exchange
  usePlaceInfo.dataList = {}
  table.insert(allUsePlaceInfo, usePlaceInfo)
  local jumpToExchangeData = Module.Shop:GetCanExchangeIdListById(itemId)
  if jumpToExchangeData then
    for _, exchangeId in ipairs(jumpToExchangeData) do
      local data = {}
      local shopItem = Server.ShopServer:GetSItemDetailStructByExchangeId(exchangeId)
      if shopItem and ShopTable[shopItem.merchantId] then
        data.title = StringUtil.SequentialFormat(ItemDetailConfig.Loc.newUsePlaceExchange, shopItem:GetItemName())
        local bUnlock = shopItem:GetIsUnlock()
        if bUnlock then
          local costList = shopItem.priceItem:GetItemCostList()
          data.costList = costList
          local bEnough = shopItem:GetIsCostEnough(1)
          if bEnough then
            data.descContent = ItemDetailConfig.Loc.itemEnough
            data.btnText = ItemDetailConfig.Loc.gotoExchange
            data.canGet = true
            data.insertIDX = insertIDX
          else
            data.descContent = "<customstyle color=\"Color_DarkNegative\">" .. ItemDetailConfig.Loc.itemNotEnough .. "</>"
            data.btnText = ItemDetailConfig.Loc.gotoLook
            data.canGet = false
            data.insertIDX = insertIDX
          end
          data.showBtn = true
          data.btnCallback = gotoShopExchangeCallback
          data.jumpArgs = exchangeId
        else
          data.descContent = shopItem:GetUnlockLvText(true)
          data.showBtn = true
          data.btnText = ItemDetailConfig.Loc.gotoLook
          data.btnCallback = gotoShopExchangeCallback
          data.jumpArgs = exchangeId
          data.insertIDX = insertIDX
        end
        data.sortIDX = data.canGet and ItemDetailConfig.SourceAndUsageTypeIDX.canExchange or ItemDetailConfig.SourceAndUsageTypeIDX.canNotExchange
        insertIDX = insertIDX + 1
        table.insert(usePlaceInfo.dataList, data)
      end
    end
  end
  insertIDX = 0
  local bAddProduce = not bIsChallenge
  if bAddProduce then
    usePlaceInfo = {}
    usePlaceInfo.sourceType = ItemDetailConfig.EItemUsePlace.Produce
    usePlaceInfo.dataList = {}
    table.insert(allUsePlaceInfo, usePlaceInfo)
    for _, usePlaceData in ipairs(usageList) do
      for formulaId, item in pairs(usePlaceData) do
        local data = {}
        data.title = StringUtil.SequentialFormat(ItemDetailConfig.Loc.newUsePlaceProduce, item.name)
        if item.bUnlock then
          data.costList = item.useMaterialList
          if item.bEnough then
            data.descContent = ItemDetailConfig.Loc.itemEnough
            data.btnText = ItemDetailConfig.Loc.gotoProduce
            data.canGet = true
            data.insertIDX = insertIDX
          else
            data.descContent = "<customstyle color=\"Color_DarkNegative\">" .. ItemDetailConfig.Loc.itemNotEnough .. "</>"
            data.btnText = ItemDetailConfig.Loc.gotoLook
            data.canGet = false
            data.insertIDX = insertIDX
          end
          data.showBtn = true
          data.btnCallback = gotoUsePlaceSafeHouseCallback
          data.jumpArgs = formulaId
        else
          data.descContent = ItemDetailConfig.Loc.curLock
          data.descContent = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.howToLock, {
            deviceName = item.deviceName,
            unlockLv = item.Level
          })
          data.showBtn = false
          data.insertIDX = insertIDX
        end
        data.sortIDX = data.canGet and ItemDetailConfig.SourceAndUsageTypeIDX.canProduce or ItemDetailConfig.SourceAndUsageTypeIDX.canNotProduce
        insertIDX = insertIDX + 1
        table.insert(usePlaceInfo.dataList, data)
      end
    end
  end
  return
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1825-1837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CreateItemDetailView]
ItemDetailLogic_Linker.CreateItemDetailView = function(itemDetailViewType, loadFinishCallback)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1839-1848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnTryOpenItemDetailPanel]
ItemDetailLogic_Linker.OnTryOpenItemDetailPanel = function(widget, itemId, bSelect)
  log("OnTryOpenItemDetailPanel widget:", widget, "itemid:", itemId, "bSelect", bSelect)
  if bSelect then
    itemId = tonumber(itemId)
    local newItem = ItemBase:New(itemId)
    Module.ItemDetail:OpenItemDetailPanel(newItem, widget)
  else
    Module.ItemDetail:CloseItemDetailPanel()
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1850-1853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnBigMapClose]
ItemDetailLogic_Linker.OnBigMapClose = function()
  log("OnBigMapClose")
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1855-1858.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnWeaponStoreClose]
ItemDetailLogic_Linker.OnWeaponStoreClose = function()
  log("OnWeaponStoreClose")
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1860-1863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:HDToggleLegendsView]
ItemDetailLogic_Linker.HDToggleLegendsView = function()
  log("HDToggleLegendsView")
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1865-1869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnContractHudClose]
ItemDetailLogic_Linker.OnContractHudClose = function()
  log("OnContractHudClose")
  Module.ItemDetail:CloseAllPopUI()
  Module.CommonWidget:CancelDragDrop()
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1882-1889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:FindAmmoAuctionTab]
ItemDetailLogic_Linker.FindAmmoAuctionTab = function(ammoId)
  local propSlotConfig = Facade.TableManager:GetTable("PropSlotSubConfig")
  for tabIndex, slotInfo in pairs(propSlotConfig) do
    if string.find(slotInfo.PagePropTypes, tostring(ammoId)) then
      return tabIndex
    end
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1891-1905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:_CheckTransValid]
ItemDetailLogic_Linker.CheckTransValid = function(itemStruct)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    local bReady, readyState = Server.MatchServer:GetIsReadytoGo()
    if bReady then
      if readyState == 1 then
        Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.InMatching)
      elseif readyState == 2 then
        Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.InReadying)
      end
      return false
    end
  end
  return true
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1908-1925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:PreCreateSolUIs]
ItemDetailLogic_Linker.PreCreateSolUIs = function(task)
  log("ItemDetailLogic.PreCreateSolUIs")

  local function fOnPanelMainLoaded(ui)
    log("ItemDetailLogic.PreCreateSolUIs finish")
    ui:SetVisibility(ESlateVisibility.Collapsed)
    if task then
      Module.Preload:NotifyAsyncTaskDone(task)
    end
    
    local function _delay()
      ItemDetailLogic.CloseItemDetailPanel()
    end
    
    Timer.DelayCall(0, _delay)
  end

  Module.ItemDetail:OpenItemDetailPanel(ItemBase:New(Module.ItemDetail.Config.PreLoadSolItem), nil, nil, nil, nil, nil, fOnPanelMainLoaded)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1927-1929.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:SetCloseInfo]
ItemDetailLogic_Linker.SetCloseInfo = function(item)
  Module.ItemDetail.Field:SetCloseInfo(item)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1931-1940.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetFunctionParamByAdapterId]
ItemDetailLogic_Linker.GetFunctionParamByAdapterId = function(adapterId)
  local functionId = WeaponHelperTool.GetWeaponFunctionIdByItemId(adapterId)
  if functionId then
    local FunctionTableRow = ItemDetailLogic.GetWeaponpFunctionTableRowByFunctionId(functionId)
    if isvalid(FunctionTableRow) then
      return FunctionTableRow
    end
  end
  return nil
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1942-1954.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetWeaponpFunctionTableRowByFunctionId]
ItemDetailLogic_Linker.GetWeaponpFunctionTableRowByFunctionId = function(functionId)
  local functionID2RulesIDTab = WeaponHelperTool.GetWeaponFunctionID2RulesIDTab(functionId)
  if functionID2RulesIDTab then
    local parts = WeaponHelperTool.GetPartsFunctionDataTable()
    for _, rulesId in ipairs(functionID2RulesIDTab) do
      local row = parts[tostring(rulesId)]
      if row and row.Param1 == "ShotDistance" then
        return row
      end
    end
  end
  return nil
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1956-1977.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetBulletArmorPer]
ItemDetailLogic_Linker.GetBulletArmorPer = function(bulletId, piercingLevel)
  local ammoRow = WeaponHelperTool.GetAmmoConfig(bulletId)
  if ammoRow then
    local attackRow = WeaponHelperTool.GetAttackLevelConfig(ammoRow.AttackGroupId)
    if attackRow then
      if piercingLevel == 1 then
        return attackRow.Level1.HPDifferenceParam
      elseif piercingLevel == 2 then
        return attackRow.Level2.HPDifferenceParam
      elseif piercingLevel == 3 then
        return attackRow.Level3.HPDifferenceParam
      elseif piercingLevel == 4 then
        return attackRow.Level4.HPDifferenceParam
      elseif piercingLevel == 5 then
        return attackRow.Level5.HPDifferenceParam
      elseif piercingLevel == 6 then
        return attackRow.Level6.HPDifferenceParam
      end
    end
  end
  return 0
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1979-2000.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetBulletHelmetPer]
ItemDetailLogic_Linker.GetBulletHelmetPer = function(bulletId, piercingLevel)
  local ammoRow = WeaponHelperTool.GetAmmoConfig(bulletId)
  if ammoRow then
    local attackRow = WeaponHelperTool.GetAttackLevelConfig(ammoRow.AttackGroupId)
    if attackRow then
      if piercingLevel == 1 then
        return attackRow.Level1.HelmetHPDifferenceParam
      elseif piercingLevel == 2 then
        return attackRow.Level2.HelmetHPDifferenceParam
      elseif piercingLevel == 3 then
        return attackRow.Level3.HelmetHPDifferenceParam
      elseif piercingLevel == 4 then
        return attackRow.Level4.HelmetHPDifferenceParam
      elseif piercingLevel == 5 then
        return attackRow.Level5.HelmetHPDifferenceParam
      elseif piercingLevel == 6 then
        return attackRow.Level6.HelmetHPDifferenceParam
      end
    end
  end
  return 0
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2002-2055.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetRepairEfficTextByArmorLevel]
ItemDetailLogic_Linker.GetRepairEfficTextByArmorLevel = function(ArmorId, ArmorLevel)
  ArmorLevel = tonumber(ArmorLevel)
  if not ArmorLevel then
    logerror("ItemDetailLogic.GetRepairEfficByArmorLevel ArmorLevel is nil!")
    return nil
  end
  ArmorLevel = math.min(ArmorLevel, 6)
  ArmorLevel = math.max(ArmorLevel, 3)
  local ItemDetailConfig = require("DFM.Business.Module.ItemDetailModule.ItemDetailConfig")
  local RepairID = ItemDetailConfig.EArmorLevel2RepairID[ArmorLevel]
  if not RepairID then
    logerror("ItemDetailLogic.GetRepairEfficByArmorLevel ArmorLevel error! ArmorLevel ", ArmorLevel)
    return nil
  end
  local ItemHealthInfo = ItemConfigTool.GetHealthInfoById(RepairID)
  if isinvalid(ItemHealthInfo) then
    logerror("ItemDetailLogic.GetRepairEfficByArmorLevel ItemHealthInfo is nil! RepairID ", RepairID)
    return nil
  end
  local Durability = ItemHealthInfo.Durability
  local RepairRatio
  for _, info in pairs(ItemHealthInfo.RepairArmorIdList) do
    if info.ArmorID == ArmorId then
      RepairRatio = info.RepairRatio
      break
    end
  end
  if not RepairRatio then
    logerror("ItemDetailLogic.GetRepairEfficByArmorLevel ArmorId error! ArmorId ", ArmorLevel, ", RepairID ", RepairID)
    return nil
  end
  local armorInfo = ItemConfigTool.GetBodyArmorFunctionById(ArmorId)
  if isinvalid(armorInfo) then
    logerror("ItemDetailLogic.GetRepairEfficByArmorLevel armorInfo is nil! ArmorId ", ArmorId)
    return nil
  end
  local MaxDurability = armorInfo.MaxDurability
  local repairCount = Durability * RepairRatio / (MaxDurability - MaxDurability * armorInfo.DurabilityReductionRepairInGame)
  if repairCount < 1 then
    return ItemDetailConfig.Loc.MaintenanceEfficiency.level_1
  elseif repairCount <= 1.5 then
    return ItemDetailConfig.Loc.MaintenanceEfficiency.level_2
  else
    return ItemDetailConfig.Loc.MaintenanceEfficiency.level_3
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2057-2110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetRepairEfficTextByHelmetLevel]
ItemDetailLogic_Linker.GetRepairEfficTextByHelmetLevel = function(HelmetId, HelmetLevel)
  HelmetLevel = tonumber(HelmetLevel)
  if not HelmetLevel then
    logerror("ItemDetailLogic.GetRepairEfficByHelmetLevel HelmetLevel is nil!")
    return nil
  end
  HelmetLevel = math.min(HelmetLevel, 6)
  HelmetLevel = math.max(HelmetLevel, 3)
  local ItemDetailConfig = require("DFM.Business.Module.ItemDetailModule.ItemDetailConfig")
  local RepairID = ItemDetailConfig.EHelmetLevel2RepairID[HelmetLevel]
  if not RepairID then
    logerror("ItemDetailLogic.GetRepairEfficByHelmetLevel HelmetLevel error! HelmetLevel ", HelmetLevel)
    return nil
  end
  local ItemHealthInfo = ItemConfigTool.GetHealthInfoById(RepairID)
  if isinvalid(ItemHealthInfo) then
    logerror("ItemDetailLogic.GetRepairEfficByHelmetLevel ItemHealthInfo is nil! RepairID ", RepairID)
    return nil
  end
  local Durability = ItemHealthInfo.Durability
  local RepairRatio
  for _, info in pairs(ItemHealthInfo.RepairArmorIdList) do
    if info.ArmorID == HelmetId then
      RepairRatio = info.RepairRatio
      break
    end
  end
  if not RepairRatio then
    logerror("ItemDetailLogic.GetRepairEfficByHelmetLevel HelmetId error! HelmetId ", HelmetLevel, ", RepairID ", RepairID)
    return nil
  end
  local HelmetInfo = ItemConfigTool.GetHelmetArmorFunctionById(HelmetId)
  if isinvalid(HelmetInfo) then
    logerror("ItemDetailLogic.GetRepairEfficByHelmetLevel HelmetInfo is nil! HelmetId ", HelmetId)
    return nil
  end
  local MaxDurability = HelmetInfo.MaxDurability
  local repairCount = Durability * RepairRatio / (MaxDurability - MaxDurability * HelmetInfo.DurabilityReductionRepairInGame)
  if repairCount < 1 then
    return ItemDetailConfig.Loc.MaintenanceEfficiency.level_1
  elseif repairCount <= 1.5 then
    return ItemDetailConfig.Loc.MaintenanceEfficiency.level_2
  else
    return ItemDetailConfig.Loc.MaintenanceEfficiency.level_3
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2112-2121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:BindUserScrolledEvent]
ItemDetailLogic_Linker.BindUserScrolledEvent = function()
  if table.nums(Module.ItemDetail.Field.concernedScrollBoxList) > 0 then
    for _, scrollBox in pairs(Module.ItemDetail.Field.concernedScrollBoxList) do
      if not hasdestroy(scrollBox) then
        scrollBox.OnUserScrolled:Add(ItemDetailLogic.OnUserScrolled)
      end
    end
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(ItemDetailLogic.OnHandleMouseButtonDownEvent)
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2123-2130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:UnBindUserScrolledEvent]
ItemDetailLogic_Linker.UnBindUserScrolledEvent = function()
  for _, scrollBox in pairs(Module.ItemDetail.Field.concernedScrollBoxList) do
    if not hasdestroy(scrollBox) then
      scrollBox.OnUserScrolled:Remove(ItemDetailLogic.OnUserScrolled)
    end
  end
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Remove(ItemDetailLogic.OnHandleMouseButtonDownEvent)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2132-2134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnHandleMouseButtonDownEvent]
ItemDetailLogic_Linker.OnHandleMouseButtonDownEvent = function()
  Module.ItemDetail.Field.userScrolledInGap = false
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2136-2138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnUserScrolled]
ItemDetailLogic_Linker.OnUserScrolled = function()
  Module.ItemDetail.Field.userScrolledInGap = true
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2141-2249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetItemDesc]
ItemDetailLogic_Linker.GetItemDesc = function(itemInfo)
  local outStr = itemInfo.description
  local itemFeature = itemInfo:GetFeature(EFeatureType.Default)
  if itemFeature and itemFeature:IsArchiveItem() then
    outStr = Module.Archive:ProcessArchiveDesc(itemInfo)
  end
  if itemFeature and itemFeature:IsHongBao() then
    local senderNick = itemInfo:GetHongbaoSenderNick()
    if senderNick == "" then
      outStr = itemInfo.description
    else
      local ItemDetailConfig = require("DFM.Business.Module.ItemDetailModule.ItemDetailConfig")
      outStr = string.format(ItemDetailConfig.Loc.HongBaoDescription, senderNick)
    end
  end
  local bCanSignature4Football = itemFeature and itemFeature.CanSignature4Football and itemFeature:CanSignature4Football()
  if bCanSignature4Football then
    local signatureTable = {}
    signatureTable.Signature = ItemDetailLogic.GetFootballSignatureStr(itemInfo)
    outStr = StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.ItemDetailFootballSignatureText, signatureTable)
  end
  local bIsPaper = itemFeature and itemFeature.IsPaper and itemFeature:IsPaper()
  if bIsPaper then
    local paperStr = ItemDetailLogic.GetPaperStr(itemInfo)
    local bIsValid = paperStr and string.len(paperStr) > 0
    if bIsValid then
      outStr = paperStr
    end
  end
  local itemMainType = ItemHelperTool.GetMainTypeById(itemInfo.id)
  if itemMainType == EItemType.Weapon then
    local realWeaponCfg = ItemConfigTool.GetItemConfigById(itemInfo:GetFeature():GetWeaponRecId())
    if realWeaponCfg then
      outStr = realWeaponCfg.description
    end
  end
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local itemCfg = ItemConfigTool.GetItemArmedForceCfgNew(itemInfo.id)
  if itemCfg then
    if armedForceMode == EArmedForceMode.MP then
      outStr = itemCfg.MPDesc
    else
      outStr = itemCfg.SOLDesc
    end
  end
  if ItemHelperTool.GetMainTypeById(itemInfo.id) == EItemType.WeaponSkin then
    local skinsInfo = Facade.TableManager:GetTable("WeaponSkin/WeaponSkinDataTable")
    local skinInfo = skinsInfo[itemInfo.id]
    if skinInfo == nil then
      skinInfo = Facade.TableManager:GetRowByKey("WeaponSkin/MeleeWeaponSkinDataTable", tostring(itemInfo.id))
    end
    if not skinInfo then
      loginfo("please check WeaponSkinDataTable:", itemInfo.id)
    else
      outStr = skinInfo.SkinDescription
    end
  end
  if ItemHelperTool.GetMainTypeById(itemInfo.id) == EItemType.VehicleSkin then
    outStr = VehicleHelperTool.GetVehicleDescByID(itemInfo.id) or ""
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() and itemMainType == EItemType.Equipment and ItemHelperTool.GetSubTypeById(itemInfo.id) == EEquipmentType.SafeBox then
    local safeBoxSkinID = Module.Looting:GetSafeBoxSkinID()
    if safeBoxSkinID ~= 0 then
      local itemConfig = ItemConfigTool.GetItemConfigById(safeBoxSkinID)
      if itemConfig then
        outStr = itemConfig.Description
      end
    end
  end
  local extraRecord = itemInfo:GetExtraRecord()
  if itemInfo:GetOwnerPlayerId() ~= 0 and itemFeature and itemFeature:IsGoldNest() and extraRecord then
    outStr = StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.GoldNestDescription, {
      datetime = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(extraRecord.TimeStamp),
      playername = extraRecord.OwnerName
    })
  end
  if not outStr or outStr == "" then
    outStr = itemInfo.name
  end
  if type(outStr) ~= "string" then
    outStr = tostring(outStr)
  end
  return outStr
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2251-2265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:_WrapContinuousAscii]
ItemDetailLogic_Linker.WrapContinuousAscii = function(str)
  str = tostring(str)
  if not str or str == "" then
    return str
  end
  local ZWSP = "​"
  local result = str:gsub("([%w%p][%w%p]+)", function(asciiRun)
    local chars = {}
    for i = 1, #asciiRun do
      chars[#chars + 1] = asciiRun:sub(i, i)
    end
    return table.concat(chars, ZWSP)
  end)
  return result
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2267-2289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetPaperStr]
ItemDetailLogic_Linker.GetPaperStr = function(itemInfo)
  local paperStr
  local bIsValid = isvalid(itemInfo) and itemInfo.GetPaperPieceInfo
  if not bIsValid then
    return paperStr
  end
  local timeStamp, nickName, message, giftItemId = itemInfo:GetPaperPieceInfo()
  local bIsValid = timeStamp and timeStamp ~= 0 and nickName and nickName ~= "" and message and message ~= "" and giftItemId and giftItemId ~= 0
  if not bIsValid then
    return paperStr
  end
  local dateTable = os.date("*t", timeStamp)
  local paperTable = {}
  paperTable.PlayerName = nickName
  paperTable.Year = dateTable.year
  paperTable.month = dateTable.month
  paperTable.ItemName = ItemConfigTool.GetItemName(giftItemId)
  paperTable.Message = message
  return StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.ItemDetailPaperText, paperTable)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2291-2318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetFootballSignatureStr]
ItemDetailLogic_Linker.GetFootballSignatureStr = function(itemInfo)
  local signatureStr = Module.ItemDetail.Config.Loc.ItemDetailFootballSignatureNullText
  local bIsValid = isvalid(itemInfo) and itemInfo.GetFootballSignature
  if not bIsValid then
    return signatureStr
  end
  local footballSignature = itemInfo:GetFootballSignature()
  local bIsEmpty = table.isempty(footballSignature)
  if bIsEmpty then
    return signatureStr
  end
  local validFootballSignature = {}

  local function fIsValidStr(str)
    return str and string.len(str) > 0
  end

  for _, signature in pairs(footballSignature) do
    signature = tostring(signature)
    local bIsValid = fIsValidStr(signature)
    if bIsValid then
      table.insert(validFootballSignature, signature)
    end
  end
  bIsEmpty = table.isempty(validFootballSignature)
  if bIsEmpty then
    return signatureStr
  end
  return table.concat(validFootballSignature, tostring(Module.ItemDetail.Config.Loc.ItemDetailFootballSignatureSplit))
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2321-2389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetSocketArrayByWeaponDesc]
ItemDetailLogic_Linker.GetSocketArrayByWeaponDesc = function(WeaponDesc)
  local allNodeTree = UAssembleWeaponDataLibrary.GetAssemblePartNodesFromeDesc(WeaponDesc)
  local allWeaponPartNodes = allNodeTree.AllNodes
  local socketArray = {}
  local rootNodeSocketList
  for key, node in pairs(allWeaponPartNodes) do
    if node.NodeType == EModularPartNodeType.Adpater and node.AllSocketList:Num() > 0 then
      if rootNodeSocketList == nil then
        rootNodeSocketList = node.AllSocketList
      end
      for _, socket in pairs(node.AllSocketList) do
        local tempNode
        if 0 <= socket.AttachPartIndex then
          tempNode = allWeaponPartNodes:Get(socket.AttachPartIndex)
        end
        local luaSocket = GunsmithWeaponSocketBaseData:NewIns()
        luaSocket:SetData(socket, tempNode, socket.flag)
        local bShowable = Module.Gunsmith:GetIsShowSocketNode(luaSocket:GetValidPartItemList())
        if luaSocket:CanBeInteraction() and bShowable then
          table.insert(socketArray, luaSocket)
        end
      end
    end
  end
  if #socketArray ~= 0 then
    local function getSocketIdInRootNode(nodeIdx)
      for idx, socket in ipairs(rootNodeSocketList) do
        if socket.AttachPartIndex == nodeIdx then
          return socket.SocketId
        end
      end
      return 0
    end
    
    local function sortFunc(socket1, socket2)
      if socket1:GetSocketPartType() == ItemConfig.EAdapterItemType.Attacker then
        return true
      end
      if socket2:GetSocketPartType() == ItemConfig.EAdapterItemType.Attacker then
        return false
      end
      if socket1:GetParentPartIndex() == socket2:GetParentPartIndex() then
        return socket1:GetSocketID() < socket2:GetSocketID()
      end
      if socket1:GetParentPartIndex() == 0 then
        if socket2:GetParentPartIndex() == socket1:GetAttachPartIndex() then
          return true
        end
        return socket1:GetSocketID() < getSocketIdInRootNode(socket2:GetParentPartIndex())
      end
      if socket2:GetParentPartIndex() == 0 then
        if socket1:GetParentPartIndex() == socket2:GetAttachPartIndex() then
          return false
        end
        return getSocketIdInRootNode(socket1:GetParentPartIndex()) < socket2:GetSocketID()
      end
      return getSocketIdInRootNode(socket1:GetParentPartIndex()) < getSocketIdInRootNode(socket2:GetParentPartIndex())
    end
    
    table.sort(socketArray, sortFunc)
  end
  return socketArray
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2392-2398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetButtonType]
ItemDetailLogic_Linker.GetButtonType = function()
  if IsConsole() then
    return Module.ItemDetail.Config.ButtonTypeConsole
  else
    return Module.ItemDetail.Config.ButtonType
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2401-2413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CanChangeFireType]
ItemDetailLogic_Linker.CanChangeFireType = function(weaponID)
  local bIsValid = weaponID and weaponID ~= 0
  if not bIsValid then
    return false
  end
  local weaponList = Module.ItemDetail.Config.ShowFireTypeWeaponList
  local bIsEmpty = table.isempty(weaponList)
  if bIsEmpty then
    return false
  end
  return weaponList[weaponID]
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2415-2427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:SetFireType]
ItemDetailLogic_Linker.SetFireType = function(weaponDesc, bSinglePumpFireMode)
  local bIsValid = isvalid(weaponDesc)
  if not bIsValid then
    return
  end
  local weaponID = WeaponAssemblyTool.GetWeaponIDFromWeaponDescription(weaponDesc)
  local bCanChangeFireType = ItemDetailLogic.CanChangeFireType(weaponID)
  if not bCanChangeFireType then
    return
  end
  weaponDesc:SetSinglePumpFireMode(bSinglePumpFireMode)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2429-2437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsRedEnvelope]
ItemDetailLogic_Linker.IsRedEnvelope = function(itemStruct)
  local bIsValid = isvalid(itemStruct)
  if not bIsValid then
    return false
  end
  local itemFeature = itemStruct:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  return featureType == EFeatureType.Default and itemFeature:IsRedEnvelope()
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2439-2480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetRedEnvelopePriceRichText]
ItemDetailLogic_Linker.GetRedEnvelopePriceRichText = function(item, sellNum, bUseShortNum, bIncludeNum, customRichText, bThousands, FVec2D)
  sellNum = setdefault(sellNum, 1)
  bUseShortNum = setdefault(bUseShortNum, false)
  bIncludeNum = setdefault(bIncludeNum, false)
  FVec2D = setdefault(FVec2D, FVector2D(35, 35))
  local currencyIconRichTxt = ""
  local totalPrice, currencyClientType, itemPriceStr
  currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(item)
  totalPrice = item:GetRedEnvelopeLeftPrice()
  if not bThousands then
    itemPriceStr = MathUtil.GetNumberFormatStr(totalPrice)
  else
    itemPriceStr = tostring(totalPrice)
  end
  logwarning("item totalPrice", item.name, totalPrice)
  if bUseShortNum then
    itemPriceStr = ShopHelperTool._GetShortNumStr(totalPrice)
  end
  if customRichText then
    itemPriceStr = string.format(customRichText, itemPriceStr)
  end
  if ECurrencyClientType2RichIconTxtV3[currencyClientType] then
    currencyIconRichTxt = string.format(ECurrencyClientType2RichIconTxtV3[currencyClientType], math.ceil(FVec2D.X), math.ceil(FVec2D.Y)) .. " " .. itemPriceStr
  else
    currencyIconRichTxt = string.format(ECurrencyClientType2RichIconTxtV3[currencyClientType], math.ceil(FVec2D.X), math.ceil(FVec2D.Y)) .. itemPriceStr
  end
  if 1 < item.num and bIncludeNum then
    local numStr
    if customRichText then
      local str = string.format(customRichText, "%s(%d)")
      numStr = str
    else
      numStr = "%s(%d)"
    end
    currencyIconRichTxt = string.format(numStr, currencyIconRichTxt, item.num)
  end
  return currencyIconRichTxt
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2483-2501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CalcStackBindInfo]
ItemDetailLogic_Linker.CalcStackBindInfo = function(itemStruct, bWeaponRack)
  local bStackHasTeammateBind = false
  local nStackTeammateNum = 0
  local nStackTotalNum = 0
  if not itemStruct or bWeaponRack then
    return bStackHasTeammateBind, nStackTeammateNum, nStackTotalNum
  end
  nStackTotalNum = itemStruct.num or 0
  if itemStruct.GetTeammateToBulletNums then
    for _, n in pairs(itemStruct:GetTeammateToBulletNums()) do
      nStackTeammateNum = nStackTeammateNum + n
    end
  end
  bStackHasTeammateBind = 0 < nStackTeammateNum
  return bStackHasTeammateBind, nStackTeammateNum, nStackTotalNum
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2504-2532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CalcBindIconRenderInfo]
ItemDetailLogic_Linker.CalcBindIconRenderInfo = function(itemStruct, bWeaponRack)
  local renderInfo = {
    bShowSelfBind = false,
    bShowTeamBind = false,
    bShowTeamCount = false,
    strTeamCountText = ""
  }
  if not itemStruct then
    return renderInfo
  end
  local bIsTeammateBind = itemStruct:CheckIsTeammateBind()
  local bSelfBind = itemStruct:CheckIsBind()
  renderInfo.bShowTeamBind = not bWeaponRack and bIsTeammateBind
  renderInfo.bShowSelfBind = not renderInfo.bShowTeamBind and bSelfBind
  if renderInfo.bShowTeamBind and not itemStruct._bIsOnWeapon then
    local _, nStackTeammateNum, nStackTotalNum = ItemDetailLogic.CalcStackBindInfo(itemStruct, bWeaponRack)
    if 0 < nStackTeammateNum and 0 < nStackTotalNum then
      renderInfo.bShowTeamCount = true
      renderInfo.strTeamCountText = string.format("%d/%d", nStackTeammateNum, nStackTotalNum)
    end
  end
  return renderInfo
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2534-2555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsExpiration]
ItemDetailLogic_Linker.IsExpiration = function(itemStruct)
  local bIsValid = isvalid(itemStruct) and itemStruct.id and itemStruct.id ~= 0
  if not bIsValid then
    return false
  end
  local itemID = itemStruct.id
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  local bIsReceiver = itemMainType == EItemType.Receiver
  local bIsWeapon = itemMainType == EItemType.Weapon
  if not bIsReceiver and not bIsWeapon then
    local bExpired, expireTime = itemStruct:IsExpiredItem()
    if not bExpired then
      local row = ItemHelperTool.GetStashExpireConfigRaw(itemID)
      if row then
        return true, expireTime
      end
    end
    return bExpired, expireTime
  end
  local propInfo = itemStruct:GetRawPropInfo()
  return WeaponAssemblyTool.HasExpirationPart(propInfo)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2558-2571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CalcWeaponLoadBulletsTeammateToBulletNums].<upvalue:_IsPropInfoTeammateBind>
ItemDetailLogic_Linker.CalcWeaponLoadBulletsTeammateToBulletNums = function(propInfo, teammateSet)
  if not propInfo then
    return false
  end
  for _, playerId in ipairs(propInfo.contain_player_ids) do
    if teammateSet:Contains(playerId) then
      return true
    end
  end
  return false
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2574-2590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CalcWeaponLoadBulletsStackBindInfo]
ItemDetailLogic_Linker.CalcWeaponLoadBulletsStackBindInfo = function(gunGid, bulletId)
  local anyTeam = false
  local weaponItem = gunGid and Server.LootingServer and Server.LootingServer:GetItemDataByGid(gunGid)
  local loadBullets = weaponItem and weaponItem.rawPropInfo and weaponItem.rawPropInfo.weapon and weaponItem.rawPropInfo.weapon.load_bullets
  if not loadBullets or not bulletId then
    return 0, 0, anyTeam
  end
  local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
  local teammateSet = playerState and playerState:GetTeammateSet() or nil
  local propInfo = loadBullets[#loadBullets]
  if propInfo and teammateSet and _IsPropInfoTeammateBind(propInfo, teammateSet) then
    anyTeam = true
  end
  return 0, 0, anyTeam
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2593-2616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CalcWeaponLoadBulletsTeammateToBulletNums]
ItemDetailLogic_Linker.CalcWeaponLoadBulletsTeammateToBulletNums__L2593_2616 = function(gunGid, bulletId)
  local teammateToNum = {}
  local weaponItem = gunGid and Server.LootingServer and Server.LootingServer:GetItemDataByGid(gunGid)
  local loadBullets = weaponItem and weaponItem.rawPropInfo and weaponItem.rawPropInfo.weapon and weaponItem.rawPropInfo.weapon.load_bullets
  if not loadBullets or not bulletId then
    return teammateToNum
  end
  local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
  local teammateSet = playerState and playerState:GetTeammateSet() or {}
  for _, propInfo in ipairs(loadBullets) do
    if propInfo and propInfo.id == bulletId then
      local n = propInfo.num or 0
      if 0 < n and _IsPropInfoTeammateBind(propInfo) then
        local pBindPlayer = propInfo.bind_player or 0
        if pBindPlayer ~= 0 then
          teammateToNum[pBindPlayer] = (teammateToNum[pBindPlayer] or 0) + n
        end
      end
    end
  end
  return teammateToNum
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2619-2623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:ResolveWarehouseRenderItem].<upvalue:_IsWeaponLikeItemMainType>
ItemDetailLogic_Linker.ResolveWarehouseRenderItem = function(itemMainType)
  return itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver or itemMainType == EItemType.PoorWeapon
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2626-2628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:RefreshWeaponDownloadHint].<upvalue:_IsModuleKeyValid>
ItemDetailLogic_Linker.RefreshWeaponDownloadHint = function(moduleKey)
  return moduleKey ~= nil and moduleKey ~= "" and moduleKey ~= "None"
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2631-2642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:ResolveWarehouseRenderItem].<upvalue:_ResolveWeaponDownloadQueryID>
ItemDetailLogic_Linker.ResolveWarehouseRenderItem__L2631_2642 = function(itemStruct)
  if not itemStruct or not itemStruct.id then
    return nil
  end
  local presetID = itemStruct.id
  if not _IsWeaponLikeItemMainType(itemStruct.itemMainType) then
    return presetID
  end
  local recId = WeaponAssemblyTool.GetRecIDByPresetID(presetID)
  if recId and recId ~= 0 and recId ~= presetID then
    return recId
  end
  return presetID
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2645-2673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:ResolveWarehouseRenderItem].<upvalue:_IsInRankRewardPreviewScene>
ItemDetailLogic_Linker.ResolveWarehouseRenderItem__L2645_2673 = function()
  if not (Facade and Facade.UIManager) or not UIName2ID then
    return false
  end
  local uiManager = Facade.UIManager
  if not uiManager.GetStackUIByUINavId or not uiManager.GetPopUIByUINavId then
    return false
  end
  local previewScenes = {
    {
      navId = UIName2ID.TournamentRewardPanel,
      layer = EUILayer.Stack
    },
    {
      navId = UIName2ID.RankingSeasonRestartWindow,
      layer = EUILayer.Pop
    },
    {
      navId = UIName2ID.RankingSeasonRewardWindow,
      layer = EUILayer.Pop
    },
    {
      navId = UIName2ID.MysticalSkinBuyMain,
      layer = EUILayer.Stack
    }
  }
  for _, scene in ipairs(previewScenes) do
    if scene.navId then
      local uiIns
      if scene.layer == EUILayer.Stack then
        uiIns = uiManager:GetStackUIByUINavId(scene.navId, false)
      elseif scene.layer == EUILayer.Pop then
        uiIns = uiManager:GetPopUIByUINavId(scene.navId, false)
      end
      if uiIns and not hasdestroy(uiIns) then
        return true
      end
    end
  end
  return false
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2676-2713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:RefreshWeaponDownloadHint]
ItemDetailLogic_Linker.RefreshWeaponDownloadHint__L2676_2713 = function(wtCommonDownload, wtInGameDownloadText, itemStruct)
  if _IsInRankRewardPreviewScene() then
    if wtCommonDownload then
      wtCommonDownload:Collapsed()
    end
    if wtInGameDownloadText then
      wtInGameDownloadText:Collapsed()
    end
    return
  end
  local bInGame = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game
  local bIsWeaponLike = itemStruct ~= nil and _IsWeaponLikeItemMainType(itemStruct.itemMainType)
  local queryItemID = bIsWeaponLike and _ResolveWeaponDownloadQueryID(itemStruct) or nil
  if wtCommonDownload then
    if not bInGame and queryItemID then
      wtCommonDownload:InitByItemID(queryItemID)
    else
      wtCommonDownload:Collapsed()
    end
  end
  if wtInGameDownloadText then
    local wtInGameParent = wtInGameDownloadText.GetParent and wtInGameDownloadText:GetParent()
    wtInGameDownloadText:Collapsed()
    if wtInGameParent and wtInGameParent.Collapsed then
      wtInGameParent:Collapsed()
    end
    if bInGame and queryItemID then
      local moduleKey = Module.ExpansionPackCoordinator:GetDownloadCategary(queryItemID)
      if _IsModuleKeyValid(moduleKey) and not Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleKey) then
        wtInGameDownloadText:SetText(Module.ItemDetail.Config.Loc.resourceToBeDownloaded)
        wtInGameDownloadText:SelfHitTestInvisible()
        if wtInGameParent and wtInGameParent.SelfHitTestInvisible then
          wtInGameParent:SelfHitTestInvisible()
        end
      end
    end
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2716-2761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:UnbindWeaponDownloadHintRefresh].<upvalue:_OnWeaponDownloadHintRefresh>
ItemDetailLogic_Linker.UnbindWeaponDownloadHintRefresh = function(view, moduleName, bSuccess, errorCode)
  logwarning("[BlackIronDlId][Fallback] _OnWeaponDownloadHintRefresh ENTRY moduleName=", tostring(moduleName), " bSuccess=", tostring(bSuccess), " errorCode=", tostring(errorCode), " view=", tostring(view), " viewItemId=", view and view._itemStruct and view._itemStruct.id)
  if not view or not view._itemStruct then
    logwarning("[BlackIronDlId][Fallback] _OnWeaponDownloadHintRefresh skip, view or itemStruct nil")
    return
  end
  ItemDetailLogic.RefreshWeaponDownloadHint(view._wtCommonDownload, view._wtInGameDownloadText, view._itemStruct)
  if not bSuccess then
    logwarning("[BlackIronDlId][Fallback] _OnWeaponDownloadHintRefresh skip model refresh: bSuccess=false", " moduleName=", tostring(moduleName), " errorCode=", tostring(errorCode))
    return
  end
  local expectModuleKey = view._wtCommonDownload and view._wtCommonDownload.ModuleKey or nil
  if not expectModuleKey or expectModuleKey == "" or expectModuleKey ~= moduleName then
    logwarning("[BlackIronDlId][Fallback] _OnWeaponDownloadHintRefresh skip model refresh: module mismatch", " expectModuleKey=", tostring(expectModuleKey), " eventModuleName=", tostring(moduleName))
    return
  end
  if view._UpdateDetailViewImage then
    logwarning("[BlackIronDlId][Fallback] _OnWeaponDownloadHintRefresh trigger _UpdateDetailViewImage, itemId=", view._itemStruct.id, " moduleName=", tostring(moduleName))
    view:_UpdateDetailViewImage()
  end
  if view._wtItemDetailViewImage then
    local imgIns = view._wtItemDetailViewImage
    if imgIns and imgIns.UpdateItem then
      logwarning("[BlackIronDlId][Fallback] _OnWeaponDownloadHintRefresh trigger ViewImage UpdateItem, itemId=", view._itemStruct.id, " moduleName=", tostring(moduleName))
      imgIns:UpdateItem(view._itemStruct)
    end
  end
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2764-2773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:BindWeaponDownloadHintRefresh]
ItemDetailLogic_Linker.BindWeaponDownloadHintRefresh = function(view)
  logwarning("[BlackIronDlId][Fallback] BindWeaponDownloadHintRefresh SUBSCRIBE view=", tostring(view), " hasUpdateImage=", tostring(view and view._UpdateDetailViewImage ~= nil), " viewItemId=", view and view._itemStruct and view._itemStruct.id)
  view:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, _OnWeaponDownloadHintRefresh, view)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2776-2783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:UnbindWeaponDownloadHintRefresh]
ItemDetailLogic_Linker.UnbindWeaponDownloadHintRefresh__L2776_2783 = function(view)
  logwarning("[BlackIronDlId][Fallback] UnbindWeaponDownloadHintRefresh UNSUBSCRIBE view=", tostring(view), " viewItemId=", view and view._itemStruct and view._itemStruct.id)
  view:RemoveLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, _OnWeaponDownloadHintRefresh)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 2786-2841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:ResolveWarehouseRenderItem]
ItemDetailLogic_Linker.ResolveWarehouseRenderItem__L2786_2841 = function(itemStruct)
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
    return itemStruct, nil
  end
  if _IsInRankRewardPreviewScene() then
    return itemStruct, nil
  end
  if not itemStruct or not itemStruct.id then
    return itemStruct, nil
  end
  local queryId = _ResolveWeaponDownloadQueryID(itemStruct)
  if not queryId or not _IsWeaponLikeItemMainType(ItemHelperTool.GetMainTypeById(queryId)) then
    return itemStruct, nil
  end
  if UWeaponFallbackBlueprintLibrary.IsItemIdLoaded(queryId) then
    loginfo("[BlackIronDlId][Fallback] loaded skip, queryId=", queryId)
    return itemStruct, nil
  end
  local fallbackId = UWeaponFallbackBlueprintLibrary.GetWeaponFallbackItemId(queryId)
  if not fallbackId or fallbackId == 0 or fallbackId == queryId then
    logwarning("[BlackIronDlId][Fallback] no valid fallback, queryId=", queryId, ", fallbackId=", tostring(fallbackId))
    return itemStruct, nil
  end
  local origDesc = itemStruct:GetRawDescObj()
  if origDesc then
    local fbDescFull = UWeaponFallbackBlueprintLibrary.CreateFallbackWeaponDesc(origDesc)
    if isvalid(fbDescFull) then
      local fbItem = ItemBase:New(fallbackId)
      if fbItem then
        fbItem:SetRawDescObj(fbDescFull)
        fbItem:SetModularDescDirty(false)
        loginfo("[BlackIronDlId][Fallback] use FULL desc, origin=", itemStruct.id, ", fallbackId=", fallbackId)
        return fbItem, fallbackId
      end
    end
    logwarning("[BlackIronDlId][Fallback] CreateFallbackWeaponDesc failed/invalid, origin=", itemStruct.id, ", will degrade to preset default")
  end
  local fbItem = ItemBase:New(fallbackId)
  local fbDesc = WeaponAssemblyTool.PresetRow_to_Desc(fallbackId)
  if fbItem and fbDesc then
    fbItem:SetRawDescObj(fbDesc)
    fbItem:SetModularDescDirty(false)
    logwarning("[BlackIronDlId][Fallback] use PRESET default (degraded), origin=", itemStruct.id, ", fallbackId=", fallbackId)
    return fbItem, fallbackId
  end
  logwarning("[BlackIronDlId][Fallback] build failed, fallbackId=", fallbackId)
  return itemStruct, nil
end

return ItemDetailLogic_Linker
