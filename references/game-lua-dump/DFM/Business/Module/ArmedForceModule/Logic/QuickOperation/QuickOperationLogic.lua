-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.QuickOperation.QuickOperationLogic
-- Debug source: @QuickOperationLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/QuickOperation/QuickOperationLogic.lua
-- Native chunk: module_bytecode/000203_QuickOperationLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local QuickOperationDataBulletStruct = require("DFM.Business.Module.ArmedForceModule.Data.QuickOperationDataBulletStruct")
local QuickOperationDataMedicineStruct = require("DFM.Business.Module.ArmedForceModule.Data.QuickOperationDataMedicineStruct")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local FWeaponDataAttribute = import("WeaponDataAttribute")
local UAttackLevelDetailCorrectionManager = import("AttackLevelDetailCorrectionManager")
local attackLevelDetailCorrectionMgr = UAttackLevelDetailCorrectionManager.Get()
local UAmmoDataManager = import("AmmoDataManager")
local ammoMgr = UAmmoDataManager.Get()
local QuickOperationLogic = {}

function QuickOperationLogic.GenQuickOperationDataInfo(eSubViewType)
  local fitIdsMap = {}
  local quickOperationDataStructClass
  if eSubViewType == Module.ArmedForce.Config.ESubViewType.Medicine then
    fitIdsMap = QuickOperationLogic.GetQuickOperationMedicineIdsMap()
    quickOperationDataStructClass = QuickOperationDataMedicineStruct
  elseif eSubViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
    fitIdsMap = QuickOperationLogic.GetQuickOperationBulletIdsMap()
    quickOperationDataStructClass = QuickOperationDataBulletStruct
  end
  local limitGroupDataMap = {}
  for type, idsList in pairs(fitIdsMap) do
    for _, id in ipairs(idsList) do
      local depositoryItems = {}
      local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(id)
      if not quickOperationDataInfo then
        quickOperationDataInfo = quickOperationDataStructClass:NewIns(id)
        Module.ArmedForce.Field:SetQuickOperationDataInfo(quickOperationDataInfo)
        if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
          local arenaShopLimitType = quickOperationDataInfo:GetArenaShopLimitType()
          if 0 < arenaShopLimitType then
            local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
            if goods then
              local usedLimitNum, totalLimitNum = goods:GetArenaShopGroupInfo()
              local limitGroupData = limitGroupDataMap[arenaShopLimitType]
              if limitGroupData then
                if limitGroupData.usedLimitNum ~= usedLimitNum or limitGroupData.totalLimitNum ~= totalLimitNum then
                  logerror("QuickOperationLogic.GenQuickOperationDataInfo 处理限购组 数量对不上", limitGroupData.usedLimitNum, usedLimitNum, limitGroupData.totalLimitNum, totalLimitNum)
                  limitGroupData = {usedLimitNum = usedLimitNum, totalLimitNum = totalLimitNum}
                  limitGroupDataMap[arenaShopLimitType] = limitGroupData
                end
              else
                limitGroupData = {usedLimitNum = usedLimitNum, totalLimitNum = totalLimitNum}
                limitGroupDataMap[arenaShopLimitType] = limitGroupData
              end
            end
          end
        end
      end
    end
  end
  Module.ArmedForce.Field:SetlimitGroupDataMap(limitGroupDataMap)
  if eSubViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
    QuickOperationLogic.InitAllWeaponBulletMoveNum()
  end
end

function QuickOperationLogic.GetQuickOperationMedicineIdsMap()
  local idsMap = {}
  local itemHealthtab = Module.ArmedForce.Config.itemHealthtab
  for itemId, value in pairs(itemHealthtab) do
    local id = tonumber(itemId)
    local bTransaction
    if ItemOperaTool.CheckRunSolChallengeMode() then
      bTransaction = Server.ShopServer:CheckItemIdIsOnSell(id)
    elseif Server.ComparePriceServer:GetIsInAuctionFailover() then
      bTransaction = Server.ShopServer:CheckItemIdIsOnSell(id)
    else
      bTransaction = Server.AuctionServer:CheckIsInSaleList(id)
      bTransaction = bTransaction and Server.AuctionServer:CheckTransactionSellIsOpenById(id)
    end
    if bTransaction then
      declare_if_nil(idsMap, value.MedicineType, {})
      table.insert(idsMap[value.MedicineType], id)
    end
  end
  return idsMap
end

function QuickOperationLogic.GetQuickOperationBulletIdsMap()
  local idsMap = {}
  local ammoDataTable = Module.ArmedForce.Config.ammoDataTable
  
  local function fSetQuickOperationBulletInfo(slotType)
    local presetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
    presetSlot:ResetSlot()
    local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
    if slotGroupId == ESlotGroup.OutFit then
      local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(slotType)
      if equipPosition and equipPosition.load_props[1] then
        local weaponPropInfo = equipPosition.load_props[1]
        local presetWeapon = ItemBase:NewIns(weaponPropInfo.id, weaponPropInfo.gid)
        local propInfo = {}
        deepcopy(propInfo, weaponPropInfo)
        local bullets = {}
        for i, bulletPropInfo in ipairs(propInfo.weapon.load_bullets) do
          local bullet = table.find(bullets, function(v, k)
            return v.id == bulletPropInfo.id
          end)
          if bullet then
            bullet.num = bullet.num + bulletPropInfo.num
          else
            table.insert(bullets, {
              id = bulletPropInfo.id,
              num = bulletPropInfo.num
            })
          end
        end
        propInfo.weapon.load_bullets = bullets
        presetWeapon:SetRawPropInfo(propInfo)
        presetWeapon:AddToSlot(presetSlot)
        Server.InventoryServer:AddItemToList(presetWeapon, presetSlot)
        for _, value in pairs(ammoDataTable) do
          if ammoMgr:IsMatchWeapon(weaponPropInfo.id, value.ItemId) and value.bAvailable then
            declare_if_nil(idsMap, slotType, {})
            table.insert(idsMap[slotType], value.ItemId)
          end
        end
      end
    else
      local weaponSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
      local weapon = weaponSlot:GetEquipItem()
      if weapon then
        local presetWeapon = ItemBase:NewIns(weapon.id, weapon.gid)
        local propInfo = {}
        local rawPropInfo = weapon:GetRawPropInfo()
        if rawPropInfo then
          deepcopy(propInfo, rawPropInfo)
          local bullets = {}
          for i, bulletPropInfo in ipairs(propInfo.weapon.load_bullets) do
            local bullet = table.find(bullets, function(v, k)
              return v.id == bulletPropInfo.id
            end)
            if bullet then
              bullet.num = bullet.num + bulletPropInfo.num
            else
              table.insert(bullets, {
                id = bulletPropInfo.id,
                num = bulletPropInfo.num
              })
            end
          end
          propInfo.weapon.load_bullets = bullets
          presetWeapon:SetRawPropInfo(propInfo)
        end
        presetWeapon:AddToSlot(presetSlot)
        Server.InventoryServer:AddItemToList(presetWeapon, presetSlot)
        for _, value in pairs(ammoDataTable) do
          if ammoMgr:IsMatchWeapon(weapon.id, value.ItemId) and value.bAvailable then
            declare_if_nil(idsMap, slotType, {})
            table.insert(idsMap[slotType], value.ItemId)
          end
        end
      end
    end
  end
  
  fSetQuickOperationBulletInfo(ESlotType.MainWeaponLeft)
  fSetQuickOperationBulletInfo(ESlotType.MainWeaponRight)
  fSetQuickOperationBulletInfo(ESlotType.Pistrol)
  return idsMap
end

function QuickOperationLogic.InitAllWeaponBulletMoveNum()
  local function fFindWeaponBullet(slotType)
    local weaponSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
    
    local weaponItem = weaponSlot:GetEquipItem()
    if weaponItem then
      local propinfo = weaponItem:GetRawPropInfo()
      local weaponInfo = propinfo.weapon
      local bulletPropInfos = weaponInfo.load_bullets
      for _, propInfo in ipairs(bulletPropInfos) do
        local id = propInfo.id
        local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(id)
        if quickOperationDataInfo then
          local operateMoveNum = propInfo.num
          quickOperationDataInfo:AddWeaponBulletMoveNum(weaponItem, operateMoveNum)
        end
      end
    end
  end
  
  fFindWeaponBullet(ESlotType.MainWeaponLeft)
  fFindWeaponBullet(ESlotType.MainWeaponRight)
  fFindWeaponBullet(ESlotType.Pistrol)
end

QuickOperationLogic.WeaponTypeList = {
  ESlotType.MainWeaponLeft,
  ESlotType.MainWeaponRight,
  ESlotType.Pistrol
}
QuickOperationLogic.ContainerSlotTypeList = {
  ESlotType.ChestHangingContainer,
  ESlotType.Pocket,
  ESlotType.BagContainer,
  ESlotType.SafeBoxContainer
}
QuickOperationLogic.IgnoreContainer = {
  [ESlotType.BagContainer] = true,
  [ESlotType.SafeBoxContainer] = true,
  [ESlotType.ChestHangingContainer] = true,
  [ESlotType.Pocket] = true
}

function QuickOperationLogic.BuyAndCarryQuickOperationDatas(subType)
  local function fFinishCallBack()
    logwarning("QuickOperationLogic 快速配置 步骤四 快速配置结束！！！")
    
    Module.ArmedForce.Config.evtFinishQuickOperationData:Invoke()
  end
  
  local function fBuyAndCarryQuickOperationDataCallback(bSuccess)
    logwarning("QuickOperationLogic 快速配置 步骤三", subType, bSuccess)
    if not bSuccess then
      fFinishCallBack()
      return
    end
    if subType == Module.ArmedForce.Config.ESubViewType.Bullet then
      QuickOperationLogic.WeaponBulletQuickOperationDataAddOp(bSuccess, fFinishCallBack)
    elseif subType == Module.ArmedForce.Config.ESubViewType.Medicine then
      fFinishCallBack()
    end
  end
  
  local function fMoveQuickOperationDataCallback()
    logwarning("QuickOperationLogic 快速配置 步骤二")
    QuickOperationLogic.BuyAndCarryQuickOperationDataOp(fBuyAndCarryQuickOperationDataCallback, subType)
  end
  
  local function fRemoveWeaponBulletCallBack()
    QuickOperationLogic.MoveQuickOperationDataOp(fMoveQuickOperationDataCallback)
  end
  
  logwarning("QuickOperationLogic 快速配置 步骤一", subType)
  if subType == Module.ArmedForce.Config.ESubViewType.Medicine then
    QuickOperationLogic.MoveQuickOperationDataOp(fMoveQuickOperationDataCallback)
  elseif subType == Module.ArmedForce.Config.ESubViewType.Bullet then
    QuickOperationLogic.WeaponBulletQuickOperationDataRemoveOp(fRemoveWeaponBulletCallBack)
  end
end

function QuickOperationLogic.MoveQuickOperationDataOp(fCallback, slotGroupId)
  slotGroupId = setdefault(slotGroupId, ESlotGroup.Preset)
  local snapshots = {}
  local gidsMap = {}
  
  local function fFindSlotGids(slotType)
    local groupId = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
    local slot = Server.InventoryServer:GetSlot(slotType, groupId)
    if slotType == ESlotType.SafeBoxContainer and slot and Module.Inventory:CheckSafeBoxExpiredStatus() then
      logerror("QuickOperationLogic.MoveQuickOperationDataOp fFindSlotGids 安全箱过期了， 过滤掉安全箱的快照数据")
      return
    end
    if slot then
      local items = slot:GetItems()
      if items and not table.isempty(items) then
        for _, item in pairs(items) do
          declare_if_nil(gidsMap, item.id, {})
          if table.indexof(gidsMap[item.id], item.gid) == 0 then
            table.insert(gidsMap[item.id], item.gid)
          else
            local pbLocation = item:GetRawPropInfo().loc
            logerror(string.format("QuickOperationLogic 快速配置 player槽位空间里有相同gid的道具：槽位 = %s, id = %s, gid = %s, num = %s, space = %s, pbLocation = (start_x = %s, start_y = %s, x = %s, y = %s, rotate = %s)", slotType, item.id, item.gid, item.num, pbLocation.space_id, pbLocation.start_x, pbLocation.start_y, pbLocation.x, pbLocation.y, pbLocation.rotate))
          end
        end
      end
    end
  end
  
  local function fCopySlotProps(slotType)
    local groupId = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
    local operationSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
    local playerContainerSlot = Server.InventoryServer:GetSlot(slotType, groupId)
    if operationSlot and playerContainerSlot then
      local bInitSpaces = true
      if slotType ~= ESlotType.Pocket then
        local containerType = playerContainerSlot:GetContainerType()
        local playerEquipContainerSlot = Server.InventoryServer:GetSlot(containerType)
        local equipment = playerEquipContainerSlot:GetEquipItem()
        if not equipment then
          bInitSpaces = false
        elseif slotType == ESlotType.SafeBoxContainer then
          local equipmentFeature = equipment:GetFeature(EFeatureType.Equipment)
          if equipmentFeature:GetExpiredStatus() then
            logerror("QuickOperationLogic.MoveQuickOperationDataOp fCopySlotProps 安全箱过期了， 过滤掉安全箱的快照数据")
            return
          end
        end
      end
      if bInitSpaces then
        local allSpaces = operationSlot:GetAllSpaces()
        for _, space in pairs(allSpaces) do
          local bodyPosPropSnapshot = pb.BodyPosPropSnapshot:New()
          bodyPosPropSnapshot.pos = slotType
          bodyPosPropSnapshot.space = space.index
          bodyPosPropSnapshot.props = {}
          table.insert(snapshots, bodyPosPropSnapshot)
        end
      end
      local items = operationSlot:GetItems()
      if items and not table.isempty(items) then
        for _, item in pairs(items) do
          local prop = {}
          local pbLocation = item:GetRawPropInfo().loc
          local originalGid = item:GetRawPropInfo().originalGid
          local space = pbLocation.space_id
          local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(item.id)
          if quickOperationDataInfo then
            local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(item.gid)
            if quickOperationItemData then
              local moveNum = quickOperationItemData.moveNum
              if 0 < moveNum then
                prop.id = item.id
                prop.position = slotType
                prop.loc = pbLocation
                prop.num = moveNum
                if originalGid then
                  prop.gid = originalGid
                  if gidsMap[item.id] and not table.isempty(gidsMap[item.id]) then
                    table.removebyvalue(gidsMap[item.id], originalGid)
                  end
                elseif gidsMap[item.id] and not table.isempty(gidsMap[item.id]) then
                  local findGid = table.find(gidsMap[item.id], function(v, k)
                    return v == item.gid
                  end)
                  if findGid then
                    prop.gid = findGid
                    findGid = table.removebyvalue(gidsMap[item.id], findGid)
                  else
                    findGid = table.remove(gidsMap[item.id])
                    prop.gid = findGid
                  end
                else
                  prop.gid = nil
                end
                local targetBodyPosPropSnapshot = table.find(snapshots, function(v, k)
                  return v.space == space and v.pos == slotType
                end)
                if targetBodyPosPropSnapshot then
                  table.insert(targetBodyPosPropSnapshot.props, prop)
                end
              end
            end
          else
            prop.id = item.id
            prop.position = slotType
            prop.loc = pbLocation
            prop.gid = item.gid
            prop.num = item.num
            local targetBodyPosPropSnapshot = table.find(snapshots, function(v, k)
              return v.space == space and v.pos == slotType
            end)
            if targetBodyPosPropSnapshot then
              table.insert(targetBodyPosPropSnapshot.props, prop)
            end
          end
          loginfo(string.format("QuickOperationLogic 快速配置 快照数据：槽位 = %s, id = %s, num = %s, space = %s, pbLocation = (start_x = %s, start_y = %s, x = %s, y = %s, rotate = %s)", slotType, item.id, item.num, space, pbLocation.start_x, pbLocation.start_y, pbLocation.x, pbLocation.y, pbLocation.rotate))
        end
      end
    end
  end
  
  for _, slotType in ipairs(QuickOperationLogic.ContainerSlotTypeList) do
    fFindSlotGids(slotType)
  end
  for _, slotType in ipairs(QuickOperationLogic.ContainerSlotTypeList) do
    fCopySlotProps(slotType)
  end
  
  local function fMoveCallback(res)
    if res.result == 0 then
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemMoveContainer)
      if fCallback then
        fCallback()
      end
    else
      logerror("QuickOperationLogic 快速配置 快照协议失败", res.result)
      Module.ArmedForce.Config.evtFinishQuickOperationData:Invoke()
    end
  end
  
  Server.ArmedForceServer:ReqDepositAssemblySyncBodyContainer(snapshots, fMoveCallback)
end

function QuickOperationLogic.BuyAndCarryQuickOperationDataOp(fCallback, subType, slotGroupId)
  slotGroupId = setdefault(slotGroupId, ESlotGroup.Preset)
  local cheapBuyItems = {}
  local allQuickOperationDataInfo = Module.ArmedForce.Field:GetAllQuickOperationDataInfo()
  for id, quickOperationDataInfo in pairs(allQuickOperationDataInfo) do
    local totalBuyNum = quickOperationDataInfo:GetBuyNum()
    if 0 < totalBuyNum then
      local allMatchItems = Server.InventoryServer:GetItemsById(id, slotGroupId)
      for index, item in ipairs(allMatchItems) do
        local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(item.gid)
        if quickOperationItemData then
          local buyNum = quickOperationItemData.buyNum
          if 0 < buyNum then
            local pbLocation = item:GetRawPropInfo().loc
            local findCheapBuyItem = table.find(cheapBuyItems, function(v, k)
              return v.id == id and v.targetSlotType == pbLocation.pos
            end)
            if findCheapBuyItem then
              local buyLocation = {num = buyNum, location = pbLocation}
              findCheapBuyItem.num = findCheapBuyItem.num + buyNum
              table.insert(findCheapBuyItem.buyLocations, buyLocation)
            else
              do
                local buyLocation = {num = buyNum, location = pbLocation}
                local cheapBuyItem = {
                  id = id,
                  num = buyNum,
                  targetSlotType = pbLocation.pos,
                  buyLocations = {}
                }
                table.insert(cheapBuyItem.buyLocations, buyLocation)
                table.insert(cheapBuyItems, cheapBuyItem)
              end
            end
          end
        end
      end
    end
    if quickOperationDataInfo.itemMainType == EItemType.Bullet then
      local weaponBulletBuyNum = quickOperationDataInfo:GetWeaponBulletBuyNum()
      if 0 < weaponBulletBuyNum then
        local findCheapBuyItem = table.find(cheapBuyItems, function(v, k)
          return v.id == id and v.targetSlotType == ESlotType.MainContainer
        end)
        if findCheapBuyItem then
          findCheapBuyItem.num = findCheapBuyItem.num + weaponBulletBuyNum
        else
          local cheapBuyItem = {
            id = id,
            num = weaponBulletBuyNum,
            targetSlotType = ESlotType.MainContainer
          }
          table.insert(cheapBuyItems, cheapBuyItem)
        end
      end
    end
  end
  
  local function fProcessCallBack(bSuccess)
    LogAnalysisTool.DoSendPresetPriceFluctuationFlowLog()
    Module.ArmedForce.Config.evtApplyQuickOperationData:Invoke()
    if fCallback then
      fCallback(bSuccess)
    end
  end
  
  if not table.isempty(cheapBuyItems) then
    local scene
    if subType == Module.ArmedForce.Config.ESubViewType.Medicine then
      scene = CSCheapBuyScene.CheapBuyScene_PresetDrug
      LogAnalysisTool.SetPresetPriceFluctuationFlowValueByStr("PresetScene", PresetScene.PresetScene_Drug)
    elseif subType == Module.ArmedForce.Config.ESubViewType.Bullet then
      scene = CSCheapBuyScene.CheapBuyScene_PresetBullet
      LogAnalysisTool.SetPresetPriceFluctuationFlowValueByStr("PresetScene", PresetScene.PresetScene_Bullet)
    end
    Module.ComparePrice:DoCheapBuyBatch(cheapBuyItems, scene, fProcessCallBack)
  elseif fCallback then
    fCallback(true)
  end
end

function QuickOperationLogic.WeaponBulletQuickOperationDataRemoveOp(fCallback)
  local lastCommonds = {}
  
  local function fRemoveBullet(slotType)
    local groupId = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
    local playerWeaponSlot = Server.InventoryServer:GetSlot(slotType, groupId)
    local playerWeapon = playerWeaponSlot:GetEquipItem()
    if playerWeapon then
      local propInfo = playerWeapon:GetRawPropInfo()
      local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
      for _, bulletPropInfo in ipairs(bullets) do
        local id = bulletPropInfo.id
        local gid = bulletPropInfo.gid
        local operateNum = bulletPropInfo.num
        logwarning(string.format("QuickOperationLogic 快速配置 ==> 武器卸下子弹 slotType = %s, playerWeapon.name= %s , id = %s, operateNum = %s", slotType, playerWeapon.name, id, operateNum))
        Module.Gunsmith:AddBulletOperateCmd(lastCommonds, BulletOperateType.eBulletOperate_UnLoad, id, gid, operateNum, playerWeapon.id, playerWeapon.gid)
      end
    end
  end
  
  for _, slotType in ipairs(QuickOperationLogic.WeaponTypeList) do
    fRemoveBullet(slotType)
  end
  
  local function fCSDepositOperateBulletRes(res)
    if res.result == 0 then
      if fCallback then
        fCallback()
      end
    else
      logerror(string.format("QuickOperationLogic 快速配置 fCSDepositOperateBulletRes 子弹操作回包失败 %s", res.result))
      Module.ArmedForce.Config.evtFinishQuickOperationData:Invoke()
    end
  end
  
  if not table.isempty(lastCommonds) then
    Server.GunsmithServer:CSDepositOperateBulletReq(lastCommonds, fCSDepositOperateBulletRes)
  elseif fCallback then
    fCallback()
  end
end

function QuickOperationLogic.WeaponBulletQuickOperationDataAddOp(bSuccess, fCallback)
  if bSuccess then
    local mapBulletUsed = {}
    local lastCommonds = {}
    
    local function fAddBullet(slotType)
      local weaponSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
      local groupId = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
      local playerWeaponSlot = Server.InventoryServer:GetSlot(slotType, groupId)
      local weapon = weaponSlot:GetEquipItem()
      local playerWeapon = playerWeaponSlot:GetEquipItem()
      if weapon and playerWeapon then
        local propInfo = weapon:GetRawPropInfo()
        local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
        for _, bulletPropInfo in ipairs(bullets) do
          local id = bulletPropInfo.id
          local operateNum = bulletPropInfo.num
          local allMatchItems = Server.InventoryServer:GetItemsById(id, groupId)
          for _, moveItem in ipairs(allMatchItems) do
            if operateNum <= 0 then
              break
            end
            local inSlotType = moveItem.InSlot.SlotType
            if not QuickOperationLogic.IgnoreContainer[inSlotType] then
              if mapBulletUsed[moveItem.gid] then
                if mapBulletUsed[moveItem.gid] < moveItem.num then
                  local optNum = math.min(operateNum, moveItem.num - mapBulletUsed[moveItem.gid])
                  logwarning(string.format("QuickOperationLogic 快速配置 WeaponBulletQuickOperationDataAddOp ==> 武器添加子弹 slotType = %s, playerWeapon.name= %s , id = %s, operateNum = %s", slotType, playerWeapon.name, id, operateNum))
                  Module.Gunsmith:AddBulletOperateCmd(lastCommonds, BulletOperateType.eBulletOperate_Load, moveItem.id, moveItem.gid, optNum, playerWeapon.id, playerWeapon.gid)
                  operateNum = operateNum - optNum
                  mapBulletUsed[moveItem.gid] = mapBulletUsed[moveItem.gid] + optNum
                end
              else
                local optNum = math.min(operateNum, moveItem.num)
                logwarning(string.format("QuickOperationLogic 快速配置 WeaponBulletQuickOperationDataAddOp ==> 武器添加子弹 slotType = %s, playerWeapon.name= %s , id = %s, operateNum = %s", slotType, playerWeapon.name, id, operateNum))
                Module.Gunsmith:AddBulletOperateCmd(lastCommonds, BulletOperateType.eBulletOperate_Load, moveItem.id, moveItem.gid, optNum, playerWeapon.id, playerWeapon.gid)
                operateNum = operateNum - optNum
                mapBulletUsed[moveItem.gid] = optNum
              end
            end
          end
          if 0 < operateNum then
            logerror("QuickOperationLogic 快速配置 WeaponBulletQuickOperationDataAddOp ==> There are not enough bullets in the warehouse", slotType, playerWeapon.name, id, operateNum)
          end
        end
      end
    end
    
    for _, slotType in ipairs(QuickOperationLogic.WeaponTypeList) do
      fAddBullet(slotType)
    end
    
    local function fCSDepositOperateBulletRes()
      if fCallback then
        fCallback()
      end
    end
    
    if not table.isempty(lastCommonds) then
      Server.GunsmithServer:CSDepositOperateBulletReq(lastCommonds, fCSDepositOperateBulletRes)
    elseif fCallback then
      fCallback()
    end
  end
end

function QuickOperationLogic.ShowUnlockTips(goods)
  local unlockLvRichText = ""
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    unlockLvRichText = QuickOperationLogic.GetSOLChallengeUnlockTips(goods)
  else
    unlockLvRichText = QuickOperationLogic.GetDefaultUnlockTips(goods)
  end
  Module.CommonTips:ShowSimpleTip(unlockLvRichText)
end

function QuickOperationLogic.GetDefaultUnlockTips(goods)
  local unlockLvRichText = ""
  local unlockInfos = goods:GetUnlockInfos()
  local unlockShop = unlockInfos.shopInfo == nil and true or unlockInfos.shopInfo.bUnlock
  local unlockAuction = unlockInfos.auctionInfo.bUnlock
  if goods:GetIsUnlock() and not goods:GetIsSufficient() then
    unlockLvRichText = Module.ArmedForce.Config.Loc.ShopItemSoldOut
  elseif not unlockShop and not unlockAuction then
    unlockLvRichText = Module.ArmedForce.Config.Loc.IsLock
  elseif unlockShop and not unlockAuction then
    local bTransaction = Server.AuctionServer:CheckIsInSaleList(id)
    if bTransaction then
      unlockLvRichText = unlockInfos.auctionInfo.unlockTips
    else
      unlockLvRichText = Module.ArmedForce.Config.Loc.NoPurchaseChannels
    end
  elseif not unlockShop and unlockAuction then
    unlockLvRichText = unlockInfos.shopInfo.unlockTips
  end
  return unlockLvRichText
end

function QuickOperationLogic.GetSOLChallengeUnlockTips(goods)
  local unlockLvRichText = ""
  local shopItem = goods:GetShopItem()
  if shopItem then
    if shopItem:GetIsUnlock() and not shopItem:GetIsSufficient() then
      local arenaShopLimitType = goods:GetArenaShopLimitType()
      if 0 < arenaShopLimitType then
        unlockLvRichText = Module.ArmedForce.Config.Loc.ThePurchaseLimitGroupHasBeenReached
      else
        unlockLvRichText = Module.ArmedForce.Config.Loc.ShopItemSoldOut
      end
    else
      unlockLvRichText = shopItem:GetUnlockLvText(true)
    end
  else
    unlockLvRichText = Module.ArmedForce.Config.Loc.NoPurchaseChannels
  end
  return unlockLvRichText
end

function QuickOperationLogic.TryGetOperateNum(quickOperationDataInfo, needNum, maxStackCount)
  if 0 < needNum then
    local itemId = quickOperationDataInfo:GetItemId()
    local remainDepositoryNum = quickOperationDataInfo:GetDepositoryNum()
    local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(itemId)
    local bCanBuy = goods and goods:GetIsUnlock() and goods:GetIsSufficient()
    if bCanBuy then
      local operateNum = math.min(maxStackCount, needNum)
      if Module.LobbySOLChallenge:CheckInSOLChallengeMode() and needNum > remainDepositoryNum then
        local arenaShopLimitType = quickOperationDataInfo:GetArenaShopLimitType()
        if 0 < arenaShopLimitType then
          local limitGroupData = Module.ArmedForce.Field:GetlimitGroupDataByType(arenaShopLimitType)
          if limitGroupData then
            local curUsedLimitNum = limitGroupData.usedLimitNum
            local curTotalLimitNum = limitGroupData.totalLimitNum
            local remainLimitNum = curTotalLimitNum - curUsedLimitNum
            operateNum = math.min(remainLimitNum + remainDepositoryNum, operateNum)
          else
            logerror("QuickOperationLogic.TryGetOperateNum找不到限购data，数据有问题", arenaShopLimitType, itemId)
          end
        end
      end
      return operateNum
    else
      local operateNum = math.min(maxStackCount, math.min(needNum, remainDepositoryNum))
      local bShowQuickOperationTipsed = Module.ArmedForce.Field:IsShowQuickOperationTipsed()
      if not bShowQuickOperationTipsed and needNum > operateNum then
        Module.ArmedForce.Field:SetShowQuickOperationTipsed(true)
        QuickOperationLogic.ShowUnlockTips(goods)
      end
      return operateNum
    end
  else
    return 0
  end
end

function QuickOperationLogic.TryGetOperateNum_Outfit(quickOperationDataInfo, needNum, maxStackCount)
  if 0 < needNum then
    local itemId = quickOperationDataInfo:GetItemId()
    local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(itemId)
    local bCanBuy = goods and goods:GetIsUnlock()
    if bCanBuy then
      local operateNum = math.min(maxStackCount, needNum)
      return operateNum
    else
      local bShowQuickOperationTipsed = Module.ArmedForce.Field:IsShowQuickOperationTipsed()
      if not bShowQuickOperationTipsed then
        Module.ArmedForce.Field:SetShowQuickOperationTipsed(true)
        QuickOperationLogic.ShowUnlockTips(goods)
      end
      return 0
    end
  else
    return 0
  end
end

function QuickOperationLogic.TryIncreaseToSlot(quickOperationDataInfo, needNum, slotIncreaseDataMap, fCalculateOperateNum, fTryGetOperateNum)
  fTryGetOperateNum = setdefault(fTryGetOperateNum, QuickOperationLogic.TryGetOperateNum)
  
  local function fTryIncreaseToSlot(slotType)
    if 0 < needNum then
      needNum = QuickOperationLogic._TryIncreaseAlreadyItemViewProcess(quickOperationDataInfo, slotType, needNum, slotIncreaseDataMap, fCalculateOperateNum, fTryGetOperateNum)
      if 0 < needNum then
        needNum = QuickOperationLogic._TryIncreaseRemainProcess(quickOperationDataInfo, slotType, needNum, slotIncreaseDataMap, fCalculateOperateNum, fTryGetOperateNum)
      end
    end
  end
  
  local containersInOrder = ItemOperaTool.GetContainerOrderByItem(quickOperationDataInfo:GetItem())
  for _, slotType in ipairs(containersInOrder) do
    fTryIncreaseToSlot(slotType)
  end
  return needNum
end

function QuickOperationLogic._TryIncreaseAlreadyItemViewProcess(quickOperationDataInfo, slotType, needNum, slotIncreaseDataMap, fCalculateOperateNum, fTryGetOperateNum)
  local itemId = quickOperationDataInfo:GetItemId()
  local maxStackCount = quickOperationDataInfo:GetMaxStackCount()
  local presetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
  local allItemDatas = quickOperationDataInfo:GetAllItemDatas()
  for gid, itemData in pairs(allItemDatas) do
    if needNum == 0 then
      break
    end
    local item = Server.InventoryServer:GetItemByGid(gid, ESlotGroup.Preset)
    local curNum = itemData.moveNum + itemData.buyNum
    if item and 0 < curNum and item.id == itemId and maxStackCount > item.num then
      local lackNum = maxStackCount - item.num
      local operateNum = fTryGetOperateNum(quickOperationDataInfo, math.min(needNum, lackNum), maxStackCount)
      if operateNum == 0 then
        break
      end
      if 0 < operateNum then
        needNum = needNum - operateNum
        item:ClientSetNum(item.num + operateNum)
        declare_if_nil(slotIncreaseDataMap, slotType, {})
        table.insert(slotIncreaseDataMap[slotType], {item = item, operateNum = operateNum})
        if fCalculateOperateNum then
          fCalculateOperateNum(quickOperationDataInfo, item, operateNum)
        end
      end
    end
  end
  return needNum
end

function QuickOperationLogic._TryIncreaseRemainProcess(quickOperationDataInfo, slotType, needNum, slotIncreaseDataMap, fCalculateOperateNum, fTryGetOperateNum)
  local itemId = quickOperationDataInfo:GetItemId()
  local maxStackCount = quickOperationDataInfo:GetMaxStackCount()
  local presetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  while 0 < needNum do
    local operateNum = fTryGetOperateNum(quickOperationDataInfo, math.min(needNum, maxStackCount), maxStackCount)
    if operateNum == 0 then
      if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
        local bShowQuickOperationTipsed = Module.ArmedForce.Field:IsShowQuickOperationTipsed()
        if not bShowQuickOperationTipsed and slotType == ESlotType.SafeBoxContainer then
          Module.ArmedForce.Field:SetShowQuickOperationTipsed(true)
          Module.ArmedForce.Config.evtLimitgroupFlash:Invoke()
          Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.ThePurchaseLimitGroupHasBeenReached)
        end
      end
      break
    end
    local operateItem = ItemBase:NewIns(itemId)
    local targetLoc = presetSlot:TryFindLocationForItem(operateItem)
    if targetLoc then
      local prop
      local groupId = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
      if quickOperationDataInfo.itemMainType == EItemType.Medicine and slotGroupId == groupId then
        prop = quickOperationDataInfo:GetDepositoryPropInfo()
        if not prop then
          prop = pb.PropInfo:New()
          prop.id = itemId
          prop.num = operateNum
        end
        prop.position = slotType
        prop.gid = GetGid()
      else
        prop = pb.PropInfo:New()
        prop.id = itemId
        prop.num = operateNum
        prop.position = slotType
        prop.gid = GetGid()
      end
      operateItem:SetRawPropInfo(prop)
      operateItem:FreshRawPropInfoByLoc(targetLoc)
      operateItem:AddToSlot(presetSlot)
      Server.InventoryServer:AddItemToList(operateItem, presetSlot)
      presetSlot:SetItemPosFromLoc(operateItem, targetLoc)
      declare_if_nil(slotIncreaseDataMap, slotType, {})
      table.insert(slotIncreaseDataMap[slotType], {item = operateItem, operateNum = operateNum})
      needNum = needNum - operateNum
      if fCalculateOperateNum then
        fCalculateOperateNum(quickOperationDataInfo, operateItem, operateNum)
      end
    else
      local bShowQuickOperationTipsed = Module.ArmedForce.Field:IsShowQuickOperationTipsed()
      if not bShowQuickOperationTipsed and slotType == ESlotType.SafeBoxContainer then
        Module.ArmedForce.Field:SetShowQuickOperationTipsed(true)
        Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.SpaceInsufficientUnableToAdd)
      end
      break
    end
  end
  return needNum
end

function QuickOperationLogic.GetQuickOperationDataCost()
  local curPriceValues = {}
  local allQuickOperationDataInfo = Module.ArmedForce.Field:GetAllQuickOperationDataInfo()
  for id, quickOperationDataInfo in pairs(allQuickOperationDataInfo) do
    local buyNum = quickOperationDataInfo:GetBuyNum()
    local allBuyNum = 0
    if quickOperationDataInfo.itemMainType == EItemType.Bullet then
      local weaponBulletBuyNum = quickOperationDataInfo:GetWeaponBulletBuyNum()
      allBuyNum = buyNum + weaponBulletBuyNum
    elseif quickOperationDataInfo.itemMainType == EItemType.Medicine then
      allBuyNum = buyNum
    end
    if 0 < allBuyNum then
      local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
      if goods then
        local actualBuyNum = allBuyNum
        local shopItem = goods:GetShopItem()
        if shopItem then
          local currentStock = shopItem:GetCurrentStock()
          actualBuyNum = math.min(allBuyNum, currentStock)
        end
        if 0 < actualBuyNum then
          local cheapBuyChannel, minPrice, currencyClientType = goods:GetMinPrice()
          local totalPrice = minPrice * actualBuyNum
          if not curPriceValues[currencyClientType] then
            curPriceValues[currencyClientType] = totalPrice
          else
            curPriceValues[currencyClientType] = totalPrice + curPriceValues[currencyClientType]
          end
        end
      end
    end
  end
  if curPriceValues and next(curPriceValues) then
    return curPriceValues
  end
  return nil
end

function QuickOperationLogic.CheckAllQuickOperationDataInfoSoldOutAbnormal()
  local allQuickOperationDataInfo = Module.ArmedForce.Field:GetAllQuickOperationDataInfo()
  for id, quickOperationDataInfo in pairs(allQuickOperationDataInfo) do
    local buyNum = quickOperationDataInfo:GetBuyNum()
    local allBuyNum = 0
    if quickOperationDataInfo.itemMainType == EItemType.Bullet then
      local weaponBulletBuyNum = quickOperationDataInfo:GetWeaponBulletBuyNum()
      allBuyNum = buyNum + weaponBulletBuyNum
    elseif quickOperationDataInfo.itemMainType == EItemType.Medicine then
      allBuyNum = buyNum
    end
    if 0 < allBuyNum then
      local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
      if goods then
        if not goods:GetIsUnlock() then
          return true
        end
        local shopItem = goods:GetShopItem()
        if shopItem then
          local currentStock = shopItem:GetCurrentStock()
          if allBuyNum > currentStock then
            return true
          end
        elseif not goods:GetIsSufficient() then
          return true
        end
      end
    end
  end
  return false
end

function QuickOperationLogic.GetBulletHoverTipsContents(weapon, bulletItem)
  local contents = {}
  local bulletDamageString, penetrateLevelString, armorDamageAttenuationLevelString
  local ammoRow = WeaponHelperTool.GetAmmoConfig(bulletItem.id)
  if weapon then
    local weaponFeature = weapon:GetFeature(EFeatureType.Weapon)
    local desc = weaponFeature:GetRawDescObj()
    local weaponDataAttr = FWeaponDataAttribute()
    weaponDataAttr = WeaponHelperTool.GetWeaponDataAttribute(weaponDataAttr, desc)
    local damage, damageStr = WeaponHelperTool.GetWeaponAttDamge(weaponDataAttr)
    local damageRate = ammoRow.DamageRate
    bulletDamageString = string.format(Module.ArmedForce.Config.Loc.BulletDamage, MathUtil.GetTheSecondDecimal(damage * damageRate))
  end
  local bulletFeature = bulletItem:GetFeature(EFeatureType.Bullet)
  penetrateLevelString = string.format(Module.ArmedForce.Config.Loc.BulletPenetrateLevel, bulletFeature.penetrateLevel)
  local AttackLevelCorrection = attackLevelDetailCorrectionMgr:GetRowByGroupId(ammoRow.AttackGroupId)
  local armorDamageAttenuationLevel = AttackLevelCorrection.DisplayLevelTxt
  armorDamageAttenuationLevelString = string.format(Module.ArmedForce.Config.Loc.ArmorDamageAttenuationLevel, armorDamageAttenuationLevel)
  if bulletDamageString then
    table.insert(contents, bulletDamageString)
  end
  if penetrateLevelString then
    table.insert(contents, penetrateLevelString)
  end
  if armorDamageAttenuationLevelString then
    table.insert(contents, armorDamageAttenuationLevelString)
  end
  return contents
end

function QuickOperationLogic.CalculateOperateNum(quickOperationDataInfo, operateItem, operateNum, bSkipLimitGroup)
  if not quickOperationDataInfo then
    logerror("QuickOperationLogic 快速配置 _CalculateOperateNum quickOperationDataInfo is nil!!!")
    return
  end
  if 0 < operateNum then
    local remainDepositoryNum = quickOperationDataInfo:GetDepositoryNum()
    if 0 < remainDepositoryNum then
      local operateDepositoryNum = math.min(remainDepositoryNum, operateNum)
      quickOperationDataInfo:CalculateMoveNum(operateItem, operateDepositoryNum)
      operateNum = operateNum - operateDepositoryNum
    end
    if 0 < operateNum then
      local opeartionBuyNum = QuickOperationLogic.GetOpeartionBuyNum(quickOperationDataInfo, operateItem, operateNum, bSkipLimitGroup)
      quickOperationDataInfo:CalculateBuyNum(operateItem, opeartionBuyNum)
    end
  else
    local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(operateItem.gid)
    if quickOperationItemData then
      local buyNum = quickOperationItemData.buyNum
      local moveNum = quickOperationItemData.moveNum
      if operateNum < 0 and 0 < buyNum then
        local opeartionBuyNum = QuickOperationLogic.GetOpeartionBuyNum(quickOperationDataInfo, operateItem, operateNum)
        operateNum = operateNum + opeartionBuyNum
        quickOperationDataInfo:CalculateBuyNum(operateItem, -opeartionBuyNum)
      end
      if operateNum < 0 and 0 < moveNum then
        local opeartionMoveNum = math.min(moveNum, -operateNum)
        operateNum = operateNum + opeartionMoveNum
        quickOperationDataInfo:CalculateMoveNum(operateItem, -opeartionMoveNum)
        local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
        if slotGroupId ~= ESlotGroup.OutFit then
          Module.CommonTips:ShowSimpleTip(string.format(Module.ArmedForce.Config.Loc.AlreadyReturnedToWarehouse, operateItem.name))
        end
      end
      assert(operateNum == 0, string.format("减少itemView数量时，最后operateNum 不等于0", operateNum, quickOperationItemData.buyNum, quickOperationItemData.moveNum))
    end
  end
end

function QuickOperationLogic.GetOpeartionBuyNum(quickOperationDataInfo, operateItem, operateNum, bSkipLimitGroup)
  local opeartionBuyNum = 0
  if 0 < operateNum then
    opeartionBuyNum = operateNum
    if not bSkipLimitGroup and Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      local arenaShopLimitType = quickOperationDataInfo:GetArenaShopLimitType()
      if 0 < arenaShopLimitType then
        local limitGroupData = Module.ArmedForce.Field:GetlimitGroupDataByType(arenaShopLimitType)
        if limitGroupData then
          local curUsedLimitNum = limitGroupData.usedLimitNum
          local curTotalLimitNum = limitGroupData.totalLimitNum
          local remainLimitNum = curTotalLimitNum - curUsedLimitNum
          opeartionBuyNum = math.min(remainLimitNum, opeartionBuyNum)
          if opeartionBuyNum ~= operateNum then
            logerror("QuickOperationLogic.GetOpeartionBuyNum 剩下的限购数量和最终操作购买的数量对不上，数据有问题", arenaShopLimitType, quickOperationDataInfo:GetItemId(), curUsedLimitNum, curTotalLimitNum, operateNum)
          end
          limitGroupData.usedLimitNum = limitGroupData.usedLimitNum + opeartionBuyNum
          declare_if_nil(limitGroupData, "buyNum", 0)
          limitGroupData.buyNum = math.max(0, limitGroupData.buyNum + opeartionBuyNum)
          Module.ArmedForce.Field:SetlimitGroupDataByType(arenaShopLimitType, limitGroupData)
        else
          logerror("QuickOperationLogic.GetOpeartionBuyNum 增加 找不到限购data，数据有问题", arenaShopLimitType, quickOperationDataInfo:GetItemId())
        end
      end
    end
  else
    local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(operateItem.gid)
    if quickOperationItemData then
      local buyNum = quickOperationItemData.buyNum
      opeartionBuyNum = math.min(buyNum, -operateNum)
      if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
        local arenaShopLimitType = quickOperationDataInfo:GetArenaShopLimitType()
        if 0 < arenaShopLimitType then
          local limitGroupData = Module.ArmedForce.Field:GetlimitGroupDataByType(arenaShopLimitType)
          if limitGroupData then
            local curUsedLimitNum = limitGroupData.usedLimitNum
            local curTotalLimitNum = limitGroupData.totalLimitNum
            if 0 < curUsedLimitNum then
              opeartionBuyNum = math.min(curUsedLimitNum, opeartionBuyNum)
              limitGroupData.usedLimitNum = limitGroupData.usedLimitNum - opeartionBuyNum
              declare_if_nil(limitGroupData, "buyNum", 0)
              limitGroupData.buyNum = math.max(0, limitGroupData.buyNum - opeartionBuyNum)
              Module.ArmedForce.Field:SetlimitGroupDataByType(arenaShopLimitType, limitGroupData)
            end
          else
            logerror("QuickOperationLogic.GetOpeartionBuyNum 减少 找不到限购data，数据有问题", arenaShopLimitType, quickOperationDataInfo:GetItemId())
          end
        end
      end
    end
  end
  return opeartionBuyNum
end

function QuickOperationLogic.CalculateOperateNum_Outfit(quickOperationDataInfo, operateItem, operateNum)
  if not quickOperationDataInfo then
    logerror("QuickOperationLogic 快速配置 _CalculateOperateNum_Outfit quickOperationDataInfo is nil!!!")
    return
  end
  quickOperationDataInfo:CalculateNum_Outfit(operateItem, operateNum)
end

function QuickOperationLogic.RedistributionQuickOperationData(redistributionIds)
  logwarning("QuickOperationLogic.RedistributionAllQuickOperationData 重新分配开始")
  local allQuickOperationDataInfo = Module.ArmedForce.Field:GetAllQuickOperationDataInfo()
  for id, quickOperationDataInfo in pairs(allQuickOperationDataInfo) do
    if not redistributionIds or redistributionIds[id] then
      quickOperationDataInfo:Redistribution()
    end
  end
end

return QuickOperationLogic
