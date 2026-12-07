-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ArmedForceServer
-- Debug sources: @ArmedForceServer_SOLLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedForceServer = {}

-- Original source @ArmedForceServer_SOLLogic.lua, lines 50-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:FetchSOLArmedForcePreset]
ArmedForceServer.FetchSOLArmedForcePreset = function(self)
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 67-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetDefaultChestHangingId]
ArmedForceServer.GetDefaultChestHangingId = function(self)
  return -1
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetStyleRecord]
ArmedForceServer.GetStyleRecord = function(self)
  return self._styleRecord
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:CheckIsDefaultState]
ArmedForceServer.CheckIsDefaultState = function(self)
  return self._styleRecord == 0
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 90-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:SetStyleRecord]
ArmedForceServer.SetStyleRecord = function(self, planLevel)
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetOutfitCheckItems]
ArmedForceServer.GetOutfitCheckItems = function(self)
  return self._outfitCheckItems
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 109-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:SetOutfitSlotMap2Values]
ArmedForceServer.SetOutfitSlotMap2Values = function(self)
  self._mapSlotType2outfitValues = {}
  local checkSlots = self:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.MainCheckBoxPanel)
  local checkSlotList = {
    ESlotType.MainWeaponLeft,
    ESlotType.MeleeWeapon,
    ESlotType.BreastPlate,
    ESlotType.Helmet,
    ESlotType.Bag,
    ESlotType.Medicine
  }
  for _, slotType in pairs(checkSlotList) do
    self._mapSlotType2outfitValues[slotType] = {}
    if table.contains(checkSlots, slotType) then
      self._mapSlotType2outfitValues[slotType].should_check = true
      if slotType == ESlotType.BreastPlate then
        self._mapSlotType2outfitValues[slotType].durability_threshold = self:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.BreastPlateSliderPanel)[1]
      elseif slotType == ESlotType.Helmet then
        self._mapSlotType2outfitValues[slotType].durability_threshold = self:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.HelmetSliderPanel)[1]
      elseif slotType == ESlotType.Bag then
        self._mapSlotType2outfitValues[slotType].total_volume_threshold = self:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.BagSliderPanel)[1]
      elseif slotType == ESlotType.Medicine then
        self._mapSlotType2outfitValues[slotType].healingAmount = self:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.MedicineSliderPanel)[1]
        self._mapSlotType2outfitValues[slotType].clearDebuf = self:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.DeBufCheckBoxPanel)
      end
    else
      self._mapSlotType2outfitValues[slotType].should_check = false
    end
  end
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetOutfitSlotMap2Values]
ArmedForceServer.GetOutfitSlotMap2Values = function(self, slotType)
  return self._mapSlotType2outfitValues[slotType]
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 145-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetOutfitCheckValuesByPanelType]
ArmedForceServer.GetOutfitCheckValuesByPanelType = function(self, panelType)
  for _, checkInfo in pairs(self._outfitCheckItems.check_entries) do
    if checkInfo.panel_type == panelType then
      if #checkInfo.values > 0 then
        return checkInfo.values
      elseif panelType == EEquipmentPanelType.DeBufCheckBoxPanel then
        return checkInfo.values
      else
        table.insert(checkInfo.values, 0)
        return checkInfo.values
      end
    end
  end
  logerror("ArmedForceServer:GetOutfitCheckValuesByPanelType Not Found panelType:", panelType)
  return {0}
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 165-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetOutfitSlotByPanelType]
ArmedForceServer.GetOutfitSlotByPanelType = function(self, slotType)
  for _, checkInfo in pairs(self._outfitCheckItems.check_entries) do
    if checkInfo.panel_type == slotType then
      if #checkInfo.values > 1 then
        return checkInfo.values
      else
        return {0}
      end
    end
  end
  return {0}
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 194-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:SendArmedForceReportOutfitReq]
ArmedForceServer.SendArmedForceReportOutfitReq = function(self)
  local req = pb.CSArmedForceReportOutfitReq:New()

  local function fOnArmedForceReportOutfitRes(res)
    if res.result == 0 then
      loginfo("[ ArmedForce SOL ]----------------------- Success!")
    else
      loginfo("[ ArmedForce SOL ]----------------------- Fail!")
    end
  end

  req.mode = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and GameMode.MODE_ROLL or GameMode.MODE_SOL
  req:Request(fOnArmedForceReportOutfitRes)
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 210-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ReqGetSolRoomTeam]
ArmedForceServer.ReqGetSolRoomTeam = function(self, dsRoomId, fCallback)
  logwarning("ArmedForceServer:ReqGetSolRoomTeam", dsRoomId)
  local req = pb.CSMatchRoomGetSolRoomTeamTReq:New()
  req.room_id = dsRoomId
  req:Request(fCallback, {bEnableHighFrequency = true})
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 217-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ReqSetSolRoomHero]
ArmedForceServer.ReqSetSolRoomHero = function(self, dsRoomId, heroId, fCallback)
  logwarning("ArmedForceServer:ReqSetSolRoomHero", "dsRoomId", dsRoomId, "heroId", heroId)
  local req = pb.CSMatchRoomSetSolRoomHeroTReq:New()
  req.room_id = dsRoomId
  req.hero_id = heroId
  req:Request(fCallback, {bEnableHighFrequency = true})
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 226-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ReqSetSolRoomHeroAuto]
ArmedForceServer.ReqSetSolRoomHeroAuto = function(self, dsRoomId, fCallback)
  logwarning("ArmedForceServer:ReqSetSolRoomHeroAuto", "dsRoomId", dsRoomId)
  local req = pb.CSMatchRoomSetSolRoomHeroTReq:New()
  req.room_id = dsRoomId
  req.hero_id = 0
  req.random_hero = true
  req:Request(fCallback, {bEnableHighFrequency = true})
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 235-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ReqSolReady]
ArmedForceServer.ReqSolReady = function(self, dsRoomId)
  logwarning("ArmedForceServer:ReqSolReady", dsRoomId)
  local req = pb.CSMatchRoomSolReadyTReq:New()
  req.room_id = dsRoomId
  req:Request()
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 242-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ReqGetHeroBlockConfig]
ArmedForceServer.ReqGetHeroBlockConfig = function(self)
  logwarning("ArmedForceServer:ReqGetHeroBlockConfig")

  local function fOnGetHeroConfig(res)
    logwarning("ArmedForceServer:ReqGetHeroBlockConfig res", res.result)
    if res.result == 0 and res.new_hero_block_sign ~= self._heroBlockSign then
      self._heroBlockSign = res.new_hero_block_sign
      self._blockConfig = res.block_config
    end
  end

  local req = pb.CSHeroGetConfigReq:New()
  req.hero_block_sign = self._heroBlockSign or ""
  req:Request(fOnGetHeroConfig)
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 258-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetHeroBlockConfig]
ArmedForceServer.GetHeroBlockConfig = function(self)
  loginfo("ArmedForceServer:GetHeroBlockConfig")
  return self._blockConfig
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 263-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ReqDepositAssemblySyncBodyContainer]
ArmedForceServer.ReqDepositAssemblySyncBodyContainer = function(self, inSnapshots, fCallback)
  local function fOnDepositAssemblySyncBodyContainerRes(res)
    if res.result == 0 then
      loginfo("[ ArmedForce SOL ]------------------------CSDepositAssemblySyncBodyContainerReq Success!!!")
    else
      Facade.ProtoManager:ManuelHandleErrCode(res)
      loginfo("[ ArmedForce SOL ]------------------------Can not CSDepositAssemblySyncBodyContainerReq")
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    req = pb.CSRollDepositAssemblySyncBodyContainerReq:New()
  else
    req = pb.CSDepositAssemblySyncBodyContainerReq:New()
  end
  req.snapshots = inSnapshots
  req:Request(fOnDepositAssemblySyncBodyContainerRes, {bEnableHighFrequency = true})
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 304-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ReqArmedForceGetRental]
ArmedForceServer.ReqArmedForceGetRental = function(self, consumableId, bTimeIsUp, fCallback, weapon_bullet_id, equip_item_id)
  bTimeIsUp = setdefault(bTimeIsUp, false)

  local function fOnArmedForceGetRentalRes(res)
    if res.result == 0 then
      self._curRentalInfo.nextRefreshTime = res.next_refresh_ts
      res.current_plan.weapon_bullet_id = weapon_bullet_id
      res.current_plan.equip_item_id = equip_item_id
      self:SetCurRentalPlan(self:TransformRentalData(res.current_plan), true)
      self._curRentalInfo.rentalDatas[consumableId] = {}
      for _, rentalData in ipairs(res.rental_data_detail) do
        local consumable_id = rentalData.consumable_id
        local type_id = rentalData.type_id
        local isSpecial = self:CheckIsSpecialVouchersByGroupId(weapon_bullet_id, equip_item_id)
        if isSpecial then
          type_id = 10000 * weapon_bullet_id + equip_item_id
        end
        rentalData.weapon_bullet_id = weapon_bullet_id
        rentalData.equip_item_id = equip_item_id
        local data = self:TransformRentalData(rentalData)
        if data then
          data.weapon_bullet_id = weapon_bullet_id
          data.equip_item_id = equip_item_id
          self._curRentalInfo.rentalDatas[consumable_id][type_id] = data
        end
      end
      self.Events.evtArmedForceGetRentalFinished:Invoke(bTimeIsUp)
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSArmedForceGetRentalReq:New()
  req.consumable_id = tonumber(consumableId)
  weapon_bullet_id = weapon_bullet_id or 0
  equip_item_id = equip_item_id or 0
  if weapon_bullet_id ~= 0 or equip_item_id ~= 0 then
    loginfo("ArmedForceServer:ReqArmedForceGetRental ==> 猛攻定制券请求，weapon_bullet_id:", weapon_bullet_id, "equip_item_id:", equip_item_id)
    req.coupon_type = PropType.PROP_TYPE_CUSTOMIZE_EQUIPMENT_RENTAL
  else
    req.coupon_type = PropType.PROP_TYPE_COMMON_EQUIPMENT_RENTAL
  end
  req.weapon_bullet_id = weapon_bullet_id
  req.equip_item_id = equip_item_id
  req:Request(fOnArmedForceGetRentalRes, {bEnableHighFrequency = true})
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 353-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:TransformRentalData]
ArmedForceServer.TransformRentalData = function(self, rentalData)
  if self:CheckIsSpecialVouchersByGroupId(rentalData.weapon_bullet_id, rentalData.equip_item_id) then
    if rentalData.weapon_bullet_id and rentalData.equip_item_id then
      rentalData.type_id = 10000 * rentalData.weapon_bullet_id + rentalData.equip_item_id
    else
      logerror("ArmedForceServer:TransformRentalData ==> 猛攻定制券请求，consumable_id: ", rentalData.consumable_id, "weapon_bullet_id: nil or equip_item_id: nil")
    end
  end
  if rentalData and rentalData.consumable_id > 0 and rentalData.type_id > 0 then
    if self:CheckIsSpecialVouchersByGroupId(rentalData.weapon_bullet_id, rentalData.equip_item_id) then
      local matchModeId = self:GetMatchModeID(rentalData.consumable_id, rentalData.weapon_bullet_id, rentalData.equip_item_id)
      if matchModeId then
        rentalData.preset_title = Module.Activity:HavvkDesignLogic_GetOperationNameDescByid(matchModeId, rentalData.weapon_bullet_id, rentalData.equip_item_id)
      end
      if rentalData.preset_title == nil or rentalData.preset_title == "" then
        rentalData.preset_title = LocalizeTool.GetTransStr(rentalData.preset_title)
      end
    else
      rentalData.preset_title = LocalizeTool.GetTransStr(rentalData.preset_title)
    end
    rentalData.itemDataList = {}
    for index, detail in ipairs(rentalData.details) do
      local position = detail.position
      local id = detail.item_id
      local num = detail.item_num
      declare_if_nil(rentalData.itemDataList, position, {})
      table.insert(rentalData.itemDataList[position], {
        id = id,
        num = num,
        position = position,
        index = index
      })
    end
    return rentalData
  else
    return nil
  end
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 399-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:CheckIsSpecialVouchersByGroupId]
ArmedForceServer.CheckIsSpecialVouchersByGroupId = function(self, weapon_bullet_id, equip_item_id)
  if weapon_bullet_id ~= nil and 0 < weapon_bullet_id or equip_item_id ~= nil and 0 < equip_item_id then
    return true
  end
  return false
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 406-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:CheckIsSpecialVouchersByConsumableId]
ArmedForceServer.CheckIsSpecialVouchersByConsumableId = function(self, comsumableId)
  local tbl = Facade.TableManager:GetTable("GeneratedEquipmentPresetData")
  if not tbl then
    return nil
  end
  local row = tbl:GetRowByColumn("ConsumableID", tonumber(comsumableId))
  return row ~= nil
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 416-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetMatchModeID]
ArmedForceServer.GetMatchModeID = function(self, comsumableId, weapon_bullet_id, equip_item_id)
  local tbl = Facade.TableManager:GetTable("GeneratedEquipmentPresetData")
  if not tbl then
    return nil
  end
  for k, v in tbl:LessGCPairs() do
    if v.ConsumableID == comsumableId and v.WeaponBulletGroupID == weapon_bullet_id and v.EquipItemGroupID == equip_item_id then
      return v.MatchModeID
    end
  end
  return nil
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 430-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetCurRentalInfo]
ArmedForceServer.GetCurRentalInfo = function(self)
  return self._curRentalInfo
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 435-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:SetCurRentalPlan]
ArmedForceServer.SetCurRentalPlan = function(self, rentalPlan, bFromQuery)
  local bChanged = self:InspectionCurRentalPlan(rentalPlan)
  self._curRentalInfo.curRentalPlan = rentalPlan
  if bChanged then
    self._bRentalStatus = self._curRentalInfo.curRentalPlan and self._curRentalInfo.curRentalPlan.consumable_id > 0 and 0 < self._curRentalInfo.curRentalPlan.type_id and true or false
    local curSlotGroupId = self:GetCurSlotGroupId()
    if curSlotGroupId == ESlotGroup.Player or curSlotGroupId == ESlotGroup.MainRental then
      self:SetCurSlotGroupId(self._bRentalStatus and ESlotGroup.MainRental or ESlotGroup.Player)
    end
    self.Events.evtArmedForceRentalStatusChanged:Invoke(self._bRentalStatus)
    Server.TeamServer:SendChangeEquipNtf()
    if not bFromQuery then
      self:RentalApplyProcess(rentalPlan)
    end
  end
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 455-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:InspectionCurRentalPlan]
ArmedForceServer.InspectionCurRentalPlan = function(self, rentalPlan)
  local curRentalPlan = self._curRentalInfo.curRentalPlan
  if not rentalPlan and curRentalPlan or rentalPlan and not curRentalPlan then
    return true
  end
  if curRentalPlan and rentalPlan then
    if curRentalPlan.consumable_id ~= rentalPlan.consumable_id or curRentalPlan.type_id ~= rentalPlan.type_id or curRentalPlan.preset_id ~= rentalPlan.preset_id then
      return true
    end
    if #curRentalPlan ~= #rentalPlan then
      return true
    end
    for pos, curData in pairs(curRentalPlan.itemDataList) do
      local data = rentalPlan.itemDataList[pos]
      if data then
        if data.id ~= curData.id or data.num ~= curData.num then
          return true
        end
      else
        return true
      end
    end
  end
  return false
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 483-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:CheckIsRentalStatus]
ArmedForceServer.CheckIsRentalStatus = function(self)
  return self._bRentalStatus
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 490-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:CheckIsModeForbidEquipmentRental]
ArmedForceServer.CheckIsModeForbidEquipmentRental = function(self)
  local bInSOLChallenge = Module.LobbySOLChallenge and Module.LobbySOLChallenge:CheckInSOLChallengeMode() or false
  local bInArena = Server.GameModeServer and Server.GameModeServer.IsArena and Server.GameModeServer:IsArena() or false
  local bInPeakRank = Server.GameModeServer and Server.GameModeServer:CheckMatchModeIsPeakRank() or false
  return bInSOLChallenge or bInArena or bInPeakRank
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 497-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:CheckRentalDataUsed]
ArmedForceServer.CheckRentalDataUsed = function(self, rentalData)
  if self._bRentalStatus then
    if self:CheckIsSpecialVouchersByGroupId(rentalData.weapon_bullet_id, rentalData.equip_item_id) then
      if self._curRentalInfo.curRentalPlan and self._curRentalInfo.curRentalPlan.consumable_id == rentalData.consumable_id and self._curRentalInfo.curRentalPlan.weapon_bullet_id == rentalData.weapon_bullet_id and self._curRentalInfo.curRentalPlan.equip_item_id == rentalData.equip_item_id then
        return true
      end
    elseif self._curRentalInfo.curRentalPlan and self._curRentalInfo.curRentalPlan.consumable_id == rentalData.consumable_id and self._curRentalInfo.curRentalPlan.type_id == rentalData.type_id and self._curRentalInfo.curRentalPlan.preset_id == rentalData.preset_id then
      return true
    end
  end
  return false
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 512-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetCurRentalInfo_RentalData]
ArmedForceServer.GetCurRentalInfo_RentalData = function(self, consumable_id, idx, weapon_bullet_id, equip_item_id)
  if consumable_id and idx and self._curRentalInfo.rentalDatas[consumable_id] then
    if idx == 1 and (weapon_bullet_id and 0 < weapon_bullet_id or equip_item_id and 0 < equip_item_id) then
      return self._curRentalInfo.rentalDatas[consumable_id][weapon_bullet_id * 10000 + equip_item_id]
    else
      return self._curRentalInfo.rentalDatas[consumable_id][idx]
    end
  else
    return nil
  end
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 524-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetCurRentalPlan]
ArmedForceServer.GetCurRentalPlan = function(self)
  if self._bRentalStatus and self._curRentalInfo and self._curRentalInfo.curRentalPlan then
    return self._curRentalInfo.curRentalPlan
  end
  return nil
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 531-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetCurRentalPlan_ConsumableID]
ArmedForceServer.GetCurRentalPlan_ConsumableID = function(self)
  if self._bRentalStatus and self._curRentalInfo and self._curRentalInfo.curRentalPlan then
    return self._curRentalInfo.curRentalPlan.consumable_id
  end
  return 0
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 538-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetCurRentalInfo_NextRefreshTime]
ArmedForceServer.GetCurRentalInfo_NextRefreshTime = function(self)
  return self._curRentalInfo.nextRefreshTime
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 542-573.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ReqArmedForceRefreshRental]
ArmedForceServer.ReqArmedForceRefreshRental = function(self, inRentalData, fCallback, bShowTip)
  if self:CheckIsSpecialVouchersByConsumableId(inRentalData.consumable_id) then
    return
  end
  local bShowTip = setdefault(bShowTip, true)

  local function fOnArmedForceRefreshRentalRes(res)
    if res.result == 0 then
      local rentalData = res.refresh_plan
      local data = self:TransformRentalData(rentalData)
      if data then
        self._curRentalInfo.rentalDatas[data.consumable_id][data.type_id] = data
        self.Events.evtArmedForceRentalChanged:Invoke(data)
      end
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSArmedForceRefreshRentalReq:New()
  req.consumable_id = inRentalData.consumable_id
  req.target_type_id = inRentalData.type_id
  req:Request(fOnArmedForceRefreshRentalRes, {bShowErrTip = bShowTip, bEnableHighFrequency = true})
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 575-616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ReqArmedForceEquipmentRental]
ArmedForceServer.ReqArmedForceEquipmentRental = function(self, rentalData, fCallback)
  if self:CheckIsModeForbidEquipmentRental() then
    logerror("ArmedForceServer:ReqArmedForceEquipmentRental 当前模式禁止租赁")
    if fCallback then
      fCallback({result = -2})
    end
    return
  end

  local function fOnArmedForceEquipmentRentalRes(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.EnterTheRentalStatusTips)
      self:SetCurRentalPlan(rentalData)
    elseif res.result == Err.EquipmentRentalNotFoundPlanData then
      self:ReqArmedForceGetRental(rentalData.consumable_id, false, nil, rentalData.weapon_bullet_id, rentalData.equip_item_id)
    elseif res.result == -1 then
      self:ReqArmedForceCancelEquipmentRental(nil, 0.5)
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSArmedForceEquipmentRentalReq:New()
  local equipmentRentalPlan = pb.EquipmentRentalPlan:New()
  equipmentRentalPlan.consumable_id = tonumber(rentalData.consumable_id)
  equipmentRentalPlan.type_id = rentalData.type_id
  equipmentRentalPlan.preset_id = rentalData.preset_id
  local weapon_bullet_id = rentalData.weapon_bullet_id or 0
  local equip_item_id = rentalData.equip_item_id or 0
  equipmentRentalPlan.weapon_bullet_id = weapon_bullet_id
  equipmentRentalPlan.equip_item_id = equip_item_id
  req.rental_data = equipmentRentalPlan
  local coupon_type = PropType.PROP_TYPE_COMMON_EQUIPMENT_RENTAL
  if weapon_bullet_id ~= 0 or equip_item_id ~= 0 then
    coupon_type = PropType.PROP_TYPE_CUSTOMIZE_EQUIPMENT_RENTAL
    loginfo("ArmedForceServer:ReqArmedForceEquipmentRental 猛攻券装备请求:", coupon_type, weapon_bullet_id, equip_item_id)
  end
  req.coupon_type = coupon_type
  req:Request(fOnArmedForceEquipmentRentalRes, {bEnableHighFrequency = true})
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 621-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ReqArmedForceCancelEquipmentRental]
ArmedForceServer.ReqArmedForceCancelEquipmentRental = function(self, fCallback, tipDelaySeconds)
  local function fOnArmedForceCancelEquipmentRentalRes(res)
    if res.result == 0 then
      if not tipDelaySeconds or tipDelaySeconds <= 0 then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ExitTheRentalStatusTips)
      else
        local delayTimer = Timer:NewIns(tipDelaySeconds, 1)
        delayTimer:AddListener(function()
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ExitTheRentalStatusTips)
        end)
        delayTimer:Start()
      end
      self:SetCurRentalPlan(nil)
      Server.InventoryServer:ClearSlotGroup(ESlotGroup.MainRental)
      Server.InventoryServer:CalculateAllCarryItemsWeight(ESlotGroup.Player)
    else
      self:ReqArmedForceGetRental()
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSArmedForceCancelEquipmentRentalReq:New()
  req:Request(fOnArmedForceCancelEquipmentRentalRes, {bEnableHighFrequency = true})
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 649-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_OnCSArmedForceClearStateNtf]
ArmedForceServer.OnCSArmedForceClearStateNtf = function(self, ntf)
  self:SetCurRentalPlan(nil)
  Server.InventoryServer:ClearSlotGroup(ESlotGroup.MainRental)
  Server.InventoryServer:CalculateAllCarryItemsWeight(ESlotGroup.Player)
  loginfo("ArmedForceServer:_OnCSArmedForceClearStateNtf ==>租赁状态入局成功，已消耗物资券，状态切回Player", self:CheckIsRentalStatus())
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 656-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_OnCSHeroSelectHeroChangeNtf]
ArmedForceServer.OnCSHeroSelectHeroChangeNtf = function(self, ntf)
  loginfo("ArmedForceServer:_OnCSHeroSelectHeroChangeNtf")
  self._solRoomTeamChangeNtf = ntf
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 661-664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetSolRoomTeamChangeNtf]
ArmedForceServer.GetSolRoomTeamChangeNtf = function(self)
  loginfo("ArmedForceServer:GetSolRoomTeamChangeNtf")
  return self._solRoomTeamChangeNtf
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 680-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:IsRentalReferenceSlot]
ArmedForceServer.IsRentalReferenceSlot = function(self, slotType)
  return rentalReferenceSlot[slotType] == true
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 684-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:RentalApplyProcess]
ArmedForceServer.RentalApplyProcess = function(self, rentalData)
  self.Events.evtRentalApplyProcess:Invoke(rentalData)
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 689-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ReqArmedForceGetCurRentalState]
ArmedForceServer.ReqArmedForceGetCurRentalState = function(self)
  local function fOnArmedForceGetCurRentalStateRes(res)
    if res.result == 0 then
      if res.is_renting then
        local rentalPlan = self:TransformRentalData(res.current_plan)
        
        if rentalPlan then
          self:SetCurRentalPlan(rentalPlan)
          RentalDataLogic.CheckAndGenerateRentalData()
          loginfo("ArmedForceServer:ReqArmedForceGetCurRentalState ==> 确认租赁状态")
        end
      elseif self:CheckIsRentalStatus() or self:GetCurRentalPlan() ~= nil then
        loginfo("ArmedForceServer:ReqArmedForceGetCurRentalState ==> 服务端非租赁状态，本地残留租赁数据，执行卸下")
        self:SetCurRentalPlan(nil)
        Server.InventoryServer:ClearSlotGroup(ESlotGroup.MainRental)
        Server.InventoryServer:CalculateAllCarryItemsWeight(ESlotGroup.Player)
      end
    end
  end

  local req = pb.CSArmedForceGetCurRentalStateReq:New()
  req:Request(fOnArmedForceGetCurRentalStateRes, {bEnableHighFrequency = true})
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 724-733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:LoadArmorPref]
ArmedForceServer.LoadArmorPref = function(self)
  local key = Server.TipsRecordServer.keys.ArmorPref
  local jsonString = Server.TipsRecordServer:GetString(key)
  loginfo("ArmedForceServer:LoadArmorPref", jsonString)
  if jsonString == "" then
    self._armorPrefs = {}
    return
  end
  self._armorPrefs = Json.decode(jsonString) or {}
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 735-748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:SaveArmorPref]
ArmedForceServer.SaveArmorPref = function(self)
  if self._armorPrefs == nil then
    logwarning("ArmedForceServer:SaveArmorPref _armorPrefs is nil, skip")
    return
  end
  local key = Server.TipsRecordServer.keys.ArmorPref
  if next(self._armorPrefs) == nil then
    Server.TipsRecordServer:SetString(key, "")
    return
  end
  local jsonString = Json.encode(self._armorPrefs)
  Server.TipsRecordServer:SetString(key, jsonString)
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 750-754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ResetPref]
ArmedForceServer.ResetPref = function(self)
  local key = Server.TipsRecordServer.keys.ArmorPref
  Server.TipsRecordServer:SetString(key, "")
  self._armorPrefs = {}
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 756-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:SetArmorPref]
ArmedForceServer.SetArmorPref = function(self, itemId, durabiltylvl)
  if itemId == nil or durabiltylvl == nil then
    logerror("ArmedForceServer:SetArmorPref invalid param", itemId, durabiltylvl)
    return
  end
  if self._armorPrefs == nil then
    self:LoadArmorPref()
  end
  itemId = tostring(itemId)
  if durabiltylvl == 1 or durabiltylvl == 0 then
    self._armorPrefs[itemId] = nil
    return
  end
  self._armorPrefs[itemId] = durabiltylvl
end

-- Original source @ArmedForceServer_SOLLogic.lua, lines 772-782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetArmorPref]
ArmedForceServer.GetArmorPref = function(self, itemId)
  if itemId == nil then
    logerror("ArmedForceServer:GetArmorPref invalid param", itemId)
    return 1
  end
  if self._armorPrefs == nil then
    self:LoadArmorPref()
  end
  itemId = tostring(itemId)
  return self._armorPrefs[itemId] or 1
end

return ArmedForceServer
