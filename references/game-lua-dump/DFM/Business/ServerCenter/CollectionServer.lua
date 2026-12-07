-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.CollectionServer
-- Debug sources: @CollectionServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionServer = {}

-- Original source @CollectionServer.lua, lines 24-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:Ctor]
CollectionServer.Ctor = function(self)
  loginfo("CollectionServer:Ctor")
  self.Events = {
    evtFetchCollectionData = LuaEvent:NewIns("CollectionServer.evtFetchCollectionData"),
    evtUpdateCollectionData = LuaEvent:NewIns("CollectionServer.evtUpdateCollectionData"),
    evtCollectionUsePropSucess = LuaEvent:NewIns("CollectionServer.evtCollectionUsePropSucess"),
    evtCollectionOpenBoxSuccess = LuaEvent:NewIns("CollectionServer.evtCollectionOpenBoxSuccess"),
    evtCollectionPropReachMaxNum = LuaEvent:NewIns("CollectionServer.evtCollectionPropReachMaxNum"),
    evtCollectionRedDotUpdate = LuaEvent:NewIns("CollectionServer.evtCollectionRedDotUpdate"),
    evtCollectionHallRedDotUpdate = LuaEvent:NewIns("CollectionServer.evtCollectionHallRedDotUpdate"),
    evtWeaponSkinRenamed = LuaEvent:NewIns("CollectionServer.evtWeaponSkinRenamed"),
    evtNickNameAvailable = LuaEvent:NewIns("CollectionServer.evtNickNameAvailable"),
    evtReNickNameSuccess = LuaEvent:NewIns("CollectionServer.evtReNickNameSuccess"),
    evtReceivedCollectionProps = LuaEvent:NewIns("CollectionServer.evtReceivedCollectionProps"),
    evtPropsChangedByMarket = LuaEvent:NewIns("CollectionServer.evtPropsChangedByMarket"),
    evtCollectionRetrieveWeaponSkin = LuaEvent:NewIns("CollectionServer.evtCollectionRetrieveWeaponSkin"),
    evtCollectionRetrieveAllWeaponSkinsOfPattern = LuaEvent:NewIns("CollectionServer.evtCollectionRetrieveAllWeaponSkinsOfPattern"),
    evtCollectionActivateSkinPattern = LuaEvent:NewIns("CollectionServer.evtCollectionActivateSkinPattern"),
    evtCollectionAutoDistributionReqSucess = LuaEvent:NewIns("CollectionServer.evtCollectionAutoDistributionReqSucess"),
    evtCollectionRandomSkinPoolUpdate = LuaEvent:NewIns("CollectionServer.evtCollectionRandomSkinPoolUpdate"),
    evtCollectionRandomSkinPoolToggled = LuaEvent:NewIns("CollectionServer.evtCollectionRandomSkinPoolToggled"),
    evtFetchPropExpireInfo = LuaEvent:NewIns("CollectionServer.evtFetchPropExpireInfo"),
    evtCollectionUseMissionFileExpCard = LuaEvent:NewIns("CollectionServer.evtCollectionUseMissionFileExpCard"),
    evtCollectionUseMissionFileActivateCard = LuaEvent:NewIns("CollectionServer.evtCollectionUseMissionFileActivateCard"),
    evtFetchCamouflageStatusInfo = LuaEvent:NewIns("CollectionServer.evtFetchCamouflageStatusInfo"),
    evtEquipSafeBoxSkin = LuaEvent:NewIns("CollectionServer.evtEquipSafeBoxSkin"),
    evtEquippedSkin = LuaEvent:NewIns("CollectionServer.evtEquippedSkin"),
    evtFetchGameItemInfo = LuaEvent:NewIns("CollectionServer.evtFetchGameItemInfo"),
    evtCollectionOpenHongbao2026ReqSucess = LuaEvent:NewIns("CollectionServer.evtCollectionOpenHongbao2026ReqSucess"),
    evtCabinetDataUpdated = LuaEvent:NewIns("CollectionServer.evtCabinetDataUpdated")
  }
  self._collectionItemMap = {}
  self._collectionStackedPropsMap = {}
  self._collectionPropMap = {}
  self._collectionItemMapWithMode = {}
  self._collectionItemMapWithMode[bothInventory] = {}
  self._collectionItemMapWithMode[IrisInventory] = {}
  self._collectionItemMapWithMode[MpInventory] = {}
  self._ownedWeaponSkins = {}
  self._allWeaponSkins = {}
  self._ownedArmedSkins = {}
  self._allArmedSkins = {}
  self._ownedMeleeSkins = {}
  self._allMeleeSkins = {}
  self._ownedDeathBoxSkins = {}
  self._allDeathBoxSkins = {}
  self._skinIdToBaseWeaponId = {}
  self._propIdToSeasonId = {}
  self._ownedMandelBricks = {}
  self._allMandelBricks = {}
  self._ownedPendants = {}
  self._allPendants = {}
  self._brandInfo = {}
  self._visibleProps = {}
  self._collectionPropRedDots = {}
  self._collectionTaskRedDots = {}
  self._collectionTaskSkinRedDots = {}
  self._collectionNewArrivedTaskRedDots = {}
  self._battleConsumeChangeMap = {}
  self._rightsInfoMap = {}
  self._rightsProps = {}
  self._randomPoolSkins = {}
  self._randomPoolMeleeSkins = {}
  self._randomSkinPoolsEnabled = {}
  self._randomMeleeSkinPoolEnabled = false
  self._lastRandomMeleeSkinId = 0
  self._propExpireInfoList = {}
  self._lowRentalNextDistributeTs = 0
  self._pendantSuitInfo = {}
  self._newUnlockPendantReddotList = {}
  self._newGatherPendantReddotList = {}
  self._newUnlockPendantAnimaList = {}
  self._pendantThemeRedDots = {}
  self._gameItemConfigMap = {}
  self._luckyChestInfo = {}
  self._pendantThemeUnlockProgress = {}
  self._cabinetData = {}
  self._equippedDeathBoxSkinId = 0
end

-- Original source @CollectionServer.lua, lines 104-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:OnDestroyServer]
CollectionServer.OnDestroyServer = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  self._ownedWeaponSkins = nil
  self._allWeaponSkins = nil
  self._ownedMeleeSkins = nil
  self._allMeleeSkins = nil
  self._ownedArmedSkins = nil
  self._allArmedSkins = nil
  self._ownedMandelBricks = nil
  self._allMandelBricks = nil
  self._brandInfo = nil
  self._visibleProps = nil
  self._collectionPropRedDots = nil
  self._battleConsumeChangeMap = nil
  self._rightsInfoMap = nil
end

-- Original source @CollectionServer.lua, lines 121-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:OnInitServer]
CollectionServer.OnInitServer = function(self)
  self:_InitData()
  self:_BindPbListener()
end

-- Original source @CollectionServer.lua, lines 126-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:FetchServerData]
CollectionServer.FetchServerData = function(self, bUpdateRightsProp)
  logerror("[jackalshen] CollectionServer:FetchServerData")
  self:FetchCollectionData(bUpdateRightsProp)
end

-- Original source @CollectionServer.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:OnLoadingLogin2Frontend]
CollectionServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:FetchServerData()
end

-- Original source @CollectionServer.lua, lines 143-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:OnLoadingFrontend2Game]
CollectionServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  self._collectionItemMap = {}
  self._collectionStackedPropsMap = {}
  self._collectionPropMap = {}
  if self._weaponSkinsCarring then
    for index, skinPropInfo in ipairs(self._weaponSkinsCarring) do
      declare_if_nil(self._collectionPropMap, skinPropInfo.id, {})
      declare_if_nil(self._collectionPropMap[skinPropInfo.id], skinPropInfo.gid, skinPropInfo)
    end
  end
  self._collectionItemMapWithMode = {}
  self._collectionItemMapWithMode[bothInventory] = {}
  self._collectionItemMapWithMode[IrisInventory] = {}
  self._collectionItemMapWithMode[MpInventory] = {}
  self._ownedWeaponSkins = {}
  self._allWeaponSkins = {}
  self._ownedArmedSkins = {}
  self._allArmedSkins = {}
  self._ownedPendants = {}
  self._allPendants = {}
  self._ownedMeleeSkins = {}
  self._allMeleeSkins = {}
  self._ownedDeathBoxSkins = {}
  self._allDeathBoxSkins = {}
  self._skinIdToBaseWeaponId = {}
  self._propIdToSeasonId = {}
  self._ownedMandelBricks = {}
  self._allMandelBricks = {}
  self._brandInfo = {}
  self._visibleProps = {}
  self._collectionPropRedDots = {}
  self._collectionTaskRedDots = {}
  self._collectionTaskSkinRedDots = {}
  self._collectionNewArrivedTaskRedDots = {}
  self._battleConsumeChangeMap = {}
  self._rightsInfoMap = {}
  self._rightsProps = {}
  self._randomPoolSkins = {}
  self._randomPoolMeleeSkins = {}
  self._randomSkinPoolsEnabled = {}
  self._randomMeleeSkinPoolEnabled = false
  self._lastRandomMeleeSkinId = 0
  self._propExpireInfoList = {}
  self._pendantSuitInfo = {}
  self._newUnlockPendantReddotList = {}
  self._newGatherPendantReddotList = {}
  self._newUnlockPendantAnimaList = {}
  self._pendantThemeRedDots = {}
  self._gameItemConfigMap = {}
  self._camouflageStatusInfo = {}
  self._pendantThemeUnlockProgress = {}
  self._cabinetData = {}
  self._luckyChestInfo = {}
  self._lastFetchTimeStamp = nil
  self._equippedDeathBoxSkinId = 0
end

-- Original source @CollectionServer.lua, lines 200-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_InitData]
CollectionServer.InitData = function(self)
end

-- Original source @CollectionServer.lua, lines 203-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_BindPbListener]
CollectionServer.BindPbListener = function(self)
  Facade.ProtoManager:AddNtfListener("CSCollectionPropChangeNtf", self._OnCSCollectionPropChangeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSCollectionBattleConsumeChangeNtf", self._OnCollectionBattleConsumeChangeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSCollectionMysticalPendantSuitNtf", self._OnCSCollectionMysticalPendantSuitNtf, self)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnRelayConnected, self._OnRelayConnected, self)
  Facade.ProtoManager:AddNtfListener("CSGetNetbarPrivNtf", self._OnFetchAccountProfile, self)
  Facade.ProtoManager:AddNtfListener("CSCollectionRandSkinPoolChangeNtf", self._OnCSCollectionRandSkinPoolChangeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSCollectionRandMeleeSkinPoolChangeNtf", self._OnCSCollectionRandMeleeSkinPoolChangeNtf, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtOnCultureChanged, self._OnCultureChanged, self)
end

-- Original source @CollectionServer.lua, lines 219-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_OnRelayConnected]
CollectionServer.OnRelayConnected = function(self)
  logerror("[jackalshen] CollectionServer:_OnRelayConnected")
  self:FetchServerData()
end

-- Original source @CollectionServer.lua, lines 224-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_OnFetchAccountProfile]
CollectionServer.OnFetchAccountProfile = function(self)
  logerror("[jackalshen] CollectionServer:_OnFetchAccountProfile")
  self:FetchServerData(true)
end

-- Original source @CollectionServer.lua, lines 230-653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:FetchCollectionData]
CollectionServer.FetchCollectionData = function(self, bUpdateRightsProp)
  local weaponSkinDataTable, meleeSkinDataTable, armedSkinDataTable, pendantDataTable, mandelBrickDataTable, mysticalSkinColorMaterialDataTable, deathBoxSkinDataTable, cabinetShelfDataTable, itemInfo, fCSCollectionLoadMysticalSkinPropsRes, fCSCollectionLoadMysticalPendantSkinPropsRes

  local function loadMysticalSkins(pageIndex)
    local req = pb.CSCollectionLoadMysticalSkinPropsReq:New()
    req.page = pageIndex
    req:Request(fCSCollectionLoadMysticalSkinPropsRes, {bEnableHighFrequency = true})
  end

  local function loadMysticalPendantSkins(pageIndex)
    local req = pb.CSCollectionLoadMysticalPendantPropsReq:New()
    req.page = pageIndex
    req:Request(fCSCollectionLoadMysticalPendantSkinPropsRes, {bEnableHighFrequency = true})
  end

  function fCSCollectionLoadMysticalPendantSkinPropsRes(res)
    if res.result ~= 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.PullInvDataFailed, 2)
      self:FilterCollectionItemsWithMode()
      self.Events.evtFetchCollectionData:Invoke()
      self.Events.evtCabinetDataUpdated:Invoke(self:GetCabinetData())
      Server.InventoryServer:ProcessSkinDependsCSRes(InventoryServerSkinCSQueue.IDs.CSCollectionLoadProps)
      return
    end
    if res.mystical_pendant_props and 0 < #res.mystical_pendant_props then
      local themeID
      for index, propInfo in ipairs(res.mystical_pendant_props) do
        propInfo.gid = setdefault(propInfo.gid, 0)
        self:CreateCollectionItem(propInfo, true)
        local bOpenCollection = WeaponHelperTool.GetPendantOpenCollection(propInfo.id)
        local bDisplayResources = WeaponHelperTool.GetPendantDisplayResources(propInfo.id)
        if bOpenCollection then
          self._visibleProps[propInfo.id] = true
        end
      end
    end
    if res.redpoint_list and 0 < #res.redpoint_list then
      for index, propStruct in ipairs(res.redpoint_list) do
        if Server.CollectionServer:IsVisibleProp(propStruct.prop_id) then
          itemInfo = ItemConfigTool.GetItemConfigById(propStruct.prop_id)
          if itemInfo and not itemInfo.NoRedPoint then
            declare_if_nil(self._collectionPropRedDots, propStruct.prop_id, {})
            propStruct.prop_gid = setdefault(propStruct.prop_gid, 0)
            declare_if_nil(self._collectionPropRedDots[propStruct.prop_id], propStruct.prop_gid, true)
          end
        end
      end
    end
    if res.suit_infos then
      self:ProcessPendantSuitInfo(res.suit_infos)
    end
    if res.mystical_pendant_suit_redpoints then
      self.mystical_pendant_suit_redpoints = res.mystical_pendant_suit_redpoints
    end
    if res.cur_page < res.sum_page - 1 then
      loadMysticalPendantSkins(res.cur_page + 1)
    else
      self:FilterCollectionItemsWithMode()
      self.Events.evtFetchCollectionData:Invoke()
      self.Events.evtCabinetDataUpdated:Invoke(self:GetCabinetData())
      Server.InventoryServer:ProcessSkinDependsCSRes(InventoryServerSkinCSQueue.IDs.CSCollectionLoadProps)
    end
  end

  function fCSCollectionLoadMysticalSkinPropsRes(res)
    if res.result ~= 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.PullInvDataFailed, 2)
      loadMysticalPendantSkins(0)
      return
    end
    if res.mystical_skin_props and 0 < #res.mystical_skin_props then
      local bOpenCollection
      for index, propInfo in ipairs(res.mystical_skin_props) do
        bOpenCollection = weaponSkinDataTable:GetRowField(propInfo.id, "OpenCollection")
        if bOpenCollection ~= nil then
          propInfo.gid = setdefault(propInfo.gid, 0)
          if (propInfo.gid == 0 or propInfo.mystical_skin_data.appearance.id == 0) and isvalid(mysticalSkinColorMaterialDataTable) then
            local MysticalSkinColorMaterialDataRow = mysticalSkinColorMaterialDataTable:GetRowByTwoColumns("SkinID", propInfo.id, "IsDefault", 1)
            if isvalid(MysticalSkinColorMaterialDataRow) then
              propInfo.mystical_skin_data.appearance.id = MysticalSkinColorMaterialDataRow.AppearanceID
            end
          end
          self:CreateCollectionItem(propInfo, true)
          if bOpenCollection == true then
            self._visibleProps[propInfo.id] = true
          end
        end
      end
    end
    if res.redpoint_list and 0 < #res.redpoint_list then
      for index, propStruct in ipairs(res.redpoint_list) do
        if Server.CollectionServer:IsVisibleProp(propStruct.prop_id) then
          itemInfo = ItemConfigTool.GetItemConfigById(propStruct.prop_id)
          if itemInfo and not itemInfo.NoRedPoint then
            declare_if_nil(self._collectionPropRedDots, propStruct.prop_id, {})
            propStruct.prop_gid = setdefault(propStruct.prop_gid, 0)
            declare_if_nil(self._collectionPropRedDots[propStruct.prop_id], propStruct.prop_gid, true)
          end
        end
      end
    end
    if res.cur_page < res.sum_page - 1 then
      loadMysticalSkins(res.cur_page + 1)
    else
      loadMysticalPendantSkins(0)
    end
  end

  local function fOnCSCollectionLoadPropsRes(res)
    self._collectionPropMap = {}
    self._collectionItemMap = {}
    self._collectionStackedPropsMap = {}
    self._ownedWeaponSkins = {}
    self._allWeaponSkins = {}
    self._ownedMeleeSkins = {}
    self._allMeleeSkins = {}
    self._ownedArmedSkins = {}
    self._allArmedSkins = {}
    self._ownedDeathBoxSkins = {}
    self._allDeathBoxSkins = {}
    self._skinIdToBaseWeaponId = {}
    self._propIdToSeasonId = {}
    self._ownedMandelBricks = {}
    self._allMandelBricks = {}
    self._ownedPendants = {}
    self._allPendants = {}
    self._brandInfo = {}
    self._visibleProps = {}
    self._collectionPropRedDots = {}
    self._collectionTaskRedDots = {}
    self._collectionTaskSkinRedDots = {}
    self._collectionNewArrivedTaskRedDots = {}
    self._battleConsumeChangeMap = {}
    self._rightsInfoMap = {}
    self._rightsProps = {}
    self._randomPoolSkins = {}
    self._randomPoolMeleeSkins = {}
    self._randomSkinPoolsEnabled = {}
    self._randomMeleeSkinPoolEnabled = false
    self._lastRandomMeleeSkinId = 0
    self._propExpireInfoList = {}
    self._pendantSuitInfo = {}
    self._newUnlockPendantReddotList = {}
    self._newGatherPendantReddotList = {}
    self._newUnlockPendantAnimaList = {}
    self._pendantThemeRedDots = {}
    self._luckyChestInfo = {}
    self._pendantThemeUnlockProgress = {}
    self._cabinetData = {}
    self._equippedDeathBoxSkinId = 0
    local propOwned = {}
    local seriesOwned = {}
    if isvalid(weaponSkinDataTable) and res.weapon_skin_props and 0 < #res.weapon_skin_props then
      local bOpenCollection
      for index, propInfo in ipairs(res.weapon_skin_props) do
        propOwned[propInfo.id] = true
        bOpenCollection = weaponSkinDataTable:GetRowField(propInfo.id, "OpenCollection")
        if bOpenCollection ~= nil then
          propInfo.gid = setdefault(propInfo.gid, 0)
          self:CreateCollectionItem(propInfo, true)
          if bOpenCollection == true then
            self._visibleProps[propInfo.id] = true
          end
        else
          bOpenCollection = meleeSkinDataTable:GetRowField(propInfo.id, "OpenCollection")
          if bOpenCollection ~= nil then
            propInfo.gid = setdefault(propInfo.gid, 0)
            self:CreateCollectionItem(propInfo, true)
            if bOpenCollection == true then
              self._visibleProps[propInfo.id] = true
            end
            local seriesId = meleeSkinDataTable:GetRowField(propInfo.id, "SeriesID")
            if 0 < seriesId then
              seriesOwned[seriesId] = true
            end
          end
        end
        if propInfo.rights_id and 0 < propInfo.rights_id then
          declare_if_nil(self._rightsProps, propInfo.id, {})
          self._rightsProps[propInfo.id][propInfo.gid] = propInfo.rights_id
        end
      end
    end
    if res.armed_prop_skin_list and 0 < #res.armed_prop_skin_list then
      for index, propInfo in ipairs(res.armed_prop_skin_list) do
        propOwned[propInfo.id] = true
        propInfo.gid = setdefault(propInfo.gid, 0)
        self:CreateCollectionItem(propInfo, true)
        self._visibleProps[propInfo.id] = true
      end
    end
    if res.weapon_pendant_props and 0 < #res.weapon_pendant_props then
      for index, propInfo in ipairs(res.weapon_pendant_props) do
        propOwned[propInfo.id] = true
        propInfo.gid = setdefault(propInfo.gid, 0)
        self:CreateCollectionItem(propInfo, true)
        local bOpenCollection = WeaponHelperTool.GetPendantOpenCollection(propInfo.id)
        if bOpenCollection then
          self._visibleProps[propInfo.id] = true
        end
      end
    end
    if res.carrier_skin_props and 0 < #res.carrier_skin_props then
      for index, propInfo in ipairs(res.carrier_skin_props) do
        propOwned[propInfo.id] = true
        self._visibleProps[propInfo.id] = true
        self:CreateCollectionItem(propInfo)
      end
    end
    if isvalid(deathBoxSkinDataTable) and res.killbox_skin_unlocked_list and 0 < #res.killbox_skin_unlocked_list then
      local bOpenCollection
      for index, propInfo in ipairs(res.killbox_skin_unlocked_list) do
        propOwned[propInfo.id] = true
        bOpenCollection = deathBoxSkinDataTable:GetRowField(propInfo.id, "OpenCollection")
        if bOpenCollection ~= nil then
          self:CreateCollectionItem(propInfo, true)
          if bOpenCollection == true then
            self._visibleProps[propInfo.id] = true
          end
        end
      end
    end
    if res.killbox_skin_equiped and 0 < res.killbox_skin_equiped then
      self._equippedDeathBoxSkinId = res.killbox_skin_equiped
    end
    if res.common_props and 0 < #res.common_props then
      local bOpenCollection
      for _, propInfo in ipairs(res.common_props) do
        propOwned[propInfo.id] = true
        if ItemHelperTool.GetMainTypeById(propInfo.id) == EItemType.Gift and ItemHelperTool.GetSubTypeById(propInfo.id) == ECollectableType.LotteryBox then
          bOpenCollection = mandelBrickDataTable:GetRowField(propInfo.id, "OpenCollection")
          if bOpenCollection ~= nil then
            self:CreateCollectionItem(propInfo, true)
            if bOpenCollection == true then
              self._visibleProps[propInfo.id] = true
            end
          end
        else
          self:CreateCollectionItem(propInfo, true)
          self._visibleProps[propInfo.id] = true
        end
      end
    end
    if isvalid(weaponSkinDataTable) then
      for key, skinDataRow in weaponSkinDataTable:LessGCPairs() do
        if ItemHelperTool.GetMainTypeById(skinDataRow.SkinId) == EItemType.WeaponSkin then
          if not propOwned[skinDataRow.SkinId] then
            local propInfo = {
              id = skinDataRow.SkinId,
              gid = 0,
              num = 1
            }
            self:CreateCollectionItem(propInfo)
            if skinDataRow.OpenCollection == true and skinDataRow.ResourceType == 2 then
              self._visibleProps[skinDataRow.SkinId] = true
            end
            if ItemHelperTool.IsMysticalSkin(skinDataRow.SkinId) then
              ItemBaseTool.SetMysticalSkinPropBestAppearance(propInfo)
            end
          end
          declare_if_nil(self._skinIdToBaseWeaponId, skinDataRow.SkinId, skinDataRow.BaseWeaponId)
          declare_if_nil(self._propIdToSeasonId, skinDataRow.SkinId, skinDataRow.SeasonID)
        end
      end
    end
    if isvalid(pendantDataTable) then
      for key, pentdantDataRow in pendantDataTable:LessGCPairs() do
        local pentdantId = pentdantDataRow.PendantId
        if not propOwned[pentdantId] then
          local propInfo = {
            id = pentdantId,
            gid = 0,
            num = 1
          }
          self:CreateCollectionItem(propInfo)
          local bOpenCollection = pentdantDataRow.OpenCollection
          local bDisplayResources = pentdantDataRow.DisplayResources
          if bOpenCollection and bDisplayResources then
            self._visibleProps[pentdantId] = true
          end
        end
        declare_if_nil(self._propIdToSeasonId, pentdantDataRow.PendantId, pentdantDataRow.SeasonID)
      end
    end
    if isvalid(meleeSkinDataTable) then
      for key, skinDataRow in meleeSkinDataTable:LessGCPairs() do
        if ItemHelperTool.GetMainTypeById(skinDataRow.MeleeSkinID) == EItemType.WeaponSkin then
          if not seriesOwned[skinDataRow.SeriesID] and not propOwned[skinDataRow.MeleeSkinID] and 1 >= skinDataRow.LevelID then
            local propInfo = {
              id = skinDataRow.MeleeSkinID,
              gid = 0,
              num = 1
            }
            self:CreateCollectionItem(propInfo)
            if skinDataRow.OpenCollection == true and skinDataRow.ResourceType == 2 then
              self._visibleProps[skinDataRow.MeleeSkinID] = true
            end
          end
          declare_if_nil(self._skinIdToBaseWeaponId, skinDataRow.MeleeSkinID, skinDataRow.MeleeWeaponID)
        end
      end
    end
    if isvalid(armedSkinDataTable) then
      for key, skinDataRow in armedSkinDataTable:LessGCPairs() do
        if not propOwned[skinDataRow.SkinID] and ItemHelperTool.GetMainTypeById(skinDataRow.SkinID) == EItemType.WeaponSkin then
          local propInfo = {
            id = skinDataRow.SkinID,
            gid = 0,
            num = 1
          }
          self:CreateCollectionItem(propInfo)
          if skinDataRow.ResourceType == 2 then
            self._visibleProps[skinDataRow.SkinID] = true
          end
        end
      end
    end
    if isvalid(mandelBrickDataTable) then
      for key, mandelBrickDataRow in mandelBrickDataTable:LessGCPairs() do
        if not propOwned[mandelBrickDataRow.MandelBrickID] and ItemHelperTool.GetMainTypeById(mandelBrickDataRow.MandelBrickID) == EItemType.Gift and ItemHelperTool.GetSubTypeById(mandelBrickDataRow.MandelBrickID) == ECollectableType.LotteryBox then
          local propInfo = {
            id = mandelBrickDataRow.MandelBrickID,
            gid = 0,
            num = 0
          }
          self:CreateCollectionItem(propInfo)
          if mandelBrickDataRow.OpenCollection == true then
            self._visibleProps[mandelBrickDataRow.MandelBrickID] = true
          end
        end
        declare_if_nil(self._propIdToSeasonId, mandelBrickDataRow.MandelBrickID, mandelBrickDataRow.SeasonID)
      end
    end
    if isvalid(deathBoxSkinDataTable) then
      for key, skinDataRow in deathBoxSkinDataTable:LessGCPairs() do
        if ItemHelperTool.GetMainTypeById(skinDataRow.SkinID) == EItemType.Box then
          if not propOwned[skinDataRow.SkinID] then
            local propInfo = {
              id = skinDataRow.SkinID,
              gid = 0,
              num = 1
            }
            self:CreateCollectionItem(propInfo)
            if skinDataRow.OpenCollection == true and skinDataRow.ResourceType == 2 then
              self._visibleProps[skinDataRow.SkinId] = true
            end
          end
          declare_if_nil(self._skinIdToBaseWeaponId, skinDataRow.SkinID, skinDataRow.DeathBoxID)
          declare_if_nil(self._propIdToSeasonId, skinDataRow.SkinID, skinDataRow.SeasonID)
        end
      end
    end
    if res.redpoint_list and 0 < #res.redpoint_list then
      for index, propStruct in ipairs(res.redpoint_list) do
        if 0 < propStruct.prop_id and Server.CollectionServer:IsVisibleProp(propStruct.prop_id) then
          itemInfo = ItemConfigTool.GetItemConfigById(propStruct.prop_id)
          if itemInfo and not itemInfo.NoRedPoint then
            declare_if_nil(self._collectionPropRedDots, propStruct.prop_id, {})
            propStruct.prop_gid = setdefault(propStruct.prop_gid, 0)
            declare_if_nil(self._collectionPropRedDots[propStruct.prop_id], propStruct.prop_gid, true)
          end
        elseif 0 < propStruct.gun_skin_pattern_id then
          logerror("[v_dzhanshen] CollectionServer:FetchCollectionData has reddot patternId=" .. tostring(propStruct.gun_skin_pattern_id))
          declare_if_nil(self._collectionNewArrivedTaskRedDots, propStruct.gun_skin_pattern_id, true)
        end
      end
    end
    self:ProcessBattleConsume(res.battle_consume)
    self:ProcessRightsInfo(res.rights_info)
    self:ProcessRandSkinPool(res.rand_weapon_skin_list)
    self:ProcessRandMeleeSkinPool(res.rand_melee_skin)
    self:ProcessPropExpireInfo(res.prop_expire_record)
    self:ProcessSafeBoxSkinInfo(res.safebox_skin_unlocked_list)
    self:ProcessSafeBoxEquiped(res.safebox_skin_equiped)
    self:ProcessLuckyChestInfo(res.sol_lucky_chest_spins)
    self:ProcessCabinetData(res.cabinet)
    self:SetConsumeTicketsShowInfo(res.consume_tickets_show_info)
    self:FetchCamouflageStatusInfo()
    self:FetchGameItemConfig()
    if bUpdateRightsProp == true then
      self:FilterCollectionItemsWithMode()
      self.Events.evtFetchCollectionData:Invoke()
      self.Events.evtCabinetDataUpdated:Invoke(self:GetCabinetData())
      Server.InventoryServer:ProcessSkinDependsCSRes(InventoryServerSkinCSQueue.IDs.CSCollectionLoadProps)
    else
      loadMysticalSkins(0)
    end
  end

  logerror("[jackalshen] --bug=150224219 【ALL】【PC】【必现】MP-对局出来后，经验卡消失，重启游戏后经验卡才出现")
  if not bUpdateRightsProp and self._lastFetchTimeStamp and TimeUtil.GetCurrentTimeMillis() - self._lastFetchTimeStamp <= 1 then
    logerror("[jackalshen] CollectionServer CSCollectionLoadPropsReq cancel")
    return
  end
  Server.InventoryServer:ProcessSkinDependsCSReq(InventoryServerSkinCSQueue.IDs.CSCollectionLoadProps)
  weaponSkinDataTable = WeaponHelperTool.GetWeaponSkinDataTable()
  meleeSkinDataTable = WeaponHelperTool.GetMeleeWeaponSkinDataTable()
  armedSkinDataTable = HeroHelperTool.GetArmedPropSkinDataTable()
  pendantDataTable = WeaponHelperTool.GetPendantTable()
  mandelBrickDataTable = Facade.TableManager:GetTable("MandelBrickDataTable")
  deathBoxSkinDataTable = Facade.TableManager:GetTable("DeathBoxSkinDataTable")
  mysticalSkinColorMaterialDataTable = Facade.TableManager:GetTable("WeaponSkin/MysticalSkinColorMaterial")
  if not bUpdateRightsProp then
    self._lastFetchTimeStamp = TimeUtil.GetCurrentTimeMillis()
    logerror("[jackalshen] CollectionServer CSCollectionLoadPropsReq lastFetchTimeStamp = " .. tostring(self._lastFetchTimeStamp))
  end
  logerror("[jackalshen] CollectionServer CSCollectionLoadPropsReq success")
  local req = pb.CSCollectionLoadPropsReq:New()
  req:Request(fOnCSCollectionLoadPropsRes, {bEnableHighFrequency = true})
  self:CSCollectionAutoDistributionReq(true)
end

-- Original source @CollectionServer.lua, lines 656-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CreateCollectionItem]
CollectionServer.CreateCollectionItem = function(self, newProp, bOwned)
  if newProp ~= nil then
    self._collectionItemMap = setdefault(self._collectionItemMap, {})
    newProp.gid = setdefault(newProp.gid, 0)
    local itemInfo = ItemConfigTool.GetItemConfigById(newProp.id)
    if itemInfo then
      local newItem = ItemHelperTool.CreateItemByPropInfo(newProp)
      if newItem then
        newItem:SetCollectionInfo(itemInfo)
        if newProp.gid == 0 and newProp.weapon_bullet_group_id and 0 < newProp.weapon_bullet_group_id and newProp.equip_item_group_id and 0 < newProp.equip_item_group_id then
          local oldPropInsIndex = 0
          local stackedProps = self:GetCollectionStackedPropsById(newProp.id)
          local othersNum = 0
          local newPropIns = {}
          deepcopy(newPropIns, newProp)
          if stackedProps and stackedProps[1] then
            for index, propIns in ipairs(stackedProps) do
              if propIns.weapon_bullet_group_id == newProp.weapon_bullet_group_id and propIns.equip_item_group_id == newProp.equip_item_group_id then
                oldPropInsIndex = index
              else
                othersNum = othersNum + propIns.num
              end
            end
          end
          if 0 < oldPropInsIndex then
            self._collectionStackedPropsMap[newProp.id][oldPropInsIndex] = newPropIns
          else
            declare_if_nil(self._collectionStackedPropsMap, newProp.id, {})
            table.insert(self._collectionStackedPropsMap[newProp.id], newPropIns)
          end
          newItem.num = newItem.num + othersNum
          newProp.num = newProp.num + othersNum
        end
        declare_if_nil(self._collectionPropMap, newProp.id, {})
        self._collectionPropMap[newProp.id][newProp.gid] = newProp
        declare_if_nil(self._collectionItemMap, newProp.id, {})
        self._collectionItemMap[newProp.id][newProp.gid] = newItem
        self:_SplitCollectionSpecialItem(newItem, bOwned)
      end
    else
      self._ownedMeleeSkins[newProp.id] = nil
      self._ownedWeaponSkins[newProp.id] = nil
      self._ownedArmedSkins[newProp.id] = nil
      self._ownedDeathBoxSkins[newProp.id] = nil
      self._ownedPendants[newProp.id] = nil
      self._ownedMandelBricks[newProp.id] = nil
      self._allMeleeSkins[newProp.id] = nil
      self._allWeaponSkins[newProp.id] = nil
      self._allDeathBoxSkins[newProp.id] = nil
      self._allArmedSkins[newProp.id] = nil
      self._allPendants[newProp.id] = nil
      self._allMandelBricks[newProp.id] = nil
    end
  end
end

-- Original source @CollectionServer.lua, lines 716-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_SplitCollectionSpecialItem]
CollectionServer.SplitCollectionSpecialItem = function(self, item, bOwned)
  if item then
    if item.itemMainType == EItemType.WeaponSkin then
      if item.itemSubType == ItemConfig.EWeaponItemType.Melee then
        local meleeWeaponSkinDataRow = Facade.TableManager:GetRowByKey("WeaponSkin/MeleeWeaponSkinDataTable", tostring(item.id))
        if isvalid(meleeWeaponSkinDataRow) then
          if meleeWeaponSkinDataRow.SeriesID > 0 then
            local meleeSkinDataTable = WeaponHelperTool.GetMeleeWeaponSkinDataTable()
            local matchedDataRow
            for skinId, skinGroup in pairs(self._allMeleeSkins) do
              if item.id ~= skinId then
                matchedDataRow = meleeSkinDataTable:GetRowByTwoColumns("MeleeSkinID", skinId, "SeriesID", meleeWeaponSkinDataRow.SeriesID)
                if isvalid(matchedDataRow) and isvalid(skinGroup[0]) then
                  self:RemoveCollectionItem(skinGroup[0], true)
                  break
                end
              end
            end
          end
          if bOwned then
            declare_if_nil(self._ownedMeleeSkins, item.id, {})
            self._ownedMeleeSkins[item.id][item.gid] = item
          end
          declare_if_nil(self._allMeleeSkins, item.id, {})
          self._allMeleeSkins[item.id][item.gid] = item
        end
      elseif item.itemSubType == ItemConfig.EWeaponItemType.HeroProp then
        local armedSkinDataRow = Facade.TableManager:GetRowByKey("ArmProp/ArmedPropSkinDataTable", tostring(item.id))
        if isvalid(armedSkinDataRow) then
          if bOwned then
            declare_if_nil(self._ownedArmedSkins, item.id, {})
            self._ownedArmedSkins[item.id][item.gid] = item
          end
          declare_if_nil(self._allArmedSkins, item.id, {})
          self._allArmedSkins[item.id][item.gid] = item
        end
      elseif item.itemSubType < 10 or item.itemSubType == 15 then
        local weaponSkinDataRow = Facade.TableManager:GetRowByKey("WeaponSkin/WeaponSkinDataTable", tostring(item.id))
        if isvalid(weaponSkinDataRow) then
          if bOwned then
            declare_if_nil(self._ownedWeaponSkins, item.id, {})
            self._ownedWeaponSkins[item.id][item.gid] = item
          end
          declare_if_nil(self._allWeaponSkins, item.id, {})
          self._allWeaponSkins[item.id][0] = nil
          self._allWeaponSkins[item.id][item.gid] = item
        end
      end
    elseif item.itemMainType == EItemType.Adapter and item.itemSubType == ItemConfig.EAdapterItemType.Pendant then
      if bOwned then
        declare_if_nil(self._ownedPendants, item.id, {})
        self._ownedPendants[item.id][item.gid] = item
      end
      declare_if_nil(self._allPendants, item.id, {})
      self._allPendants[item.id][item.gid] = item
    elseif item.itemMainType == EItemType.Gift and item.itemSubType == ECollectableType.LotteryBox then
      if bOwned then
        declare_if_nil(self._ownedMandelBricks, item.id, {})
        self._ownedMandelBricks[item.id][item.gid] = item
      end
      declare_if_nil(self._allMandelBricks, item.id, {})
      self._allMandelBricks[item.id][item.gid] = item
    elseif item.itemMainType == EItemType.Box and item.itemSubType == ECollectableType.ToolAndMaterial then
      if bOwned then
        declare_if_nil(self._ownedDeathBoxSkins, item.id, {})
        self._ownedDeathBoxSkins[item.id][item.gid] = item
      end
      declare_if_nil(self._allDeathBoxSkins, item.id, {})
      self._allDeathBoxSkins[item.id][item.gid] = item
    end
  end
end

-- Original source @CollectionServer.lua, lines 789-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:RemoveCollectionItem]
CollectionServer.RemoveCollectionItem = function(self, prop, bDontCreateDefaultItem)
  self._collectionItemMap = setdefault(self._collectionItemMap, {})
  prop.gid = setdefault(prop.gid, 0)
  local oldProp = self:GetCollectionPropById(prop.id, prop.gid)
  local oldItem = self:GetCollectionItemById(prop.id, prop.gid)
  if prop.weapon_bullet_group_id and prop.equip_item_group_id and 0 < prop.weapon_bullet_group_id and 0 < prop.equip_item_group_id then
    local stackedProps = self:GetCollectionStackedPropsById(prop.id)
    if stackedProps and stackedProps[1] then
      local oldPropInsIndex = 0
      for index, propIns in ipairs(stackedProps) do
        if propIns.weapon_bullet_group_id == prop.weapon_bullet_group_id and propIns.equip_item_group_id == prop.equip_item_group_id then
          oldPropInsIndex = index
          if oldProp then
            oldProp.num = oldProp.num - propIns.num
            if 0 >= oldProp.num then
              self._collectionPropMap[prop.id][prop.gid] = nil
            end
          end
          if oldItem then
            oldItem.num = oldItem.num - propIns.num
            if 0 >= oldItem.num then
              self._collectionItemMap[prop.id][prop.gid] = nil
            end
          end
          break
        end
      end
      if 0 >= oldProp.num then
        self._collectionStackedPropsMap[prop.id] = nil
      elseif 0 < oldPropInsIndex then
        table.remove(stackedProps, oldPropInsIndex)
      end
    end
  else
    if oldProp then
      self._collectionPropMap[prop.id][prop.gid] = nil
    end
    if oldItem then
      self._collectionItemMap[prop.id][prop.gid] = nil
    end
  end
  self:_RemoveOwnedSpecialItem(prop.id, prop.gid)
  if bDontCreateDefaultItem then
    return
  end
  local itemMainType = ItemHelperTool.GetMainTypeById(prop.id)
  local itemSubType = ItemHelperTool.GetSubTypeById(prop.id)
  if itemMainType == EItemType.WeaponSkin then
    if itemSubType == ItemConfig.EWeaponItemType.Melee then
      local defaultSkinId = prop.id
      local meleeSkinDataTable = WeaponHelperTool.GetMeleeWeaponSkinDataTable()
      local seriesId = meleeSkinDataTable:GetRowField(prop.id, "SeriesID")
      if 0 < seriesId then
        local meleeWeaponSkinDataRow = meleeSkinDataTable:GetRowByTwoColumns("SeriesID", seriesId, "LevelID", 1)
        if isvalid(meleeWeaponSkinDataRow) then
          defaultSkinId = meleeWeaponSkinDataRow.MeleeSkinID
        end
      end
      if not self._allMeleeSkins[defaultSkinId] or not self._allMeleeSkins[defaultSkinId][0] then
        self:CreateCollectionItem({
          id = defaultSkinId,
          gid = 0,
          num = 1
        })
      end
    elseif itemSubType < 10 or itemSubType == 15 then
      if (prop.gid == 0 or prop.gid ~= 0 and 0 >= self:GetWeaponSkinInstanceNum(prop.id)) and (not self._allWeaponSkins[prop.id] or not self._allWeaponSkins[prop.id][0]) then
        self:CreateCollectionItem({
          id = prop.id,
          gid = 0,
          num = 1
        })
      end
    elseif itemSubType == ItemConfig.EWeaponItemType.HeroProp and (not self._allArmedSkins[prop.id] or not self._allArmedSkins[prop.id][0]) then
      self:CreateCollectionItem({
        id = prop.id,
        gid = 0,
        num = 1
      })
    end
  elseif itemMainType == EItemType.Gift and itemSubType == ECollectableType.LotteryBox then
    if not self._allMandelBricks[prop.id] or not self._allMandelBricks[prop.id][0] then
      self:CreateCollectionItem({
        id = prop.id,
        gid = 0,
        num = 0
      })
    end
  elseif itemMainType == EItemType.Adapter and itemSubType == ItemConfig.EAdapterItemType.Pendant then
    if not self._allPendants[prop.id] or not self._allPendants[prop.id][0] then
      self:CreateCollectionItem({
        id = prop.id,
        gid = 0,
        num = 1
      })
    end
  elseif itemMainType == EItemType.Box and itemSubType == ECollectableType.ToolAndMaterial and (not self._allDeathBoxSkins[prop.id] or not self._allDeathBoxSkins[prop.id][0]) then
    self:CreateCollectionItem({
      id = prop.id,
      gid = 0,
      num = 1
    })
  end
end

-- Original source @CollectionServer.lua, lines 876-918.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_RemoveOwnedSpecialItem]
CollectionServer.RemoveOwnedSpecialItem = function(self, id, gid)
  if id == nil then
    return
  end
  id = tonumber(id)
  gid = tonumber(setdefault(gid, 0))
  if self._ownedWeaponSkins[id] then
    self._ownedWeaponSkins[id][gid] = nil
  end
  if self._ownedMeleeSkins[id] then
    self._ownedMeleeSkins[id][gid] = nil
  end
  if self._ownedArmedSkins[id] then
    self._ownedArmedSkins[id][gid] = nil
  end
  if self._ownedDeathBoxSkins[id] then
    self._ownedDeathBoxSkins[id][gid] = nil
  end
  if self._allWeaponSkins[id] then
    self._allWeaponSkins[id][gid] = nil
  end
  if self._allMeleeSkins[id] then
    self._allMeleeSkins[id][gid] = nil
  end
  if self._allArmedSkins[id] then
    self._allArmedSkins[id][gid] = nil
  end
  if self._allDeathBoxSkins[id] then
    self._allDeathBoxSkins[id][gid] = nil
  end
  if self._ownedPendants[id] then
    self._ownedPendants[id][gid] = nil
  end
  if self._allPendants[id] then
    self._allPendants[id][gid] = nil
  end
  if self._ownedMandelBricks[id] then
    self._ownedMandelBricks[id][gid] = nil
  end
  if self._allMandelBricks[id] then
    self._allMandelBricks[id][gid] = nil
  end
end

-- Original source @CollectionServer.lua, lines 920-934.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:FilterCollectionItemsWithMode]
CollectionServer.FilterCollectionItemsWithMode = function(self)
  self._collectionItemMapWithMode = {}
  self._collectionItemMapWithMode[bothInventory] = {}
  self._collectionItemMapWithMode[IrisInventory] = {}
  self._collectionItemMapWithMode[MpInventory] = {}
  for id, collection in pairs(self._collectionItemMap) do
    local bNeedIgnoreMysticalSkinBase = table.nums(collection) > 1
    for gid, item in pairs(collection) do
      if bNeedIgnoreMysticalSkinBase == false or bNeedIgnoreMysticalSkinBase == true and gid ~= 0 then
        self:_AddItemToFilterMap(item)
      end
    end
  end
end

-- Original source @CollectionServer.lua, lines 938-945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_AddItemToFilterMap]
CollectionServer.AddItemToFilterMap = function(self, item)
  declare_if_nil(self._collectionItemMapWithMode, item.inventory, {})
  declare_if_nil(self._collectionItemMapWithMode[item.inventory], item.itemMainType, {})
  declare_if_nil(self._collectionItemMapWithMode[item.inventory][item.itemMainType], item.itemSubType, {})
  table.insert(self._collectionItemMapWithMode[item.inventory][item.itemMainType][item.itemSubType], item)
end

-- Original source @CollectionServer.lua, lines 948-974.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetCollectionItemById]
CollectionServer.GetCollectionItemById = function(self, id, gid, bCheckExpired)
  if not id then
    logerror("CollectionServer:GetCollectionItemById propId is nil !!!")
    return nil
  end
  id = tonumber(id)
  gid = tonumber(setdefault(gid, 0))
  local collectionGroup = self._collectionItemMap and self._collectionItemMap[id] and self._collectionItemMap[id] or {}
  local item = collectionGroup[gid]
  if item and bCheckExpired then
    local rawExpireInfo = self:GetPropExpireInfo(item.id)
    if rawExpireInfo and 0 < #rawExpireInfo then
      local currentTimestamp = Facade.ClockManager:GetServerTimestamp()
      local bPropExpired = true
      for index, info in ipairs(rawExpireInfo) do
        if currentTimestamp < info.expireTime then
          bPropExpired = false
          break
        end
      end
      if bPropExpired == true then
        item = nil
      end
    end
  end
  return item
end

-- Original source @CollectionServer.lua, lines 977-1003.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetCollectionPropById]
CollectionServer.GetCollectionPropById = function(self, id, gid, bCheckExpired)
  if not id then
    logerror("CollectionServer:GetCollectionPropById:propId is nil !!!")
    return nil
  end
  id = tonumber(id)
  gid = tonumber(setdefault(gid, 0))
  local collectionGroup = self._collectionPropMap and self._collectionPropMap[id] and self._collectionPropMap[id] or {}
  local prop = collectionGroup[gid]
  if prop and bCheckExpired then
    local rawExpireInfo = self:GetPropExpireInfo(prop.id)
    if rawExpireInfo and 0 < #rawExpireInfo then
      local currentTimestamp = Facade.ClockManager:GetServerTimestamp()
      local bPropExpired = true
      for index, info in ipairs(rawExpireInfo) do
        if currentTimestamp < info.expireTime then
          bPropExpired = false
          break
        end
      end
      if bPropExpired == true then
        prop = nil
      end
    end
  end
  return prop
end

-- Original source @CollectionServer.lua, lines 1005-1019.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetCollectionStackedPropsById]
CollectionServer.GetCollectionStackedPropsById = function(self, id)
  if not id then
    logerror("CollectionServer:GetCollectionStackedPropsById propId is nil !!!")
    return nil
  end
  id = tonumber(id)
  local stackedProps = self._collectionStackedPropsMap[id] or {}
  if #stackedProps == 0 then
    local defaultProp = self:GetCollectionPropById(id)
    if defaultProp then
      table.insert(stackedProps, defaultProp)
    end
  end
  return stackedProps
end

-- Original source @CollectionServer.lua, lines 1021-1034.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetCollectionStackedItemsById]
CollectionServer.GetCollectionStackedItemsById = function(self, id)
  local itemInfo = ItemConfigTool.GetItemConfigById(id)
  local stackedProps = self:GetCollectionStackedPropsById(id)
  local stackedItems = {}
  if itemInfo and stackedProps and stackedProps[1] then
    for index, propIns in ipairs(stackedProps) do
      local stackedItem = ItemHelperTool.CreateItemByPropInfo(propIns)
      if stackedItem then
        table.insert(stackedItems, stackedItem)
      end
    end
  end
  return stackedItems
end

-- Original source @CollectionServer.lua, lines 1037-1052.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetCollectionItemsByGameItemType]
CollectionServer.GetCollectionItemsByGameItemType = function(self, gameItemType)
  if not gameItemType then
    logerror("CollectionServer:GetCollectionItemsByGameItemType propId is nil !!!")
    return {}
  end
  local collectionItems = {}
  for id, collection in pairs(self._collectionItemMap) do
    local itemInfo = ItemConfigTool.GetItemConfigById(id)
    if itemInfo and itemInfo.GameItemType == gameItemType and collection ~= nil then
      for gid, item in pairs(collection) do
        table.insert(collectionItems, item)
      end
    end
  end
  return collectionItems
end

-- Original source @CollectionServer.lua, lines 1055-1120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetCollectionItemsByMainTypeOrSubType]
CollectionServer.GetCollectionItemsByMainTypeOrSubType = function(self, mainType, subType, bWithStackedItems)
  if self._collectionItemMapWithMode then
    local collectionItems = {}
    if mainType ~= nil then
      for inventoryType, inventoryCollection in pairs(self._collectionItemMapWithMode) do
        if inventoryCollection and inventoryCollection[mainType] then
          if subType ~= nil then
            if inventoryCollection[mainType][subType] then
              table.append(collectionItems, inventoryCollection[mainType][subType])
            end
          else
            for subType, subTypeCollection in pairs(inventoryCollection[mainType]) do
              table.append(collectionItems, subTypeCollection)
            end
          end
        end
      end
    elseif subType ~= nil then
      for inventoryType, inventoryCollection in pairs(self._collectionItemMapWithMode) do
        for mainType, mainTypeCollection in pairs(inventoryCollection) do
          if mainTypeCollection[subType] then
            table.append(collectionItems, mainTypeCollection[subType])
          end
        end
      end
    end
    if mainType and mainType == EItemType.CollectionProp and subType and subType == ECollectableType.RentalVoucher then
      self:CSCollectionAutoDistributionReq()
    end
    local validCollectionItems = {}
    for index, item in ipairs(collectionItems) do
      local rawExpireInfo = Server.CollectionServer:GetPropExpireInfo(item.id)
      if rawExpireInfo and 0 < #rawExpireInfo then
        local currentTimestamp = Facade.ClockManager:GetServerTimestamp()
        local bPropExpired = true
        for index, info in ipairs(rawExpireInfo) do
          if currentTimestamp < info.expireTime then
            bPropExpired = false
            break
          end
        end
        if bPropExpired == true then
          self:RemoveCollectionItem(item:GetRawPropInfo())
        elseif bWithStackedItems then
          table.append(validCollectionItems, self:GetCollectionStackedItemsById(item.id))
        else
          table.insert(validCollectionItems, item)
        end
      elseif bWithStackedItems then
        table.append(validCollectionItems, self:GetCollectionStackedItemsById(item.id))
      else
        table.insert(validCollectionItems, item)
      end
    end
    if #collectionItems > #validCollectionItems then
      self:FilterCollectionItemsWithMode()
    end
    return validCollectionItems
  end
  return {}
end

-- Original source @CollectionServer.lua, lines 1123-1134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetCollectionItemsNumById]
CollectionServer.GetCollectionItemsNumById = function(self, id)
  if not id then
    return 0
  end
  local num = 0
  if self._collectionItemMap and self._collectionItemMap[id] then
    for gid, item in pairs(self._collectionItemMap[id]) do
      num = num + item.num
    end
  end
  return num
end

-- Original source @CollectionServer.lua, lines 1138-1140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetCollectionItemsMapWithMode]
CollectionServer.GetCollectionItemsMapWithMode = function(self)
  return self._collectionItemMapWithMode
end

-- Original source @CollectionServer.lua, lines 1144-1146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetOwnedWeaponSkins]
CollectionServer.GetOwnedWeaponSkins = function(self)
  return self._ownedWeaponSkins
end

-- Original source @CollectionServer.lua, lines 1148-1156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetOwnedWeaponSkinNum]
CollectionServer.GetOwnedWeaponSkinNum = function(self, bFilterMysticalSkin)
  local counter = 0
  for skinId, group in pairs(self._ownedWeaponSkins) do
    if self:IsVisibleProp(skinId) and (not bFilterMysticalSkin or bFilterMysticalSkin and ItemHelperTool.IsMysticalSkin(skinId)) then
      counter = counter + table.nums(group)
    end
  end
  return counter
end

-- Original source @CollectionServer.lua, lines 1161-1165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetWeaponSkinIfOwned]
CollectionServer.GetWeaponSkinIfOwned = function(self, id, gid)
  id = tonumber(id)
  gid = tonumber(setdefault(gid, 0))
  return self._ownedWeaponSkins[id] ~= nil and self._ownedWeaponSkins[id][gid] or nil
end

-- Original source @CollectionServer.lua, lines 1167-1171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetContainedWeaponSkinFromOwned]
CollectionServer.GetContainedWeaponSkinFromOwned = function(self, id)
  id = setdefault(id, 0)
  local contained = not table.isempty(self._ownedWeaponSkins[id])
  return contained
end

-- Original source @CollectionServer.lua, lines 1173-1180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetWeaponMysticalSkinInfosFromSkinID]
CollectionServer.GetWeaponMysticalSkinInfosFromSkinID = function(self, id)
  local bMysticalSkin = ItemHelperTool.IsMysticalSkin(id)
  if not bMysticalSkin then
    return nil
  end
  local map = self._ownedWeaponSkins[id]
  return map
end

-- Original source @CollectionServer.lua, lines 1182-1189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetWeaponMysticalPendantInfosFromPendantID]
CollectionServer.GetWeaponMysticalPendantInfosFromPendantID = function(self, id)
  local bMysticalPendant = ItemHelperTool.IsMysticalPendant(id)
  if not bMysticalPendant then
    return nil
  end
  local map = self._ownedPendants[id]
  return map
end

-- Original source @CollectionServer.lua, lines 1191-1194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetWeaponSkinInstanceNum]
CollectionServer.GetWeaponSkinInstanceNum = function(self, id)
  id = tonumber(id)
  return self._ownedWeaponSkins[id] ~= nil and table.nums(self._ownedWeaponSkins[id]) or 0
end

-- Original source @CollectionServer.lua, lines 1199-1207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:IsOwnedWeaponSkin]
CollectionServer.IsOwnedWeaponSkin = function(self, id, gid)
  id = tonumber(id)
  if gid then
    gid = tonumber(gid)
    return not table.isempty(self._ownedWeaponSkins[id]) and self._ownedWeaponSkins[id][gid] ~= nil
  else
    return not table.isempty(self._ownedWeaponSkins[id])
  end
end

-- Original source @CollectionServer.lua, lines 1211-1213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetAllWeaponSkins]
CollectionServer.GetAllWeaponSkins = function(self)
  return self._allWeaponSkins
end

-- Original source @CollectionServer.lua, lines 1217-1221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetWeaponSkinIfExists]
CollectionServer.GetWeaponSkinIfExists = function(self, id, gid)
  id = tonumber(id)
  gid = tonumber(setdefault(gid, 0))
  return not table.isempty(self._allWeaponSkins[id]) and self._allWeaponSkins[id][gid] or nil
end

-- Original source @CollectionServer.lua, lines 1225-1227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetOwnedMeleeSkins]
CollectionServer.GetOwnedMeleeSkins = function(self)
  return self._ownedMeleeSkins
end

-- Original source @CollectionServer.lua, lines 1229-1237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetOwnedMeleeSkinNum]
CollectionServer.GetOwnedMeleeSkinNum = function(self)
  local counter = 0
  for skinId, group in pairs(self._ownedMeleeSkins) do
    if self:IsVisibleProp(skinId) then
      counter = counter + table.nums(group)
    end
  end
  return counter
end

-- Original source @CollectionServer.lua, lines 1242-1246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetMeleeSkinIfOwned]
CollectionServer.GetMeleeSkinIfOwned = function(self, id, gid)
  id = tonumber(id)
  gid = tonumber(setdefault(gid, 0))
  return not table.isempty(self._ownedMeleeSkins[id]) and self._ownedMeleeSkins[id][gid] or nil
end

-- Original source @CollectionServer.lua, lines 1251-1259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:IsOwnedMeleeSkin]
CollectionServer.IsOwnedMeleeSkin = function(self, id, gid)
  id = tonumber(id)
  if gid then
    gid = tonumber(gid)
    return not table.isempty(self._ownedMeleeSkins[id]) and self._ownedMeleeSkins[id][gid] ~= nil
  else
    return not table.isempty(self._ownedMeleeSkins[id])
  end
end

-- Original source @CollectionServer.lua, lines 1262-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetAllMeleeSkins]
CollectionServer.GetAllMeleeSkins = function(self)
  return self._allMeleeSkins
end

-- Original source @CollectionServer.lua, lines 1268-1272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetMeleeSkinIfExists]
CollectionServer.GetMeleeSkinIfExists = function(self, id, gid)
  id = tonumber(id)
  gid = tonumber(setdefault(gid, 0))
  return not table.isempty(self._allMeleeSkins[id]) and self._allMeleeSkins[id][gid] or nil
end

-- Original source @CollectionServer.lua, lines 1275-1277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetAllArmedSkins]
CollectionServer.GetAllArmedSkins = function(self)
  return self._allArmedSkins
end

-- Original source @CollectionServer.lua, lines 1282-1284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetOwnedArmedSkins]
CollectionServer.GetOwnedArmedSkins = function(self)
  return self._ownedArmedSkins
end

-- Original source @CollectionServer.lua, lines 1286-1294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetOwnedArmedSkinNum]
CollectionServer.GetOwnedArmedSkinNum = function(self)
  local counter = 0
  for skinId, group in pairs(self._ownedArmedSkins) do
    if self:IsVisibleProp(skinId) then
      counter = counter + table.nums(group)
    end
  end
  return counter
end

-- Original source @CollectionServer.lua, lines 1299-1303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetArmedSkinIfOwned]
CollectionServer.GetArmedSkinIfOwned = function(self, id, gid)
  id = tonumber(id)
  gid = tonumber(setdefault(gid, 0))
  return not table.isempty(self._ownedArmedSkins[id]) and self._ownedArmedSkins[id][gid] or nil
end

-- Original source @CollectionServer.lua, lines 1308-1316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:IsOwnedArmedSkin]
CollectionServer.IsOwnedArmedSkin = function(self, id, gid)
  id = tonumber(id)
  if gid then
    gid = tonumber(gid)
    return not table.isempty(self._ownedArmedSkins[id]) and self._ownedArmedSkins[id][gid] ~= nil
  else
    return not table.isempty(self._ownedArmedSkins[id])
  end
end

-- Original source @CollectionServer.lua, lines 1320-1322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetAllDeathBoxSkins]
CollectionServer.GetAllDeathBoxSkins = function(self)
  return self._allDeathBoxSkins
end

-- Original source @CollectionServer.lua, lines 1325-1327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetOwnedDeathBoxSkins]
CollectionServer.GetOwnedDeathBoxSkins = function(self)
  return self._ownedDeathBoxSkins
end

-- Original source @CollectionServer.lua, lines 1330-1333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:IsOwnedDeathBoxSkin]
CollectionServer.IsOwnedDeathBoxSkin = function(self, id)
  id = tonumber(id)
  return not table.isempty(self._ownedDeathBoxSkins[id]) or id == 33020050000
end

-- Original source @CollectionServer.lua, lines 1336-1338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:OwnedAnyDeathBoxSkin]
CollectionServer.OwnedAnyDeathBoxSkin = function(self)
  return table.nums(self._ownedDeathBoxSkins) > 0
end

-- Original source @CollectionServer.lua, lines 1343-1357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetMPArmPropSkinIDList]
CollectionServer.GetMPArmPropSkinIDList = function(self, armPropItemID)
  local skinIDList = {}
  for id, skinGroup in pairs(self._allArmedSkins) do
    for gid, skinItem in pairs(skinGroup) do
      local skinRow = Facade.TableManager:GetRowByKey("ArmProp/ArmedPropSkinDataTable", tostring(id))
      if skinRow and skinRow.BaseArmedPropID == armPropItemID and self:IsVisibleProp(id) == true then
        table.insert(skinIDList, id)
        logwarning("[ArmedPropSkin Debug] GetMPArmPropSkinIDList skinRow.BaseArmedPropID == armPropItemID", id, skinRow.BaseArmedPropID, armPropItemID)
      else
        logerror("[ArmedPropSkin Debug] GetMPArmPropSkinIDList skinRow is nil or skinRow.BaseArmedPropID ~= armPropItemID", id, skinRow.BaseArmedPropID, armPropItemID)
      end
    end
  end
  return skinIDList
end

-- Original source @CollectionServer.lua, lines 1359-1365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckMPArmPropAnyConfigSkinID]
CollectionServer.CheckMPArmPropAnyConfigSkinID = function(self, armPropItemID)
  local skinIDList = self:GetMPArmPropSkinIDList(armPropItemID)
  if skinIDList and next(skinIDList) ~= nil then
    return true
  end
  return false
end

-- Original source @CollectionServer.lua, lines 1367-1370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetBaseWeaponIdBySkinId]
CollectionServer.GetBaseWeaponIdBySkinId = function(self, id)
  id = tonumber(id)
  return self._skinIdToBaseWeaponId[id] or 0
end

-- Original source @CollectionServer.lua, lines 1372-1375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetSeasonIdByPropId]
CollectionServer.GetSeasonIdByPropId = function(self, id)
  id = tonumber(id)
  return self._propIdToSeasonId[id] or 0
end

-- Original source @CollectionServer.lua, lines 1378-1437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:IsVisibleProp]
CollectionServer.IsVisibleProp = function(self, id)
  id = tonumber(id)
  local itemMainType = ItemHelperTool.GetMainTypeById(id)
  local itemSubType = ItemHelperTool.GetSubTypeById(id)
  if itemMainType == EItemType.WeaponSkin or itemMainType == EItemType.Box then
    local ResourceType = 0
    local skinDataTable
    if itemMainType == EItemType.WeaponSkin then
      if itemSubType == ItemConfig.EWeaponItemType.Melee then
        if self:IsOwnedMeleeSkin(id) then
          return self._visibleProps[id] == true
        end
        skinDataTable = WeaponHelperTool.GetMeleeWeaponSkinDataTable()
        ResourceType = skinDataTable:GetRowField(id, "ResourceType")
      elseif itemSubType < 10 or itemSubType == 15 then
        if self:IsOwnedWeaponSkin(id) then
          return self._visibleProps[id] == true
        end
        skinDataTable = WeaponHelperTool.GetWeaponSkinDataTable()
        ResourceType = skinDataTable:GetRowField(id, "ResourceType")
      elseif itemSubType == ItemConfig.EWeaponItemType.HeroProp then
        if self:IsOwnedArmedSkin(id) then
          return self._visibleProps[id] == true
        end
        skinDataTable = HeroHelperTool.GetArmedPropSkinDataTable()
        ResourceType = skinDataTable:GetRowField(id, "ResourceType")
      end
    elseif itemMainType == EItemType.Box and itemSubType == ECollectableType.ToolAndMaterial then
      if self:IsOwnedDeathBoxSkin(id) then
        return self._visibleProps[id] == true
      end
      skinDataTable = Facade.TableManager:GetTable("DeathBoxSkinDataTable")
      ResourceType = skinDataTable:GetRowField(id, "ResourceType")
    end
    if ResourceType == 3 then
      local EndTime = skinDataTable:GetRowField(id, "EndTime")
      local StartTime = skinDataTable:GetRowField(id, "StartTime")
      if StartTime and EndTime then
        for index, startTimeString in ipairs(StartTime) do
          if startTimeString ~= "" then
            if EndTime[index] and EndTime[index] ~= "" then
              if self:TimeStringToTimeStamp(startTimeString) < Facade.ClockManager:GetServerTimestamp() and Facade.ClockManager:GetServerTimestamp() < self:TimeStringToTimeStamp(EndTime[index]) then
                self._visibleProps[id] = true
                break
              end
            elseif self:TimeStringToTimeStamp(startTimeString) < Facade.ClockManager:GetServerTimestamp() then
              self._visibleProps[id] = true
              break
            end
          end
        end
      end
    end
  end
  return self._visibleProps[id] == true
end

-- Original source @CollectionServer.lua, lines 1439-1443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:IsRightsProp]
CollectionServer.IsRightsProp = function(self, id, gid)
  id = tonumber(id)
  gid = tonumber(setdefault(gid, 0))
  return not table.isempty(self._rightsProps[id]) and self._rightsProps[id][gid] ~= nil
end

-- Original source @CollectionServer.lua, lines 1445-1452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetRightsType]
CollectionServer.GetRightsType = function(self, id, gid)
  id = tonumber(id)
  gid = tonumber(setdefault(gid, 0))
  if not table.isempty(self._rightsProps[id]) then
    return self._rightsProps[id][gid]
  end
  return ERightsType.None
end

-- Original source @CollectionServer.lua, lines 1454-1461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:IsPropWithRedDot]
CollectionServer.IsPropWithRedDot = function(self, id, gid)
  id = tonumber(id)
  if gid == nil then
    return self._collectionPropRedDots[id] ~= nil and table.nums(self._collectionPropRedDots[id]) > 0
  else
    return self._collectionPropRedDots[id] ~= nil and self._collectionPropRedDots[id][gid] == true
  end
end

-- Original source @CollectionServer.lua, lines 1463-1470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:IsTaskWithRedDot]
CollectionServer.IsTaskWithRedDot = function(self, taskId, bNewTask)
  taskId = tonumber(taskId)
  if bNewTask then
    return self._collectionNewArrivedTaskRedDots[taskId]
  else
    return self._collectionNewArrivedTaskRedDots[taskId] ~= nil or self._collectionTaskRedDots[taskId] ~= nil
  end
end

-- Original source @CollectionServer.lua, lines 1472-1475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:IsTaskSkinWithRedDot]
CollectionServer.IsTaskSkinWithRedDot = function(self, skinId)
  skinId = tonumber(skinId)
  return self._collectionTaskSkinRedDots[skinId]
end

-- Original source @CollectionServer.lua, lines 1477-1479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetPropRedDots]
CollectionServer.GetPropRedDots = function(self)
  return self._collectionPropRedDots or {}
end

-- Original source @CollectionServer.lua, lines 1481-1483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetTaskRedDots]
CollectionServer.GetTaskRedDots = function(self)
  return self._collectionTaskRedDots or {}
end

-- Original source @CollectionServer.lua, lines 1485-1487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetTaskSkinRedDots]
CollectionServer.GetTaskSkinRedDots = function(self)
  return self._collectionTaskSkinRedDots or {}
end

-- Original source @CollectionServer.lua, lines 1489-1491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetNewArrivedTaskRedDots]
CollectionServer.GetNewArrivedTaskRedDots = function(self)
  return self._collectionNewArrivedTaskRedDots or {}
end

-- Original source @CollectionServer.lua, lines 1493-1496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetBattleConsumeChangeByFunctionId]
CollectionServer.GetBattleConsumeChangeByFunctionId = function(self, id)
  id = tonumber(id)
  return self._battleConsumeChangeMap[id]
end

-- Original source @CollectionServer.lua, lines 1498-1502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetRightsInfoByType]
CollectionServer.GetRightsInfoByType = function(self, type)
  if self._rightsInfoMap and self._rightsInfoMap[type] then
    return self._rightsInfoMap[type]
  end
end

-- Original source @CollectionServer.lua, lines 1505-1507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetAllHangings]
CollectionServer.GetAllHangings = function(self)
  return self._allPendants
end

-- Original source @CollectionServer.lua, lines 1510-1512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetOwnedHangings]
CollectionServer.GetOwnedHangings = function(self)
  return self._ownedPendants
end

-- Original source @CollectionServer.lua, lines 1517-1520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:IsOwnedHanging]
CollectionServer.IsOwnedHanging = function(self, id)
  id = tonumber(id)
  return not table.isempty(self._ownedPendants[id])
end

-- Original source @CollectionServer.lua, lines 1525-1529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetHangingIfOwned]
CollectionServer.GetHangingIfOwned = function(self, id, gid)
  id = tonumber(id)
  gid = tonumber(setdefault(gid, 0))
  return not table.isempty(self._ownedPendants[id]) and self._ownedPendants[id][gid] or nil
end

-- Original source @CollectionServer.lua, lines 1531-1535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetHangingIfExists]
CollectionServer.GetHangingIfExists = function(self, id, gid)
  id = tonumber(id)
  gid = tonumber(setdefault(gid, 0))
  return not table.isempty(self._allPendants[id]) and self._allPendants[id][gid] or nil
end

-- Original source @CollectionServer.lua, lines 1537-1540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetHangingInstanceNum]
CollectionServer.GetHangingInstanceNum = function(self, id)
  id = tonumber(id)
  return self._ownedPendants[id] ~= nil and table.nums(self._ownedPendants[id]) or 0
end

-- Original source @CollectionServer.lua, lines 1544-1546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetAllMandelBricks]
CollectionServer.GetAllMandelBricks = function(self)
  return self._allMandelBricks
end

-- Original source @CollectionServer.lua, lines 1549-1551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetOwnedMandelBricks]
CollectionServer.GetOwnedMandelBricks = function(self)
  return self._ownedMandelBricks
end

-- Original source @CollectionServer.lua, lines 1556-1559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:IsOwnedMandelBrick]
CollectionServer.IsOwnedMandelBrick = function(self, id)
  local id = tonumber(id)
  return not table.isempty(self._ownedMandelBricks[id])
end

-- Original source @CollectionServer.lua, lines 1564-1567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetMandelBrickIfOwned]
CollectionServer.GetMandelBrickIfOwned = function(self, id)
  id = tonumber(id)
  return not table.isempty(self._ownedMandelBricks[id]) and self._ownedMandelBricks[id][0] or nil
end

-- Original source @CollectionServer.lua, lines 1570-1574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:TimeStringToTimeStamp]
CollectionServer.TimeStringToTimeStamp = function(self, timeString)
  local year, month, day, hour, minute, second = string.match(timeString, "(%d+)-(%d+)-(%d+) (%d+):(%d+):(%d+)")
  local timeStamp = os.time({
    year = year,
    month = month,
    day = day,
    hour = hour,
    min = minute,
    sec = second
  })
  return timeStamp
end

-- Original source @CollectionServer.lua, lines 1583-1622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:DoUseMultiItems]
CollectionServer.DoUseMultiItems = function(self, items, nums, targetIds, targetGids, fCustomCallback)
  ensure(#items == #nums, "CollectionServer:DoUseMultiItems 道具和数量不匹配。")
  if #items == 0 then
    return false
  end
  loginfo("CollectionServer : DoUseMultiItems req")

  local function fOnCSCollectionUsePropRes(res)
    if res.result == 0 then
      self:ProcessRightsInfoChange(res.right_change)
      self:ProcessBattleConsumeChange(res.battle_consume_change)
      self:ProcessPropExpireInfo(res.expire_time_records, true)
      self:ProcessPbDataChange(res.data_change)
      loginfo("CollectionServer : evtCollectionUsePropSucess Invoke res.result", res.result)
      self.Events.evtCollectionUsePropSucess:Invoke(res, items)
    end
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  local req = pb.CSCollectionUsePropReq:New()
  req.cmds = {}
  for i, item in ipairs(items) do
    local cmd = pb.UsePropCmd:New()
    cmd.prop_id = item.id
    cmd.prop_gid = item.gid
    cmd.num = nums[i]
    cmd.target_id = targetIds[i]
    cmd.target_gid = targetGids[i]
    table.insert(req.cmds, cmd)
  end
  req:Request(fOnCSCollectionUsePropRes)
  return true
end

-- Original source @CollectionServer.lua, lines 1624-1643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:DoUseMissionFileExpCard]
CollectionServer.DoUseMissionFileExpCard = function(self, item, num, fCustomCallback)
  if item == nil then
    return false
  end
  num = setdefault(num, 1)

  local function fOnCSBattlePassUseExprCardRes(res)
    if res.result == 0 then
      Server.BattlePassServer:SaveBPServerInfo(res.info)
      self.Events.evtCollectionUseMissionFileExpCard:Invoke(res)
    end
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  local req = pb.CSBattlePassUseExprCardReq:New()
  req.card_id = item.id
  req.num = num
  req:Request(fOnCSBattlePassUseExprCardRes)
  return true
end

-- Original source @CollectionServer.lua, lines 1646-1659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:DoUseMissionFileActivateCard]
CollectionServer.DoUseMissionFileActivateCard = function(self, item)
  if item == nil then
    return false
  end

  local function fOnCSBattlePassUseUnlockCardRes(res)
    if res.result == 0 then
      self.Events.evtCollectionUseMissionFileActivateCard:Invoke(res)
    end
  end

  local req = pb.CSBattlePassUseUnlockCardReq:New()
  req.card_id = item.id
  req:Request(fOnCSBattlePassUseUnlockCardRes)
  return true
end

-- Original source @CollectionServer.lua, lines 1662-1696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:UpdateRandomSkinPool]
CollectionServer.UpdateRandomSkinPool = function(self, weaponId, skinIds, skinGids, bAppend, bUpdateFullList, fCustomCallback)
  if skinIds == nil then
    return
  end

  local function fOnCSCollectionUpdateRandSkinPoolRes(res)
    if res.result == 0 then
      self:ProcessRandSkinPool(res.rand_weapon_skin_list)
      self.Events.evtCollectionRandomSkinPoolUpdate:Invoke()
    end
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  local req = pb.CSCollectionUpdateRandSkinPoolReq:New()
  if bUpdateFullList then
    req.weapon_id = weaponId
    req.new_skin_pool_ids = {}
    for index, skinId in ipairs(skinIds) do
      if skinGids[index] == 0 then
        table.insert(req.new_skin_pool_ids, skinId)
      end
    end
    for index, skinGid in ipairs(skinGids) do
      if skinGid ~= 0 then
        table.insert(req.new_skin_pool_ids, skinGid)
      end
    end
  else
    req.skin_id = skinIds[1]
    req.skin_gid = skinGids[1]
    req.is_append = bAppend or false
  end
  req:Request(fOnCSCollectionUpdateRandSkinPoolRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @CollectionServer.lua, lines 1698-1716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:EnableRandomSkin]
CollectionServer.EnableRandomSkin = function(self, weaponId, bEnable, fCustomCallback)
  if weaponId == nil then
    return
  end

  local function fOnCSCollectionRandSkinSwitchRes(res)
    if res.result == 0 then
      self:ProcessRandSkinPool(res.rand_weapon_skin_list)
      self.Events.evtCollectionRandomSkinPoolToggled:Invoke()
    end
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  local req = pb.CSCollectionRandSkinSwitchReq:New()
  req.weapon_id = weaponId
  req.is_open = bEnable or false
  req:Request(fOnCSCollectionRandSkinSwitchRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @CollectionServer.lua, lines 1718-1721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_OnCSCollectionRandSkinPoolChangeNtf]
CollectionServer.OnCSCollectionRandSkinPoolChangeNtf = function(self, ntf)
  self:ProcessRandSkinPool(ntf.rand_weapon_skin_list)
  self.Events.evtCollectionRandomSkinPoolUpdate:Invoke()
end

-- Original source @CollectionServer.lua, lines 1723-1740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:UpdateRandomMeleeSkinPool]
CollectionServer.UpdateRandomMeleeSkinPool = function(self, skinIds, fCustomCallback)
  if skinIds == nil then
    return
  end

  local function fOnCSCollectionUpdateRandMeleeSkinPoolRes(res)
    if res.result == 0 then
      self:ProcessRandMeleeSkinPool(res.rand_melee_skin)
      self.Events.evtCollectionRandomSkinPoolUpdate:Invoke()
    end
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  local req = pb.CSCollectionUpdateRandMeleeSkinPoolReq:New()
  req.skin_ids = skinIds
  req:Request(fOnCSCollectionUpdateRandMeleeSkinPoolRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @CollectionServer.lua, lines 1742-1745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_OnCSCollectionRandMeleeSkinPoolChangeNtf]
CollectionServer.OnCSCollectionRandMeleeSkinPoolChangeNtf = function(self, ntf)
  self:ProcessRandMeleeSkinPool(ntf.rand_melee_skin)
  self.Events.evtCollectionRandomSkinPoolUpdate:Invoke()
end

-- Original source @CollectionServer.lua, lines 1747-1761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:EnableRandomMeleeSkin]
CollectionServer.EnableRandomMeleeSkin = function(self, bEnable, fCustomCallback)
  local function fOnCSCollectionRandMeleeSkinSwitchRes(res)
    if res.result == 0 then
      self:ProcessRandMeleeSkinPool(res.rand_melee_skin)
      
      self.Events.evtCollectionRandomSkinPoolToggled:Invoke()
    end
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  local req = pb.CSCollectionRandMeleeSkinSwitchReq:New()
  req.is_open = bEnable or false
  req:Request(fOnCSCollectionRandMeleeSkinSwitchRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @CollectionServer.lua, lines 1764-1784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:RenameMysticalSkin]
CollectionServer.RenameMysticalSkin = function(self, skinId, skinGid, newName, currencyType, price, secondaryCurrencyType, secondaryPrice, fCustomCallback)
  if skinId == nil or skinGid == nil or newName == nil then
    return
  end

  local function fOnCSCollectionMysticalSkinRenameRes(res)
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  local req = pb.CSCollectionMysticalSkinRenameReq:New()
  req.prop_id = skinId
  req.prop_gid = skinGid
  req.skin_name = newName
  req.currency_type = currencyType
  req.price = price
  req.currency_type_substitute = secondaryCurrencyType
  req.price_substitute = secondaryPrice
  req:Request(fOnCSCollectionMysticalSkinRenameRes)
  return true
end

-- Original source @CollectionServer.lua, lines 1787-1807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:RenamePendant]
CollectionServer.RenamePendant = function(self, pendantId, pendantGid, newName, currencyType, price, secondaryCurrencyType, secondaryPrice, fCustomCallback)
  if pendantId == nil or pendantGid == nil or newName == nil then
    return
  end

  local function fOnCSCollectionMysticalPendantRenameRes(res)
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  local req = pb.CSCollectionMysticalPendantRenameReq:New()
  req.prop_id = pendantId
  req.prop_gid = pendantGid
  req.pendant_name = newName
  req.currency_type = currencyType
  req.price = price
  req.currency_type_substitute = secondaryCurrencyType
  req.price_substitute = secondaryPrice
  req:Request(fOnCSCollectionMysticalPendantRenameRes)
  return true
end

-- Original source @CollectionServer.lua, lines 1810-1837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:RecombineMysticalSkins]
CollectionServer.RecombineMysticalSkins = function(self, items, bIsBatchProcess, fCustomCallback)
  if items == nil or #items == 0 then
    return
  end

  local function fOnCSCollectionMysticalSkinCombineRes(res)
    if res.result == 0 then
      self:ProcessPbDataChange(res.data_change)
    end
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  local req = pb.CSCollectionMysticalSkinCombineReq:New()
  req.cmds = {}
  req.batch = bIsBatchProcess or false
  for i, item in ipairs(items) do
    local cmd = pb.UsePropCmd:New()
    cmd.prop_id = item.id
    cmd.prop_gid = item.gid
    cmd.num = 1
    cmd.target_id = nil
    cmd.target_gid = nil
    table.insert(req.cmds, cmd)
  end
  req:Request(fOnCSCollectionMysticalSkinCombineRes, {bShowErrTip = true})
  return true
end

-- Original source @CollectionServer.lua, lines 1839-1874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ExchangeMysticalPendants]
CollectionServer.ExchangeMysticalPendants = function(self, items, bIsBatchProcess, fCustomCallback)
  if items == nil or #items == 0 then
    return
  end

  local function fOnCSCollectionMysticalPendantCombineRes(res)
    if res.result == 0 then
      self:ProcessPbDataChange(res.data_change)
      if res.suit_infos then
        self:ProcessPendantSuitInfo(res.suit_infos)
        self:CollectionHallRedDotUpdate()
      end
      if res.cabinet then
        self:ProcessCabinetData(res.cabinet)
        self.Events.evtCabinetDataUpdated:Invoke(self:GetCabinetData())
      end
    end
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  local req = pb.CSCollectionMysticalPendantCombineReq:New()
  req.cmds = {}
  req.batch = bIsBatchProcess or false
  for i, item in ipairs(items) do
    local cmd = pb.UsePropCmd:New()
    cmd.prop_id = item.id
    cmd.prop_gid = item.gid
    cmd.num = 1
    cmd.target_id = nil
    cmd.target_gid = nil
    table.insert(req.cmds, cmd)
  end
  req:Request(fOnCSCollectionMysticalPendantCombineRes, {bShowErrTip = true})
  return true
end

-- Original source @CollectionServer.lua, lines 1877-1952.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:LoadWeaponSkinProgress]
CollectionServer.LoadWeaponSkinProgress = function(self, skinId, fCustomCallback)
  if skinId == nil then
    return
  end

  local function fOnCSCollectionGunSkinRewardsRes(res)
    local skinTaskInfo = {
      MP_TaskInfo = {
        bUnlocked = false,
        bFinished = false,
        pre_Tasks = {},
        tasks = {},
        totalTaskNum = 0,
        finishedTaskNum = 0
      },
      SOL_TaskInfo = {
        bUnlocked = false,
        bFinished = false,
        pre_Tasks = {},
        tasks = {},
        totalTaskNum = 0,
        finishedTaskNum = 0
      }
    }
    if res.result == 0 then
      skinTaskInfo.MP_TaskInfo.bUnlocked = 0 < #res.bf_precondition_goals
      for index, goalData in ipairs(res.bf_precondition_goals) do
        skinTaskInfo.MP_TaskInfo.totalTaskNum = skinTaskInfo.MP_TaskInfo.totalTaskNum + 1
        if goalData.cur_value < goalData.max_value then
          skinTaskInfo.MP_TaskInfo.bUnlocked = false
        else
          skinTaskInfo.MP_TaskInfo.finishedTaskNum = skinTaskInfo.MP_TaskInfo.finishedTaskNum + 1
        end
        table.insert(skinTaskInfo.MP_TaskInfo.pre_Tasks, {
          goalId = goalData.goal_id,
          curValue = goalData.cur_value,
          maxValue = goalData.max_value,
          bIsPreTask = true
        })
      end
      skinTaskInfo.MP_TaskInfo.bFinished = 0 < #res.bf_goals
      for index, goalData in ipairs(res.bf_goals) do
        skinTaskInfo.MP_TaskInfo.totalTaskNum = skinTaskInfo.MP_TaskInfo.totalTaskNum + 1
        if goalData.cur_value < goalData.max_value then
          skinTaskInfo.MP_TaskInfo.bFinished = false
        else
          skinTaskInfo.MP_TaskInfo.finishedTaskNum = skinTaskInfo.MP_TaskInfo.finishedTaskNum + 1
        end
        table.insert(skinTaskInfo.MP_TaskInfo.tasks, {
          goalId = goalData.goal_id,
          curValue = goalData.cur_value,
          maxValue = goalData.max_value
        })
      end
      skinTaskInfo.MP_TaskInfo.bFinished = skinTaskInfo.MP_TaskInfo.bFinished == true and skinTaskInfo.MP_TaskInfo.bUnlocked == true
      skinTaskInfo.SOL_TaskInfo.bUnlocked = 0 < #res.sol_precondition_goals
      for index, goalData in ipairs(res.sol_precondition_goals) do
        skinTaskInfo.SOL_TaskInfo.totalTaskNum = skinTaskInfo.SOL_TaskInfo.totalTaskNum + 1
        if goalData.cur_value < goalData.max_value then
          skinTaskInfo.SOL_TaskInfo.bUnlocked = false
        else
          skinTaskInfo.SOL_TaskInfo.finishedTaskNum = skinTaskInfo.SOL_TaskInfo.finishedTaskNum + 1
        end
        table.insert(skinTaskInfo.SOL_TaskInfo.pre_Tasks, {
          goalId = goalData.goal_id,
          curValue = goalData.cur_value,
          maxValue = goalData.max_value,
          bIsPreTask = true
        })
      end
      skinTaskInfo.SOL_TaskInfo.bFinished = 0 < #res.sol_goals
      for index, goalData in ipairs(res.sol_goals) do
        skinTaskInfo.SOL_TaskInfo.totalTaskNum = skinTaskInfo.SOL_TaskInfo.totalTaskNum + 1
        if goalData.cur_value < goalData.max_value then
          skinTaskInfo.SOL_TaskInfo.bFinished = false
        else
          skinTaskInfo.SOL_TaskInfo.finishedTaskNum = skinTaskInfo.SOL_TaskInfo.finishedTaskNum + 1
        end
        table.insert(skinTaskInfo.SOL_TaskInfo.tasks, {
          goalId = goalData.goal_id,
          curValue = goalData.cur_value,
          maxValue = goalData.max_value
        })
      end
      skinTaskInfo.SOL_TaskInfo.bFinished = skinTaskInfo.SOL_TaskInfo.bFinished == true and skinTaskInfo.SOL_TaskInfo.bUnlocked == true
    end
    if fCustomCallback then
      fCustomCallback(res, skinId, skinTaskInfo)
    end
  end

  local req = pb.CSCollectionGunSkinRewardsReq:New()
  req.skin_id = skinId
  req:Request(fOnCSCollectionGunSkinRewardsRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @CollectionServer.lua, lines 1955-1977.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:RetrieveWeaponSkin]
CollectionServer.RetrieveWeaponSkin = function(self, skinId)
  if skinId == nil then
    return false
  end

  local function fOnCSCollectionUnlockGunSkinRewardsRes(res)
    if res.result == 0 and res.data_change then
      self:ProcessPbDataChange(res.data_change)
      for i, propChange in ipairs(res.data_change) do
        local newSkinItem = self:GetWeaponSkinIfExists(propChange.prop.id)
        if newSkinItem then
          self.Events.evtCollectionRetrieveWeaponSkin:Invoke(newSkinItem)
          break
        end
      end
    end
  end

  local req = pb.CSCollectionUnlockGunSkinRewardsReq:New()
  req.skin_id = skinId
  req:Request(fOnCSCollectionUnlockGunSkinRewardsRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @CollectionServer.lua, lines 1979-2004.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:RetrieveWeaponSkinsOfPattern]
CollectionServer.RetrieveWeaponSkinsOfPattern = function(self, patternId, skinId)
  if patternId == nil or skinId == nil then
    return false
  end

  local function fOnCSCollectionUnlockMasterGunSkinRes(res)
    if res.result == 0 then
      local newSkinItems = {}
      local newSkinItem
      if res.data_change then
        self:ProcessPbDataChange(res.data_change)
        for i, propChange in ipairs(res.data_change) do
          newSkinItem = self:GetWeaponSkinIfExists(propChange.prop.id)
          if newSkinItem then
            self.Events.evtCollectionRetrieveWeaponSkin:Invoke(newSkinItem)
            break
          end
        end
      end
    end
  end

  local req = pb.CSCollectionUnlockMasterGunSkinReq:New()
  req.pattern_id = patternId
  req.skin_id = skinId
  req:Request(fOnCSCollectionUnlockMasterGunSkinRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @CollectionServer.lua, lines 2006-2026.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ActivateSkinPattern]
CollectionServer.ActivateSkinPattern = function(self, patternId)
  if patternId == nil then
    return false
  end

  local function fOnCSCollectionChangeActivatedGunSkinPatternRes(res)
    if res.result == 0 then
      if self._camouflageStatusInfo then
        if ItemHelperTool.IsMasterSkinPattern(patternId) then
          self._camouflageStatusInfo.activatedMasterCamouflageId = patternId
        else
          self._camouflageStatusInfo.activatedCamouflageId = patternId
        end
      end
      self.Events.evtCollectionActivateSkinPattern:Invoke(patternId)
    end
  end

  local req = pb.CSCollectionChangeActivatedGunSkinPatternReq:New()
  req.pattern_id = patternId
  req:Request(fOnCSCollectionChangeActivatedGunSkinPatternRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @CollectionServer.lua, lines 2028-2244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:FetchCamouflageStatusInfo]
CollectionServer.FetchCamouflageStatusInfo = function(self, fCustomCallback)
  local req = pb.CSCollectionLoadGunSkinRewardsStatusReq:New()

  local function fOnCSCollectionLoadGunSkinRewardsStatusRes(res)
    if res.result == 0 then
      local newTaskRedDots = {}
      self._collectionTaskSkinRedDots = {}
      self._skinTaskInfoMap = {}
      self._camouflageStatusInfo = {
        camouflages = {},
        masterCamouflages = {},
        activatedCamouflageId = res.pattern_id_activated,
        activatedMasterCamouflageId = res.master_pattern_id_activated
      }
      local camouflageDataRow
      if res.gun_skin_rewards and 0 < #res.gun_skin_rewards then
        for index, rawCamouflageInfo in ipairs(res.gun_skin_rewards) do
          declare_if_nil(self._camouflageStatusInfo.camouflages, rawCamouflageInfo.pattern_id, {})
          camouflageDataRow = Facade.TableManager:GetRowByKey("WeaponSkin/SkinPattern", rawCamouflageInfo.pattern_id)
          self._camouflageStatusInfo.camouflages[rawCamouflageInfo.pattern_id].seasonId = camouflageDataRow and camouflageDataRow.SeasonID or 0
          self._camouflageStatusInfo.camouflages[rawCamouflageInfo.pattern_id].patternId = rawCamouflageInfo.pattern_id
          self._camouflageStatusInfo.camouflages[rawCamouflageInfo.pattern_id].skinItems = {}
          self._camouflageStatusInfo.camouflages[rawCamouflageInfo.pattern_id].skinTasks = {}
          self._camouflageStatusInfo.camouflages[rawCamouflageInfo.pattern_id].unlockedNum = 0
          if rawCamouflageInfo.gun_skin_rewards_progress then
            local skinItem
            for index, rawTaskInfo in ipairs(rawCamouflageInfo.gun_skin_rewards_progress) do
              declare_if_nil(self._camouflageStatusInfo.camouflages[rawCamouflageInfo.pattern_id].skinTasks, rawTaskInfo.skin_id, {})
              local skinTaskInfo = self._camouflageStatusInfo.camouflages[rawCamouflageInfo.pattern_id].skinTasks[rawTaskInfo.skin_id]
              self._skinTaskInfoMap[rawTaskInfo.skin_id] = skinTaskInfo
              skinTaskInfo.patternId = rawCamouflageInfo.pattern_id
              skinTaskInfo.MP_TaskInfo = {}
              skinTaskInfo.MP_TaskInfo.bUnlocked = 0 < #rawTaskInfo.bf_precondition_goals
              skinTaskInfo.MP_TaskInfo.pre_Tasks = {}
              skinTaskInfo.MP_TaskInfo.tasks = {}
              skinTaskInfo.MP_TaskInfo.totalTaskNum = #rawTaskInfo.bf_precondition_goals + #rawTaskInfo.bf_goals
              skinTaskInfo.MP_TaskInfo.finishedTaskNum = 0
              for index, goalData in ipairs(rawTaskInfo.bf_precondition_goals) do
                table.insert(skinTaskInfo.MP_TaskInfo.pre_Tasks, {
                  goalId = goalData.goal_id,
                  curValue = goalData.cur_value,
                  maxValue = goalData.max_value,
                  bIsPreTask = true
                })
                if goalData.cur_value < goalData.max_value then
                  skinTaskInfo.MP_TaskInfo.bUnlocked = false
                else
                  skinTaskInfo.MP_TaskInfo.finishedTaskNum = skinTaskInfo.MP_TaskInfo.finishedTaskNum + 1
                end
              end
              skinTaskInfo.MP_TaskInfo.bFinished = 0 < #rawTaskInfo.bf_goals
              for index, goalData in ipairs(rawTaskInfo.bf_goals) do
                table.insert(skinTaskInfo.MP_TaskInfo.tasks, {
                  goalId = goalData.goal_id,
                  curValue = goalData.cur_value,
                  maxValue = goalData.max_value
                })
                if goalData.cur_value < goalData.max_value then
                  skinTaskInfo.MP_TaskInfo.bFinished = false
                else
                  skinTaskInfo.MP_TaskInfo.finishedTaskNum = skinTaskInfo.MP_TaskInfo.finishedTaskNum + 1
                end
              end
              skinTaskInfo.MP_TaskInfo.bFinished = skinTaskInfo.MP_TaskInfo.bFinished == true and skinTaskInfo.MP_TaskInfo.bUnlocked == true
              skinTaskInfo.SOL_TaskInfo = {}
              skinTaskInfo.SOL_TaskInfo.bUnlocked = 0 < #rawTaskInfo.sol_precondition_goals
              skinTaskInfo.SOL_TaskInfo.pre_Tasks = {}
              skinTaskInfo.SOL_TaskInfo.tasks = {}
              skinTaskInfo.SOL_TaskInfo.totalTaskNum = #rawTaskInfo.sol_precondition_goals + #rawTaskInfo.sol_goals
              skinTaskInfo.SOL_TaskInfo.finishedTaskNum = 0
              for index, goalData in ipairs(rawTaskInfo.sol_precondition_goals) do
                table.insert(skinTaskInfo.SOL_TaskInfo.pre_Tasks, {
                  goalId = goalData.goal_id,
                  curValue = goalData.cur_value,
                  maxValue = goalData.max_value,
                  bIsPreTask = true
                })
                if goalData.cur_value < goalData.max_value then
                  skinTaskInfo.SOL_TaskInfo.bUnlocked = false
                else
                  skinTaskInfo.SOL_TaskInfo.finishedTaskNum = skinTaskInfo.SOL_TaskInfo.finishedTaskNum + 1
                end
              end
              skinTaskInfo.SOL_TaskInfo.bFinished = 0 < #rawTaskInfo.sol_goals
              for index, goalData in ipairs(rawTaskInfo.sol_goals) do
                table.insert(skinTaskInfo.SOL_TaskInfo.tasks, {
                  goalId = goalData.goal_id,
                  curValue = goalData.cur_value,
                  maxValue = goalData.max_value
                })
                if goalData.cur_value < goalData.max_value then
                  skinTaskInfo.SOL_TaskInfo.bFinished = false
                else
                  skinTaskInfo.SOL_TaskInfo.finishedTaskNum = skinTaskInfo.SOL_TaskInfo.finishedTaskNum + 1
                end
              end
              skinTaskInfo.SOL_TaskInfo.bFinished = skinTaskInfo.SOL_TaskInfo.bFinished == true and skinTaskInfo.SOL_TaskInfo.bUnlocked == true
              if self:IsVisibleProp(rawTaskInfo.skin_id) then
                skinItem = self:GetWeaponSkinIfExists(rawTaskInfo.skin_id)
                if skinItem then
                  table.insert(self._camouflageStatusInfo.camouflages[rawCamouflageInfo.pattern_id].skinItems, skinItem)
                  if not Server.CollectionServer:IsOwnedWeaponSkin(rawTaskInfo.skin_id) and (skinTaskInfo.SOL_TaskInfo.bFinished or skinTaskInfo.MP_TaskInfo.bFinished) then
                    declare_if_nil(self._collectionTaskSkinRedDots, rawTaskInfo.skin_id, true)
                    declare_if_nil(newTaskRedDots, rawCamouflageInfo.pattern_id, true)
                  end
                  if Server.CollectionServer:IsOwnedWeaponSkin(rawTaskInfo.skin_id) then
                    self._camouflageStatusInfo.camouflages[rawCamouflageInfo.pattern_id].unlockedNum = self._camouflageStatusInfo.camouflages[rawCamouflageInfo.pattern_id].unlockedNum + 1
                  end
                end
              end
            end
          end
        end
      end
      if res.master_gun_skin_rewards and 0 < #res.master_gun_skin_rewards then
        for index, rawCamouflageInfo in ipairs(res.master_gun_skin_rewards) do
          declare_if_nil(self._camouflageStatusInfo.masterCamouflages, rawCamouflageInfo.pattern_id, {})
          local camouflageTaskInfo = self._camouflageStatusInfo.masterCamouflages[rawCamouflageInfo.pattern_id]
          camouflageDataRow = Facade.TableManager:GetRowByKey("WeaponSkin/SkinPattern", rawCamouflageInfo.pattern_id)
          camouflageTaskInfo.bIsMaster = true
          camouflageTaskInfo.seasonId = camouflageDataRow and camouflageDataRow.SeasonID or 0
          camouflageTaskInfo.patternId = rawCamouflageInfo.pattern_id
          camouflageTaskInfo.unlockedNum = 0
          camouflageTaskInfo.skinItems = {}
          camouflageTaskInfo.skinTasks = {}
          camouflageTaskInfo.MP_TaskInfo = {}
          camouflageTaskInfo.MP_TaskInfo.finishedTaskNum = 0
          camouflageTaskInfo.MP_TaskInfo.totalTaskNum = rawCamouflageInfo.bf_goals_num
          rawCamouflageInfo.pre_condition_skin_num_cur_bf = math.min(rawCamouflageInfo.pre_condition_skin_num_cur_bf, rawCamouflageInfo.pre_condition_skin_num_max_bf)
          camouflageTaskInfo.MP_TaskInfo.pre_CamouflageTask = {
            patternId = rawCamouflageInfo.pre_condition_skin_pattern_id_bf,
            curValue = rawCamouflageInfo.pre_condition_skin_num_cur_bf,
            maxValue = rawCamouflageInfo.pre_condition_skin_num_max_bf
          }
          camouflageTaskInfo.MP_TaskInfo.bUnlocked = rawCamouflageInfo.pre_condition_skin_num_cur_bf >= rawCamouflageInfo.pre_condition_skin_num_max_bf
          camouflageTaskInfo.SOL_TaskInfo = {}
          camouflageTaskInfo.SOL_TaskInfo.finishedTaskNum = 0
          camouflageTaskInfo.SOL_TaskInfo.totalTaskNum = rawCamouflageInfo.sol_goals_num
          rawCamouflageInfo.pre_condition_skin_num_cur_sol = math.min(rawCamouflageInfo.pre_condition_skin_num_cur_sol, rawCamouflageInfo.pre_condition_skin_num_max_sol)
          camouflageTaskInfo.SOL_TaskInfo.pre_CamouflageTask = {
            patternId = rawCamouflageInfo.pre_condition_skin_pattern_id_sol,
            curValue = rawCamouflageInfo.pre_condition_skin_num_cur_sol,
            maxValue = rawCamouflageInfo.pre_condition_skin_num_max_sol
          }
          camouflageTaskInfo.SOL_TaskInfo.bUnlocked = rawCamouflageInfo.pre_condition_skin_num_cur_sol >= rawCamouflageInfo.pre_condition_skin_num_max_sol
          for index, skinId in ipairs(rawCamouflageInfo.reward_skin_ids) do
            declare_if_nil(camouflageTaskInfo.skinTasks, skinId, {})
            local skinTaskInfo = camouflageTaskInfo.skinTasks[skinId]
            self._skinTaskInfoMap[skinId] = skinTaskInfo
            skinTaskInfo.patternId = rawCamouflageInfo.pattern_id
            skinTaskInfo.MP_TaskInfo = {}
            skinTaskInfo.MP_TaskInfo.bUnlocked = camouflageTaskInfo.MP_TaskInfo.bUnlocked
            skinTaskInfo.MP_TaskInfo.tasks = {}
            skinTaskInfo.MP_TaskInfo.pre_CamouflageTask = camouflageTaskInfo.MP_TaskInfo.pre_CamouflageTask
            skinTaskInfo.MP_TaskInfo.totalTaskNum = 0
            skinTaskInfo.MP_TaskInfo.finishedTaskNum = 0
            skinTaskInfo.MP_TaskInfo.bFinished = false
            skinTaskInfo.SOL_TaskInfo = {}
            skinTaskInfo.SOL_TaskInfo.bUnlocked = camouflageTaskInfo.SOL_TaskInfo.bUnlocked
            skinTaskInfo.SOL_TaskInfo.tasks = {}
            skinTaskInfo.SOL_TaskInfo.pre_CamouflageTask = camouflageTaskInfo.SOL_TaskInfo.pre_CamouflageTask
            skinTaskInfo.SOL_TaskInfo.totalTaskNum = 0
            skinTaskInfo.SOL_TaskInfo.finishedTaskNum = 0
            skinTaskInfo.SOL_TaskInfo.bFinished = false
            if self:IsVisibleProp(skinId) then
              local skinItem = self:GetWeaponSkinIfExists(skinId)
              if skinItem then
                table.insert(camouflageTaskInfo.skinItems, skinItem)
              end
              if Server.CollectionServer:IsOwnedWeaponSkin(skinId) then
                camouflageTaskInfo.unlockedNum = camouflageTaskInfo.unlockedNum + 1
              end
            end
          end
          for index, skinGoalData in ipairs(rawCamouflageInfo.goals) do
            local skinTaskInfo = self:GetSkinTaskInfoBySkinId(skinGoalData.skin_id)
            if skinTaskInfo then
              skinTaskInfo.MP_TaskInfo.totalTaskNum = #skinGoalData.bf_goals
              skinTaskInfo.MP_TaskInfo.finishedTaskNum = 0
              skinTaskInfo.MP_TaskInfo.bFinished = 0 < #skinGoalData.bf_goals
              for index, goalData in ipairs(skinGoalData.bf_goals) do
                table.insert(skinTaskInfo.MP_TaskInfo.tasks, {
                  goalId = goalData.goal_id,
                  curValue = goalData.cur_value,
                  maxValue = goalData.max_value
                })
                if goalData.cur_value < goalData.max_value then
                  skinTaskInfo.MP_TaskInfo.bFinished = false
                else
                  camouflageTaskInfo.MP_TaskInfo.finishedTaskNum = camouflageTaskInfo.MP_TaskInfo.finishedTaskNum + 1
                end
              end
              skinTaskInfo.MP_TaskInfo.bFinished = skinTaskInfo.MP_TaskInfo.bFinished == true and skinTaskInfo.MP_TaskInfo.bUnlocked == true
              skinTaskInfo.SOL_TaskInfo.totalTaskNum = #skinGoalData.sol_goals
              skinTaskInfo.SOL_TaskInfo.finishedTaskNum = 0
              skinTaskInfo.SOL_TaskInfo.bFinished = 0 < #skinGoalData.sol_goals
              for index, goalData in ipairs(skinGoalData.sol_goals) do
                table.insert(skinTaskInfo.SOL_TaskInfo.tasks, {
                  goalId = goalData.goal_id,
                  curValue = goalData.cur_value,
                  maxValue = goalData.max_value
                })
                if goalData.cur_value < goalData.max_value then
                  skinTaskInfo.SOL_TaskInfo.bFinished = false
                else
                  camouflageTaskInfo.SOL_TaskInfo.finishedTaskNum = camouflageTaskInfo.SOL_TaskInfo.finishedTaskNum + 1
                end
              end
              skinTaskInfo.SOL_TaskInfo.bFinished = skinTaskInfo.SOL_TaskInfo.bFinished == true and skinTaskInfo.SOL_TaskInfo.bUnlocked == true
              if not table.contains(rawCamouflageInfo.skin_ids_received, skinGoalData.skin_id) and self:IsVisibleProp(skinGoalData.skin_id) and self:GetWeaponSkinIfExists(skinGoalData.skin_id) and (skinTaskInfo.MP_TaskInfo.bFinished or skinTaskInfo.SOL_TaskInfo.bFinished) then
                declare_if_nil(self._collectionTaskSkinRedDots, skinGoalData.skin_id, true)
                declare_if_nil(newTaskRedDots, rawCamouflageInfo.pattern_id, true)
              end
            end
          end
          camouflageTaskInfo.MP_TaskInfo.finishedTaskNum = math.min(camouflageTaskInfo.MP_TaskInfo.finishedTaskNum, camouflageTaskInfo.MP_TaskInfo.totalTaskNum)
          camouflageTaskInfo.MP_TaskInfo.bFinished = camouflageTaskInfo.MP_TaskInfo.bUnlocked and camouflageTaskInfo.MP_TaskInfo.finishedTaskNum >= camouflageTaskInfo.MP_TaskInfo.totalTaskNum
          camouflageTaskInfo.SOL_TaskInfo.finishedTaskNum = math.min(camouflageTaskInfo.SOL_TaskInfo.finishedTaskNum, camouflageTaskInfo.SOL_TaskInfo.totalTaskNum)
          camouflageTaskInfo.SOL_TaskInfo.bFinished = camouflageTaskInfo.SOL_TaskInfo.bUnlocked and camouflageTaskInfo.SOL_TaskInfo.finishedTaskNum >= camouflageTaskInfo.SOL_TaskInfo.totalTaskNum
        end
      end
      local bNeedUpdateRedDot = false
      for patternId, value in pairs(newTaskRedDots) do
        if not self._collectionTaskRedDots[patternId] then
          bNeedUpdateRedDot = true
          break
        end
      end
      if not bNeedUpdateRedDot then
        for patternId, value in pairs(self._collectionTaskRedDots) do
          if not newTaskRedDots[patternId] then
            bNeedUpdateRedDot = true
            break
          end
        end
      end
      self._collectionTaskRedDots = newTaskRedDots
      logerror("[v_dzhanshen] CollectionServer:FetchCamouflageStatusInfo bNeedUpdateRedDot=" .. tostring(bNeedUpdateRedDot))
      if bNeedUpdateRedDot then
        self.Events.evtCollectionRedDotUpdate:Invoke()
      end
      self.Events.evtFetchCamouflageStatusInfo:Invoke(self._camouflageStatusInfo)
    end
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  req:Request(fOnCSCollectionLoadGunSkinRewardsStatusRes, {bEnableHighFrequency = true})
end

-- Original source @CollectionServer.lua, lines 2246-2248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetAllCamouflageStatusInfo]
CollectionServer.GetAllCamouflageStatusInfo = function(self)
  return self._camouflageStatusInfo or {}
end

-- Original source @CollectionServer.lua, lines 2250-2252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetSkinTaskInfoBySkinId]
CollectionServer.GetSkinTaskInfoBySkinId = function(self, skinId)
  return self._skinTaskInfoMap and self._skinTaskInfoMap[skinId] or nil
end

-- Original source @CollectionServer.lua, lines 2254-2259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckSkinTaskIsFinishedBySkinId]
CollectionServer.CheckSkinTaskIsFinishedBySkinId = function(self, skinId)
  if self._skinTaskInfoMap and self._skinTaskInfoMap[skinId] then
    return self._skinTaskInfoMap[skinId].MP_TaskInfo.bFinished or self._skinTaskInfoMap[skinId].SOL_TaskInfo.bFinished
  end
  return false
end

-- Original source @CollectionServer.lua, lines 2261-2266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetActivatedCamouflageId]
CollectionServer.GetActivatedCamouflageId = function(self, bIsMaster)
  if self._camouflageStatusInfo then
    return bIsMaster and self._camouflageStatusInfo.activatedMasterCamouflageId or self._camouflageStatusInfo.activatedCamouflageId
  end
  return nil
end

-- Original source @CollectionServer.lua, lines 2268-2273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckIsActivatedCamouflageById]
CollectionServer.CheckIsActivatedCamouflageById = function(self, patternId)
  if self._camouflageStatusInfo then
    return patternId == self._camouflageStatusInfo.activatedMasterCamouflageId or patternId == self._camouflageStatusInfo.activatedCamouflageId
  end
  return false
end

-- Original source @CollectionServer.lua, lines 2275-2289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetActivatedCamouflageInfo]
CollectionServer.GetActivatedCamouflageInfo = function(self, bIsMaster)
  logerror("[jackalshen] --bug=150224219 【ALL】【PC】【必现】MP-对局出来后，经验卡消失，重启游戏后经验卡才出现")
  if self._camouflageStatusInfo then
    if bIsMaster then
      if self._camouflageStatusInfo.masterCamouflages then
        return self._camouflageStatusInfo.masterCamouflages[self._camouflageStatusInfo.activatedMasterCamouflageId]
      end
    elseif self._camouflageStatusInfo.camouflages then
      return self._camouflageStatusInfo.camouflages[self._camouflageStatusInfo.activatedCamouflageId]
    end
  end
  return nil
end

-- Original source @CollectionServer.lua, lines 2291-2320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessCabinetData]
CollectionServer.ProcessCabinetData = function(self, cabinetData)
  self._cabinetData = {}
  if cabinetData then
    if #cabinetData.layers > 0 then
      local shelfInfo
      for index, layerInfo in ipairs(cabinetData.layers) do
        shelfInfo = {}
        shelfInfo.index = layerInfo.layer_index + 1
        shelfInfo.themeID = layerInfo.season_id
        shelfInfo.lightColor = cabinetData.light_color + 1
        shelfInfo.cabinetColor = cabinetData.cabinet_color + 1
        shelfInfo.hangerIndexToFigureData = {}
        for index, gridInfo in ipairs(layerInfo.grids) do
          declare_if_nil(shelfInfo.hangerIndexToFigureData, gridInfo.grid_id + 1, {
            id = gridInfo.pendant_prop_id,
            gid = gridInfo.pendant_prop_gid
          })
        end
        table.insert(self._cabinetData, shelfInfo)
      end
    else
      self._cabinetData = {
        {
          index = 1,
          themeID = 0,
          lightColor = 1,
          cabinetColor = 1,
          hangerIndexToFigureData = {}
        }
      }
    end
  end
end

-- Original source @CollectionServer.lua, lines 2322-2324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetCabinetData]
CollectionServer.GetCabinetData = function(self)
  return self._cabinetData or {}
end

-- Original source @CollectionServer.lua, lines 2326-2364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ReqUpdateCabinet]
CollectionServer.ReqUpdateCabinet = function(self, newCabinetData, fCustomCallback)
  local items = {}
  local serverCabinetData = pb.CSMysticalPendantCabinet:New()
  serverCabinetData.layers = {}
  local layer
  for shelfIndex, shelfData in ipairs(newCabinetData) do
    serverCabinetData.light_color = shelfData.lightColor - 1
    serverCabinetData.cabinet_color = shelfData.cabinetColor - 1
    layer = {
      layer_index = shelfIndex - 1,
      grids = {},
      season_id = shelfData.themeID
    }
    for hangerIndex, figureData in pairs(shelfData.hangerIndexToFigureData) do
      if figureData.id > 0 and 0 < figureData.gid then
        table.insert(layer.grids, {
          grid_id = hangerIndex - 1,
          pendant_prop_id = figureData.id,
          pendant_prop_gid = figureData.gid
        })
      end
    end
    table.insert(serverCabinetData.layers, layer)
  end
  local req = pb.CSCollectionMysticalPendantCabinetSetGridReq:New()

  local function fOnCSCollectionMysticalPendantCabinetSetGridRes(res)
    if res.result == 0 and res.cabinet then
      self:ProcessCabinetData(res.cabinet)
      self.Events.evtCabinetDataUpdated:Invoke(self:GetCabinetData())
    end
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  req.cabinet = serverCabinetData
  req:Request(fOnCSCollectionMysticalPendantCabinetSetGridRes, {bEnableHighFrequency = true})
end

-- Original source @CollectionServer.lua, lines 2371-2416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:OpenBoxs]
CollectionServer.OpenBoxs = function(self, items, nums, group_ids, prop_ids, bAssemble, fCustomCallback)
  ensure(#items == #nums, "CollectionServer:OpenBoxs 道具和数量不匹配。")
  if #items == 0 then
    return false
  end

  local function fOnCSOpenBoxRes(res)
    if fCustomCallback then
      fCustomCallback(res)
    end
    if res.result == 0 then
      if res.send_by_mail == true then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RewardInventoryIsFull)
      end
      self.Events.evtCollectionOpenBoxSuccess:Invoke(res)
    end
  end

  local req = pb.CSOpenBoxReq:New()
  req.box_list = {}
  for i, item in ipairs(items) do
    local boxId = 0
    local itemInfo = ItemConfigTool.GetItemConfigById(item.id)
    if itemInfo then
      boxId = itemInfo.ConnectedPool or 0
    end
    local lotteryBoxData = pb.LotteryBoxData:New()
    lotteryBoxData.box_id = boxId
    lotteryBoxData.num = nums[i] or 1
    lotteryBoxData.group_id = group_ids[i]
    lotteryBoxData.prop_id = prop_ids[i]
    lotteryBoxData.opened_prop_id = item.id
    lotteryBoxData.opened_prop_gid = item.gid
    lotteryBoxData.opened_prop_num = nums[i] or 1
    table.insert(req.box_list, lotteryBoxData)
    Server.StoreServer:ClearBoxInfoCache(boxId)
  end
  req.instant_assemble = bAssemble or false
  req:Request(fOnCSOpenBoxRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @CollectionServer.lua, lines 2420-2423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:OpenBox]
CollectionServer.OpenBox = function(self, item, num, fCustomCallback)
  num = setdefault(num, item.num)
  return self:OpenBoxs({item}, {num}, fCustomCallback)
end

-- Original source @CollectionServer.lua, lines 2431-2467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:UpdateRedDot]
CollectionServer.UpdateRedDot = function(self, propInfoList, patternIds)
  if (propInfoList == nil or #propInfoList == 0) and (patternIds == nil or #patternIds == 0) then
    return false
  end

  local function fOnCSCollectionUpdateRedPointRes(res)
    if res.result == 0 then
      local bNeedUpdate = false
      if propInfoList then
        for index, propInfo in ipairs(propInfoList) do
          if self._collectionPropRedDots[propInfo.id] then
            bNeedUpdate = self._collectionPropRedDots[propInfo.id][propInfo.gid] == true
            self._collectionPropRedDots[propInfo.id][propInfo.gid] = nil
            if table.nums(self._collectionPropRedDots[propInfo.id]) == 0 then
              self._collectionPropRedDots[propInfo.id] = nil
            end
          end
        end
      end
      if patternIds then
        for index, patternId in ipairs(patternIds) do
          bNeedUpdate = self._collectionNewArrivedTaskRedDots[patternId] == true
          self._collectionNewArrivedTaskRedDots[patternId] = nil
        end
      end
      if bNeedUpdate == true then
        self.Events.evtCollectionRedDotUpdate:Invoke()
      end
    end
  end

  local req = pb.CSCollectionUpdateRedPointReq:New()
  req.props = propInfoList
  req.gun_skin_pattern_id = patternIds
  req:Request(fOnCSCollectionUpdateRedPointRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @CollectionServer.lua, lines 2469-2498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:UpdateCabinetThemeRedDot]
CollectionServer.UpdateCabinetThemeRedDot = function(self, pendantThemeIDs)
  if pendantThemeIDs == nil or #pendantThemeIDs == 0 then
    return false
  end
  local suitIDs = {}
  for _, data in ipairs(self._pendantSuitInfo) do
    if table.contains(pendantThemeIDs, data.season_id) then
      table.insert(suitIDs, data.suit_id)
    end
  end

  local function fOnCSCollectionMysticalPendantSuitViewGatheredRedPointRes(res)
    if res.result == 0 then
      local bNeedUpdate = false
      if pendantThemeIDs then
        for index, pendantThemeID in ipairs(pendantThemeIDs) do
          bNeedUpdate = self._pendantThemeRedDots[pendantThemeID] == true
          self._pendantThemeRedDots[pendantThemeID] = nil
        end
      end
      if bNeedUpdate == true then
        self.Events.evtCollectionRedDotUpdate:Invoke()
      end
    end
  end

  local req = pb.CSCollectionMysticalPendantSuitViewGatheredRedPointReq:New()
  req.suit_ids = suitIDs
  req:Request(fOnCSCollectionMysticalPendantSuitViewGatheredRedPointRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @CollectionServer.lua, lines 2501-2503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_OnCollectionBattleConsumeChangeNtf]
CollectionServer.OnCollectionBattleConsumeChangeNtf = function(self, ntf)
  self:ProcessBattleConsumeChange(ntf.data_change)
end

-- Original source @CollectionServer.lua, lines 2505-2510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_OnCSCollectionMysticalPendantSuitNtf]
CollectionServer.OnCSCollectionMysticalPendantSuitNtf = function(self, ntf)
  if ntf.suit_infos then
    self:ProcessPendantSuitInfo(ntf.suit_infos)
    self:CollectionHallRedDotUpdate()
  end
end

-- Original source @CollectionServer.lua, lines 2513-2523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetPendantSuitDataBySeasonID]
CollectionServer.GetPendantSuitDataBySeasonID = function(self, seasonId)
  if not self._pendantSuitInfo then
    logerror("[CollectionServer:GetPendantSuitDataBySeasonID] self._pendantSuitInfo is nil")
    return nil
  end
  for _, data in ipairs(self._pendantSuitInfo) do
    if data.season_id == seasonId then
      return data
    end
  end
end

-- Original source @CollectionServer.lua, lines 2526-2536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetSuitPendantNum]
CollectionServer.GetSuitPendantNum = function(self, pendantId)
  for _, data in ipairs(self._pendantSuitInfo) do
    for _, pendant_data in pairs(data.pendant_list) do
      if pendant_data.pendant_id == pendantId then
        return pendant_data.cnt
      end
    end
  end
  return 0
end

-- Original source @CollectionServer.lua, lines 2539-2549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetSuitPendantActived]
CollectionServer.GetSuitPendantActived = function(self, pendantId)
  for _, data in ipairs(self._pendantSuitInfo) do
    for _, pendant_data in pairs(data.pendant_list) do
      if pendant_data.pendant_id == pendantId then
        return data.actived
      end
    end
  end
  return false
end

-- Original source @CollectionServer.lua, lines 2552-2561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetSuitIdByPendantId]
CollectionServer.GetSuitIdByPendantId = function(self, pendantId)
  for _, data in ipairs(self._pendantSuitInfo) do
    for _, pendant_data in pairs(data.pendant_list) do
      if pendant_data.pendant_id == pendantId then
        return data.suit_id
      end
    end
  end
  return 0
end

-- Original source @CollectionServer.lua, lines 2566-2585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessPendantSuitInfo]
CollectionServer.ProcessPendantSuitInfo = function(self, newSuitInfos)
  self._pendantSuitInfo = newSuitInfos or {}
  self._newGatherPendantReddotList = {}
  self._pendantThemeRedDots = {}
  for _, data in ipairs(self._pendantSuitInfo) do
    if data.red_point_exist then
      self._newGatherPendantReddotList[data.suit_id] = true
    end
    if data.gathered_red_point_exist then
      self._pendantThemeRedDots[data.season_id] = true
    end
    for _, pendant_data in pairs(data.pendant_list) do
      if pendant_data.cnt > 0 and self:GetSuitPendantNum(pendant_data.pendant_id) == 0 then
        self:SetNewUnlockPendantOnRed(data.suit_id, true)
        self._newUnlockPendantAnimaList[pendant_data.pendant_id] = true
        break
      end
    end
  end
end

-- Original source @CollectionServer.lua, lines 2587-2616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckPendantThemeHasReddot]
CollectionServer.CheckPendantThemeHasReddot = function(self, themeID)
  if themeID then
    if self._pendantThemeRedDots[themeID] then
      local cabinetShelfDataRow = Facade.TableManager:GetRowByKey("CabinetShelfDataTable", tostring(themeID))
      if isvalid(cabinetShelfDataRow) then
        for hangerIndex, figureID in pairs(cabinetShelfDataRow.SpecificFigureIDsMap) do
          if self:GetHangingInstanceNum(figureID) == 0 then
            return false
          end
        end
        return true
      end
    end
  else
    for pendantThemeID, value in pairs(self._pendantThemeRedDots) do
      if value == true then
        local cabinetShelfDataRow = Facade.TableManager:GetRowByKey("CabinetShelfDataTable", tostring(pendantThemeID))
        if isvalid(cabinetShelfDataRow) then
          for hangerIndex, figureID in pairs(cabinetShelfDataRow.SpecificFigureIDsMap) do
            if self:GetHangingInstanceNum(figureID) == 0 then
              return false
            end
          end
          return true
        end
      end
    end
  end
  return false
end

-- Original source @CollectionServer.lua, lines 2619-2634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:SetNewUnlockPendantOnRed]
CollectionServer.SetNewUnlockPendantOnRed = function(self, suitID, bool)
  self._newUnlockPendantReddotList[suitID] = bool
  if not bool and self._pendantSuitInfo then
    for _, data in ipairs(self._pendantSuitInfo) do
      for _, pendant_data in pairs(data.pendant_list) do
        if data.suit_id == suitID and self._newUnlockPendantAnimaList[pendant_data.pendant_id] then
          self._newUnlockPendantAnimaList[pendant_data.pendant_id] = false
        end
      end
    end
  end
end

-- Original source @CollectionServer.lua, lines 2637-2639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetNewUnlockPendantOnAnimaRed]
CollectionServer.GetNewUnlockPendantOnAnimaRed = function(self, pendant_id)
  return self._newUnlockPendantAnimaList[pendant_id] and true or false
end

-- Original source @CollectionServer.lua, lines 2642-2654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetNewCollectionPendantFlag]
CollectionServer.GetNewCollectionPendantFlag = function(self)
  for suitID, bool in pairs(self._newUnlockPendantReddotList) do
    if bool then
      return true
    end
  end
  for suitID, bool in pairs(self._newGatherPendantReddotList) do
    if bool then
      return true
    end
  end
  return false
end

-- Original source @CollectionServer.lua, lines 2657-2665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetNewCollectionPendantFlagBySuitID]
CollectionServer.GetNewCollectionPendantFlagBySuitID = function(self, suitID)
  if self._newUnlockPendantReddotList[suitID] then
    return true
  end
  if self._newGatherPendantReddotList[suitID] then
    return true
  end
  return false
end

-- Original source @CollectionServer.lua, lines 2668-2673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetNewPendantSuitActive]
CollectionServer.GetNewPendantSuitActive = function(self, suitID)
  if self._newGatherPendantReddotList[suitID] then
    return true
  end
  return false
end

-- Original source @CollectionServer.lua, lines 2675-2684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckIsPendantSuitReadyToActiveByPendantId]
CollectionServer.CheckIsPendantSuitReadyToActiveByPendantId = function(self, pendantId)
  for index, suitInfo in ipairs(self._pendantSuitInfo) do
    for index, pendantInfo in pairs(suitInfo.pendant_list) do
      if pendantInfo.pendant_id == pendantId then
        return self:GetNewPendantSuitActive(suitInfo.suit_id)
      end
    end
  end
  return false
end

-- Original source @CollectionServer.lua, lines 2689-2691.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetNewUnlockCollectionPendantFlagBySuitID]
CollectionServer.GetNewUnlockCollectionPendantFlagBySuitID = function(self, suitID)
  return self._newUnlockPendantReddotList[suitID]
end

-- Original source @CollectionServer.lua, lines 2694-2696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CollectionHallRedDotUpdate]
CollectionServer.CollectionHallRedDotUpdate = function(self)
  self.Events.evtCollectionHallRedDotUpdate:Invoke()
end

-- Original source @CollectionServer.lua, lines 2702-2713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessBattleConsume]
CollectionServer.ProcessBattleConsume = function(self, consumeDataLoaded)
  if consumeDataLoaded then
    for index, consumeData in ipairs(consumeDataLoaded) do
      if consumeData.functional_type_id then
        self._battleConsumeChangeMap[consumeData.functional_type_id] = {}
        self._battleConsumeChangeMap[consumeData.functional_type_id].functionTypeId = consumeData.functional_type_id
        self._battleConsumeChangeMap[consumeData.functional_type_id].newCurCount = consumeData.cur_cnt
        self._battleConsumeChangeMap[consumeData.functional_type_id].newMaxCount = consumeData.max_cnt
      end
    end
  end
end

-- Original source @CollectionServer.lua, lines 2715-2730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessBattleConsumeChange]
CollectionServer.ProcessBattleConsumeChange = function(self, consumeDataChange)
  if consumeDataChange then
    for index, consumeData in ipairs(consumeDataChange) do
      if consumeData.functional_type_id then
        self._battleConsumeChangeMap[consumeData.functional_type_id] = {}
        self._battleConsumeChangeMap[consumeData.functional_type_id].functionTypeId = consumeData.functional_type_id
        self._battleConsumeChangeMap[consumeData.functional_type_id].oldCurCount = consumeData.old_cur_cnt
        self._battleConsumeChangeMap[consumeData.functional_type_id].oldMaxCount = consumeData.old_max_cnt
        self._battleConsumeChangeMap[consumeData.functional_type_id].newCurCount = consumeData.new_cur_cnt
        self._battleConsumeChangeMap[consumeData.functional_type_id].newMaxCount = consumeData.new_max_cnt
        self._battleConsumeChangeMap[consumeData.functional_type_id].propId = consumeData.prop_id
        self._battleConsumeChangeMap[consumeData.functional_type_id].propChangeNum = consumeData.prop_change_num
      end
    end
  end
end

-- Original source @CollectionServer.lua, lines 2732-2743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessRightsInfo]
CollectionServer.ProcessRightsInfo = function(self, rightsInfoLoaded)
  if rightsInfoLoaded then
    self._rightsInfoMap = {}
    for index, rightInfo in ipairs(rightsInfoLoaded) do
      if rightInfo.type then
        self._rightsInfoMap[rightInfo.type] = {}
        self._rightsInfoMap[rightInfo.type].type = rightInfo.type
        self._rightsInfoMap[rightInfo.type].expireTime = rightInfo.expire_time
      end
    end
  end
end

-- Original source @CollectionServer.lua, lines 2745-2759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessRightsInfoChange]
CollectionServer.ProcessRightsInfoChange = function(self, rightsInfoChange)
  if rightsInfoChange then
    for index, rightInfo in ipairs(rightsInfoChange) do
      if rightInfo.right_type then
        self._rightsInfoMap[rightInfo.right_type] = {}
        self._rightsInfoMap[rightInfo.right_type].type = rightInfo.right_type
        self._rightsInfoMap[rightInfo.right_type].oldExpireTime = rightInfo.old_expire_time
        self._rightsInfoMap[rightInfo.right_type].expireTime = rightInfo.new_expire_time
        self._rightsInfoMap[rightInfo.right_type].effectTime = rightInfo.effect_time
        self._rightsInfoMap[rightInfo.right_type].propId = rightInfo.prop_id
        self._rightsInfoMap[rightInfo.right_type].propChangeNum = rightInfo.prop_change_num
      end
    end
  end
end

-- Original source @CollectionServer.lua, lines 2762-2777.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckIsRightsEffectingByCardId]
CollectionServer.CheckIsRightsEffectingByCardId = function(self, cardId)
  local activatingTable = Facade.TableManager:GetTable("RightsCardActivatingConfig")
  local rightsType
  for key, activatingData in pairs(activatingTable) do
    if tonumber(activatingData.TheActivating) == cardId then
      rightsType = activatingData.TheActivated
      break
    end
  end
  local rightsInfo = self:GetRightsInfoByType(rightsType)
  local bIsEffecting = false
  if rightsInfo then
    bIsEffecting = rightsInfo.expireTime - Facade.ClockManager:GetServerTimestamp() > 0
  end
  return bIsEffecting
end

-- Original source @CollectionServer.lua, lines 2779-2791.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckIsMysticalSkinInRandomPool]
CollectionServer.CheckIsMysticalSkinInRandomPool = function(self, weaponId, skinId)
  local map = self:GetWeaponMysticalSkinInfosFromSkinID(skinId)
  if map == nil then
    return false
  end
  for guid, itemBase in pairs(map) do
    local bRandom = self:CheckIsSkinInRandomPool(weaponId, skinId, guid)
    if bRandom then
      return true
    end
  end
  return false
end

-- Original source @CollectionServer.lua, lines 2793-2803.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckIsSkinInRandomPool]
CollectionServer.CheckIsSkinInRandomPool = function(self, weaponId, skinId, skinGid)
  if self._randomPoolSkins[weaponId] then
    if self._randomPoolSkins[weaponId][skinId] and self._randomPoolSkins[weaponId][skinId][0] then
      return true
    end
    if self._randomPoolSkins[weaponId][0] and self._randomPoolSkins[weaponId][0][skinGid] then
      return true
    end
  end
  return false
end

-- Original source @CollectionServer.lua, lines 2805-2810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckAreAnySkinsInRandomPool]
CollectionServer.CheckAreAnySkinsInRandomPool = function(self, weaponId)
  if self._randomPoolSkins[weaponId] then
    return table.nums(self._randomPoolSkins[weaponId]) > 0
  end
  return false
end

-- Original source @CollectionServer.lua, lines 2812-2817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckIsRandomPoolEnabled]
CollectionServer.CheckIsRandomPoolEnabled = function(self, weaponId)
  if self._randomSkinPoolsEnabled[weaponId] then
    return true
  end
  return false
end

-- Original source @CollectionServer.lua, lines 2819-2821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckIsMeleeSkinInRandomPool]
CollectionServer.CheckIsMeleeSkinInRandomPool = function(self, skinId)
  return self._randomPoolMeleeSkins[skinId] == true
end

-- Original source @CollectionServer.lua, lines 2823-2825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckAreAnyMeleeSkinsInRandomPool]
CollectionServer.CheckAreAnyMeleeSkinsInRandomPool = function(self)
  return not table.isempty(self._randomPoolMeleeSkins)
end

-- Original source @CollectionServer.lua, lines 2827-2829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckIsMeleeRandomPoolEnabled]
CollectionServer.CheckIsMeleeRandomPoolEnabled = function(self)
  return self._randomMeleeSkinPoolEnabled or false
end

-- Original source @CollectionServer.lua, lines 2831-2833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckIsLastRandomMeleeSkin]
CollectionServer.CheckIsLastRandomMeleeSkin = function(self, skinId)
  return self._lastRandomMeleeSkinId == skinId
end

-- Original source @CollectionServer.lua, lines 2835-2837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetPropExpireInfoList]
CollectionServer.GetPropExpireInfoList = function(self)
  return self._propExpireInfoList
end

-- Original source @CollectionServer.lua, lines 2839-2841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetPropExpireInfo]
CollectionServer.GetPropExpireInfo = function(self, propId)
  return self._propExpireInfoList[propId]
end

-- Original source @CollectionServer.lua, lines 2843-2845.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CheckIsDeathBoxSkinEquipped]
CollectionServer.CheckIsDeathBoxSkinEquipped = function(self, skinId)
  return self._equippedDeathBoxSkinId == skinId
end

-- Original source @CollectionServer.lua, lines 2848-2867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_OnCSCollectionPropChangeNtf]
CollectionServer.OnCSCollectionPropChangeNtf = function(self, ntf)
  loginfo("OnCSCollectionPropChangeNtf")
  if ntf.expire_time_records and #ntf.expire_time_records > 0 then
    self:ProcessPropExpireInfo(ntf.expire_time_records, true)
  end
  if ntf.consume_tickets_show_info then
    self:SetConsumeTicketsShowInfo(ntf.consume_tickets_show_info)
  end
  if ntf.data_change and 0 < #ntf.data_change then
    self:ProcessPbDataChange(ntf.data_change)
  end
  if ntf.sol_lucky_chest_spins then
    self:ProcessLuckyChestInfo(ntf.sol_lucky_chest_spins)
  end
  if ntf.cabinet then
    self:ProcessCabinetData(ntf.cabinet)
    self.Events.evtCabinetDataUpdated:Invoke(self:GetCabinetData())
  end
end

-- Original source @CollectionServer.lua, lines 2870-3053.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessPbDataChange]
CollectionServer.ProcessPbDataChange = function(self, dataChange)
  local reachMaxNumPropId
  local itemsNeedRemoveReddot = {}
  local pendantThemeNeedRemoveReddot = {}
  local propsReceived = {}
  local bPropsChangedByMarket = false
  local addedOrRemovedItems = {}
  local itemsChanged = {}
  local bNeedRefetchCamouflageStatusInfo = false
  local bNeedProcessPendentThemeUnlockInfo = false
  local mysticalSkinColorMaterialDataTable = Facade.TableManager:GetTable("WeaponSkin/MysticalSkinColorMaterial")
  for i, propChange in ipairs(dataChange) do
    local newProp = propChange.prop
    local itemInfo = ItemConfigTool.GetItemConfigById(newProp.id)
    if itemInfo then
      if newProp.num ~= nil and newProp.num >= maxNumAllowed then
        reachMaxNumPropId = newProp.id
      end
      local itemMainType = ItemHelperTool.GetMainTypeById(newProp.id)
      local itemSubType = ItemHelperTool.GetSubTypeById(newProp.id)
      newProp.gid = setdefault(newProp.gid, 0)
      logerror("[v_dzhanshen] CollectionServer:ProcessPbDataChange propId=" .. tostring(newProp.id) .. " changeType=" .. tostring(propChange.change_type) .. " reason=" .. tostring(propChange.reason))
      if propChange.change_type == PropChangeType.Add then
        if propChange.reason == ePropChangeReason.CollectionSkinPreUnlock then
          if not self:IsOwnedWeaponSkin(newProp.id) then
            local weaponSkinDataTable = WeaponHelperTool.GetWeaponSkinDataTable()
            local bOpenCollection = weaponSkinDataTable:GetRowField(newProp.id, "OpenCollection")
            if bOpenCollection == true then
              self._visibleProps[newProp.id] = true
              if itemInfo.NoRedPoint == false then
                declare_if_nil(self._collectionPropRedDots, newProp.id, {})
                self._collectionPropRedDots[newProp.id][newProp.gid] = true
              end
            end
            if not bNeedRefetchCamouflageStatusInfo then
              declare_if_nil(self._collectionTaskSkinRedDots, newProp.id, true)
              local skinTaskInfo = self:GetSkinTaskInfoBySkinId(newProp.id)
              if skinTaskInfo then
                if skinTaskInfo.patternId then
                  declare_if_nil(self._collectionTaskRedDots, skinTaskInfo.patternId, true)
                end
                bNeedRefetchCamouflageStatusInfo = true
              end
            end
          end
        else
          if itemMainType == EItemType.WeaponSkin then
            local bOpenCollection
            if itemSubType == ItemConfig.EWeaponItemType.Melee then
              local meleeSkinDataTable = WeaponHelperTool.GetMeleeWeaponSkinDataTable()
              bOpenCollection = meleeSkinDataTable:GetRowField(newProp.id, "OpenCollection")
            elseif itemSubType < 10 or itemSubType == 15 then
              local weaponSkinDataTable = WeaponHelperTool.GetWeaponSkinDataTable()
              bOpenCollection = weaponSkinDataTable:GetRowField(newProp.id, "OpenCollection")
              if ItemHelperTool.IsMysticalSkin(newProp.id) and (newProp.gid == 0 or newProp.mystical_skin_data.appearance.id == 0) and isvalid(mysticalSkinColorMaterialDataTable) then
                local MysticalSkinColorMaterialDataRow = mysticalSkinColorMaterialDataTable:GetRowByTwoColumns("SkinID", newProp.id, "IsDefault", 1)
                if isvalid(MysticalSkinColorMaterialDataRow) then
                  newProp.mystical_skin_data.appearance.id = MysticalSkinColorMaterialDataRow.AppearanceID
                end
              end
            elseif itemSubType == 80 then
              bOpenCollection = true
            end
            if bOpenCollection == true then
              self._visibleProps[newProp.id] = true
            end
            if not bNeedRefetchCamouflageStatusInfo then
              local skinTaskInfo = self:GetSkinTaskInfoBySkinId(newProp.id)
              if skinTaskInfo then
                bNeedRefetchCamouflageStatusInfo = true
              end
            end
          else
            self._visibleProps[newProp.id] = true
          end
          self:ProcessPbPropChange_Add(propChange)
          local newItem = self:GetCollectionItemById(newProp.id, newProp.gid)
          if Server.CollectionServer:IsVisibleProp(newProp.id) == true and itemInfo.NoRedPoint == false then
            declare_if_nil(self._collectionPropRedDots, newProp.id, {})
            if itemMainType == EItemType.WeaponSkin and self._collectionPropRedDots[newProp.id][newProp.gid] == true then
              table.insert(itemsNeedRemoveReddot, newItem)
            else
              self._collectionPropRedDots[newProp.id][newProp.gid] = true
            end
          end
          if itemMainType == EItemType.WeaponSkin and ItemHelperTool.IsMysticalSkin(newProp.id) and newItem ~= nil then
            newItem.exceedPercent = propChange.exceed_percent
          end
          if propChange.reason == ePropChangeReason.GM then
            table.insert(propsReceived, self:GetCollectionItemById(newProp.id, newProp.gid))
          end
          if itemMainType == 33 and itemSubType == 1 and table.istable(self._propSafeBoxList) and not table.contains(self._propSafeBoxList, newProp.id) then
            table.insert(self._propSafeBoxList, newProp.id)
          end
        end
        table.insert(itemsChanged, self:GetCollectionItemById(newProp.id, newProp.gid))
        table.insert(addedOrRemovedItems, itemsChanged[#itemsChanged])
      elseif propChange.change_type == PropChangeType.Modify then
        local oldProp = self:GetCollectionPropById(newProp.id, newProp.gid)
        if isvalid(oldProp) and oldProp.mystical_skin_data and newProp.mystical_skin_data then
          deepcopy(oldProp.mystical_skin_data, newProp.mystical_skin_data)
          newProp.mystical_skin_data = oldProp.mystical_skin_data
        end
        local oldItem = self:GetCollectionItemById(newProp.id, newProp.gid)
        if oldItem and oldItem.num >= maxNumAllowed then
          reachMaxNumPropId = nil
        end
        self:ProcessPbPropChange_Modify(propChange, itemMainType ~= EItemType.WeaponSkin or propChange.reason ~= ePropChangeReason.CollectionSkinPreUnlock)
        local newItem = self:GetCollectionItemById(newProp.id, newProp.gid)
        if oldItem and newItem.num > oldItem.num and Server.CollectionServer:IsVisibleProp(newProp.id) == true and itemInfo.NoRedPoint == false then
          declare_if_nil(self._collectionPropRedDots, newProp.id, {})
          self._collectionPropRedDots[newProp.id][newProp.gid] = true
        end
        if propChange.reason == ePropChangeReason.GM then
          local item = ItemHelperTool.CreateItemByPropInfo(newProp)
          if item then
            item.num = propChange.delta_num or newProp.num
            table.insert(propsReceived, item)
          end
        elseif propChange.reason == ePropChangeReason.CollectionSkinRename then
          self.Events.evtWeaponSkinRenamed:Invoke(newItem)
        elseif propChange.reason == ePropChangeReason.CollectionSkinPreUnlock and itemMainType == EItemType.WeaponSkin then
          bNeedRefetchCamouflageStatusInfo = true
        end
        table.insert(itemsChanged, newItem)
      elseif propChange.change_type == PropChangeType.Del then
        table.insert(itemsChanged, self:GetCollectionItemById(newProp.id, newProp.gid))
        if ItemHelperTool.IsMysticalSkin(newProp.id) then
          if 1 >= self:GetWeaponSkinInstanceNum(newProp.id) then
            table.insert(addedOrRemovedItems, itemsChanged[#itemsChanged])
          end
        else
          table.insert(addedOrRemovedItems, itemsChanged[#itemsChanged])
        end
        if self._collectionPropRedDots[newProp.id] and self._collectionPropRedDots[newProp.id][newProp.gid] == true and self._collectionItemMap[newProp.id] ~= nil and self._collectionItemMap[newProp.id][newProp.gid] ~= nil then
          table.insert(itemsNeedRemoveReddot, self._collectionItemMap[newProp.id][newProp.gid])
        end
        self:ProcessPbPropChange_Delete(propChange)
        if itemMainType == EItemType.WeaponSkin and itemSubType < 10 then
          local weaponSkinDataTable = WeaponHelperTool.GetWeaponSkinDataTable()
          local bOpenCollection = weaponSkinDataTable:GetRowField(newProp.id, "OpenCollection")
          local ResourceType = weaponSkinDataTable:GetRowField(newProp.id, "ResourceType")
          if bOpenCollection and ResourceType == 1 then
            self._visibleProps[newProp.id] = 0 < self:GetWeaponSkinInstanceNum(newProp.id)
          end
        end
      end
      if propChange.reason == ePropChangeReason.FromMarketSell or propChange.reason == ePropChangeReason.FromMarketBuy or propChange.reason == ePropChangeReason.FromMarketPreBuy then
        bPropsChangedByMarket = true
      end
    end
  end
  self:FilterCollectionItemsWithMode()
  self.Events.evtUpdateCollectionData:Invoke(itemsChanged, addedOrRemovedItems)
  if reachMaxNumPropId ~= nil then
    self.Events.evtCollectionPropReachMaxNum:Invoke(reachMaxNumPropId)
    Facade.ConfigManager:SetUserArray(string.format("%s_CacheCollectionPropReachMaxNum", Facade.ConfigManager:GetString("LastServerKey", "") or "UnkownServerKey"), {
      tonumber(reachMaxNumPropId)
    })
  end
  self.Events.evtCollectionRedDotUpdate:Invoke()
  if 0 < #itemsNeedRemoveReddot then
    self:UpdateRedDot(itemsNeedRemoveReddot)
  end
  if 0 < #propsReceived then
    self.Events.evtReceivedCollectionProps:Invoke(propsReceived)
  end
  if bPropsChangedByMarket == true then
    self.Events.evtPropsChangedByMarket:Invoke(dataChange)
  end
  if bNeedRefetchCamouflageStatusInfo then
    self:FetchCamouflageStatusInfo()
  end
end

-- Original source @CollectionServer.lua, lines 3055-3058.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessPbPropChange_Add]
CollectionServer.ProcessPbPropChange_Add = function(self, propChange)
  self._rightsProps[propChange.prop.id] = nil
  self:CreateCollectionItem(propChange.prop, true)
end

-- Original source @CollectionServer.lua, lines 3060-3062.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessPbPropChange_Modify]
CollectionServer.ProcessPbPropChange_Modify = function(self, propChange, bOwned)
  self:CreateCollectionItem(propChange.prop, bOwned)
end

-- Original source @CollectionServer.lua, lines 3064-3066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessPbPropChange_Delete]
CollectionServer.ProcessPbPropChange_Delete = function(self, propChange)
  self:RemoveCollectionItem(propChange.prop, propChange.reason == ePropChangeReason.CollectionMeleeUppgrade)
end

-- Original source @CollectionServer.lua, lines 3068-3081.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:IsHaveBlueprint]
CollectionServer.IsHaveBlueprint = function(self, weaponID)
  local dataTable = WeaponHelperTool.GetWeaponSkinDataTable()
  local datas = {}
  for key, value in dataTable:LessGCPairs() do
    local id = tonumber(value.BaseWeaponId)
    if id == weaponID and self:IsOwnedWeaponSkin(key) then
      table.insert(datas, key)
    end
  end
  local bContains = 0 < #datas
  return bContains, datas
end

-- Original source @CollectionServer.lua, lines 3088-3102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:SendNickNameAvailable]
CollectionServer.SendNickNameAvailable = function(self, newName)
  if tostring(newName) == "" then
    return
  end

  local function onCSAccountValidateNickRes(res)
    if res and res.result == 0 then
      self.Events.evtNickNameAvailable:Invoke(newName)
    else
      self.Events.evtNickNameAvailable:Invoke()
    end
  end

  local req = pb.CSAccountValidateNickReq:New()
  req.nick = tostring(newName)
  req:Request(onCSAccountValidateNickRes)
end

-- Original source @CollectionServer.lua, lines 3105-3121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:RequestReName]
CollectionServer.RequestReName = function(self, newName)
  if tostring(newName) == "" then
    return
  end

  local function onCSAccountUpdateProfileRes(res)
    if res and res.result == 0 then
      self.used_rename_card = true
      self.rename_cd_time = res.rename_cd_time
      loginfo("rename success return value rename_cd_time = ", res.rename_cd_time)
      self.Events.evtReNickNameSuccess:Invoke()
      Server.TeamServer:SendChangeEquipNtf()
    end
  end

  local req = pb.CSAccountUpdateProfileReq:New()
  req.nickname = tostring(newName)
  req:Request(onCSAccountUpdateProfileRes)
end

-- Original source @CollectionServer.lua, lines 3124-3133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetReNameCardInfo]
CollectionServer.GetReNameCardInfo = function(self)
  if self.used_rename_card ~= nil and self.rename_cd_time ~= nil then
    local list = {
      used_rename_card = self.used_rename_card,
      rename_cd_time = self.rename_cd_time
    }
    return list
  end
  return Server.RoleInfoServer:GetReNameCardInfo()
end

-- Original source @CollectionServer.lua, lines 3136-3149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:CSCollectionAutoDistributionReq]
CollectionServer.CSCollectionAutoDistributionReq = function(self, bForce)
  bForce = setdefault(bForce, false)

  local function onCollectionAutoDistributionRes(res)
    if res and res.result == 0 then
      self._lowRentalNextDistributeTs = res.next_distribute_ts
      self.Events.evtCollectionAutoDistributionReqSucess:Invoke()
    end
  end

  if bForce or self._lowRentalNextDistributeTs < Facade.ClockManager:GetLocalTimestamp() then
    local req = pb.CSCollectionAutoDistributionReq:New()
    req:Request(onCollectionAutoDistributionRes)
  end
end

-- Original source @CollectionServer.lua, lines 3152-3154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetLowRentalNextDistributeTs]
CollectionServer.GetLowRentalNextDistributeTs = function(self)
  return self._lowRentalNextDistributeTs or 0
end

-- Original source @CollectionServer.lua, lines 3157-3159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:SetWeaponSkinsCarring]
CollectionServer.SetWeaponSkinsCarring = function(self, weaponSkinsCarring)
  self._weaponSkinsCarring = weaponSkinsCarring
end

-- Original source @CollectionServer.lua, lines 3162-3179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_ToggleLocalRandomSkinData]
CollectionServer.ToggleLocalRandomSkinData = function(self, weaponId, skinId, skinGid, bAdd)
  if bAdd == true then
    declare_if_nil(self._randomPoolSkins, weaponId, {})
    declare_if_nil(self._randomPoolSkins[weaponId], skinId, {})
    declare_if_nil(self._randomPoolSkins[weaponId], skinId or 0, {})
    declare_if_nil(self._randomPoolSkins[weaponId][skinId or 0], skinGid or 0, true)
  elseif self._randomPoolSkins[weaponId] then
    if self._randomPoolSkins[weaponId][skinId] then
      self._randomPoolSkins[weaponId][skinId][skinGid] = nil
    end
    if table.nums(self._randomPoolSkins[weaponId][skinId]) == 0 then
      self._randomPoolSkins[weaponId][skinId] = nil
    end
    if table.nums(self._randomPoolSkins[weaponId]) == 0 then
      self._randomPoolSkins[weaponId] = nil
    end
  end
end

-- Original source @CollectionServer.lua, lines 3181-3187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_ToggleLocalRandomMeleeSkinData]
CollectionServer.ToggleLocalRandomMeleeSkinData = function(self, skinId, bAdd)
  if bAdd == true then
    declare_if_nil(self._randomPoolMeleeSkins, skinId, true)
  else
    self._randomPoolMeleeSkins[skinId] = nil
  end
end

-- Original source @CollectionServer.lua, lines 3189-3203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessRandSkinPool]
CollectionServer.ProcessRandSkinPool = function(self, randSkinList)
  if randSkinList then
    self._randomPoolSkins = {}
    self._randomSkinPoolsEnabled = {}
    for index, randSkinInfo in ipairs(randSkinList) do
      for index, skinId in ipairs(randSkinInfo.skin_ids) do
        self:_ToggleLocalRandomSkinData(randSkinInfo.weapon_id, skinId, 0, true)
      end
      for index, skinGid in ipairs(randSkinInfo.skin_gids) do
        self:_ToggleLocalRandomSkinData(randSkinInfo.weapon_id, 0, skinGid, true)
      end
      self._randomSkinPoolsEnabled[randSkinInfo.weapon_id] = randSkinInfo.enabled_rand
    end
  end
end

-- Original source @CollectionServer.lua, lines 3205-3214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessRandMeleeSkinPool]
CollectionServer.ProcessRandMeleeSkinPool = function(self, randSkinData)
  if randSkinData then
    self._randomPoolMeleeSkins = {}
    for index, skinId in ipairs(randSkinData.skin_ids) do
      declare_if_nil(self._randomPoolMeleeSkins, skinId, true)
    end
    self._randomMeleeSkinPoolEnabled = randSkinData.enabled_rand
    self._lastRandomMeleeSkinId = randSkinData.last_rand_skin_id
  end
end

-- Original source @CollectionServer.lua, lines 3216-3237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessPropExpireInfo]
CollectionServer.ProcessPropExpireInfo = function(self, expireInfoList, bUpdate)
  if expireInfoList then
    if not bUpdate or bUpdate and not self._propExpireInfoList then
      self._propExpireInfoList = {}
    end
    if bUpdate then
      for propId, expireInfo in pairs(self._propExpireInfoList) do
        expireInfo.expireTime = 0
        expireInfo.num = 0
      end
    end
    for index, expireInfo in ipairs(expireInfoList) do
      self._propExpireInfoList[expireInfo.prop_id] = {}
      for index, timeInfo in ipairs(expireInfo.items) do
        table.insert(self._propExpireInfoList[expireInfo.prop_id], {
          expireTime = timeInfo.expire_time,
          num = timeInfo.num
        })
      end
      table.sort(self._propExpireInfoList[expireInfo.prop_id], function(expireInfoA, expireInfoB)
        return expireInfoA.expireTime < expireInfoB.expireTime
      end)
    end
  end
end

-- Original source @CollectionServer.lua, lines 3239-3246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessSafeBoxSkinInfo]
CollectionServer.ProcessSafeBoxSkinInfo = function(self, safeboxList)
  if safeboxList then
    self._propSafeBoxList = {}
    for _, safeBoxID in ipairs(safeboxList) do
      table.insert(self._propSafeBoxList, safeBoxID)
    end
  end
end

-- Original source @CollectionServer.lua, lines 3248-3250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessSafeBoxEquiped]
CollectionServer.ProcessSafeBoxEquiped = function(self, safeboxInfoEquiped)
  self.safeboxInfoEquiped = safeboxInfoEquiped
end

-- Original source @CollectionServer.lua, lines 3252-3259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:ProcessLuckyChestInfo]
CollectionServer.ProcessLuckyChestInfo = function(self, luckyChestInfo)
  self._luckyChestInfo = {}
  if luckyChestInfo then
    for index, chestInfo in ipairs(luckyChestInfo) do
      declare_if_nil(self._luckyChestInfo, chestInfo.chest_id, chestInfo.remain_spins)
    end
  end
end

-- Original source @CollectionServer.lua, lines 3261-3270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetLuckChestRemainSpinsByChestId]
CollectionServer.GetLuckChestRemainSpinsByChestId = function(self, chestId)
  local minValue = 0
  if self._luckyChestInfo[chestId] and 0 < #self._luckyChestInfo[chestId] then
    minValue = 9
    for index, spinNum in ipairs(self._luckyChestInfo[chestId]) do
      minValue = math.min(minValue, spinNum)
    end
  end
  return minValue
end

-- Original source @CollectionServer.lua, lines 3272-3274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:SetConsumeTicketsShowInfo]
CollectionServer.SetConsumeTicketsShowInfo = function(self, consume_tickets_show_info)
  self.consumeTicketsShowInfo = consume_tickets_show_info
end

-- Original source @CollectionServer.lua, lines 3276-3278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetConsumeTicketsShowInfo]
CollectionServer.GetConsumeTicketsShowInfo = function(self, consume_tickets_show_info)
  return self.consumeTicketsShowInfo
end

-- Original source @CollectionServer.lua, lines 3280-3306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:NeedShowConsumeTickets]
CollectionServer.NeedShowConsumeTickets = function(self, needRefresh)
  if self.consumeTicketsShowInfo == nil then
    loginfo("[CollectionServer] NeedShowConsumeTickets self.consumeTicketsShowInfo is nil")
    return false
  end
  if self.consumeTicketsShowInfo.prop_id and self.consumeTicketsShowInfo.prop_id == Server.StoreServer:GetTimeLimitComsumeCouponId() then
    local remainOnlineTime = Facade.ClockManager:GetLocalTimestamp() - tonumber(self.consumeTicketsShowInfo.start_time)
    local remainOfflineTime = Facade.ClockManager:GetLocalTimestamp() - tonumber(self.consumeTicketsShowInfo.end_time)
    loginfo("[CollectionServer] NeedShowConsumeTickets remainOfflineTime:", remainOfflineTime, "remainOnlineTime:", remainOnlineTime, "prop_id", self.consumeTicketsShowInfo.prop_id)
    if remainOfflineTime < 0 and 0 < remainOnlineTime then
      if needRefresh == true then
        if self.ConsumeTicketsRefreshTimer then
          Timer.CancelDelay(self.ConsumeTicketsRefreshTimer)
          self.ConsumeTicketsRefreshTimer = nil
        end
        self.ConsumeTicketsRefreshTimer = Timer.DelayCall(-remainOfflineTime + 1, function()
          loginfo("[CollectionServer] NeedShowConsumeTickets refresh")
          Server.StoreServer.Events.evtStoreComsumeTicketsRefreshed:Invoke()
        end)
      end
      loginfo("[CollectionServer] NeedShowConsumeTickets true")
      return true
    end
  end
  loginfo("[CollectionServer] NeedShowConsumeTickets false")
  return false
end

-- Original source @CollectionServer.lua, lines 3308-3312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:RemoveExpiredPropLocally]
CollectionServer.RemoveExpiredPropLocally = function(self, item, bNeedEvent)
  self:RemoveCollectionItem(item:GetRawPropInfo())
  self:FilterCollectionItemsWithMode()
  self.Events.evtUpdateCollectionData:Invoke({item}, {item})
end

-- Original source @CollectionServer.lua, lines 3315-3346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:FetchGameItemConfig]
CollectionServer.FetchGameItemConfig = function(self)
  local req = pb.CSShopGetGameItemConfigReq:New()

  local function fOnCSShopGetGameItemConfigRes(res)
    if res.descs and #res.descs > 0 then
      local collectionItem
      for index, itemInfo in ipairs(res.descs) do
        self._gameItemConfigMap[itemInfo.item_id] = {
          ID = itemInfo.item_id,
          Name = itemInfo.Name,
          Description = itemInfo.Description,
          Quality = itemInfo.Quality,
          RecyclePrice = itemInfo.RecyclePrice,
          InitialGuidePrice = itemInfo.InitialGuidePrice,
          MallRecyclePrice = itemInfo.MallRecyclePrice,
          ZeroDurabilityRecyclePrice = itemInfo.ZeroDurabilityRecyclePrice,
          ZeroDurabilityMallRecyclePrice = itemInfo.ZeroDurabilityMallRecyclePrice
        }
        logerror("[jackalshen] FetchGameItemConfig iteminfo Name =" .. tostring(self._gameItemConfigMap[itemInfo.item_id].Name))
        logerror("[jackalshen] FetchGameItemConfig iteminfo Description =" .. tostring(self._gameItemConfigMap[itemInfo.item_id].Description))
        collectionItem = self:GetCollectionItemById(itemInfo.item_id)
        if collectionItem then
          collectionItem.name = itemInfo.Name
          collectionItem.description = itemInfo.Description
          collectionItem.quality = itemInfo.Quality
        end
      end
    end
    self.Events.evtFetchGameItemInfo:Invoke()
  end

  self._gameItemConfigMap = {}
  req:Request(fOnCSShopGetGameItemConfigRes, {bEnableHighFrequency = true})
end

-- Original source @CollectionServer.lua, lines 3348-3350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetGameItemConfigById]
CollectionServer.GetGameItemConfigById = function(self, itemId)
  return self._gameItemConfigMap[itemId]
end

-- Original source @CollectionServer.lua, lines 3352-3354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:GetAllGameItemConfig]
CollectionServer.GetAllGameItemConfig = function(self)
  return self._gameItemConfigMap
end

-- Original source @CollectionServer.lua, lines 3356-3359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:_OnCultureChanged]
CollectionServer.OnCultureChanged = function(self)
  logerror("[jackalshen] _OnCultureChanged")
  self:FetchGameItemConfig()
end

-- Original source @CollectionServer.lua, lines 3362-3372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:EquipSafeBoxSkin]
CollectionServer.EquipSafeBoxSkin = function(self, skinId)
  local req = pb.CSCollectionSafeboxSkinEquipReq:New()

  local function fOnCollectionSafeboxSkinEquipRes(res)
    if res.result == 0 then
      self.safeboxInfoEquiped = skinId
      self.Events.evtEquipSafeBoxSkin:Invoke()
    end
  end

  req.safebox_skin_id = skinId
  req:Request(fOnCollectionSafeboxSkinEquipRes)
end

-- Original source @CollectionServer.lua, lines 3375-3385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:EquipDeathBoxSkin]
CollectionServer.EquipDeathBoxSkin = function(self, skinId)
  local req = pb.CSCollectionKillBoxSkinEquipReq:New()

  local function fOnCSCollectionKillBoxSkinEquipRes(res)
    if res.result == 0 then
      self._equippedDeathBoxSkinId = skinId
      self.Events.evtEquippedSkin:Invoke(skinId)
    end
  end

  req.killbox_skin_id = skinId
  req:Request(fOnCSCollectionKillBoxSkinEquipRes)
end

-- Original source @CollectionServer.lua, lines 3388-3416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:RequestOpenHongbao2026]
CollectionServer.RequestOpenHongbao2026 = function(self, hongbaoGIDs)
  local req = pb.CSDepositOpenHongbao2026Req:New()
  req.hongbao_gid_list = hongbaoGIDs

  local function fOnCSDepositOpenHongbao2026Res(res)
    if res.result ~= 0 then
      local bError = true
      if res.result == Err.DepositDisableOpenHongbao then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.DisableOpenHongbaoTips)
      else
        Facade.ProtoManager:ManuelHandleErrCode(res)
      end
      local bShow = bError and not VersionUtil.IsShipping()
      if bShow then
        local text = "CollectionServer CSDepositOpenHongbao2026Req Faild:"
        if res.errmsg then
          text = text .. res.errmsg
          logerror(text)
        end
      end
    end
    self.Events.evtCollectionOpenHongbao2026ReqSucess:Invoke(res)
  end

  req:Request(fOnCSDepositOpenHongbao2026Res, {bShowErrTip = false})
end

-- Original source @CollectionServer.lua, lines 3419-3427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:LuckyChestUpgradeReq]
CollectionServer.LuckyChestUpgradeReq = function(self, luckyChestID, remainTimes, callback)
  local req = pb.CSCollectionSOLChallengeLuckyChestUpgradeReq:New()
  req.src_chest_id = luckyChestID
  req.src_remain_spin = remainTimes
  req:Request(function(res)
    if isvalid(callback) then
      callback(res)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @CollectionServer.lua, lines 3429-3443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionServer][string:OpenLuckyChestReq]
CollectionServer.OpenLuckyChestReq = function(self, luckyChestID, needUpgrade, callback)
  local req = pb.CSOpenBoxReq:New()
  req.box_list = {}
  local lotteryBoxData = pb.LotteryBoxData:New()
  local itemConfig = ItemConfigTool.GetItemConfigById(luckyChestID)
  lotteryBoxData.box_id = itemConfig and itemConfig.ConnectedPool or 0
  lotteryBoxData.num = 1
  lotteryBoxData.opened_prop_id = luckyChestID
  lotteryBoxData.opened_prop_num = 1
  table.insert(req.box_list, lotteryBoxData)
  req.need_upgrade = needUpgrade
  req:Request(function(res)
    if isvalid(callback) then
      callback(res)
    end
  end, {bEnableHighFrequency = true})
end

return CollectionServer
