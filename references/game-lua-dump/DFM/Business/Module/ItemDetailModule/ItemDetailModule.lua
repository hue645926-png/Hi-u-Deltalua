-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.ItemDetailModule
-- Debug sources: @ItemDetailModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailModule = {}

-- Original source @ItemDetailModule.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:Ctor]
ItemDetailModule.Ctor = function(self)
  self._panelItemType = EFeatureType.None
end

-- Original source @ItemDetailModule.lua, lines 28-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OnLoadModule]
ItemDetailModule.OnLoadModule = function(self)
end

-- Original source @ItemDetailModule.lua, lines 39-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OnDestroyModule]
ItemDetailModule.OnDestroyModule = function(self)
  Facade.UIManager.Events.evtStackUIChanged:RemoveListener(ItemDetailLogic.ProcessOnStackUIPop)
  self:CloseAllPopUI()
end

-- Original source @ItemDetailModule.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetItemDetailPanelType]
ItemDetailModule.GetItemDetailPanelType = function(self)
  return self._panelItemType
end

-- Original source @ItemDetailModule.lua, lines 50-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OnGameFlowChangeLeave]
ItemDetailModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  Facade.UIManager.Events.evtStackUIChanged:RemoveListener(ItemDetailLogic.ProcessOnStackUIPop)
  self:CloseAllPopUI()
  if gameFlowType == EGameFlowStageType.Game then
    local gameIns = GetGameInstance()
    UDFMGameHudDelegates.Get(gameIns).OnWishBtnSelected:Remove(ItemDetailLogic.OnTryOpenItemDetailPanel)
    UDFMGameHudDelegates.Get(gameIns).OnBigMapClose:Remove(ItemDetailLogic.OnBigMapClose)
    UDFMGameplayDelegates.Get(gameIns).OnBigMapToggleLegends:Remove(ItemDetailLogic.HDToggleLegendsView)
    if UDFMGameHudDelegates.Get(gameIns).OnContractHudClose then
      UDFMGameHudDelegates.Get(gameIns).OnContractHudClose:Remove(ItemDetailLogic.OnContractHudClose)
    end
  end
  if gameFlowType == EGameFlowStageType.Game or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    UDFMGameHudDelegates.Get(gameInst).OnInteractionPanelVisibilityChanged:Remove(ItemDetailLogic.OnInteractionPanelVisibilityChanged)
  end
  Facade.ResourceManager.Events.evtUILodLevelChanged:RemoveListener(ItemDetailLogic.ProcessOnUILodChanged)
  self.Field:SetItemSplitPanelHandle()
  self:ClearConcernedScrollBox()
end

-- Original source @ItemDetailModule.lua, lines 71-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OnGameFlowChangeEnter]
ItemDetailModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  Facade.UIManager.Events.evtStackUIChanged:AddListener(ItemDetailLogic.ProcessOnStackUIPop)
  if gameFlowType == EGameFlowStageType.Game then
    local gameIns = GetGameInstance()
    UDFMGameHudDelegates.Get(gameIns).OnWishBtnSelected:Add(ItemDetailLogic.OnTryOpenItemDetailPanel)
    UDFMGameHudDelegates.Get(gameIns).OnBigMapClose:Add(ItemDetailLogic.OnBigMapClose)
    UDFMGameplayDelegates.Get(gameIns).OnBigMapToggleLegends:Add(ItemDetailLogic.HDToggleLegendsView)
    if UDFMGameHudDelegates.Get(gameIns).OnContractHudClose then
      UDFMGameHudDelegates.Get(gameIns).OnContractHudClose:Add(ItemDetailLogic.OnContractHudClose)
    end
  end
  if gameFlowType == EGameFlowStageType.Game or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    UDFMGameHudDelegates.Get(gameInst).OnInteractionPanelVisibilityChanged:Add(ItemDetailLogic.OnInteractionPanelVisibilityChanged)
  end
  Facade.ResourceManager.Events.evtUILodLevelChanged:AddListener(ItemDetailLogic.ProcessOnUILodChanged)
end

-- Original source @ItemDetailModule.lua, lines 94-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OnLoadingLogin2Frontend]
ItemDetailModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  ItemDetailLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
  LocalizeTool.GetTransStr("LOC_MoundText,XXX")
end

-- Original source @ItemDetailModule.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OnLoadingGame2Frontend]
ItemDetailModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  ItemDetailLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @ItemDetailModule.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OnLoadingFrontend2Game]
ItemDetailModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  ItemDetailLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @ItemDetailModule.lua, lines 144-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenItemDetailPanel]
ItemDetailModule.OpenItemDetailPanel = function(self, itemStruct, parentWidget, bFastEquippable, bShowBtn, btnTypeList, btnNavId, fPanelLoadCallback, layerLevel, bCanDrag, closeCallback, transBtnList, bNeedHideUnequipBulletBtn, bOpenFoldDetail, bOnCommonPop)
  loginfo(string.format("[WeaponDownloadHint] OpenItemDetailPanel ENTER: itemId=%s, itemMainType=%s, bOpenFoldDetail=%s, bOnCommonPop=%s", tostring(itemStruct and itemStruct.id or "nil"), tostring(itemStruct and itemStruct.itemMainType or "nil"), tostring(bOpenFoldDetail), tostring(bOnCommonPop)))
  loginfo("ItemDetailModule:OpenItemDetailPanel, check btnTypeList", btnTypeList and #btnTypeList or nil, btnNavId, Facade.GameFlowManager:CheckIsInFrontEnd())
  if not itemStruct then
    logerror("OpenItemDetailPanel, itemStruct is nil")
    return
  end
  if self.Field.bDisableItemDetailPanelShow then
    logerror("OpenItemDetailPanel fail, bDisableItemDetailPanelShow")
    return
  end
  if not itemStruct.GetFeatureType then
    logerror("OpenItemDetailPanel, itemStruct not find function GetFeatureType()")
    return
  end
  ItemDetailLogic.CloseItemDetailPanel(layerLevel, false, true)
  if not bOnCommonPop and self:TryGetLastPopUIIsModalFilterNavIds({
    UIName2ID.ItemDetailPanel
  }) then
    bOnCommonPop = true
  end
  if not layerLevel or layerLevel == 1 then
    self.Field:SetCacheItemDetailParams(itemStruct, parentWidget, bFastEquippable, bShowBtn, btnTypeList, btnNavId, fPanelLoadCallback, layerLevel, bCanDrag, closeCallback, transBtnList, bNeedHideUnequipBulletBtn, bOpenFoldDetail, bOnCommonPop)
  end
  bCanDrag = setdefault(bCanDrag, true)
  bNeedHideUnequipBulletBtn = setdefault(bNeedHideUnequipBulletBtn, false)
  bOpenFoldDetail = setdefault(bOpenFoldDetail, false)
  self._panelItemType = itemStruct:GetFeatureType()
  Module.ItemDetail.Config.evtItemDetailPanelTryOpen:Invoke()
  if bOpenFoldDetail and self:CanOpenFoldDetail() then
    return ItemDetailLogic.ShowItemDetailPanelByFold(itemStruct, parentWidget, bFastEquippable, bShowBtn, btnTypeList, btnNavId, transBtnList, fPanelLoadCallback, layerLevel, bCanDrag, closeCallback, bNeedHideUnequipBulletBtn, bOpenFoldDetail, bOnCommonPop)
  else
    return ItemDetailLogic.ShowItemDetailPanel(itemStruct, parentWidget, bFastEquippable, bShowBtn, btnTypeList, btnNavId, transBtnList, fPanelLoadCallback, layerLevel, bCanDrag, closeCallback, bNeedHideUnequipBulletBtn, bOpenFoldDetail, bOnCommonPop)
  end
end

-- Original source @ItemDetailModule.lua, lines 188-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CloseItemDetailPanel]
ItemDetailModule.CloseItemDetailPanel = function(self, layerLevel, bOnlyTop, bCloseSimpleBtnPanel)
  if not layerLevel or layerLevel == Module.ItemDetail.Config.ETipsLayerLevel.Main then
    self._panelItemType = EFeatureType.None
  end
  return ItemDetailLogic.CloseItemDetailPanel(layerLevel, bOnlyTop, nil, bCloseSimpleBtnPanel)
end

-- Original source @ItemDetailModule.lua, lines 195-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenItemSplitPanel]
ItemDetailModule.OpenItemSplitPanel = function(self, itemStruct, parentWidget)
  ItemDetailLogic.OpenItemSplitPanel(itemStruct, parentWidget)
end

-- Original source @ItemDetailModule.lua, lines 199-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetIsSplitPanelOpened]
ItemDetailModule.GetIsSplitPanelOpened = function(self)
  return ItemDetailLogic.GetIsSplitPanelOpened()
end

-- Original source @ItemDetailModule.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CloseItemSplitPanel]
ItemDetailModule.CloseItemSplitPanel = function(self)
  ItemDetailLogic.CloseItemSplitPanel()
end

-- Original source @ItemDetailModule.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CloseItemSellPanel]
ItemDetailModule.CloseItemSellPanel = function(self)
  ItemDetailLogic.CloseItemSellPanel()
end

-- Original source @ItemDetailModule.lua, lines 214-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenSimpleBtnListPanel]
ItemDetailModule.OpenSimpleBtnListPanel = function(self, itemStruct, btnTypeList, alignPosition, customCallbackOnClose, caller, customData)
  if self.Field.bDisableContextMenu then
    logerror("OpenSimpleBtnListPanel fail, bDisableContextMenu")
    return
  end
  ItemDetailLogic.OpenSimpleBtnListPanel(itemStruct, btnTypeList, alignPosition, customCallbackOnClose, caller, customData)
end

-- Original source @ItemDetailModule.lua, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CloseSimpleBtnListPanel]
ItemDetailModule.CloseSimpleBtnListPanel = function(self)
  ItemDetailLogic.CloseSimpleBtnListPanel()
end

-- Original source @ItemDetailModule.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenTransferItemBtnListPanel]
ItemDetailModule.OpenTransferItemBtnListPanel = function(self, itemStruct, btnTypeList, alignPosition, customCallbackOnClose, caller, customData)
  ItemDetailLogic.OpenTransferItemBtnListPanel(itemStruct, btnTypeList, alignPosition, customCallbackOnClose, caller, customData)
end

-- Original source @ItemDetailModule.lua, lines 232-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CloseTransferItemBtnListPanel]
ItemDetailModule.CloseTransferItemBtnListPanel = function(self)
  ItemDetailLogic.CloseTransferItemBtnListPanel()
end

-- Original source @ItemDetailModule.lua, lines 237-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CloseAllCacheItemDetailPanelHandle]
ItemDetailModule.CloseAllCacheItemDetailPanelHandle = function(self)
  return ItemDetailLogic.CloseAllCacheItemDetailPanelHandle()
end

-- Original source @ItemDetailModule.lua, lines 241-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CloseAllItemDetailSubDetailPanelHandle]
ItemDetailModule.CloseAllItemDetailSubDetailPanelHandle = function(self)
  return ItemDetailLogic.CloseAllItemDetailSubDetailPanelHandle()
end

-- Original source @ItemDetailModule.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetItemDetailPanelUIInsByLevel]
ItemDetailModule.GetItemDetailPanelUIInsByLevel = function(self, layerLevel)
  return ItemDetailLogic.GetItemDetailPanelByLevel(layerLevel)
end

-- Original source @ItemDetailModule.lua, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetItemDetailPanelUIIns]
ItemDetailModule.GetItemDetailPanelUIIns = function(self)
  return ItemDetailLogic.GetItemDetailPanel()
end

-- Original source @ItemDetailModule.lua, lines 253-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CanItemDetailPanelClose]
ItemDetailModule.CanItemDetailPanelClose = function(self, layerLevel, absolutePoint, mustTop)
  return ItemDetailLogic.CanItemDetailPanelClose(layerLevel, absolutePoint, mustTop)
end

-- Original source @ItemDetailModule.lua, lines 257-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CreateDrawSwitcher]
ItemDetailModule.CreateDrawSwitcher = function(self, fOnDrawStateChanged, caller)
end

-- Original source @ItemDetailModule.lua, lines 260-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CreateDrawExchange]
ItemDetailModule.CreateDrawExchange = function(self, ...)
end

-- Original source @ItemDetailModule.lua, lines 265-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenNarrativePropsPanel]
ItemDetailModule.OpenNarrativePropsPanel = function(self, itemId)
  Facade.UIManager:AsyncShowUI(UIName2ID.NarrativePropsPanel, nil, nil, itemId)
end

-- Original source @ItemDetailModule.lua, lines 274-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenItemBindTips]
ItemDetailModule.OpenItemBindTips = function(self, bindType, parentWidget, alignWidget, fOnCloseUI, itemStruct)
  local tipsType
  if bindType >= PropBindingType.BindingTeammate then
    tipsType = ETipsType.ItemTeamBind
  elseif bindType == PropBindingType.BindingBinded then
    tipsType = ETipsType.ItemBind
  else
    tipsType = ETipsType.ItemNotBind
  end
  local extraTexts
  if tipsType == ETipsType.ItemTeamBind and itemStruct then
    local teammateToNum
    if itemStruct.GetTeammateToBulletNums then
      teammateToNum = itemStruct:GetTeammateToBulletNums()
    end
    if (not teammateToNum or next(teammateToNum) == nil) and itemStruct._rawCppInfo then
      local rawCpp = itemStruct._rawCppInfo
      local containPlayerIds = rawCpp.ContainPlayerIds or {}
      local containNums = rawCpp.ContainNums or {}
      local selfId = Server.AccountServer and Server.AccountServer:GetPlayerId() or 0
      teammateToNum = {}
      for i, pid in ipairs(containPlayerIds) do
        if pid and pid ~= 0 and pid ~= selfId then
          local num = containNums[i]
          if num and 0 < num then
            teammateToNum[pid] = num
          end
        end
      end
    end
    if teammateToNum and next(teammateToNum) ~= nil then
      extraTexts = {}
      for playerUin, num in pairs(teammateToNum) do
        local playerState = UGameplayBlueprintHelper.GetPlayerStateByUinStr(GetWorld(), playerUin)
        local playerName = playerState and playerState:GetPlayerNameOverride() or tostring(playerUin)
        loginfo("ItemDetailModule:OpenItemBindTips playerUin:", playerUin, "num:", num, "playerState valid:", playerState ~= nil, "playerName:", playerName)
        table.insert(extraTexts, StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.teamBindBulletDetailDesc, num, playerName))
      end
    end
  end
  if not extraTexts then
    return self:OpenItemCommonMiniTipsByTipsType(tipsType, parentWidget, alignWidget, true, nil, nil, nil, nil, fOnCloseUI)
  end
  local tipsCfg = ItemDetailLogic.GetTipsConfig(tipsType)
  if tipsCfg == nil then
    return
  end
  local tipsData = {}
  local bIsBullet = itemStruct and itemStruct.id and ItemHelperTool.GetMainTypeById(itemStruct.id) == EItemType.Bullet
  if not bIsBullet then
    for _, desc in ipairs(tipsCfg.Texts) do
      table.insert(tipsData, {
        contentType = ETipsContentType.OnlyText,
        desc = desc
      })
    end
  end
  for _, desc in ipairs(extraTexts) do
    table.insert(tipsData, {
      contentType = ETipsContentType.OnlyText,
      desc = desc
    })
  end
  return self:OpenItemCommonMiniTips(parentWidget, alignWidget, tipsCfg.Title, tipsCfg.TitleIconPath, tipsData, true, nil, nil, nil, nil, fOnCloseUI)
end

-- Original source @ItemDetailModule.lua, lines 347-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenPoorWeaponTips]
ItemDetailModule.OpenPoorWeaponTips = function(self, parentWidget, alignWidget)
  return self:OpenItemCommonMiniTipsByTipsType(ETipsType.PoorWeapon, parentWidget, alignWidget, true)
end

-- Original source @ItemDetailModule.lua, lines 351-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenReadyBreakWeaponTips]
ItemDetailModule.OpenReadyBreakWeaponTips = function(self, parentWidget, alignWidget)
  return self:OpenItemCommonMiniTipsByTipsType(ETipsType.ItemReadyBreak, parentWidget, alignWidget, true)
end

-- Original source @ItemDetailModule.lua, lines 355-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenLimitHighValueTips]
ItemDetailModule.OpenLimitHighValueTips = function(self, parentWidget, alignWidget, fOnCloseUI)
  return self:OpenItemCommonMiniTipsByTipsType(ETipsType.LimitHighValue, parentWidget, alignWidget, true, nil, nil, nil, nil, fOnCloseUI)
end

-- Original source @ItemDetailModule.lua, lines 359-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenBulletCoolDownTips]
ItemDetailModule.OpenBulletCoolDownTips = function(self, parentWidget, alignWidget, fOnCloseUI)
  return self:OpenItemCommonMiniTipsByTipsType(ETipsType.BulletCoolDown, parentWidget, alignWidget, true, nil, nil, nil, nil, fOnCloseUI)
end

-- Original source @ItemDetailModule.lua, lines 366-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenArmorPiercingTips]
ItemDetailModule.OpenArmorPiercingTips = function(self, bulletId, piercingLevel, parentWidget, alignWidget, deltaSpacing, fOnLoadFinished)
  alignWidget = setdefault(alignWidget, parentWidget)
  local title
  local tipsData = {}
  piercingLevel = math.max(0, piercingLevel)
  local tipsCfg
  if piercingLevel == 0 then
    tipsCfg = ItemDetailLogic.GetTipsConfig(ETipsType.ArmorpiercingZero)
  elseif piercingLevel <= 6 then
    tipsCfg = ItemDetailLogic.GetTipsConfig(ETipsType.Armorpiercing)
  else
    tipsCfg = ItemDetailLogic.GetTipsConfig(ETipsType.ArmorpiercingMax)
  end
  if tipsCfg == nil then
    return
  end
  local tipsPiercingLevel = math.max(0, piercingLevel)
  local armorDamage = StringUtil.SequentialFormat("{0}{1}", MathUtil.GetNumberFormatStr(ItemDetailLogic.GetBulletArmorPer(bulletId, piercingLevel) * 100), "%")
  local armorDamage2 = StringUtil.SequentialFormat("{0}{1}", MathUtil.GetNumberFormatStr(ItemDetailLogic.GetBulletArmorPer(bulletId, piercingLevel - 1) * 100), "%")
  title = StringUtil.SequentialFormat("{0} {1}", tipsCfg.Title, piercingLevel)
  if tipsCfg.Texts[1] then
    table.insert(tipsData, {
      contentType = ETipsContentType.OnlyText,
      desc = StringUtil.Key2StrFormat(tipsCfg.Texts[1], {level = tipsPiercingLevel})
    })
  end
  if tipsCfg.Texts[2] then
    table.insert(tipsData, {
      contentType = ETipsContentType.OnlyText,
      desc = StringUtil.Key2StrFormat(tipsCfg.Texts[2], {level = tipsPiercingLevel, damagepercent = armorDamage})
    })
  end
  if tipsCfg.Texts[3] then
    if 0 < piercingLevel - 1 then
      table.insert(tipsData, {
        contentType = ETipsContentType.OnlyText,
        desc = StringUtil.Key2StrFormat(tipsCfg.Texts[3], {
          level = tipsPiercingLevel - 1,
          damagepercent = armorDamage2
        })
      })
    else
      table.insert(tipsData, {
        contentType = ETipsContentType.OnlyText,
        desc = ItemDetailConfig.Loc.ArmorPiercing
      })
    end
  end
  if tipsCfg.Texts[4] then
    table.insert(tipsData, {
      contentType = ETipsContentType.OnlyText,
      desc = StringUtil.Key2StrFormat(tipsCfg.Texts[4], {level = tipsPiercingLevel})
    })
  end

  local function fOnPiercingViewFin(uiIns)
    uiIns:SetPiercingLevel(piercingLevel)
    uiIns:SetBgVisible(true)
    uiIns:SetPadding(FMargin(6, 6, 6, 6))
  end

  table.insert(tipsData, {
    contentType = ETipsContentType.SubUI,
    uiNavId = UIName2ID.ItemDetailArmorPiercingLevel,
    createSubUICallback = fOnPiercingViewFin
  })
  return self:OpenItemCommonMiniTips(parentWidget, alignWidget, title, nil, tipsData, true, nil, nil, deltaSpacing, fOnLoadFinished, nil, true)
end

-- Original source @ItemDetailModule.lua, lines 437-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenHelmetProtectionTips]
ItemDetailModule.OpenHelmetProtectionTips = function(self, protectionLevel, parentWidget, alignWidget, deltaSpacing, fOnLoadFinished)
  alignWidget = setdefault(alignWidget, parentWidget)
  local title
  local tipsData = {}
  protectionLevel = math.max(0, protectionLevel)
  local tipsCfg
  if protectionLevel == 0 then
    tipsCfg = ItemDetailLogic.GetTipsConfig(ETipsType.ProtectionZero)
  elseif protectionLevel <= 6 then
    tipsCfg = ItemDetailLogic.GetTipsConfig(ETipsType.Protection)
  else
    tipsCfg = ItemDetailLogic.GetTipsConfig(ETipsType.ProtectionMax)
  end
  if tipsCfg == nil then
    return
  end
  local tipsProtectionLevel = math.max(0, protectionLevel)
  title = StringUtil.SequentialFormat("{0} {1}", tipsCfg.Title, protectionLevel)
  if tipsCfg.Texts[1] then
    table.insert(tipsData, {
      contentType = ETipsContentType.OnlyText,
      desc = StringUtil.Key2StrFormat(tipsCfg.Texts[1], {level = protectionLevel})
    })
  end
  if tipsCfg.Texts[2] then
    if protectionLevel ~= 6 then
      table.insert(tipsData, {
        contentType = ETipsContentType.OnlyText,
        desc = StringUtil.Key2StrFormat(tipsCfg.Texts[2], {
          level = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.ArmorPiercing2, {
            level1 = protectionLevel,
            level2 = protectionLevel + 1
          })
        })
      })
    else
      table.insert(tipsData, {
        contentType = ETipsContentType.OnlyText,
        desc = StringUtil.Key2StrFormat(tipsCfg.Texts[2], {
          level = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.ArmorPiercing3, {level = protectionLevel})
        })
      })
    end
  end
  if tipsCfg.Texts[3] then
    if protectionLevel ~= 6 then
      table.insert(tipsData, {
        contentType = ETipsContentType.OnlyText,
        desc = StringUtil.Key2StrFormat(tipsCfg.Texts[3], {
          level = protectionLevel + 1
        })
      })
    else
      table.insert(tipsData, {
        contentType = ETipsContentType.OnlyText,
        desc = StringUtil.Key2StrFormat(tipsCfg.Texts[3], {level = protectionLevel})
      })
    end
  end

  local function fOnProtectionViewFin(uiIns)
    uiIns:SetProtectionLevel(protectionLevel)
    uiIns:SetBgVisible(true)
    uiIns:SetPadding(FMargin(6, 6, 6, 6))
  end

  table.insert(tipsData, {
    contentType = ETipsContentType.SubUI,
    uiNavId = UIName2ID.ItemDetailContent_ProtectionLevel,
    createSubUICallback = fOnProtectionViewFin
  })
  return self:OpenItemCommonMiniTips(parentWidget, alignWidget, title, nil, tipsData, true, nil, nil, deltaSpacing, fOnLoadFinished, nil, true)
end

-- Original source @ItemDetailModule.lua, lines 506-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenHelmetProtectionPartTips]
ItemDetailModule.OpenHelmetProtectionPartTips = function(self, protectionPart, parentWidget, alignWidget, deltaSpacing, fOnLoadFinished)
  alignWidget = setdefault(alignWidget, parentWidget)
  local title = ItemDetailConfig.Loc.ProtectionPart
  local tipsData = {}
  local fOnProtectionPartViewFin = CreateCallBack(function(caller, uiIns)
    if uiIns.SetProtectionPart then
      uiIns:SetProtectionPart(protectionPart)
    end
    if uiIns.SetBgVisible then
      uiIns:SetBgVisible(true)
    end
    if uiIns.SetPadding then
      uiIns:SetPadding(FMargin(6, 6, 6, 6))
    end
  end, parentWidget)
  table.insert(tipsData, {
    contentType = ETipsContentType.SubUI,
    uiNavId = UIName2ID.ItemDetail_ProtectivePart_Tip,
    createSubUICallback = fOnProtectionPartViewFin
  })
  return self:OpenItemCommonMiniTips(parentWidget, alignWidget, title, nil, tipsData, true, nil, nil, deltaSpacing, fOnLoadFinished, nil, true)
end

-- Original source @ItemDetailModule.lua, lines 533-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenFastEquipTips]
ItemDetailModule.OpenFastEquipTips = function(self, bCanFastEquip, parentWidget, alignWidget, deltaSpacing)
  alignWidget = setdefault(alignWidget, parentWidget)
  if bCanFastEquip then
    self:OpenItemCommonMiniTipsByTipsType(ETipsType.CanFastUnequip, parentWidget, alignWidget, true, nil, nil, deltaSpacing)
  else
    self:OpenItemCommonMiniTipsByTipsType(ETipsType.CanNotFastUnequip, parentWidget, alignWidget, true, nil, nil, deltaSpacing)
  end
end

-- Original source @ItemDetailModule.lua, lines 543-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenItemCommonMiniTipsByTipsType]
ItemDetailModule.OpenItemCommonMiniTipsByTipsType = function(self, tipsType, selectedBtn, alignWidget, bKeepParentClickState, adjustAttachAlignment, alignAttachAlignment, deltaSpacing, fOnLoadFinished, fOnCloseUI)
  local tipsCfg
  local tipsData = {}
  tipsCfg = ItemDetailLogic.GetTipsConfig(tipsType)
  if tipsCfg == nil then
    return
  end
  for _, desc in ipairs(tipsCfg.Texts) do
    table.insert(tipsData, {
      contentType = ETipsContentType.OnlyText,
      desc = desc
    })
  end
  return self:OpenItemCommonMiniTips(selectedBtn, alignWidget, tipsCfg.Title, tipsCfg.TitleIconPath, tipsData, bKeepParentClickState, adjustAttachAlignment, alignAttachAlignment, deltaSpacing, fOnLoadFinished, fOnCloseUI)
end

-- Original source @ItemDetailModule.lua, lines 562-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenItemCommonMiniTipsByTipsCfg]
ItemDetailModule.OpenItemCommonMiniTipsByTipsCfg = function(self, tipsCfg, selectedBtn, alignWidget, bKeepParentClickState, adjustAttachAlignment, alignAttachAlignment, deltaSpacing, fOnLoadFinished, fOnCloseUI)
  local tipsData = {}
  for _, desc in ipairs(tipsCfg.Texts) do
    table.insert(tipsData, {
      contentType = ETipsContentType.OnlyText,
      desc = desc
    })
  end
  return self:OpenItemCommonMiniTips(selectedBtn, alignWidget, tipsCfg.Title, tipsCfg.TitleIconPath, tipsData, bKeepParentClickState, adjustAttachAlignment, alignAttachAlignment, deltaSpacing, fOnLoadFinished, fOnCloseUI, true)
end

-- Original source @ItemDetailModule.lua, lines 575-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenWeaponEffectTips]
ItemDetailModule.OpenWeaponEffectTips = function(self, parentWidget, alignWidget, deltaSpacing, attributeType)
  local tipsCfg = ItemDetailLogic.GetTipsConfig(attributeType)
  local tipsInfo = {}
  local tipsData = {}
  if tipsCfg then
    tipsInfo.title = tipsCfg.Title
    tipsInfo.iconPath = ItemDetailConfig.WeaponAttributeTypeIcon[attributeType]
    tipsInfo.desc = tipsCfg.Texts
  else
    logerror("ItemDetailModule:OpenWeaponEffectTips.tipsCfg is nil")
    return
  end
  for _, desc in pairs(tipsInfo.desc) do
    table.insert(tipsData, {
      contentType = ETipsContentType.OnlyText,
      desc = desc
    })
  end
  return self:OpenItemCommonMiniTips(parentWidget, alignWidget, tipsInfo.title, tipsInfo.iconPath, tipsData, true, nil, nil, deltaSpacing)
end

-- Original source @ItemDetailModule.lua, lines 599-616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenArmorDamageLevelTips]
ItemDetailModule.OpenArmorDamageLevelTips = function(self, parentWidget, alignWidget, deltaSpacing, tipsConfig, title)
  tipsConfig = tipsConfig or {}
  local tipsData = {}

  local function fOnPiercingViewFin(uiIns, callbackParams)
    uiIns:SetPadding(FMargin(6, 6, 6, 6))
    uiIns:Refresh(callbackParams)
  end

  table.insert(tipsData, {
    contentType = ETipsContentType.SubUI,
    uiNavId = UIName2ID.ItemDetail_ArmorDamageLevel,
    createSubUICallback = fOnPiercingViewFin,
    callbackParams = tipsConfig
  })
  return self:OpenItemCommonMiniTips(parentWidget, alignWidget, title, nil, tipsData, true, nil, nil, deltaSpacing, nil, nil, true)
end

-- Original source @ItemDetailModule.lua, lines 626-628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenItemCommonMiniTips]
ItemDetailModule.OpenItemCommonMiniTips = function(self, selectedBtn, alignWidget, title, titleIcon, tipsData, bKeepParentClickState, adjustAttachAlignment, alignAttachAlignment, deltaSpacing, fOnLoadFinished, fOnCloseUI, bAlignDown)
  return ItemDetailLogic.OpenItemCommonMiniTips(selectedBtn, alignWidget, title, titleIcon, tipsData, bKeepParentClickState, adjustAttachAlignment, alignAttachAlignment, deltaSpacing, fOnLoadFinished, fOnCloseUI, bAlignDown)
end

-- Original source @ItemDetailModule.lua, lines 630-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CloseItemCommonMiniTips]
ItemDetailModule.CloseItemCommonMiniTips = function(self, selectedBtn)
  ItemDetailLogic.CloseItemCommonMiniTips(selectedBtn)
end

-- Original source @ItemDetailModule.lua, lines 635-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenItemCommonMiniTipsType2]
ItemDetailModule.OpenItemCommonMiniTipsType2 = function(self, selectedBtn, alignWidget, title, titleIcon, tipsData, bKeepParentClickState, adjustAttachAlignment, alignAttachAlignment, deltaSpacing, fOnLoadFinished, bAlignDown)
  if Module.ItemDetail:GetHandlebyButton(selectedBtn) then
    local handle = Module.ItemDetail:GetHandlebyButton(selectedBtn)
    Module.ItemDetail:CloseItemTipsByHandle(handle)
    Module.ItemDetail:DeleteHandle(selectedBtn)
    return nil
  end
  local ETipsLayerLevel = Module.ItemDetail.Config.ETipsLayerLevel
  Module.ItemDetail:CloseItemDetailPanel(ETipsLayerLevel.Third)
  local layerLevel = self.Field:GetPanelHandleNum() + 1

  local function fOnViewFinish(uiIns)
    if adjustAttachAlignment then
      uiIns:UpdateTipsPos(alignWidget, adjustAttachAlignment, alignAttachAlignment, deltaSpacing)
    end
    uiIns:SetTipsLayerLevel(layerLevel)
    if fOnLoadFinished then
      fOnLoadFinished(uiIns)
    end
  end

  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonMiniTips, fOnViewFinish, nil, selectedBtn, alignWidget, title, titleIcon, tipsData, bKeepParentClickState, deltaSpacing, bAlignDown)
  self.Field:SetPanelHandleByLevel(layerLevel, handle)
  Module.ItemDetail:AddHandletoButton(selectedBtn, handle)
  return handle
end

-- Original source @ItemDetailModule.lua, lines 663-668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CloseItemTipsByHandle]
ItemDetailModule.CloseItemTipsByHandle = function(self, handle)
  local layerLevel = self.Field:GetLayerByHandle(handle)
  if 0 < layerLevel then
    self:CloseItemDetailPanel(layerLevel)
  end
end

-- Original source @ItemDetailModule.lua, lines 670-674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenPopTips]
ItemDetailModule.OpenPopTips = function(self, tipsText, parentWidget, alignWidget, bKeepParentClickState)
  alignWidget = setdefault(alignWidget, parentWidget)
  bKeepParentClickState = setdefault(bKeepParentClickState, true)
  ItemDetailLogic.OpenPopTips(parentWidget, alignWidget, tipsText, bKeepParentClickState)
end

-- Original source @ItemDetailModule.lua, lines 676-678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:ClosePopTips]
ItemDetailModule.ClosePopTips = function(self)
  ItemDetailLogic.ClosePopTips()
end

-- Original source @ItemDetailModule.lua, lines 680-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:SetIsLastClosed]
ItemDetailModule.SetIsLastClosed = function(self, state)
  ItemDetailLogic.SetIsLastClosed(state)
end

-- Original source @ItemDetailModule.lua, lines 684-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetPanelHandleNum]
ItemDetailModule.GetPanelHandleNum = function(self)
  return self.Field:GetPanelHandleNum()
end

-- Original source @ItemDetailModule.lua, lines 688-690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:IsExistTipsUI]
ItemDetailModule.IsExistTipsUI = function(self)
  return self.Field:GetPanelHandleNum() > 0 or self.Field:GetIsLastClosed()
end

-- Original source @ItemDetailModule.lua, lines 693-697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:IsExistTipsUIDeBug]
ItemDetailModule.IsExistTipsUIDeBug = function(self)
  local b1 = self.Field:GetPanelHandleNum() > 0
  local b2 = self.Field:GetIsLastClosed()
  return b1, b2
end

-- Original source @ItemDetailModule.lua, lines 698-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:SetPanelHandleByLevel]
ItemDetailModule.SetPanelHandleByLevel = function(self, layerLevel, handle)
  self.Field:SetPanelHandleByLevel(layerLevel, handle)
end

-- Original source @ItemDetailModule.lua, lines 702-704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:SetIsLastDrag]
ItemDetailModule.SetIsLastDrag = function(self, state)
  return self.Field:SetIsLastDrag(state)
end

-- Original source @ItemDetailModule.lua, lines 706-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetIsLastDrag]
ItemDetailModule.GetIsLastDrag = function(self)
  return self.Field:GetIsLastDrag()
end

-- Original source @ItemDetailModule.lua, lines 710-712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetMainPanelHandle]
ItemDetailModule.GetMainPanelHandle = function(self)
  return self.Field:GetMainPanelHandle()
end

-- Original source @ItemDetailModule.lua, lines 714-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:JumpTo]
ItemDetailModule.JumpTo = function(self, moduleName, jumpArgs, jumpCallback)
  self:CloseAllPopUI()
  Module.Jump:JumpTo(moduleName, jumpArgs, jumpCallback)
end

-- Original source @ItemDetailModule.lua, lines 719-724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CloseAllPopUI]
ItemDetailModule.CloseAllPopUI = function(self)
  self:ClosePopTips()
  self:CloseItemDetailPanel(1, false)
  self:CloseSimpleBtnListPanel()
  self:CloseItemSplitPanel()
end

-- Original source @ItemDetailModule.lua, lines 727-844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetNewTipsPos]
ItemDetailModule.GetNewTipsPos = function(self, uiIns, adjustWidget, alignWidget, maxHeight, bAutoHeight, minHeight, deltaSpacing, bMainView, adjuestWidgetScaleX, fixedTopAndBottom, offsetTop, offsetBottom)
  if not alignWidget or not alignWidget.GetCachedGeometry then
    return nil
  end
  deltaSpacing = setdefault(deltaSpacing, 0)
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(uiIns)
  local alignWidgetGeometry = alignWidget:GetCachedGeometry()
  local gameAbsPosLT = viewportGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local localSafePadding = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.X, safePadding.W))
  local localSafePaddingReverse = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.Z, safePadding.Y))
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local itemScreenPos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0.5, 0.5))
  local itemLocalPos = viewportGeometry:AbsoluteToLocal(itemScreenPos)
  local targetAbsolutePos, offsetPadding
  local nextTipsDirect = self.Field:GetNewTipsDirect()
  local ENewTipsAlignDirect = Module.ItemDetail.Config.ENewTipsAlignDirect
  local detailViewAlignment, targetLocalPosition
  adjuestWidgetScaleX = setdefault(adjuestWidgetScaleX, adjustWidget.RenderTransform.Scale.X)
  local offset = 20 + deltaSpacing
  if nextTipsDirect == ENewTipsAlignDirect.Left then
    targetAbsolutePos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
    offsetPadding = FVector2D(-offset, 0)
    detailViewAlignment = FVector2D(1, 0)
  elseif nextTipsDirect == ENewTipsAlignDirect.Right then
    targetAbsolutePos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(1, 0))
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
  elseif itemLocalPos.X > viewportLocalSize.X * 0.5 then
    targetAbsolutePos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
    offsetPadding = FVector2D(-offset, 0)
    detailViewAlignment = FVector2D(1, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Left)
  else
    targetAbsolutePos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(1, 0))
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Right)
  end
  targetLocalPosition = viewportGeometry:AbsoluteToLocal(targetAbsolutePos)
  local yPos = targetLocalPosition.Y
  if minHeight then
    yPos = math.min(targetLocalPosition.Y, viewportLocalSize.Y - minHeight)
  end
  if fixedTopAndBottom then
    offsetTop = setdefault(offsetTop, 0)
    offsetBottom = setdefault(offsetBottom, 0)
    if itemLocalPos.Y > viewportLocalSize.Y * 0.5 then
      yPos = viewportLocalSize.Y - localSafePadding.Y - offsetBottom
      detailViewAlignment.Y = 1
    else
      yPos = localSafePadding.Y + offsetTop
      detailViewAlignment.Y = 0
    end
    local height = 0
    if bAutoHeight and adjustWidget.SetMaxDesiredHeight then
      if detailViewAlignment.Y == 0 then
        yPos = math.max(offsetTop, yPos)
        height = viewportLocalSize.Y - yPos - localSafePadding.Y - offsetBottom
        adjustWidget:SetMaxDesiredHeight(height)
      else
        yPos = math.min(viewportLocalSize.Y - offsetBottom, yPos)
        height = yPos - localSafePadding.Y - offsetTop
        adjustWidget:SetMaxDesiredHeight(height)
      end
    end
  end
  if not fixedTopAndBottom then
    if bAutoHeight and adjustWidget.SetMaxDesiredHeight then
      adjustWidget:SetMaxDesiredHeight(viewportLocalSize.Y - yPos - localSafePadding.Y)
    end
    if maxHeight then
      yPos = math.min(viewportLocalSize.Y - maxHeight + localSafePadding.Y, targetLocalPosition.Y)
    elseif not bAutoHeight then
      if adjustWidget.HeightOverride and 0 < adjustWidget.HeightOverride then
        yPos = math.min(viewportLocalSize.Y - adjustWidget.HeightOverride + localSafePadding.Y, targetLocalPosition.Y)
      else
        yPos = math.min(viewportLocalSize.Y - 120, targetLocalPosition.Y)
      end
    end
  end
  if bMainView and Module.ItemDetail.Field._lootingUiIns then
    local lootingUiIns = Module.ItemDetail.Field._lootingUiIns
    local lootingUiInsGeometry = lootingUiIns:GetCachedGeometry()
    local lootingtargetAbsolutePos = lootingUiInsGeometry:GetAbsolutePositionAtCoordinates(FVector2D(1, 0))
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
    targetLocalPosition = viewportGeometry:AbsoluteToLocal(lootingtargetAbsolutePos)
  end
  local xPos = targetLocalPosition.X + offsetPadding.X - localSafePadding.X
  xPos = math.max(adjustWidget.WidthOverride * adjuestWidgetScaleX * detailViewAlignment.X - localSafePadding.X, xPos)
  xPos = math.min(viewportLocalSize.X - adjustWidget.WidthOverride * adjuestWidgetScaleX * (1 - detailViewAlignment.X) - localSafePaddingReverse.X - localSafePadding.X, xPos)
  local tipPos = FVector2D(xPos, yPos)
  return tipPos, detailViewAlignment
end

-- Original source @ItemDetailModule.lua, lines 846-913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetNewTipsPosTypeByWidgetInfo_Mobile]
ItemDetailModule.GetNewTipsPosTypeByWidgetInfo_Mobile = function(self, uiIns, adjustWidget, widgetWidth, widgetHeight, widgetAbsPositionX, widgetAbsPositionY, deltaSpacing, offsetTop, offsetBottom)
  deltaSpacing = setdefault(deltaSpacing, 0)
  offsetTop = setdefault(offsetTop, 0)
  offsetBottom = setdefault(offsetBottom, 0)
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(uiIns)
  local gameAbsPosLT = viewportGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local localSafePadding = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.X, safePadding.W))
  local localSafePaddingReverse = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.Z, safePadding.Y))
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local itemScreenCenterPos = FVector2D(widgetAbsPositionX + widgetWidth / 2, widgetAbsPositionY + widgetHeight / 2)
  local itemLocalPos = itemScreenCenterPos
  local targetAbsolutePos = FVector2D(0, 0)
  local offsetPadding
  local nextTipsDirect = self.Field:GetNewTipsDirect()
  local ENewTipsAlignDirect = Module.ItemDetail.Config.ENewTipsAlignDirect
  local detailViewAlignment, targetLocalPosition
  local offset = deltaSpacing
  local yPos
  if nextTipsDirect == ENewTipsAlignDirect.Left or itemLocalPos.X > viewportLocalSize.X * 0.5 then
    targetAbsolutePos.X = widgetAbsPositionX
    offsetPadding = FVector2D(-offset, 0)
    detailViewAlignment = FVector2D(1, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Left)
  else
    targetAbsolutePos.X = widgetAbsPositionX + widgetWidth
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Right)
  end
  targetLocalPosition = viewportGeometry:AbsoluteToLocal(targetAbsolutePos)
  targetLocalPosition = targetAbsolutePos
  local height = 0
  if itemLocalPos.Y > viewportLocalSize.Y * 0.5 then
    detailViewAlignment.Y = 1
    yPos = viewportLocalSize.Y - localSafePadding.Y - offsetBottom
  else
    detailViewAlignment.Y = 0
    yPos = localSafePadding.Y + offsetTop
  end
  if adjustWidget.SetMaxDesiredHeight then
    if detailViewAlignment.Y == 0 then
      height = viewportLocalSize.Y - yPos - offsetBottom
    else
      height = yPos - offsetTop
    end
    adjustWidget:SetMaxDesiredHeight(height)
  end
  local xPos = targetLocalPosition.X + offsetPadding.X - localSafePadding.X
  if adjustWidget.WidthOverride then
    xPos = math.max(adjustWidget.WidthOverride * adjustWidget.RenderTransform.Scale.X * detailViewAlignment.X - localSafePadding.X, xPos)
    xPos = math.min(viewportLocalSize.X - adjustWidget.WidthOverride * adjustWidget.RenderTransform.Scale.X * (1 - detailViewAlignment.X) - localSafePaddingReverse.X - localSafePadding.X, xPos)
  end
  local tipPos = FVector2D(xPos, yPos)
  return tipPos, detailViewAlignment
end

-- Original source @ItemDetailModule.lua, lines 915-982.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetNewTipsPosTypeByWidgetInfo_Pc]
ItemDetailModule.GetNewTipsPosTypeByWidgetInfo_Pc = function(self, uiIns, adjustWidget, widgetWidth, widgetHeight, widgetAbsPositionX, widgetAbsPositionY, deltaSpacing, offsetTop, offsetBottom)
  deltaSpacing = setdefault(deltaSpacing, 0)
  offsetTop = setdefault(offsetTop, 0)
  offsetBottom = setdefault(offsetBottom, 0)
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(uiIns)
  local gameAbsPosLT = viewportGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local localSafePadding = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.X, safePadding.W))
  local localSafePaddingReverse = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.Z, safePadding.Y))
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local itemScreenCenterPos = FVector2D(widgetAbsPositionX + widgetWidth / 2, widgetAbsPositionY + widgetHeight / 2)
  local itemLocalPos = itemScreenCenterPos
  local targetAbsolutePos = FVector2D(0, 0)
  local offsetPadding
  local nextTipsDirect = self.Field:GetNewTipsDirect()
  local ENewTipsAlignDirect = Module.ItemDetail.Config.ENewTipsAlignDirect
  local detailViewAlignment, targetLocalPosition
  local offset = deltaSpacing
  local yPos
  if nextTipsDirect == ENewTipsAlignDirect.Left or itemLocalPos.X > viewportLocalSize.X * 0.5 then
    targetAbsolutePos.X = widgetAbsPositionX
    offsetPadding = FVector2D(-offset, 0)
    detailViewAlignment = FVector2D(1, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Left)
  else
    targetAbsolutePos.X = widgetAbsPositionX + widgetWidth
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Right)
  end
  targetLocalPosition = targetAbsolutePos
  local height = 0
  if itemLocalPos.Y > viewportLocalSize.Y * 0.5 then
    detailViewAlignment.Y = 1
    yPos = viewportLocalSize.Y - localSafePadding.Y - offsetBottom
  else
    detailViewAlignment.Y = 0
    yPos = localSafePadding.Y + offsetTop
  end
  if adjustWidget.SetMaxDesiredHeight then
    if detailViewAlignment.Y == 0 then
      height = viewportLocalSize.Y - yPos - offsetBottom
    else
      height = yPos - offsetTop
    end
    adjustWidget:SetMaxDesiredHeight(height)
  end
  local xPos = targetLocalPosition.X + offsetPadding.X - localSafePadding.X
  if adjustWidget.WidthOverride then
    xPos = math.max(adjustWidget.WidthOverride * adjustWidget.RenderTransform.Scale.X * detailViewAlignment.X - localSafePadding.X, xPos)
    xPos = math.min(viewportLocalSize.X - adjustWidget.WidthOverride * adjustWidget.RenderTransform.Scale.X * (1 - detailViewAlignment.X) - localSafePaddingReverse.X - localSafePadding.X, xPos)
  end
  local tipPos = FVector2D(xPos, yPos)
  return tipPos, detailViewAlignment, height
end

-- Original source @ItemDetailModule.lua, lines 986-1098.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetNewTipsPosType2]
ItemDetailModule.GetNewTipsPosType2 = function(self, uiIns, adjustWidget, alignWidget, maxHeight, bAutoHeight, deltaSpacing, adjustScale, offsetTop, offsetBottom, bAdjustAlignY, openDirect, fixedTopAndBottom)
  if not alignWidget or not alignWidget.GetCachedGeometry then
    return nil
  end
  bAdjustAlignY = setdefault(bAdjustAlignY, true)
  deltaSpacing = setdefault(deltaSpacing, 0)
  adjustScale = setdefault(adjustScale, alignWidget.RenderTransform and alignWidget.RenderTransform.Scale.X or 1)
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(uiIns)
  local alignWidgetGeometry = alignWidget:GetCachedGeometry()
  local gameAbsPosLT = viewportGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local localSafePadding = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.X, safePadding.W))
  local localSafePaddingReverse = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.Z, safePadding.Y))
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local itemScreenPos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0.5, 0.5))
  local itemLocalPos = viewportGeometry:AbsoluteToLocal(itemScreenPos)
  local targetAbsolutePos, offsetPadding
  local nextTipsDirect = self.Field:GetNewTipsDirect()
  local ENewTipsAlignDirect = Module.ItemDetail.Config.ENewTipsAlignDirect
  local detailViewAlignment, targetLocalPosition
  local adjuestWidgetScaleX = adjustScale
  local offset = 20 + deltaSpacing
  local targetArchor
  if nextTipsDirect == ENewTipsAlignDirect.Left then
    targetArchor = FVector2D(0, 0)
    offsetPadding = FVector2D(-offset, 0)
    detailViewAlignment = FVector2D(1, 0)
  elseif nextTipsDirect == ENewTipsAlignDirect.Right then
    targetArchor = FVector2D(1, 0)
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
  elseif openDirect == ENewTipsAlignDirect.Left or openDirect ~= ENewTipsAlignDirect.Right and itemLocalPos.X > viewportLocalSize.X * 0.5 then
    targetArchor = FVector2D(0, 0)
    offsetPadding = FVector2D(-offset, 0)
    detailViewAlignment = FVector2D(1, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Left)
  else
    targetArchor = FVector2D(1, 0)
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Right)
  end
  if bAdjustAlignY then
    if itemLocalPos.Y > viewportLocalSize.Y * 0.5 then
      targetArchor.Y = 1
      detailViewAlignment.Y = 1
    else
      targetArchor.Y = 0
      detailViewAlignment.Y = 0
    end
  end
  targetAbsolutePos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(targetArchor)
  targetLocalPosition = viewportGeometry:AbsoluteToLocal(targetAbsolutePos)
  targetLocalPosition.X = targetLocalPosition.X - localSafePadding.X
  local yPos = targetLocalPosition.Y
  if bAdjustAlignY and fixedTopAndBottom then
    offsetTop = setdefault(offsetTop, 0)
    offsetBottom = setdefault(offsetBottom, 0)
    if itemLocalPos.Y > viewportLocalSize.Y * 0.5 then
      yPos = viewportLocalSize.Y - localSafePadding.Y - offsetBottom
    else
      yPos = localSafePadding.Y + offsetTop
    end
  end
  local height = 0
  if bAutoHeight and adjustWidget.SetMaxDesiredHeight then
    offsetTop = setdefault(offsetTop, 0)
    offsetBottom = setdefault(offsetBottom, 0)
    if detailViewAlignment.Y == 0 then
      yPos = math.max(offsetTop, yPos)
      height = (viewportLocalSize.Y - yPos - localSafePadding.Y - offsetBottom) / adjustScale
      adjustWidget:SetMaxDesiredHeight(height)
    else
      yPos = math.min(viewportLocalSize.Y - offsetBottom, yPos)
      height = (yPos - localSafePadding.Y - offsetTop) / adjustScale
      adjustWidget:SetMaxDesiredHeight(height)
    end
  end
  local bLeftLimit = false
  local bRightLimit = false
  local iLeftLimit = adjustWidget.WidthOverride * adjuestWidgetScaleX * detailViewAlignment.X + localSafePadding.X
  local ibRightLimit = viewportLocalSize.X - adjustWidget.WidthOverride * adjuestWidgetScaleX * (1 - detailViewAlignment.X) - localSafePaddingReverse.X - localSafePadding.X
  local xPos = targetLocalPosition.X + offsetPadding.X
  if adjustWidget.WidthOverride then
    if iLeftLimit > xPos then
      bLeftLimit = true
      xPos = iLeftLimit
    elseif ibRightLimit < xPos then
      bRightLimit = true
      xPos = ibRightLimit
    end
  end
  local tipPos = FVector2D(xPos, yPos)
  return tipPos, detailViewAlignment, height, bLeftLimit, bRightLimit
end

-- Original source @ItemDetailModule.lua, lines 1102-1192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetNewTipsPosTypeForItemSplit]
ItemDetailModule.GetNewTipsPosTypeForItemSplit = function(self, uiIns, adjustWidget, alignWidget, maxHeight, bAutoHeight, deltaSpacing, adjustScale, offsetTop, offsetBottom, bAdjustAlignY, openDirect)
  if not alignWidget then
    return nil
  end
  bAdjustAlignY = setdefault(bAdjustAlignY, true)
  deltaSpacing = setdefault(deltaSpacing, 0)
  adjustScale = setdefault(adjustScale, alignWidget.RenderTransform and alignWidget.RenderTransform.Scale.X or 1)
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(uiIns)
  local alignWidgetGeometry = alignWidget:GetCachedGeometry()
  local gameAbsPosLT = viewportGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local localSafePadding = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.X, safePadding.W))
  local localSafePaddingReverse = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.Z, safePadding.Y))
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local itemScreenPos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0.5, 0.5))
  local itemLocalPos = viewportGeometry:AbsoluteToLocal(itemScreenPos)
  local targetAbsolutePos, offsetPadding
  local nextTipsDirect = self.Field:GetNewTipsDirect()
  local ENewTipsAlignDirect = Module.ItemDetail.Config.ENewTipsAlignDirect
  local detailViewAlignment, targetLocalPosition
  local adjuestWidgetScaleX = adjustScale
  local offset = deltaSpacing
  local targetArchor
  if nextTipsDirect == ENewTipsAlignDirect.Left then
    targetArchor = FVector2D(0, 0)
    offsetPadding = FVector2D(-offset, 0)
    detailViewAlignment = FVector2D(1, 0)
  elseif nextTipsDirect == ENewTipsAlignDirect.Right then
    targetArchor = FVector2D(1, 0)
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
  elseif openDirect == ENewTipsAlignDirect.Left or openDirect ~= ENewTipsAlignDirect.Right and itemLocalPos.X > viewportLocalSize.X * 0.5 then
    targetArchor = FVector2D(0, 0)
    offsetPadding = FVector2D(-offset, 0)
    detailViewAlignment = FVector2D(1, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Left)
  else
    targetArchor = FVector2D(1, 0)
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Right)
  end
  if bAdjustAlignY then
    if itemLocalPos.Y > viewportLocalSize.Y * 0.5 then
      targetArchor.Y = 1
      detailViewAlignment.Y = 1
    else
      targetArchor.Y = 0
      detailViewAlignment.Y = 0
    end
  end
  targetAbsolutePos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(targetArchor)
  targetLocalPosition = viewportGeometry:AbsoluteToLocal(targetAbsolutePos)
  local yPos = targetLocalPosition.Y
  local height = 0
  if bAutoHeight and adjustWidget.SetMaxDesiredHeight then
    offsetTop = setdefault(offsetTop, 0)
    offsetBottom = setdefault(offsetBottom, 0)
    if detailViewAlignment.Y == 0 then
      yPos = math.max(offsetTop, yPos)
      height = (viewportLocalSize.Y - yPos - localSafePadding.Y - offsetBottom) / adjustScale
      adjustWidget:SetMaxDesiredHeight(height)
    else
      yPos = math.min(viewportLocalSize.Y - offsetBottom, yPos)
      height = (yPos - localSafePadding.Y - offsetTop) / adjustScale
      adjustWidget:SetMaxDesiredHeight(height)
    end
  end
  local xPos = targetLocalPosition.X + offsetPadding.X - localSafePadding.X
  if adjustWidget.WidthOverride then
    xPos = math.max(adjustWidget.WidthOverride * adjuestWidgetScaleX * detailViewAlignment.X - localSafePadding.X, xPos)
    xPos = math.min(viewportLocalSize.X - adjustWidget.WidthOverride * adjuestWidgetScaleX * (1 - detailViewAlignment.X) - localSafePaddingReverse.X - localSafePadding.X, xPos)
  end
  local tipPos = FVector2D(xPos, yPos)
  return tipPos, detailViewAlignment, height
end

-- Original source @ItemDetailModule.lua, lines 1195-1283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetNewTipsPosTypeForMobile]
ItemDetailModule.GetNewTipsPosTypeForMobile = function(self, uiIns, adjustWidget, alignWidget, maxHeight, bAutoHeight, deltaSpacing, adjustScale, offsetTop, offsetBottom, bAdjustAlignY, openDirect)
  if not alignWidget then
    return nil
  end
  bAdjustAlignY = setdefault(bAdjustAlignY, true)
  deltaSpacing = setdefault(deltaSpacing, 0)
  adjustScale = setdefault(adjustScale, alignWidget.RenderTransform and alignWidget.RenderTransform.Scale.X or 1)
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(uiIns)
  local alignWidgetGeometry = alignWidget:GetCachedGeometry()
  local gameAbsPosLT = viewportGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local localSafePadding = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.X, safePadding.W))
  local localSafePaddingReverse = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.Z, safePadding.Y))
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local itemScreenPos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0.5, 0.5))
  local itemLocalPos = viewportGeometry:AbsoluteToLocal(itemScreenPos)
  local targetAbsolutePos, offsetPadding
  local nextTipsDirect = self.Field:GetNewTipsDirect()
  local ENewTipsAlignDirect = Module.ItemDetail.Config.ENewTipsAlignDirect
  local detailViewAlignment, targetLocalPosition
  local adjuestWidgetScaleX = adjustScale
  local offset = deltaSpacing
  local targetArchor
  if nextTipsDirect == ENewTipsAlignDirect.Left then
    targetArchor = FVector2D(0, 0)
    offsetPadding = FVector2D(-offset, 0)
    detailViewAlignment = FVector2D(1, 0)
  elseif nextTipsDirect == ENewTipsAlignDirect.Right then
    targetArchor = FVector2D(1, 0)
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
  elseif openDirect == ENewTipsAlignDirect.Left or openDirect ~= ENewTipsAlignDirect.Right and itemLocalPos.X > viewportLocalSize.X * 0.5 then
    targetArchor = FVector2D(0, 0)
    offsetPadding = FVector2D(-offset, 0)
    detailViewAlignment = FVector2D(1, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Left)
  else
    targetArchor = FVector2D(1, 0)
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Right)
  end
  if bAdjustAlignY then
    if itemLocalPos.Y > viewportLocalSize.Y * 0.5 then
      targetArchor.Y = 1
      detailViewAlignment.Y = 1
    else
      targetArchor.Y = 0
      detailViewAlignment.Y = 0
    end
  end
  targetAbsolutePos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(targetArchor)
  targetLocalPosition = viewportGeometry:AbsoluteToLocal(targetAbsolutePos)
  local yPos = targetLocalPosition.Y
  local height = 0
  if bAutoHeight and adjustWidget.SetMaxDesiredHeight then
    offsetTop = setdefault(offsetTop, 144)
    offsetBottom = setdefault(offsetBottom, 60)
    if detailViewAlignment.Y == 0 then
      height = (viewportLocalSize.Y - yPos - localSafePadding.Y - offsetBottom) / adjustScale
      adjustWidget:SetMaxDesiredHeight(height)
    else
      height = (yPos - localSafePadding.Y - offsetTop) / adjustScale
      adjustWidget:SetMaxDesiredHeight(height)
    end
  end
  local xPos = targetLocalPosition.X + offsetPadding.X - localSafePadding.X
  if adjustWidget.WidthOverride then
    xPos = math.max(adjustWidget.WidthOverride * adjuestWidgetScaleX * detailViewAlignment.X - localSafePadding.X, xPos)
    xPos = math.min(viewportLocalSize.X - adjustWidget.WidthOverride * adjuestWidgetScaleX * (1 - detailViewAlignment.X) - localSafePaddingReverse.X - localSafePadding.X, xPos)
  end
  local tipPos = FVector2D(xPos, yPos)
  return tipPos, detailViewAlignment, height
end

-- Original source @ItemDetailModule.lua, lines 1286-1385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetNewTipsPosTypeBorderForMobile]
ItemDetailModule.GetNewTipsPosTypeBorderForMobile = function(self, uiIns, adjustWidget, alignWidget, maxHeight, bAutoHeight, deltaSpacing, adjustScale, offsetTop, offsetBottom, bAdjustAlignY, openDirect)
  if not alignWidget then
    return nil
  end
  bAdjustAlignY = setdefault(bAdjustAlignY, true)
  deltaSpacing = setdefault(deltaSpacing, 0)
  adjustScale = setdefault(adjustScale, alignWidget.RenderTransform and alignWidget.RenderTransform.Scale.X or 1)
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(uiIns)
  local alignWidgetGeometry = alignWidget:GetCachedGeometry()
  local gameAbsPosLT = viewportGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local localSafePadding = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.X, safePadding.W))
  local localSafePaddingReverse = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.Z, safePadding.Y))
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local itemScreenPos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0.5, 0.5))
  local itemLocalPos = viewportGeometry:AbsoluteToLocal(itemScreenPos)
  local targetAbsolutePos, offsetPadding
  local nextTipsDirect = self.Field:GetNewTipsDirect()
  local ENewTipsAlignDirect = Module.ItemDetail.Config.ENewTipsAlignDirect
  local detailViewAlignment, targetLocalPosition
  local adjuestWidgetScaleX = adjustScale
  local offset = deltaSpacing
  local targetArchor
  if nextTipsDirect == ENewTipsAlignDirect.Left then
    targetArchor = FVector2D(0, 0)
    offsetPadding = FVector2D(-offset, 0)
    detailViewAlignment = FVector2D(1, 0)
  elseif nextTipsDirect == ENewTipsAlignDirect.Right then
    targetArchor = FVector2D(1, 0)
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
  elseif openDirect == ENewTipsAlignDirect.Left or openDirect ~= ENewTipsAlignDirect.Right and itemLocalPos.X > viewportLocalSize.X * 0.5 then
    targetArchor = FVector2D(0, 0)
    offsetPadding = FVector2D(-offset, 0)
    detailViewAlignment = FVector2D(1, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Left)
  else
    targetArchor = FVector2D(1, 0)
    offsetPadding = FVector2D(offset, 0)
    detailViewAlignment = FVector2D(0, 0)
    self.Field:SetNewTipsDirect(ENewTipsAlignDirect.Right)
  end
  if bAdjustAlignY then
    if itemLocalPos.Y > viewportLocalSize.Y * 0.5 then
      targetArchor.Y = 1
      detailViewAlignment.Y = 1
    else
      targetArchor.Y = 0
      detailViewAlignment.Y = 0
    end
  end
  targetAbsolutePos = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(targetArchor)
  targetLocalPosition = viewportGeometry:AbsoluteToLocal(targetAbsolutePos)
  local yPos = targetLocalPosition.Y
  if bAdjustAlignY then
    offsetTop = setdefault(offsetTop, 0)
    offsetBottom = setdefault(offsetBottom, 0)
    if itemLocalPos.Y > viewportLocalSize.Y * 0.5 then
      yPos = viewportLocalSize.Y - localSafePadding.Y - offsetBottom
    else
      yPos = localSafePadding.Y + offsetTop
    end
  end
  local height = 0
  if bAutoHeight and adjustWidget.SetMaxDesiredHeight then
    offsetTop = setdefault(offsetTop, 0)
    offsetBottom = setdefault(offsetBottom, 0)
    if detailViewAlignment.Y == 0 then
      yPos = math.max(offsetTop, yPos)
      height = (viewportLocalSize.Y - yPos - localSafePadding.Y - offsetBottom) / adjustScale
      adjustWidget:SetMaxDesiredHeight(height)
    else
      yPos = math.min(viewportLocalSize.Y - offsetBottom, yPos)
      height = (yPos - localSafePadding.Y - offsetTop) / adjustScale
      adjustWidget:SetMaxDesiredHeight(height)
    end
  end
  local xPos = targetLocalPosition.X + offsetPadding.X - localSafePadding.X
  if adjustWidget.WidthOverride then
    xPos = math.max(adjustWidget.WidthOverride * adjuestWidgetScaleX * detailViewAlignment.X - localSafePadding.X, xPos)
    xPos = math.min(viewportLocalSize.X - adjustWidget.WidthOverride * adjuestWidgetScaleX * (1 - detailViewAlignment.X) - localSafePaddingReverse.X - localSafePadding.X, xPos)
  end
  local tipPos = FVector2D(xPos, yPos)
  return tipPos, detailViewAlignment, height
end

-- Original source @ItemDetailModule.lua, lines 1387-1389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenMaintainUI]
ItemDetailModule.OpenMaintainUI = function(self, itemStruct)
  ItemDetailLogic.OnMaintainBtnClicked(itemStruct)
end

-- Original source @ItemDetailModule.lua, lines 1391-1393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:SetNewTipsDirect]
ItemDetailModule.SetNewTipsDirect = function(self, direct)
  self.Field:SetNewTipsDirect(direct)
end

-- Original source @ItemDetailModule.lua, lines 1395-1397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:IsShowLabelMarkBtn]
ItemDetailModule.IsShowLabelMarkBtn = function(self, itemStruct)
  return ItemDetailLogic.IsShowLabelMarkBtn(itemStruct)
end

-- Original source @ItemDetailModule.lua, lines 1399-1401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:AddHandletoButton]
ItemDetailModule.AddHandletoButton = function(self, widget, handle)
  Module.ItemDetail.Field:AddHandletoButton(widget, handle)
end

-- Original source @ItemDetailModule.lua, lines 1402-1404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetHandlebyButton]
ItemDetailModule.GetHandlebyButton = function(self, widget)
  return Module.ItemDetail.Field:GetHandlebyButton(widget)
end

-- Original source @ItemDetailModule.lua, lines 1405-1407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:DeleteHandle]
ItemDetailModule.DeleteHandle = function(self, widget)
  Module.ItemDetail.Field:DeleteHandle(widget)
end

-- Original source @ItemDetailModule.lua, lines 1409-1411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:AddLootingUiIns]
ItemDetailModule.AddLootingUiIns = function(self, uiIns, bLooting)
  Module.ItemDetail.Field:AddLootingUiIns(uiIns, bLooting)
end

-- Original source @ItemDetailModule.lua, lines 1413-1415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:RemoveLootingUiIns]
ItemDetailModule.RemoveLootingUiIns = function(self)
  Module.ItemDetail.Field:RemoveLootingUiIns()
end

-- Original source @ItemDetailModule.lua, lines 1417-1419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:SetDisableItemdDetailPanelClickBgCloseState]
ItemDetailModule.SetDisableItemdDetailPanelClickBgCloseState = function(self, bDisable)
  Module.ItemDetail.Field.bDisableCloseOnClickBg = bDisable
end

-- Original source @ItemDetailModule.lua, lines 1421-1423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:SetDisableItemDetailPanelShowState]
ItemDetailModule.SetDisableItemDetailPanelShowState = function(self, bDisable)
  Module.ItemDetail.Field.bDisableItemDetailPanelShow = bDisable
end

-- Original source @ItemDetailModule.lua, lines 1424-1426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:SetDisableItemDetailContextMenuState]
ItemDetailModule.SetDisableItemDetailContextMenuState = function(self, bDisable)
  Module.ItemDetail.Field.bDisableContextMenu = bDisable
end

-- Original source @ItemDetailModule.lua, lines 1428-1430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:SetSafeHouseScene]
ItemDetailModule.SetSafeHouseScene = function(self, scene)
  Module.ItemDetail.Field:SetSafeHouseScene(scene)
end

-- Original source @ItemDetailModule.lua, lines 1432-1434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetSafeHouseScene]
ItemDetailModule.GetSafeHouseScene = function(self)
  return Module.ItemDetail.Field:GetSafeHouseScene()
end

-- Original source @ItemDetailModule.lua, lines 1436-1438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:SendDataToSafeHouse]
ItemDetailModule.SendDataToSafeHouse = function(self, itemStruct, btnType, itemId)
  ItemDetailLogic.SendDataToSafeHouse(itemStruct, btnType, itemId)
end

-- Original source @ItemDetailModule.lua, lines 1441-1444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CreateItemDetailView]
ItemDetailModule.CreateItemDetailView = function(self, itemDetailViewType, loadFinishCallback)
end

-- Original source @ItemDetailModule.lua, lines 1446-1448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetPrizeStatus]
ItemDetailModule.GetPrizeStatus = function(self)
  return Module.ItemDetail.Field:GetPrizePopStatus()
end

-- Original source @ItemDetailModule.lua, lines 1450-1452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CleanBlindBoxCallBack]
ItemDetailModule.CleanBlindBoxCallBack = function(self)
  Module.ItemDetail.Field:SetBlindBoxCallBack(nil)
end

-- Original source @ItemDetailModule.lua, lines 1454-1456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetPopCount]
ItemDetailModule.GetPopCount = function(self)
  return Module.ItemDetail.Field:GetPopCount()
end

-- Original source @ItemDetailModule.lua, lines 1458-1488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:OpenCurrencyCommonMiniTips]
ItemDetailModule.OpenCurrencyCommonMiniTips = function(self, currencyId, selectedBtn, alignWidget, bKeepParentClickState, adjustAttachAlignment, alignAttachAlignment, deltaSpacing, bAlignDown, fOnLoadFinished, fOnCloseUI)
  if bKeepParentClickState and selectedBtn and selectedBtn.GetChildHandle then
    local handle
    handle = selectedBtn:GetChildHandle()
    if handle then
      Module.ItemDetail:CloseItemTipsByHandle(handle)
      return
    end
  end
  local ETipsLayerLevel = Module.ItemDetail.Config.ETipsLayerLevel
  Module.ItemDetail:CloseItemDetailPanel(ETipsLayerLevel.Third)
  local layerLevel = self.Field:GetPanelHandleNum() + 1

  local function fOnViewFinish(uiIns)
    if adjustAttachAlignment then
      uiIns:UpdateTipsPos(alignWidget, adjustAttachAlignment, alignAttachAlignment, deltaSpacing)
    end
    uiIns:SetTipsLayerLevel(layerLevel)
    if fOnLoadFinished then
      fOnLoadFinished(uiIns)
    end
    uiIns:SetCloseCallback(fOnCloseUI)
  end

  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.ItemDetail_CurrencyColumnTips, fOnViewFinish, nil, currencyId, selectedBtn, alignWidget, bKeepParentClickState, deltaSpacing, bAlignDown)
  self.Field:SetPanelHandleByLevel(layerLevel, handle)
  if selectedBtn and selectedBtn.SetChildHandle then
    selectedBtn:SetChildHandle(handle)
  end
  return handle
end

-- Original source @ItemDetailModule.lua, lines 1490-1492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:ProcessSplit]
ItemDetailModule.ProcessSplit = function(self, item, parentWidget)
  ItemDetailLogic.OpenItemSplitPanel(item, parentWidget)
end

-- Original source @ItemDetailModule.lua, lines 1495-1497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:PreCreateSolUIs]
ItemDetailModule.PreCreateSolUIs = function(self, task)
  ItemDetailLogic.PreCreateSolUIs(task)
end

-- Original source @ItemDetailModule.lua, lines 1499-1504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:PopCloseInfo]
ItemDetailModule.PopCloseInfo = function(self)
  local item = self.Field._panelCloseInfo.item
  local serverTimestamp = self.Field._panelCloseInfo.serverTimestamp
  self.Field._panelCloseInfo = {}
  return item, serverTimestamp
end

-- Original source @ItemDetailModule.lua, lines 1507-1519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetCanTopDragTips]
ItemDetailModule.GetCanTopDragTips = function(self)
  if Facade.UIManager:GetCurrentStackUIId() ~= UIName2ID.WarehouseMain and not ItemOperaTool.bInSettlement and not Module.Looting:IsLootPanelOrBag() then
    return false
  end
  if Server.RoleInfoServer.seasonLevel > ItemDetailConfig.DragTipSeasonLimit then
    return false
  end
  local iItemDetailTopDragTipsCounter = Facade.ConfigManager:GetUserInt("iItemDetailTopDragTipsCounter", 0)
  return iItemDetailTopDragTipsCounter < 3
end

-- Original source @ItemDetailModule.lua, lines 1522-1525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:IncTopDragTips]
ItemDetailModule.IncTopDragTips = function(self)
  local iItemDetailTopDragTipsCounter = Facade.ConfigManager:GetUserInt("iItemDetailTopDragTipsCounter", 0)
  Facade.ConfigManager:SetUserInt("iItemDetailTopDragTipsCounter", iItemDetailTopDragTipsCounter + 1)
end

-- Original source @ItemDetailModule.lua, lines 1528-1538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:TestTopDragTips]
ItemDetailModule.TestTopDragTips = function(self, cnt)
  local bIsShipping = VersionUtil.IsShipping()
  if bIsShipping then
    loginfo("ItemDetailModule:TestTopDragTips --- shipping can not reset!!! cnt: ", cnt)
    return
  end
  cnt = setdefault(cnt, 0)
  local iItemDetailTopDragTipsCounter = Facade.ConfigManager:GetUserInt("iItemDetailTopDragTipsCounter", 0)
  Facade.ConfigManager:SetUserInt("iItemDetailTopDragTipsCounter", cnt)
  loginfo("ItemDetailModule:TestTopDragTips --- iItemDetailTopDragTipsCounter reset!!! cnt: ", cnt)
end

-- Original source @ItemDetailModule.lua, lines 1541-1543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetIsFold]
ItemDetailModule.GetIsFold = function(self)
  return Facade.ConfigManager:GetUserBoolean("bItemDetailFold", false)
end

-- Original source @ItemDetailModule.lua, lines 1546-1550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:SetIsFold]
ItemDetailModule.SetIsFold = function(self, bFold)
  bFold = setdefault(bFold, false)
  Facade.ConfigManager:SetUserBoolean("bItemDetailFold", bFold)
  Module.ItemDetail.Config.evtItemDetailPanelIsFoldChange:Invoke()
end

-- Original source @ItemDetailModule.lua, lines 1553-1575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CanShowFoldDetail]
ItemDetailModule.CanShowFoldDetail = function(self)
  if Module.Guide:IsSolMainGuiding() then
    return false
  end
  if Facade.UIManager:GetCurrentStackUIId() ~= UIName2ID.WarehouseMain and not ItemOperaTool.bInSettlement and not Module.Looting:IsLootPanelOrBag() then
    return false
  end
  if IsHD() then
    return false
  end
  if Facade.GameFlowManager:IsInOBMode() then
    return false
  end
  return true
end

-- Original source @ItemDetailModule.lua, lines 1578-1584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:CanOpenFoldDetail]
ItemDetailModule.CanOpenFoldDetail = function(self)
  if self:CanShowFoldDetail() and self:GetIsFold() then
    return true
  end
  return false
end

-- Original source @ItemDetailModule.lua, lines 1586-1592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:AddConcernedScrollBox]
ItemDetailModule.AddConcernedScrollBox = function(self, scrollBox)
  if not IsHD() and not table.isInList(scrollBox, self.Field.concernedScrollBoxList) then
    table.insert(self.Field.concernedScrollBoxList, scrollBox)
  end
end

-- Original source @ItemDetailModule.lua, lines 1594-1597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:ClearConcernedScrollBox]
ItemDetailModule.ClearConcernedScrollBox = function(self)
  self:UnBindUserScrolledEvent()
  table.empty(self.Field.concernedScrollBoxList)
end

-- Original source @ItemDetailModule.lua, lines 1599-1601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:BindUserScrolledEvent]
ItemDetailModule.BindUserScrolledEvent = function(self)
  ItemDetailLogic.BindUserScrolledEvent()
end

-- Original source @ItemDetailModule.lua, lines 1603-1605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:UnBindUserScrolledEvent]
ItemDetailModule.UnBindUserScrolledEvent = function(self)
  ItemDetailLogic.UnBindUserScrolledEvent()
end

-- Original source @ItemDetailModule.lua, lines 1607-1609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:GetUserScrolledInGap]
ItemDetailModule.GetUserScrolledInGap = function(self)
  return self.Field.userScrolledInGap
end

-- Original source @ItemDetailModule.lua, lines 1612-1617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:IsCommercializeItem]
ItemDetailModule.IsCommercializeItem = function(self, itemStruct)
  if itemStruct == nil or itemStruct.id == nil then
    return false, ""
  end
  return ItemDetailLogic.IsCommercializeItem(itemStruct)
end

-- Original source @ItemDetailModule.lua, lines 1620-1630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailModule][string:TryGetLastPopUIIsModalFilterNavIds]
ItemDetailModule.TryGetLastPopUIIsModalFilterNavIds = function(self, navIds)
  local isModal = false
  local popController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
  if popController then
    local popUI = popController:TryGetLastPopUIFilterNavIds(navIds)
    if popUI then
      isModal = popController:CheckIsModal(popUI)
    end
  end
  return isModal
end

return ItemDetailModule
