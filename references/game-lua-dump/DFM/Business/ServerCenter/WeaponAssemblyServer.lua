-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.WeaponAssemblyServer
-- Debug sources: @WeaponAssemblyServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponAssemblyServer = {}

-- Original source @WeaponAssemblyServer.lua, lines 30-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:Ctor]
WeaponAssemblyServer.Ctor = function(self)
  self.Events = {
    evtOnServerPresetGunUpdate = LuaEvent:NewIns("WeaponAssemblyServer.evtOnServerPresetGunUpdate"),
    evtOnGunUpdateAdapterStyle = LuaEvent:NewIns("WeaponAssemblyServer.evtOnGunUpdateAdapterStyle"),
    evtCSWAssemblyDepositPropUpdateRes = LuaEvent:NewIns("WeaponAssemblyServer.evtCSWAssemblyDepositPropUpdateRes"),
    evtCSWAssemblyModifySkinRes = LuaEvent:NewIns("WeaponAssemblyServer.evtCSWAssemblyModifySkinRes"),
    evtOnSOLWeaponSkinUpdated = LuaEvent:NewIns("evtOnSOLWeaponSkinUpdated"),
    evtOnMPWeaponPartDataUpdated = LuaEvent:NewIns("evtOnMPWeaponPartDataUpdated")
  }
  self._serverGunPresets = {}
  self.unlocked_styles = {}
  self._weaponLevelUnLockMap = {}
  self._weapon2AllPartIdsArray = {}
  self._weapon2PartsUnLockLvlMap = {}
  self._weaponExpItems = {}
  self._weaponItemId2Exp = {}
  self._weaponSkinInfos = {}
  self._weaponinfoCounterEvent = CounterEvent:NewIns(3, false)
  self._weaponinfoCounterEvent:BindCallbcak(CreateCallBack(self.BuildWeaponInfo2Inventory, self))
  self:_AddHotfixHandle(true)
end

-- Original source @WeaponAssemblyServer.lua, lines 62-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:OnInitServer]
WeaponAssemblyServer.OnInitServer = function(self)
  self:_AddHotfixHandle(true)
end

-- Original source @WeaponAssemblyServer.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:OnDestroyServer]
WeaponAssemblyServer.OnDestroyServer = function(self)
  self:_AddHotfixHandle()
end

-- Original source @WeaponAssemblyServer.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:OnLoadingGame2Frontend]
WeaponAssemblyServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  self:_InternalLoadDatas()
end

-- Original source @WeaponAssemblyServer.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:OnLoadingFrontend2Game]
WeaponAssemblyServer.OnLoadingFrontend2Game = function(self)
  self:_InternalResetDatas()
end

-- Original source @WeaponAssemblyServer.lua, lines 85-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:_AddHotfixHandle]
WeaponAssemblyServer.AddHotfixHandle = function(self, isAddHotHandle)
  if isAddHotHandle then
    if self._weaponLeveHotHandle == nil then
      self._weaponLeveHotHandle = Facade.DataTableHotfixManager:AddHotfixCallback("WeaponSystem/MPWeaponLevelParts", self._OnHotfixWeaponLevelDT, self)
    end
  elseif self._weaponLeveHotHandle then
    Facade.DataTableHotfixManager:RemoveHotfixCallback(self._weaponLeveHotHandle)
    self._weaponLeveHotHandle = nil
  end
end

-- Original source @WeaponAssemblyServer.lua, lines 98-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:_InternalResetDatas]
WeaponAssemblyServer.InternalResetDatas = function(self)
  self._weaponLevelUnLockMap = {}
  self._weapon2AllPartIdsArray = {}
  self._weapon2PartsUnLockLvlMap = {}
  self._weaponItemId2Exp = {}
  self._weaponExpItems = {}
end

-- Original source @WeaponAssemblyServer.lua, lines 106-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:_InternalLoadDatas]
WeaponAssemblyServer.InternalLoadDatas = function(self)
  self:_InternalResetDatas()
  local t = Facade.TableManager:GetTable("WeaponSystem/MPWeaponLevelParts")
  for _, row in t:LessGCPairs() do
    if row then
      local recFunctionId = tonumber(row.RecFunctionId)
      if recFunctionId then
        if self._weaponLevelUnLockMap[recFunctionId] == nil then
          self._weaponLevelUnLockMap[recFunctionId] = {}
        end
        local ud = WeaponLevelUnLockUD:New()
        ud.ID = row.ID
        ud.RecFunctionId = row.RecFunctionId
        ud.Level = row.Level
        ud.Exp = row.Exp
        ud.ExpSum = row.ExpSum
        ud.UnlockParts = row.UnlockParts
        self._weaponLevelUnLockMap[recFunctionId][row.Level] = ud
        if self._weapon2AllPartIdsArray[recFunctionId] == nil then
          self._weapon2AllPartIdsArray[recFunctionId] = {}
          self._weapon2PartsUnLockLvlMap[recFunctionId] = {}
        end
        for _, partsId in ipairs(row.UnlockParts) do
          local partsIdNum = tonumber(partsId)
          if partsIdNum then
            table.insert(self._weapon2AllPartIdsArray[recFunctionId], partsIdNum)
            self._weapon2PartsUnLockLvlMap[recFunctionId][partsIdNum] = row.Level
          end
        end
      end
    end
  end
  if not VersionUtil.IsShipping() then
    loginfo("WeaponAssemblyServer:_InternalLoadDatas _weapon2AllPartIdsArray Num:", table.nums(self._weapon2AllPartIdsArray))
  end
  for weaponId, partIdArray in pairs(self._weapon2AllPartIdsArray) do
    if not VersionUtil.IsShipping() then
      loginfo("WeaponAssemblyServer:_InternalLoadDatas partIdArray Num:", table.nums(partIdArray))
    end
    table.sort(partIdArray, function(id1, id2)
      return self._weapon2PartsUnLockLvlMap[weaponId][id1] < self._weapon2PartsUnLockLvlMap[weaponId][id2]
    end)
  end
  for _, row in pairs(Facade.TableManager:GetTable("WeaponSystem/WeaponExpItem")) do
    if row then
      self._weaponItemId2Exp[row.ItemID] = row.AddWeaponExp
      table.insert(self._weaponExpItems, row)
    end
  end
  table.sort(self._weaponExpItems, function(expCfg1, expCfg2)
    return expCfg1.AddWeaponExp < expCfg2.AddWeaponExp
  end)
end

-- Original source @WeaponAssemblyServer.lua, lines 164-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:_OnHotfixWeaponLevelDT]
WeaponAssemblyServer.OnHotfixWeaponLevelDT = function(self)
  self:_InternalLoadDatas()
  self.Events.evtOnMPWeaponPartDataUpdated:Invoke()
end

-- Original source @WeaponAssemblyServer.lua, lines 172-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:CheckWeaponPartByMPTable]
WeaponAssemblyServer.CheckWeaponPartByMPTable = function(self, weaponID, partID)
  if self._weaponLevelUnLockMap == nil or weaponID == nil or partID == nil then
    return false
  end
  local weapon = self._weaponLevelUnLockMap[tonumber(weaponID)]
  for level, parts in pairs(weapon or {}) do
    if parts then
      for key, partId in ipairs(parts.UnlockParts or {}) do
        if partId == tostring(partID) then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @WeaponAssemblyServer.lua, lines 189-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:FetchServerData]
WeaponAssemblyServer.FetchServerData = function(self)
  self:PreFetchServerData()
  self:ReqGetPresetData()
  self:ReqStyleDatas()
  self:C2SCSWAssemblySkinInfoGetReq()
end

-- Original source @WeaponAssemblyServer.lua, lines 197-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:PreFetchServerData]
WeaponAssemblyServer.PreFetchServerData = function(self)
  self._weaponinfoCounterEvent:Reset()
  self._weaponSkinInfos = {}
end

-- Original source @WeaponAssemblyServer.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:BuildWeaponInfo2Inventory]
WeaponAssemblyServer.BuildWeaponInfo2Inventory = function(self)
end

-- Original source @WeaponAssemblyServer.lua, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:InvokeWeaponinfoCounterEvent_CSWAssemblySkinInfoGetRes]
WeaponAssemblyServer.InvokeWeaponinfoCounterEvent_CSWAssemblySkinInfoGetRes = function(self)
  self._weaponinfoCounterEvent:Invoke(EWeaponinfoCounterEvent.CSWAssemblySkinInfoGetRes)
end

-- Original source @WeaponAssemblyServer.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:InvokeWeaponinfoCounterEvent_CSDepositGetPropsRes]
WeaponAssemblyServer.InvokeWeaponinfoCounterEvent_CSDepositGetPropsRes = function(self)
  self._weaponinfoCounterEvent:Invoke(EWeaponinfoCounterEvent.CSDepositGetPropsRes)
end

-- Original source @WeaponAssemblyServer.lua, lines 214-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:InvokeWeaponinfoCounterEvent_CSMPDepositGetPropsRes]
WeaponAssemblyServer.InvokeWeaponinfoCounterEvent_CSMPDepositGetPropsRes = function(self)
  self._weaponinfoCounterEvent:Invoke(EWeaponinfoCounterEvent.CSMPDepositGetPropsRes)
end

-- Original source @WeaponAssemblyServer.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:InvokeWeaponinfoCounterEvent]
WeaponAssemblyServer.InvokeWeaponinfoCounterEvent = function(self, key)
  self._weaponinfoCounterEvent:Invoke(key)
end

-- Original source @WeaponAssemblyServer.lua, lines 223-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:ReqGetPresetData]
WeaponAssemblyServer.ReqGetPresetData = function(self)
  local req = pb.CSWAssemblyGetDesignReq:New()

  local function fOnResCallback(res)
    if res.result and res.result ~= 0 then
      return
    end
    if not res.result then
      return
    end
    self._serverGunPresets = res.designs
    self.Events.evtOnServerPresetGunUpdate:Invoke(self._serverGunPresets)
  end

  req:Request(fOnResCallback)
end

-- Original source @WeaponAssemblyServer.lua, lines 241-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:C2SCSWAssemblySkinInfoGetReq]
WeaponAssemblyServer.C2SCSWAssemblySkinInfoGetReq = function(self)
  local req = pb.CSWAssemblySkinInfoGetReq:New()

  local function fOnCSWAssemblySkinInfoGetRes(res)
    if res.result and res.result ~= 0 then
      return
    end
    if not res.result then
      return
    end
    self:AddWeaponSkinInfos(res.infos)
  end

  req:Request(fOnCSWAssemblySkinInfoGetRes)
end

-- Original source @WeaponAssemblyServer.lua, lines 263-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:ReqAssembleGun]
WeaponAssemblyServer.ReqAssembleGun = function(self, newGun, fCallback, oldPropId, unequipPos, bagId, swapGunPropInfo, local_prop, pass_through)
  local req = pb.CSWAssemblyDepositPropUpdateReq:New()
  req.prop = newGun
  req.local_prop = local_prop
  req.pass_through = pass_through
  req.oldPropId = oldPropId
  if unequipPos and swapGunPropInfo == nil then
    req.unequip_pos = {unequipPos}
  end
  if bagId then
    req.bag_id = bagId
  end
  if swapGunPropInfo then
    req.swapped_peer_gun = swapGunPropInfo
  end
  local bShowErrMgs = true

  local function fOnResCallback(res)
    if res.result ~= 0 then
      local bError = true
      if res.result == Err.WassNoChange then
        bError = false
      elseif res.result == Err.WassDepositNoEnoughSpace then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.WeaponAssemblyUnEnchangeTip)
      else
        Facade.ProtoManager:ManuelHandleErrCode(res)
      end
      if bShowErrMgs and bError then
        local text = "AssembleFaild:"
        if res.errmsg then
          text = text .. res.errmsg
          LuaGlobalEvents.evtServerShowTip:Invoke(text)
        end
      end
      if fCallback then
        fCallback(res.result)
      end
      return
    end
    local gun = AssembleGunData.CreateGunFromPropInfo(newGun)
    if fCallback then
      fCallback(res.result, gun)
    end
    Server.InventoryServer:ProcessPbMPDataChange(res.mp_change, EMPChangeReason.Assembly)
    Server.ArmedForceServer:ApplyCurrentPresetToInvOnDataUpdated()
    Server.InventoryServer:ProcessPbDataChangeByRes(res)
    self.Events.evtCSWAssemblyDepositPropUpdateRes:Invoke(res)
  end

  local res = req:Request(fOnResCallback, {bShowErrTip = false})
end

-- Original source @WeaponAssemblyServer.lua, lines 321-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:ReqAssemblyDepositUnEquip]
WeaponAssemblyServer.ReqAssemblyDepositUnEquip = function(self, nodeid, nodegid, slot, Callback)
  local req = pb.CSWAssemblyDepositUnEquipReq:New()
  req.node_id = nodeid
  req.node_gid = nodegid
  req.slot = slot

  local function OnResCallback(res)
    if res.result ~= 0 then
      if res.result == Err.WassDepositNoEnoughSpace then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.WeaponAssemblyCantInstallPart)
      else
        Facade.ProtoManager:ManuelHandleErrCode(res)
      end
      if Callback ~= nil then
        Callback(res.result)
      end
    else
      if Callback ~= nil then
        Callback(res.result)
      end
      Server.InventoryServer:ProcessPbDataChangeByRes(res)
    end
  end

  req:Request(OnResCallback, {bShowErrTip = false})
end

-- Original source @WeaponAssemblyServer.lua, lines 349-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:ReqAssemblyUpdatePresetInfo]
WeaponAssemblyServer.ReqAssemblyUpdatePresetInfo = function(self, design_name, design, PresetIndex, Callback)
  local req = pb.CSWAssemblyUpdateDesignReq:New()
  req.design_name = design_name
  req.design = design

  local function OnResCallback(res)
    if res.result ~= 0 then
      loginfo("Error: ", res.result)
      Callback(false)
    else
      local newDesign = res.changes.prop_changes[1].prop
      local gun = AssembleGunData.CreateGunFromPropInfo(newDesign, design_name)
      gun.Index = PresetIndex
      Callback(true, gun)
    end
  end

  req:Request(OnResCallback)
end

-- Original source @WeaponAssemblyServer.lua, lines 371-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:ReqWAssemblyDepositChange]
WeaponAssemblyServer.ReqWAssemblyDepositChange = function(self, RecId, RecGid, PartItemId, PartItemGid, TargetItemId, Callback)
  local req = pb.CSWAssemblyDepositChangeReq:New()
  req.root_id = RecId
  req.root_gid = RecGid
  req.node_id = PartItemId
  req.node_gid = PartItemGid
  req.target_id = TargetItemId

  local function OnResCallback(res)
    if res.result ~= 0 then
      loginfo("Error: ", res.result)
      Callback(res.result)
    else
      local newDesign = res.changes.prop_changes[1].prop
      local gun = AssembleGunData.CreateGunFromPropInfo(newDesign)
      Callback(res.result, gun)
    end
  end

  req:Request(OnResCallback)
end

-- Original source @WeaponAssemblyServer.lua, lines 393-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:ReqStyleDatas]
WeaponAssemblyServer.ReqStyleDatas = function(self)
  local req = pb.CSWAssemblyGetUnlockedStylesReq:New()

  local function fOnResCallback(res)
    if res.result == 0 then
      self.unlocked_styles = res.unlocked_styles
    end
  end

  local res = req:Request(fOnResCallback)
end

-- Original source @WeaponAssemblyServer.lua, lines 405-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:ReqEquipStyleData]
WeaponAssemblyServer.ReqEquipStyleData = function(self, rootId, rootGid, itemId, ItemGid, styleInfos, fCallback)
  local req = pb.CSWAssemblyEquipPropStyleReq:New()
  req.root_id = rootId
  req.root_gid = rootGid
  req.node_id = itemId
  req.node_gid = ItemGid
  if rootId == 0 or rootGid == 0 then
    req.root_id = itemId
    req.root_gid = ItemGid
    req.node_id = 0
    req.node_gid = 0
  end
  req.styles = styleInfos

  local function fOnResCallback(res)
    if fCallback ~= nil then
      fCallback(res)
    end
    if res.result == 0 then
      self.Events.evtOnServerPresetGunUpdate:Invoke()
    end
    Server.InventoryServer:AdapterStyleUpdateFromAssemble(res)
  end

  req:Request(fOnResCallback)
end

-- Original source @WeaponAssemblyServer.lua, lines 433-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:ReqUnlockStyle]
WeaponAssemblyServer.ReqUnlockStyle = function(self, styleId, fCallback)
  local req = pb.CSWAssemblyUnlockStyleReq:New()
  req.style_id = {styleId}

  local function fOnResCallback(res)
    if res.result == 0 then
      table.insert(self.unlocked_styles, styleId)
      if fCallback ~= nil then
        fCallback(res)
      end
    end
  end

  req:Request(fOnResCallback)
end

-- Original source @WeaponAssemblyServer.lua, lines 452-468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetWeaponLevelByExp]
WeaponAssemblyServer.GetWeaponLevelByExp = function(self, weaponId, totalExp)
  local weaponLvlCfg = self:GetWeaponLevelUnLockData(weaponId)
  local curLevel = 1
  if weaponLvlCfg then
    for _, lvlData in ipairs(weaponLvlCfg) do
      if lvlData.ExpSum and totalExp >= lvlData.ExpSum then
        curLevel = lvlData.Level
      else
        break
      end
    end
  end
  return curLevel
end

-- Original source @WeaponAssemblyServer.lua, lines 471-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetWeaponMsgByExp]
WeaponAssemblyServer.GetWeaponMsgByExp = function(self, weaponId, totalExp)
  local weaponLvlCfg = self:GetWeaponLevelUnLockData(weaponId)
  local preExp = 0
  local needExp = 0
  local curLevel = 1
  local remainExp = 0
  local isMaxLevel = true
  if weaponLvlCfg then
    for _, lvlData in ipairs(weaponLvlCfg) do
      if totalExp >= lvlData.ExpSum then
        preExp = lvlData.ExpSum
        curLevel = lvlData.Level
        remainExp = totalExp - lvlData.ExpSum
      else
        needExp = lvlData.ExpSum - preExp
        isMaxLevel = false
        break
      end
    end
  end
  return curLevel, isMaxLevel, remainExp, needExp
end

-- Original source @WeaponAssemblyServer.lua, lines 494-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetWeaponLevelMsgByExp]
WeaponAssemblyServer.GetWeaponLevelMsgByExp = function(self, weaponId, exp)
  if not (weaponId and exp) or not self._weaponLevelUnLockMap[weaponId] then
    return 1, 1
  end
  local curLevel = 0
  local remainExp = 0
  for _, value in ipairs(self._weaponLevelUnLockMap[weaponId]) do
    if exp < value.ExpSum then
      return curLevel, remainExp
    end
    curLevel = value.Level
    remainExp = exp - value.ExpSum
  end
  return curLevel, remainExp
end

-- Original source @WeaponAssemblyServer.lua, lines 512-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetWeaponNeedExpByLevel]
WeaponAssemblyServer.GetWeaponNeedExpByLevel = function(self, weaponId, level)
  return self._weaponLevelUnLockMap[weaponId][level] and self._weaponLevelUnLockMap[weaponId][level].Exp
end

-- Original source @WeaponAssemblyServer.lua, lines 517-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetWeaponUnLockPartsByExp]
WeaponAssemblyServer.GetWeaponUnLockPartsByExp = function(self, weaponId, newExp, oldExp)
  oldExp = setdefault(oldExp, 0)
  local weaponLvlCfg = self:GetWeaponLevelUnLockData(weaponId)
  local unlockParts = {}
  if weaponLvlCfg then
    for _, lvlData in ipairs(weaponLvlCfg) do
      if newExp < lvlData.ExpSum then
        break
      end
      if oldExp < lvlData.ExpSum then
        for _, partsId in ipairs(lvlData.UnlockParts) do
          table.insert(unlockParts, partsId)
        end
      end
    end
  end
  return unlockParts
end

-- Original source @WeaponAssemblyServer.lua, lines 536-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetWeaponLevelUnLockData]
WeaponAssemblyServer.GetWeaponLevelUnLockData = function(self, weaponId)
  return self._weaponLevelUnLockMap[weaponId] or {}
end

-- Original source @WeaponAssemblyServer.lua, lines 541-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetAllWeaponData]
WeaponAssemblyServer.GetAllWeaponData = function(self)
  return self._weaponLevelUnLockMap
end

-- Original source @WeaponAssemblyServer.lua, lines 546-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetAllWeaponPartsByWeaponId]
WeaponAssemblyServer.GetAllWeaponPartsByWeaponId = function(self, weaponId)
  return self._weapon2AllPartIdsArray[weaponId] or {}
end

-- Original source @WeaponAssemblyServer.lua, lines 551-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetAllWeaponByWeaponPartsId]
WeaponAssemblyServer.GetAllWeaponByWeaponPartsId = function(self, weaponPartId)
  local weaponList = {}
  for weaponId, weaponParts in pairs(self._weapon2AllPartIdsArray or {}) do
    for _, _weaponPartId in pairs(weaponParts or {}) do
      if _weaponPartId == weaponPartId then
        local level = self._weapon2PartsUnLockLvlMap[weaponId][weaponPartId]
        local weapon = {
          id = weaponId,
          weaponPartId = weaponPartId,
          level = level
        }
        table.insert(weaponList, weapon)
        break
      end
    end
  end
  return weaponList
end

-- Original source @WeaponAssemblyServer.lua, lines 571-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetWeaponPartsUnLockLvl]
WeaponAssemblyServer.GetWeaponPartsUnLockLvl = function(self, weaponId, partsId)
  local partsUnLockLvlMap = self._weapon2PartsUnLockLvlMap[weaponId]
  if partsUnLockLvlMap then
    return partsUnLockLvlMap[partsId] or 0
  end
  return 0
end

-- Original source @WeaponAssemblyServer.lua, lines 580-582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetWeaponExpItems]
WeaponAssemblyServer.GetWeaponExpItems = function(self)
  return self._weaponExpItems
end

-- Original source @WeaponAssemblyServer.lua, lines 585-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetItemAddExp]
WeaponAssemblyServer.GetItemAddExp = function(self, itemId)
  return self._weaponItemId2Exp[tostring(itemId)] or 0
end

-- Original source @WeaponAssemblyServer.lua, lines 592-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:C2SCSWAssemblyApplySkinReq]
WeaponAssemblyServer.C2SCSWAssemblyApplySkinReq = function(self, dataType, commond)
  local commonds = {commond}
  self:C2SCSWAssemblyApplySkinReqFromCommonds(dataType, commonds)
end

-- Original source @WeaponAssemblyServer.lua, lines 600-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:C2SCSWAssemblyApplySkinReqFromCommonds]
WeaponAssemblyServer.C2SCSWAssemblyApplySkinReqFromCommonds = function(self, dataType, commonds)
  local req = pb.CSWAssemblyApplySkinReq:New()
  req.data_type = dataType
  req.cmds = commonds

  local function fOnCSWAssemblyApplySkinRes(res)
    self:ProcessCSWAssemblyModifySkinRes(res)
  end

  req:Request(fOnCSWAssemblyApplySkinRes)
end

-- Original source @WeaponAssemblyServer.lua, lines 612-628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:C2SCSWAssemblyModifySkinReq]
WeaponAssemblyServer.C2SCSWAssemblyModifySkinReq = function(self, skin_id, color_id, func_id)
  local req = pb.CSWAssemblyModifySkinReq:New()
  req.skin_id = skin_id
  req.color_id = color_id
  req.func_id = func_id

  local function fOnCSWAssemblyModifySkinRes(res)
    if res == nil or res.result ~= 0 then
      return
    end
    Server.WeaponAssemblyServer:UpdateWeaponSkinInfo(res.info, true)
    Server.ArmedForceServer:ApplyCurrentPresetToInvOnDataUpdated()
    Server.WeaponAssemblyServer.Events.evtCSWAssemblyModifySkinRes:Invoke(res.info)
  end

  req:Request(fOnCSWAssemblyModifySkinRes)
end

-- Original source @WeaponAssemblyServer.lua, lines 634-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:ProcessCSWAssemblyModifySkinRes]
WeaponAssemblyServer.ProcessCSWAssemblyModifySkinRes = function(self, res)
  if res == nil or res.result ~= 0 then
    return
  end
  local data_type = res.data_type
  if data_type == 1 then
    self:ProcessCSWAssemblyModifySkinRes4MP(res.mp_change)
  else
    self:ProcessCSWAssemblyModifySkinRes4SOL(res.changes)
  end
  Server.WeaponAssemblyServer.Events.evtOnSOLWeaponSkinUpdated:Invoke()
end

-- Original source @WeaponAssemblyServer.lua, lines 650-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:ProcessCSWAssemblyModifySkinRes4MP]
WeaponAssemblyServer.ProcessCSWAssemblyModifySkinRes4MP = function(self, mp_change)
  if mp_change == nil then
    return
  end
  Server.InventoryServer:ProcessPbMPDataChange(mp_change, EMPChangeReason.Assembly)
  Server.ArmedForceServer:ApplyCurrentPresetToInvOnDataUpdated()
end

-- Original source @WeaponAssemblyServer.lua, lines 660-666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:ProcessCSWAssemblyModifySkinRes4SOL]
WeaponAssemblyServer.ProcessCSWAssemblyModifySkinRes4SOL = function(self, changes)
  if changes == nil then
    return
  end
  Server.InventoryServer:ProcessPbDataChange(changes, true)
end

-- Original source @WeaponAssemblyServer.lua, lines 668-672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:UpdateWeaponSkinInfoFromRawPropInfoUpdate]
WeaponAssemblyServer.UpdateWeaponSkinInfoFromRawPropInfoUpdate = function(self, propinfo)
  local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(propinfo)
  local weaponSkinInfo = self:GetWeaponSkinInfoFromSkinID(skinID)
  ItemBase.SetWeaponSkinInfo2PropInfo(propinfo, weaponSkinInfo)
end

-- Original source @WeaponAssemblyServer.lua, lines 674-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:AddWeaponSkinInfos]
WeaponAssemblyServer.AddWeaponSkinInfos = function(self, infos)
  if infos == nil then
    return
  end
  for _, value in ipairs(infos) do
    self:UpdateWeaponSkinInfo(value)
  end
end

-- Original source @WeaponAssemblyServer.lua, lines 684-706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:UpdateWeaponSkinInfo]
WeaponAssemblyServer.UpdateWeaponSkinInfo = function(self, info, bUpdateInventory)
  if info == nil then
    return
  end
  local skinID = info.skin_id
  local skinInfo = self:GetWeaponSkinInfoFromSkinID(skinID)
  if skinInfo == nil then
    skinInfo = info
    self._weaponSkinInfos[skinID] = skinInfo
    return
  end
  skinInfo.skin_id = info.skin_id
  skinInfo.color = info.color
  skinInfo.funcs = info.funcs
  skinInfo.unlocked_funcs = info.unlocked_funcs
  bUpdateInventory = setdefault(bUpdateInventory, false)
  if not bUpdateInventory then
    return
  end
end

-- Original source @WeaponAssemblyServer.lua, lines 708-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:WriteWeaponSkinInfo2PropInfo]
WeaponAssemblyServer.WriteWeaponSkinInfo2PropInfo = function(self, propinfo)
  if null == propinfo then
    return
  end
  if propinfo == nil or propinfo.weapon == nil then
    return
  end
  local skinID = propinfo.weapon.skin_id
  local skinInfo = self:GetWeaponSkinInfoFromSkinID(skinID)
  ItemBase.SetWeaponSkinInfo2PropInfo(propinfo, skinInfo)
end

-- Original source @WeaponAssemblyServer.lua, lines 722-725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WeaponAssemblyServer][string:GetWeaponSkinInfoFromSkinID]
WeaponAssemblyServer.GetWeaponSkinInfoFromSkinID = function(self, skinID)
  local skinInfo = self._weaponSkinInfos[skinID]
  return skinInfo
end

return WeaponAssemblyServer
