-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ScavServer
-- Debug sources: @ScavServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ScavServer = {}

-- Original source @ScavServer.lua, lines 11-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:Ctor]
ScavServer.Ctor = function(self)
  self.Events = {
    evtFreeRerollTimesChanged = LuaEvent:NewIns("evtFreeRerollTimesChanged"),
    evtScavCharacterUpdated = LuaEvent:NewIns("evtScavCharacterUpdated"),
    evtScavCDUpdated = LuaEvent:NewIns("evtScavCDUpdated"),
    evtScavHasCooled = LuaEvent:NewIns("evtScavHasCooled"),
    evtOnSetMatchId = LuaEvent:NewIns("evtOnSetMatchId"),
    evtScavEquipmentChanged = LuaEvent:NewIns("evtScavEquipmentChanged")
  }
  self._scavCD = 0
  self._maxFreeRerollTime = 3
  self._scavCDTimer = nil
end

-- Original source @ScavServer.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:OnInitServer]
ScavServer.OnInitServer = function(self)
  self:AddListeners()
end

-- Original source @ScavServer.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:OnDestroyServer]
ScavServer.OnDestroyServer = function(self)
  self:RmListeners()
  self:_ResetCDTimer()
end

-- Original source @ScavServer.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:AddListeners]
ScavServer.AddListeners = function(self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtMatchIDUpdated, self.OnMatchIDUpdated, self)
end

-- Original source @ScavServer.lua, lines 40-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:RmListeners]
ScavServer.RmListeners = function(self)
end

-- Original source @ScavServer.lua, lines 44-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:FreshCurequipments]
ScavServer.FreshCurequipments = function(self, newEquips)
  self._scavAmmosList = {}
  for _, slotType in pairs(EActualSlotType) do
    if slotType > ESlotType.EquipmentStart and slotType < ESlotType.EquipmentEnd or slotType < ESlotType.ContainerStart and slotType < ESlotType.ContainerEnd then
      local slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Scav)
      if slot then
        slot:ClearItems()
      end
    end
  end
  local equipments
  if not newEquips then
    local charSlotId = self:GetCharSlotIdx()
    local charInfo = self:GetSCAVCharacterBySlotID(charSlotId)
    if not charInfo then
      return
    end
    equipments = charInfo.equipments
  else
    equipments = newEquips
  end
  local TargetSlot
  for i, equipData in ipairs(equipments) do
    if #equipData.load_props > 0 then
      for _, propInfo in pairs(equipData.load_props) do
        local itemId = propInfo.id
        local slotType = propInfo.position
        TargetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Scav)
        if equipData.grid_space then
          TargetSlot:InitSpaceStructureByPb(equipData.grid_space)
        end
        if propInfo and TargetSlot then
          propInfo.loc.pos = TargetSlot.slotType
          propInfo.loc.rotate = false
          local newItem = Server.InventoryServer:CreateNewItem(propInfo, TargetSlot)
          loginfo("FreshCurequipments", itemId)
          local adapterFeature = newItem:GetFeature(EFeatureType.Adapter)
          if adapterFeature and adapterFeature:IsAmmo() then
            local ammoType = WeaponHelperTool.GetAmmoTypeByAmmoId(newItem.id)
            if not self._scavAmmosList[ammoType] then
              self._scavAmmosList[ammoType] = {}
            end
            table.insert(self._scavAmmosList[ammoType], newItem)
          end
        else
          if not propInfo then
            loginfo("FreshCurequipments propInfo is NONE", itemId)
          end
          if not TargetSlot then
            loginfo("FreshCurequipments TargetSlot is NONE", itemId)
          end
        end
      end
    end
  end
  self.Events.evtScavEquipmentChanged:Invoke()
end

-- Original source @ScavServer.lua, lines 109-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:GetScavAmmoCountByType]
ScavServer.GetScavAmmoCountByType = function(self, WeaponAmmoType)
  local totalCount = 0
  if self._scavAmmosList[WeaponAmmoType] then
    for _, Item in pairs(self._scavAmmosList[WeaponAmmoType]) do
      totalCount = totalCount + Item.num
    end
    return totalCount
  else
    return totalCount
  end
end

-- Original source @ScavServer.lua, lines 121-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:SetCharSlotIdx]
ScavServer.SetCharSlotIdx = function(self, slotIdx, fOnSetChar)
  self._charSlotIdx = slotIdx

  local function fOnSelectSCAVCharacterHandle(res)
    if res.result == 0 then
      self:FreshCurequipments()
      self.Events.evtOnSetMatchId:Invoke(true)
      self.Events.evtScavCharacterUpdated:Invoke()
      if fOnSetChar then
        fOnSetChar()
      end
    end
  end

  local req = pb.CSSOLOGetSCAVInfoReq:New()
  req.id = self._charSlotIdx - 1
  req:Request(fOnSelectSCAVCharacterHandle)
end

-- Original source @ScavServer.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:GetCharSlotIdx]
ScavServer.GetCharSlotIdx = function(self)
  return self._charSlotIdx
end

-- Original source @ScavServer.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:GetSelectedHeroId]
ScavServer.GetSelectedHeroId = function(self)
  return self._selectedHeroId
end

-- Original source @ScavServer.lua, lines 148-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:UpdateSCAVCharacters]
ScavServer.UpdateSCAVCharacters = function(self, updateHandle)
  local updateResult

  local function fOnUpdateScavCharacters(res)
    loginfo("UpdateSCAVCharacters Num = ", table.nums(res.scav_info))
    if res.result == 0 then
      updateResult = true
      self._scavCD = res.scav_cool_down
      self:_NewScavCD(self._scavCD)
      self._charSlotIdx = (res.select_idx or 0) + 1
      loginfo("self._charSlotIdx = ", self._charSlotIdx)
      self._freeRerollTimes = res.free_reroll_num or 0
      self._maxFreeRerollTime = res.max_free_reroll_num or self._maxFreeRerollTime
      self._scavAlternativeChars = {}
      for _, v in ipairs(res.scav_info) do
        self._scavAlternativeChars[v.idx + 1] = {
          ScavCharID = v.scav_info.id,
          equipments = v.pos
        }
        if res.select_idx == v.idx then
          loginfo("UpdateSCAVCharacters Select Hero = ", v.scav_info.id)
          self._selectedHeroId = v.scav_info.id
        end
      end
      if updateHandle then
        updateHandle()
      end
    else
      updateResult = false
    end
  end

  local req = pb.CSSOLOGetSCAVInfoReq:New()
  req:Request(fOnUpdateScavCharacters)
  return updateResult
end

-- Original source @ScavServer.lua, lines 190-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:RerollSCAVCharacters]
ScavServer.RerollSCAVCharacters = function(self, fOnRerollScavCharacter)
  local rerollResult

  local function fOnRerollChars(res)
    if res.result ~= 0 then
      rerollResult = false
    else
      rerollResult = true
      self._freeRerollTimes = res.free_reroll_num or 0
      self._maxFreeRerollTime = res.max_free_reroll_num or self._maxFreeRerollTime
      self._scavAlternativeChars = {}
      for _, v in ipairs(res.scav_info) do
        self._scavAlternativeChars[v.idx + 1] = {
          ScavCharID = v.scav_info.id,
          equipments = v.pos
        }
      end
      self:SetCharSlotIdx(self._charSlotIdx)
      if fOnRerollScavCharacter then
        fOnRerollScavCharacter()
      end
    end
  end

  local req = pb.CSSOLORerollSCAVReq:New()
  req.reroll_type = 0
  req:Request(fOnRerollChars)
  return rerollResult
end

-- Original source @ScavServer.lua, lines 221-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:GetSCAVCharacterBySlotID]
ScavServer.GetSCAVCharacterBySlotID = function(self, slotIdx)
  slotIdx = tonumber(slotIdx)
  self._scavAlternativeChars = self._scavAlternativeChars or {}
  return self._scavAlternativeChars[slotIdx]
end

-- Original source @ScavServer.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:GetFreeRerollTimes]
ScavServer.GetFreeRerollTimes = function(self)
  return self._freeRerollTimes
end

-- Original source @ScavServer.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:GetMaxFreeRerollTimes]
ScavServer.GetMaxFreeRerollTimes = function(self)
  return self._maxFreeRerollTime
end

-- Original source @ScavServer.lua, lines 235-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:CanRerollFroFree]
ScavServer.CanRerollFroFree = function(self)
  self._freeRerollTimes = self._freeRerollTimes or 0
  return self._freeRerollTimes > 0
end

-- Original source @ScavServer.lua, lines 240-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:GetScavCD]
ScavServer.GetScavCD = function(self)
  return self._scavCD or 0
end

-- Original source @ScavServer.lua, lines 244-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:GetScavCharSlotRange]
ScavServer.GetScavCharSlotRange = function(self)
  return 1, 3
end

-- Original source @ScavServer.lua, lines 248-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:PickCharBySlotIdx]
ScavServer.PickCharBySlotIdx = function(self, slotIdx)
  local slotIdxStart, slotIdxEnd = self:GetScavCharSlotRange()
  if not (slotIdx >= slotIdxStart) or slotIdx <= slotIdxEnd then
  end
end

-- Original source @ScavServer.lua, lines 254-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:GetAlternativeChars]
ScavServer.GetAlternativeChars = function(self)
  return self._scavAlternativeChars or {}
end

-- Original source @ScavServer.lua, lines 258-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:_NewScavCD]
ScavServer.NewScavCD = function(self, newCD)
  if not newCD then
    return
  end
  self._scavCD = newCD
  if self._scavCD < 0 then
    self._scavCD = 0
  end
  self:_ResetCDTimer()
  if self._scavCD > 0 then
    self._scavCDTimer = Timer:NewIns(1, 0)
    self._scavCDTimer:AddListener(self._OnUpdateCD, self)
    self._scavCDTimer:Start()
  end
end

-- Original source @ScavServer.lua, lines 277-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:_ResetCDTimer]
ScavServer.ResetCDTimer = function(self)
  if self._scavCDTimer then
    self._scavCDTimer:Release()
    self._scavCDTimer = nil
  end
end

-- Original source @ScavServer.lua, lines 284-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:_OnUpdateCD]
ScavServer.OnUpdateCD = function(self)
  if self._scavCD > 0 then
    self._scavCD = self._scavCD - 1
    self.Events.evtScavCDUpdated:Invoke(self._scavCD)
    if self._scavCD == 0 then
      self:_NewScavCD(0)
    end
  end
end

-- Original source @ScavServer.lua, lines 296-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ScavServer][string:OnMatchIDUpdated]
ScavServer.OnMatchIDUpdated = function(self, _, updatePart, _)
  if updatePart ~= EGameModeElemType.SubModeType then
    return
  end
  if Server.GameModeServer:IsSOL() and Server.GameModeServer:SubIsSCAV() then
    self:UpdateSCAVCharacters(function()
      self:SetCharSlotIdx(self._charSlotIdx)
    end)
  end
end

return ScavServer
