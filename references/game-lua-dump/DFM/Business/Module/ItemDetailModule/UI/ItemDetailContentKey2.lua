-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2
-- Debug sources: @ItemDetailContentKey2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentKey2 = {}

-- Original source @ItemDetailContentKey2.lua, lines 19-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:Ctor]
ItemDetailContentKey2.Ctor = function(self)
  self._itemInfo = nil
  self._keyLevelName = nil
  self._wtKeyProcess = self:Wnd("wKeyProcess", UIWidgetBase)
  self._wtUsageTimeText = self:Wnd("wUsageTimeText", UITextBlock)
  self._wtUsageTimeText1 = self:Wnd("wUsageTimeText_1", UITextBlock)
  self._wtUsageLocationText = self:Wnd("wUsageLocationText", UITextBlock)
  self._wtCheckbox = self:Wnd("wtCommonCheckInstruction", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtCheckbox:Event("OnCheckedHovered", self.OnBtnTipsHoverd, self)
    self._wtCheckbox:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtCheckbox:Event("OnUncheckedHovered", self.OnBtnTipsHoverd, self)
    self._wtCheckbox:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtCheckbox:Event("OnCheckStateChanged", self.OnBtnTipsClicked, self)
  end
  self._TipConfig = {
    Title = ItemDetailConfig.Loc.durability,
    TitleIconPath = nil,
    Texts = {
      ItemDetailConfig.Loc.keyHint
    }
  }
  self.bShowBtn = false
  self.btnTypeCfg = {}
end

-- Original source @ItemDetailContentKey2.lua, lines 52-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:OnBtnTipsHoverd]
ItemDetailContentKey2.OnBtnTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsCfg(self._TipConfig, self._wtCheckbox, self._wtKeyProcess, true, nil, nil, 40)
end

-- Original source @ItemDetailContentKey2.lua, lines 57-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:OnBtnTipsClicked]
ItemDetailContentKey2.OnBtnTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsCfg(self._TipConfig, self._wtCheckbox, self._wtKeyProcess, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentKey2.lua, lines 65-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:OnBtnTipsUnhoverd]
ItemDetailContentKey2.OnBtnTipsUnhoverd = function(self, bChecked)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailContentKey2.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:OnClose]
ItemDetailContentKey2.OnClose = function(self)
  UDFMGameHudDelegates.Get(GetGameInstance()).OnTrackMapTargetSucceed:Remove(self._OnKeyTrackSucceed, self)
end

-- Original source @ItemDetailContentKey2.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:OnShow]
ItemDetailContentKey2.OnShow = function(self)
  UDFMGameHudDelegates.Get(GetGameInstance()).OnTrackMapTargetSucceed:Add(self._OnKeyTrackSucceed, self)
end

-- Original source @ItemDetailContentKey2.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:SetKeyDurabilityVisible]
ItemDetailContentKey2.SetKeyDurabilityVisible = function(self, bVisible)
  self._wtKeyProcess:SetVisibility(bVisible and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
end

-- Original source @ItemDetailContentKey2.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:_Reset]
ItemDetailContentKey2.Reset = function(self)
  self._wtKeyProcess:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ItemDetailContentKey2.lua, lines 89-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:SetItem]
ItemDetailContentKey2.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self.bShowBtn = false
  self:_Reset()
  self:_SetKeyDetail()
end

-- Original source @ItemDetailContentKey2.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:_SetBtnIsCheck]
ItemDetailContentKey2.SetBtnIsCheck = function(self, bChecked)
  self._bSelect = bChecked
end

-- Original source @ItemDetailContentKey2.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:_GetBtnIsCheck]
ItemDetailContentKey2.GetBtnIsCheck = function(self)
  return self._bSelect
end

-- Original source @ItemDetailContentKey2.lua, lines 105-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:_SetKeyDetail]
ItemDetailContentKey2.SetKeyDetail = function(self)
  local keyInfoData = self:_GetKeyInfoData(self._itemInfo.id)
  if not keyInfoData then
    return
  end
  if keyInfoData.Durability == 0 then
    self:_SetProcess(nil, nil, self._wtUsageTimeText, self._wtKeyProcess:Wnd("wProgressBar", UIProgressBar))
  else
    local curDurability = 0
    local maxDurability = 0
    if Facade.GameFlowManager:CheckIsInFrontEnd() or Module.Inventory:CheckRunWarehouseLogic() then
      local itemFeature = self._itemInfo:GetFeature()
      if itemFeature and itemFeature.GetDurabilityCurValue then
        curDurability, maxDurability = itemFeature:GetDurabilityValue()
      end
    else
      local itemFeature = self._itemInfo:GetFeature()
      if itemFeature and itemFeature.GetDurabilityCurValue then
        curDurability, maxDurability = itemFeature:GetDurabilityValue()
      end
    end
    curDurability = tostring(curDurability):gsub("%.0*$", "")
    maxDurability = tostring(maxDurability):gsub("%.0*$", "")
    self:_SetProcess(curDurability, maxDurability, self._wtUsageTimeText, self._wtKeyProcess:Wnd("wProgressBar", UIProgressBar))
    self._wtUsageTimeText:SetText(curDurability)
    self._wtUsageTimeText1:SetText("/" .. maxDurability)
  end
  self._wtUsageLocationText:SetText(StringUtil.Key2StrFormat(ItemDetailConfig.Loc.KeyInfo, {
    MapName = keyInfoData.MapName,
    MapArea = keyInfoData.Area
  }))
  if Facade.GameFlowManager:CheckIsInFrontEnd() or Module.Inventory:CheckRunWarehouseLogic() then
    UMapInfoSystem:GetMapInfoConfig("")
    if not ItemOperaTool.CheckRunSolChallengeMode() then
      self.bShowBtn = true
      self.btnTypeCfg = {
        fOnClickWithSelf = CreateCallBack(self._OnKeyMapBtnClicked, self),
        txt = ItemDetailConfig.Loc.UsePlace,
        pcRightIcon = ItemDetailConfig.pcRightIconList.PlaceOfUse,
        btnType = ItemDetailConfig.ItemBtnKey.KeyPlaceOfUse
      }
    end
    self:_InitDoorData_FrontEnd()
  else
    self:_InitDoorData()
  end
end

-- Original source @ItemDetailContentKey2.lua, lines 170-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:_InitDoorData_FrontEnd]
ItemDetailContentKey2.InitDoorData_FrontEnd = function(self)
  self.doorLocation = nil
  self.doorName = nil
  local keyInfoData = self:_GetKeyInfoData(self._itemInfo.id)
  if not keyInfoData then
    return
  end
  local keyLevelName = keyInfoData.MapLevelStr
  if keyLevelName == "" then
    logerror("ruochen: no map for selected key")
    return
  end
  self._keyLevelName = keyLevelName
  local doorDataTable = Facade.TableManager:GetTable("DoorDatabase_" .. keyLevelName)
  if not doorDataTable then
    logerror("ruochen: no door datatable for selected key")
    return
  end
  for _, doorCfg in pairs(doorDataTable) do
    local doorKeyIdSet = doorCfg.KeyId
    for _, KeyId in pairs(doorKeyIdSet) do
      if KeyId == tostring(self._itemInfo.id) then
        self.doorLocation = doorCfg.Location
        self.doorName = KeyId
        break
      end
    end
  end
end

-- Original source @ItemDetailContentKey2.lua, lines 212-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:_InitDoorData]
ItemDetailContentKey2.InitDoorData = function(self)
  local KeyId = self._itemInfo.id
  self.doorLocation = nil
  self.doorName = nil
  local keyInfoData = self:_GetKeyInfoData(KeyId)
  if not keyInfoData then
    return
  end
  local getSucced = false
  local MapDoorInfo
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if gameState then
    local interactSystem = UE.GameplayBlueprintHelper.FindComponentByClass(gameState, UE.InteractSystem)
    if interactSystem then
      getSucced, MapDoorInfo = interactSystem:GetBigMapDoorInfoByKeyId(KeyId, MapDoorInfo)
      if getSucced == true then
        self.doorLocation = MapDoorInfo.DoorLoc
        self.doorName = KeyId
      else
      end
    end
  end
  local playerState = Facade.GameFlowManager:GetPlayerState()
  local mapInfoComp = UE.GameplayBlueprintHelper.FindComponentByClass(playerState, UE.MapInfoComponent)
  if mapInfoComp and self.doorName then
    local bKeyIsTracked = mapInfoComp:IsDoorTracked(self.doorName)
  else
  end
end

-- Original source @ItemDetailContentKey2.lua, lines 254-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:_OnKeyTrackSucceed]
ItemDetailContentKey2.OnKeyTrackSucceed = function(self, SignType, DoorName, bSucceed)
  if DoorName == self.doorName and SignType == 4 then
    if bSucceed then
      Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.completeTracking)
      loginfo("ruochen door track")
    else
      logerror("ruochen door untrack")
    end
  end
end

-- Original source @ItemDetailContentKey2.lua, lines 267-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:_GetKeyInfoData]
ItemDetailContentKey2.GetKeyInfoData = function(self, itemId)
  if Module.ItemDetail.Config.KeyInfoConfig == nil then
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errKeyInfoConfigFail)
    return
  end
  local keyInfoData = Module.ItemDetail.Config.KeyInfoConfig[tostring(itemId)]
  if keyInfoData then
    return keyInfoData
  else
  end
end

-- Original source @ItemDetailContentKey2.lua, lines 281-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:_OnKeyMapBtnClicked]
ItemDetailContentKey2.OnKeyMapBtnClicked = function(self)
  local KeyId = self._itemInfo.id
  local MapInfoSystem = UMapInfoSystem.GetInst(GetGameInstance())
  if not MapInfoSystem then
    logerror("not MapInfoSystem!")
    return
  end
  local keyInfoData = self:_GetKeyInfoData(KeyId)
  if not keyInfoData then
    logerror("not keyInfoData! KeyId: ", KeyId)
    return
  end
  local bIsFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd() or Module.Inventory:CheckRunWarehouseLogic()
  if bIsFrontEnd then
    local MapInfoTab = Module.ArmedForce.Config.mapInfoTable
    if not MapInfoTab then
      Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errMapInfoConfigNotFound)
      return
    end
    local keyMapInfo = MapInfoTab[self._keyLevelName]
    if not keyMapInfo then
      Module.CommonTips:ShowSimpleTip(string.format(Module.ItemDetail.Config.Loc.errKeyInMapInfoNotFound, keyInfoData.MapName))
      return
    end
    if not self.doorLocation or not self.doorName then
      Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errKeyToDoorInfoNotFound)
      return
    end
    local keyMapInfoConfig = Facade.TableManager:GetRowByKey("MapInfo_FrontEnd", self._keyLevelName)
    if not keyMapInfoConfig then
      Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.downLoadMapHit)
      logerror("not keyMapInfoConfig! keyLevelName: ", self._keyLevelName)
      return
    end
    local PkgName = FLuaHelper.SoftObjectPtrToString(keyMapInfoConfig.BaseMap)
    if not ULuaSubsystem:CheckPathValid(PkgName) then
      Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.downLoadMapHit)
      logerror("not CheckPathValid! keyLevelName: ", self._keyLevelName)
      return
    end
    
    local function OnCreatePanelFinished(keyMapInst)
      local MapPath = FLuaHelper.SoftObjectPtrToString(keyMapInfoConfig.BaseMap)
      keyMapInst:InitMapPanel(MapPath, keyMapInfoConfig.WorldExtent, keyMapInfoConfig.WorldCenter, keyMapInfoConfig.RotationType, self.doorLocation, self._itemInfo.name, keyInfoData.MapName)
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.KeyInMapPanel, OnCreatePanelFinished)
    return true
  else
    if not self.doorLocation or not self.doorName then
      Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errKeyToDoorInfoNotFound)
      return
    end
    local playerState = Facade.GameFlowManager:GetPlayerState()
    local mapInfoComp = UE.GameplayBlueprintHelper.FindComponentByClass(playerState, UE.MapInfoComponent)
    if mapInfoComp then
      local bKeyIsTracked = mapInfoComp:IsDoorTracked(self.doorName)
      loginfo("ruochen find mapinfo component", bKeyIsTracked, self.doorName)
      UDFMGameplayDelegates.Get(GetGameInstance()):TryMarkMapFromLua(self.doorName, self.doorLocation, not bKeyIsTracked)
      return true
    else
      logerror("ruochen can't find mapinfo component")
    end
  end
end

-- Original source @ItemDetailContentKey2.lua, lines 380-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:OnTrackStateChanged]
ItemDetailContentKey2.OnTrackStateChanged = function(self, IsChecked)
  local bIsFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if IsChecked then
    if not bIsFrontEnd then
      if self.doorName then
        loginfo("ruochen ontracking")
        UDFMGameplayDelegates.Get(GetGameInstance()):TryMarkMapFromLua(self.doorName, self.doorLocation, true)
        Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.startTracking)
      else
        Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.keyTrackingFailed)
      end
    end
  elseif not bIsFrontEnd and self.doorName then
    loginfo("ruochen door untracking")
    UDFMGameplayDelegates.Get(GetGameInstance()):TryMarkMapFromLua(self.doorName, self.doorLocation, false)
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.doorMarkTracking)
  end
end

-- Original source @ItemDetailContentKey2.lua, lines 425-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKey2][string:PlayInAnim]
ItemDetailContentKey2.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.WBP_ContentKey_in)
end

return ItemDetailContentKey2
