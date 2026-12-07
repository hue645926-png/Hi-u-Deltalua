-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.OutfitDataLogic
-- Debug source: @OutfitDataLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/ArmedForce/OutfitDataLogic.lua
-- Native chunk: module_bytecode/000194_OutfitDataLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local ItemMatchConditionTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local ArmedForceDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceDataLogic")
local QuickOperationDataMedicineStruct = require("DFM.Business.Module.ArmedForceModule.Data.QuickOperationDataMedicineStruct")
local QuickOperationDataBulletStruct = require("DFM.Business.Module.ArmedForceModule.Data.QuickOperationDataBulletStruct")
local QuickOperationLogic = require("DFM.Business.Module.ArmedForceModule.Logic.QuickOperation.QuickOperationLogic")
local CheckEquipLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.CheckEquipLogic")
local ArmedForceExpiredLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceExpiredLogic")
local EModularWeaponDescCompare = import("EModularWeaponDescCompare")
local UAmmoDataManager = import("AmmoDataManager")
local ammoMgr = UAmmoDataManager.Get()
local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)

local function logPass(step, bPass)
  local log = logwarning
  if not bPass then
    log = logerror
  end
  log("[OutfitDataLogic] 应用方案 是否通过", step, bPass)
end

local OutfitDataLogic = {}
OutfitDataLogic.OutfitTypeList = {
  ESlotType.MainWeaponLeft,
  ESlotType.MainWeaponRight,
  ESlotType.Pistrol,
  ESlotType.BreastPlate,
  ESlotType.Helmet,
  ESlotType.ChestHanging,
  ESlotType.Bag
}
OutfitDataLogic.ContainerTypeList = {
  ESlotType.ChestHangingContainer,
  ESlotType.Pocket,
  ESlotType.BagContainer,
  ESlotType.SafeBoxContainer
}
OutfitDataLogic.WeaponTypeList = {
  ESlotType.MainWeaponLeft,
  ESlotType.MainWeaponRight,
  ESlotType.Pistrol
}
OutfitDataLogic.IgnoreContainer = {
  [ESlotType.BagContainer] = true,
  [ESlotType.SafeBoxContainer] = true,
  [ESlotType.ChestHangingContainer] = true,
  [ESlotType.Pocket] = true
}
local operateList = {
  unEquip = {},
  equip = {},
  buy = {},
  carry = {},
  buyAndCarry = {},
  buyAndAssembly = {}
}
local bExistBuyLimit = false

function OutfitDataLogic.ApplyOperationOutfit()
  operateList = OutfitDataLogic.GenOperateList()
  
  local function fWeaponProcess()
    OutfitDataLogic.UnEquipWeapon()
  end
  
  fWeaponProcess()
end

function OutfitDataLogic.GetErrCode2String(errorCode)
  return Module.CommonTips:GetErrCode2String(errorCode)
end

function OutfitDataLogic.ApplyOutfitError(res, step)
  logerror("[OutfitDataLogic] 应用方案 回包异常 +++++++++++++++++++++++++++", step)
  if res ~= nil then
    Facade.ProtoManager:ManuelHandleErrCode(res)
  end
  operateList = {
    unEquip = {},
    equip = {},
    buy = {},
    carry = {},
    buyAndCarry = {},
    buyAndAssembly = {}
  }
  Module.ArmedForce.Config.evtApplyOutfitError:Invoke()
  Server.InventoryServer:ClearSlotGroup(ESlotGroup.OutFit)
  Module.ArmedForce.Field:ClearMapPos2FitSampleItem()
  logerror("[OutfitDataLogic] 应用方案 处理异常 关闭界面清除数据 结束!!!")
end

function OutfitDataLogic.CheckWeaponsReady()
  local bWeaponReady = true
  local weaponGidMap = {}
  for _, slotType in ipairs(OutfitDataLogic.WeaponTypeList) do
    local outFitWeaponSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
    local outFitWeapon = outFitWeaponSlot:GetEquipItem()
    local weaponSlot = Server.InventoryServer:GetSlot(slotType)
    local weapon = weaponSlot:GetEquipItem()
    if outFitWeapon then
      if weapon and outFitWeapon.id == weapon.id then
        weaponGidMap[slotType] = weapon.gid
        logwarning("[OutfitDataLogic] 应用方案 检查武器 CheckWeaponsReady 准备好了~~~~~~~~~~~~~~~~~~~~~~~~~", slotType, weapon.name, weapon.gid)
      else
        logerror("[OutfitDataLogic] 应用方案 检查武器 CheckWeaponsReady 没准备好~~~~~~~~~~~~~~~~~~~~~~~~~", slotType, outFitWeapon.name)
        bWeaponReady = false
      end
    end
  end
  return bWeaponReady, weaponGidMap
end

function OutfitDataLogic.CheckContainerReady()
  local bContainerReady = true
  for _, slotType in ipairs({
    ESlotType.ChestHanging,
    ESlotType.Bag
  }) do
    local outFitContainerSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
    local outFitContainer = outFitContainerSlot:GetEquipItem()
    local containerSlot = Server.InventoryServer:GetSlot(slotType)
    local container = containerSlot:GetEquipItem()
    if outFitContainer then
      if container and outFitContainer.id == container.id then
        logwarning("[OutfitDataLogic] 应用方案 检查容器 CheckContainerReady 准备好了~~~~~~~~~~~~~~~~~~~~~~~~~", slotType, container.name, container.gid)
      else
        logerror("[OutfitDataLogic] 应用方案 检查武器 CheckContainerReady 没准备好~~~~~~~~~~~~~~~~~~~~~~~~~", slotType, outFitContainer.name)
        bContainerReady = false
      end
    end
  end
  return bContainerReady
end

function OutfitDataLogic.UnEquipWeapon()
  local function fOnUnEquipWeaponCallback(res)
    logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.1 卸下武器回包", res and res.result or "无需请求卸下")
    
    if not res or res and res.result == 0 then
      OutfitDataLogic.EquipWeapon()
    elseif res and res.result ~= 0 then
      OutfitDataLogic.ApplyOutfitError(res, 1.1)
    end
  end
  
  logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.1 UnEquipWeapon 卸下武器+++++++++++++++++++++++++++")
  for _, slotType in ipairs(OutfitDataLogic.WeaponTypeList) do
    local equipOperateData = operateList.unEquip[slotType]
    if equipOperateData then
      local gid = equipOperateData.gid
      local equipItem_player = Server.InventoryServer:GetItemByGid(gid, ESlotGroup.Player)
      if equipItem_player then
        if not ItemOperaTool.DoUnEquipItem(equipItem_player) then
          logerror(string.format("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.1 UnEquipWeapon 卸下武器 %s==>%s卸不了！！！", slotType, equipItem_player.name))
          OutfitDataLogic.ApplyOutfitError(nil, 1.1)
          return
        else
          logwarning(string.format("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.1 UnEquipWeapon 卸下武器 %s==>%s", slotType, equipItem_player.name))
        end
      end
    end
  end
  if Server.InventoryServer:CheckItemMoveCmdBuffer() then
    Server.InventoryServer:SyncInventoryChanged(fOnUnEquipWeaponCallback)
  else
    fOnUnEquipWeaponCallback()
  end
end

function OutfitDataLogic.EquipWeapon()
  local function fOnEquipWeaponCallback(res)
    logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.2 装备武器回包", res and res.result or "无需请求装备")
    
    if not res or res and res.result == 0 then
      OutfitDataLogic.BuyWeapon()
    elseif res and res.result ~= 0 then
      OutfitDataLogic.ApplyOutfitError(res, 1.2)
    end
  end
  
  logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.2 EquipWeapon 装备武器+++++++++++++++++++++++++++")
  for _, slotType in ipairs(OutfitDataLogic.WeaponTypeList) do
    local equipOperateData = operateList.equip[slotType]
    if equipOperateData then
      local playerSlot = Server.InventoryServer:GetSlot(slotType)
      local item = Server.InventoryServer:GetItemByGid(equipOperateData.gid, ESlotGroup.Player)
      if not ItemOperaTool.DoEquipItem(item, playerSlot) then
        logerror(string.format("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.2 EquipWeapon %s==>%s装备不了！！！", slotType, item.name))
        OutfitDataLogic.ApplyOutfitError(nil, 1.2)
        return
      else
        logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.2 EquipWeapon 请求装备", item.name, item.gid, slotType)
      end
    end
  end
  if Server.InventoryServer:CheckItemMoveCmdBuffer() then
    Server.InventoryServer:SyncInventoryChanged(fOnEquipWeaponCallback)
  else
    fOnEquipWeaponCallback()
  end
end

function OutfitDataLogic.BuyWeapon()
  local function fOnBuyWeaponCallback(bSuccess)
    LogAnalysisTool.DoSendPresetPriceFluctuationFlowLog()
    
    Timer.DelayCall(0.1, function()
      logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.3 购买武器回包", bSuccess == nil and "无bSuccess" or bSuccess)
      if bSuccess then
        OutfitDataLogic.BuyWeaponComponentsAndBullets()
      else
        OutfitDataLogic.ApplyOutfitError(nil, 1.3)
      end
    end)
  end
  
  logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.3 BuyWeapon 购买武器+++++++++++++++++++++++++++")
  local bInSOLChallengeMode = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  local cheapBuyItems = {}
  bExistBuyLimit = false
  for _, slotType in ipairs(OutfitDataLogic.WeaponTypeList) do
    local buyOperateData = operateList.buy[slotType]
    if buyOperateData then
      local bCanBuyWeapon = true
      if bInSOLChallengeMode then
        local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(buyOperateData.id)
        if goods and not goods:GetIsSufficient() then
          local itemRow = ItemConfigTool.GetItemConfigById(buyOperateData.id)
          logwarning("[OutfitDataLogic] BuyWeapon 竞技场模式，道具余量不足，剔除机匣购买", buyOperateData.id, itemRow and itemRow.Name or "", slotType)
          bCanBuyWeapon = false
          bExistBuyLimit = true
        end
      end
      if bCanBuyWeapon then
        local cheapBuyItem = {
          id = buyOperateData.id,
          num = buyOperateData.num,
          targetSlotType = slotType
        }
        local itemRow = ItemConfigTool.GetItemConfigById(cheapBuyItem.id)
        logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.3 BuyWeapon 请求比价购买【机匣】", itemRow.Name, cheapBuyItem.num, slotType)
        table.insert(cheapBuyItems, cheapBuyItem)
      end
    end
  end
  OutfitDataLogic.BuyOp(cheapBuyItems, fOnBuyWeaponCallback)
end

function OutfitDataLogic.BuyWeaponComponentsAndBullets()
  local function fOnBuyComponentsAndBulletCallback(bSuccess)
    logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.4 购买配件和弹匣子弹", bSuccess == nil and "无bSuccess" or bSuccess)
    
    LogAnalysisTool.DoSendPresetPriceFluctuationFlowLog()
    if bSuccess then
      OutfitDataLogic.UsedWeaponPresetPropInfo()
    else
      OutfitDataLogic.ApplyOutfitError(nil, 1.4)
    end
  end
  
  logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.4 BuyWeaponComponentsAndBullets 购买配件和弹匣子弹 +++++++++++++++++++++++++++")
  local bWeaponReady, weaponGidMap = OutfitDataLogic.CheckWeaponsReady()
  if bWeaponReady then
    logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.4 BuyWeaponComponentsAndBullets 武器准备好了 继续执行步骤1 剩下的逻辑")
    local bInSOLChallengeMode = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
    local cheapBuyItems = {}
    for _, buyAndAssemblyOperateData in pairs(operateList.buyAndAssembly) do
      local bCanBuyComponent = true
      if bInSOLChallengeMode then
        local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(buyAndAssemblyOperateData.id)
        if goods and not goods:GetIsSufficient() then
          local itemRow = ItemConfigTool.GetItemConfigById(buyAndAssemblyOperateData.id)
          logwarning("[OutfitDataLogic] BuyWeaponComponentsAndBullets 竞技场模式，道具余量不足，剔除配件购买", buyAndAssemblyOperateData.id, itemRow and itemRow.Name or "")
          bCanBuyComponent = false
          bExistBuyLimit = true
        end
      end
      if bCanBuyComponent then
        local cheapBuyItem = {
          id = buyAndAssemblyOperateData.id,
          num = buyAndAssemblyOperateData.num,
          targetSlotType = ESlotType.MainContainer
        }
        local itemRow = ItemConfigTool.GetItemConfigById(cheapBuyItem.id)
        logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.4 BuyWeaponComponentsAndBullets 请求比价购买【配件】", itemRow.Name, cheapBuyItem.num, ESlotType.MainContainer)
        table.insert(cheapBuyItems, cheapBuyItem)
      end
    end
    local allQuickOperationDataInfo = Module.ArmedForce.Field:GetAllQuickOperationDataInfo()
    for id, quickOperationDataInfo in pairs(allQuickOperationDataInfo) do
      if quickOperationDataInfo.itemMainType == EItemType.Bullet then
        local weaponBulletBuyNum = quickOperationDataInfo:GetWeaponBulletBuyNum()
        if 0 < weaponBulletBuyNum then
          local bCanBuyBullet = true
          if bInSOLChallengeMode then
            local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
            if goods and not goods:GetIsSufficient() then
              local itemRow = ItemConfigTool.GetItemConfigById(id)
              logwarning("[OutfitDataLogic] BuyWeaponComponentsAndBullets 竞技场模式，道具余量不足，剔除弹匣子弹购买", id, itemRow and itemRow.Name or "")
              bCanBuyBullet = false
              bExistBuyLimit = true
            end
          end
          if bCanBuyBullet then
            local findCheapBuyItem = table.find(cheapBuyItems, function(v, k)
              return v.id == id and v.targetSlotType == ESlotType.MainContainer
            end)
            local itemRow = ItemConfigTool.GetItemConfigById(id)
            if findCheapBuyItem then
              findCheapBuyItem.num = findCheapBuyItem.num + weaponBulletBuyNum
              logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.4 BuyWeaponComponentsAndBullets 请求比价购买【子弹】", itemRow.Name, weaponBulletBuyNum, ESlotType.MainContainer)
            else
              local cheapBuyItem = {
                id = id,
                num = weaponBulletBuyNum,
                targetSlotType = ESlotType.MainContainer
              }
              table.insert(cheapBuyItems, cheapBuyItem)
              logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.4 BuyWeaponComponentsAndBullets 请求比价购买【子弹】", itemRow.Name, weaponBulletBuyNum, ESlotType.MainContainer)
            end
          end
        end
      end
    end
    OutfitDataLogic.BuyOp(cheapBuyItems, fOnBuyComponentsAndBulletCallback)
  else
    logerror("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.4 BuyWeaponComponentsAndBullets 武器还未准备好，不执行步骤1 后面逻辑了")
    OutfitDataLogic.ApplyOutfitError(nil, 1.4)
  end
end

function OutfitDataLogic.UsedWeaponPresetPropInfo()
  local allRes = {}
  
  local function fOnAllAssembleGunCallback()
    local bAllAssembleGunSucess = true
    local firstRes
    for slotType, result in pairs(allRes) do
      logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.5 改枪 遍历回包", slotType, result and result or "无需改枪")
      if result and result ~= 0 then
        firstRes = {result = result}
        bAllAssembleGunSucess = false
      end
    end
    if bAllAssembleGunSucess then
      OutfitDataLogic.WeaponRemoveBullet()
    else
      OutfitDataLogic.ApplyOutfitError(firstRes, 1.5)
    end
  end
  
  logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.5 UsedWeaponPresetPropInfo 改枪+++++++++++++++++++++++++++")
  local promiseList = {}
  local targetPropInfos = {}
  local curPropInfos = {}
  for index, slotType in ipairs(OutfitDataLogic.WeaponTypeList) do
    local presetData = Module.ArmedForce.Field:GetMapPos2FitPresetData(slotType)
    if presetData and presetData.weaponData and presetData.weaponData.propInfo then
      logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.5 UsedWeaponPresetPropInfo 改枪ing 1==>", slotType)
      local slot = Server.InventoryServer:GetSlot(slotType)
      local equipment = slot:GetEquipItem()
      if equipment then
        logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.5 UsedWeaponPresetPropInfo 改枪ing 2==>", equipment.name)
        local lhs, rhs
        local curPropInfo = equipment:GetRawPropInfo()
        lhs = WeaponAssemblyTool.PropInfo_To_Desc(curPropInfo)
        rhs = WeaponAssemblyTool.PropInfo_To_Desc(presetData.weaponData.propInfo)
        local bEqual = WeaponHelperTool.CompareWeaponDescription(lhs, rhs, EModularWeaponDescCompare.SolutionCompare)
        if bEqual then
          logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.5 UsedWeaponPresetPropInfo 仓库武器和改枪方案一致，无需请求改枪==>", equipment.name, slotType)
        else
          table.insert(targetPropInfos, presetData.weaponData.propInfo)
          table.insert(curPropInfos, curPropInfo)
        end
      else
        logerror("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.5 UsedWeaponPresetPropInfo 改枪 该槽位没武器!!!!", slotType)
      end
    end
  end
  if #curPropInfos == #targetPropInfos then
    if table.isempty(curPropInfos) then
      logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.5 UsedWeaponPresetPropInfo 改枪 无需改枪!!!!", table.isempty(curPropInfos))
    else
      local bSuccess, newPropInfos = Module.Gunsmith:LinkWeaponDescriptionNodeGUIDFormPropInfos(curPropInfos, targetPropInfos, ESlotGroup.Player, false, false)
      if bSuccess then
        for i, propInfo in ipairs(newPropInfos) do
          local curPropInfo = curPropInfos[i]
          if propInfo then
            table.insert(promiseList, OutfitDataLogic.PDoAssembleGunReq(propInfo):Then(function(result)
              logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.5 UsedWeaponPresetPropInfo 改枪回调 ==>", curPropInfo.position, result)
              allRes[curPropInfo.position] = result
            end))
          end
        end
      end
    end
  else
    logerror("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.5 UsedWeaponPresetPropInfo 改枪 改枪原数据和目标方案数据数量不一致!!!!", #curPropInfos, #targetPropInfos)
  end
  if not table.isempty(promiseList) then
    PromiseAll(promiseList):Then(function()
      logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.5 UsedWeaponPresetPropInfo 改枪 PromiseAll 全部回包=============")
      fOnAllAssembleGunCallback()
    end)
  else
    logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.5 UsedWeaponPresetPropInfo 改枪 无需改枪")
    fOnAllAssembleGunCallback()
  end
end

function OutfitDataLogic.WeaponRemoveBullet()
  local function fOnWeaponRemoveBulletCallback(res)
    logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.6 卸下子弹回包", res and res.result or "无需请求卸下子弹")
    
    if not res or res and res.result == 0 then
      OutfitDataLogic.WeaponAddBulletProgress()
    else
      OutfitDataLogic.ApplyOutfitError(res, 1.6)
    end
  end
  
  logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.6 WeaponRemoveBullet 卸下子弹+++++++++++++++++++++++++++")
  local lastCommonds = {}
  
  local function fRemoveBullet(slotType)
    local playerWeaponSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
    local playerWeapon = playerWeaponSlot:GetEquipItem()
    if playerWeapon then
      local propInfo = playerWeapon:GetRawPropInfo()
      local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
      for _, bulletPropInfo in ipairs(bullets) do
        local id = bulletPropInfo.id
        local gid = bulletPropInfo.gid
        local operateNum = bulletPropInfo.num
        logwarning(string.format("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.6 WeaponRemoveBullet 武器卸下子弹 slotType = %s, playerWeapon.name = %s , id = %s, gid = %s, operateNum = %s", slotType, playerWeapon.name, id, gid, operateNum))
        Module.Gunsmith:AddBulletOperateCmd(lastCommonds, BulletOperateType.eBulletOperate_UnLoad, id, gid, operateNum, playerWeapon.id, playerWeapon.gid)
      end
    end
  end
  
  for _, slotType in ipairs(OutfitDataLogic.WeaponTypeList) do
    fRemoveBullet(slotType)
  end
  if not table.isempty(lastCommonds) then
    Server.GunsmithServer:CSDepositOperateBulletReq(lastCommonds, fOnWeaponRemoveBulletCallback)
  else
    fOnWeaponRemoveBulletCallback()
  end
end

function OutfitDataLogic.WeaponAddBulletProgress()
  local function fOnWeaponAddBulletCallback(res)
    logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.7 填充子弹回包", res and res.result or "无需请求填充子弹")
    
    logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 结束 ！！！*************")
    if not res or res and res.result == 0 then
      OutfitDataLogic.EquipOperateProgress()
    else
      OutfitDataLogic.ApplyOutfitError(res, 1.7)
    end
  end
  
  logwarning("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.7 WeaponAddBulletProgress 填充子弹+++++++++++++++++++++++++++")
  local mapBulletUsed = {}
  local lastCommonds = {}
  
  local function fAddBullet(slotType)
    local weaponSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
    local playerWeaponSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
    local weapon = weaponSlot:GetEquipItem()
    local playerWeapon = playerWeaponSlot:GetEquipItem()
    if weapon and playerWeapon then
      local outfitWeaponCapacity = WeaponAssemblyTool.GetWeaponCapacity(weapon:GetRawPropInfo())
      local playerWeaponCapacity = WeaponAssemblyTool.GetWeaponCapacity(playerWeapon:GetRawPropInfo())
      if outfitWeaponCapacity == playerWeaponCapacity then
        local propInfo = weapon:GetRawPropInfo()
        local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
        for _, bulletPropInfo in ipairs(bullets) do
          local id = bulletPropInfo.id
          local operateNum = bulletPropInfo.num
          local allMatchItems = Server.InventoryServer:GetItemsById(id)
          for _, moveItem in ipairs(allMatchItems) do
            local result = true
            if operateNum <= 0 then
              break
            end
            local inSlotType = moveItem.InSlot.SlotType
            if inSlotType == ESlotType.SafeBoxContainer and Module.Inventory:CheckSafeBoxExpiredStatus() then
              logerror("OutfitDataLogic.WeaponAddBulletProgress fAddBullet 安全箱过期了， 过滤掉安全箱里的子弹")
              result = false
            end
            if result then
              if mapBulletUsed[moveItem.gid] then
                if mapBulletUsed[moveItem.gid] < moveItem.num then
                  local optNum = math.min(operateNum, moveItem.num - mapBulletUsed[moveItem.gid])
                  logwarning(string.format("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.7 WeaponAddBulletProgress 填充子弹 slotType = %s, playerWeapon.name= %s , id = %s, gid = %s, optNum = %s", slotType, playerWeapon.name, id, moveItem.gid, optNum))
                  Module.Gunsmith:AddBulletOperateCmd(lastCommonds, BulletOperateType.eBulletOperate_Load, moveItem.id, moveItem.gid, optNum, playerWeapon.id, playerWeapon.gid)
                  operateNum = operateNum - optNum
                  mapBulletUsed[moveItem.gid] = mapBulletUsed[moveItem.gid] + optNum
                end
              else
                local optNum = math.min(operateNum, moveItem.num)
                logwarning(string.format("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.7 WeaponAddBulletProgress 填充子弹 slotType = %s, playerWeapon.name= %s , id = %s, gid = %s, optNum = %s", slotType, playerWeapon.name, id, moveItem.gid, optNum))
                Module.Gunsmith:AddBulletOperateCmd(lastCommonds, BulletOperateType.eBulletOperate_Load, moveItem.id, moveItem.gid, optNum, playerWeapon.id, playerWeapon.gid)
                operateNum = operateNum - optNum
                mapBulletUsed[moveItem.gid] = optNum
              end
            end
          end
          if 0 < operateNum then
            logerror("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.7 WeaponAddBulletProgress 填充子弹 ==> There are not enough bullets in the warehouse", slotType, playerWeapon.name, id, operateNum)
          end
        end
      else
        logerror("[OutfitDataLogic] 应用方案 步骤1 武器处理 1.7 WeaponAddBulletProgress 填充子弹 ==> 没改枪成功，弹夹容量不对", slotType, playerWeapon.name, outfitWeaponCapacity, playerWeaponCapacity)
      end
    end
  end
  
  for _, slotType in ipairs(OutfitDataLogic.WeaponTypeList) do
    fAddBullet(slotType)
  end
  if not table.isempty(lastCommonds) then
    Server.GunsmithServer:CSDepositOperateBulletReq(lastCommonds, fOnWeaponAddBulletCallback)
  else
    fOnWeaponAddBulletCallback()
  end
end

function OutfitDataLogic.EquipOperateProgress()
  local function fOnDepositEquipPropCallback(res)
    logwarning("[OutfitDataLogic] 应用方案 步骤2 装备处理 2.1 装配装备回包", res and res.result or "无需请求装配装备")
    
    if not res or res and res.result == 0 then
      OutfitDataLogic.BuyOperateEquipProgress()
    elseif res and res.result ~= 0 then
      OutfitDataLogic.ApplyOutfitError(res, 2.1)
    end
  end
  
  logwarning("[OutfitDataLogic] 应用方案 步骤2 装备处理 2.1 EquipOperateProgress 装配装备+++++++++++++++++++++++++++")
  for slotType, unEquipOperateData in pairs(operateList.unEquip) do
    if not table.contains(OutfitDataLogic.WeaponTypeList, slotType) and not operateList.equip[slotType] then
      local item = Server.InventoryServer:GetItemByGid(unEquipOperateData.gid, ESlotGroup.Player)
      if item then
        if not ItemOperaTool.DoUnEquipItem(item) then
          logerror(string.format("[OutfitDataLogic] 应用方案 步骤2 装备处理 2.1 EquipOperateProgress 【卸下装备】 %s==>%s 卸不了！！！", slotType, item.name))
        else
          logwarning(string.format("[OutfitDataLogic] 应用方案 步骤2 装备处理 2.1 EquipOperateProgress 【卸下装备】 %s==>%s", slotType, item.name))
        end
      end
    end
  end
  for slotType, equipOperateData in pairs(operateList.equip) do
    if not table.contains(OutfitDataLogic.WeaponTypeList, slotType) then
      local playerSlot = Server.InventoryServer:GetSlot(slotType)
      local item = Server.InventoryServer:GetItemByGid(equipOperateData.gid, ESlotGroup.Player)
      if item then
        if not ItemOperaTool.DoEquipItem(item, playerSlot) then
          logerror(string.format("[OutfitDataLogic] 应用方案 步骤2 装备处理 2.1 EquipOperateProgress 【装配装备】 %s==>%s 装配不了！！！", slotType, item.name))
        else
          logwarning(string.format("[OutfitDataLogic] 应用方案 步骤2 装备处理 2.1 EquipOperateProgress 【装配装备】 %s==>%s", slotType, item.name))
        end
      end
    end
  end
  if Server.InventoryServer:CheckItemMoveCmdBuffer() then
    Server.InventoryServer:SyncInventoryChanged(fOnDepositEquipPropCallback)
  else
    fOnDepositEquipPropCallback()
  end
end

function OutfitDataLogic.BuyOperateEquipProgress()
  local function fOnBuyEquipmentCallback(bSuccess)
    LogAnalysisTool.DoSendPresetPriceFluctuationFlowLog()
    
    Timer.DelayCall(0.1, function()
      logwarning("[OutfitDataLogic] 应用方案 步骤2 装备处理 2.2 购买装备回包", bSuccess == nil and "无bSuccess" or bSuccess)
      logwarning("[OutfitDataLogic] 应用方案 步骤2 装备处理 结束 ！！！*************")
      if bSuccess then
        OutfitDataLogic.SyncBodyContainerProgress()
      else
        OutfitDataLogic.ApplyOutfitError(nil, 2.2)
      end
    end)
  end
  
  logwarning("[OutfitDataLogic] 应用方案 步骤2 装备处理 2.2 BuyOperateEquipProgress 购买装备+++++++++++++++++++++++++++")
  local bInSOLChallengeMode = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  local limitedEquipInfos = {}
  local cheapBuyItems = {}
  for slotType, buyOperateData in pairs(operateList.buy) do
    if not table.contains(OutfitDataLogic.WeaponTypeList, slotType) then
      local bCanBuyEquip = true
      if bInSOLChallengeMode then
        local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(buyOperateData.id)
        local durabilitylvl
        if slotType == ESlotType.Helmet or slotType == ESlotType.BreastPlate then
          durabilitylvl = buyOperateData.durabilitylvl
        end
        if goods and not goods:GetIsSufficient(durabilitylvl) then
          local itemRow = ItemConfigTool.GetItemConfigById(buyOperateData.id)
          table.insert(limitedEquipInfos, {
            id = buyOperateData.id,
            itemName = itemRow and itemRow.Name or "",
            slotType = slotType
          })
          logwarning("[OutfitDataLogic] BuyOperateEquipProgress 竞技场模式，道具余量不足，剔除装备购买", buyOperateData.id, slotType)
          bCanBuyEquip = false
          bExistBuyLimit = true
        end
      end
      if bCanBuyEquip then
        local cheapBuyItem = {
          id = buyOperateData.id,
          num = buyOperateData.num,
          targetSlotType = slotType
        }
        if slotType == ESlotType.Helmet or slotType == ESlotType.BreastPlate then
          cheapBuyItem.durabilitylvl = buyOperateData.durabilitylvl
        end
        local itemRow = ItemConfigTool.GetItemConfigById(cheapBuyItem.id)
        logwarning("[OutfitDataLogic] 应用方案 步骤2 武器处理 2.2 BuyOperateEquipProgress 请求比价购买【装备】", itemRow.Name, cheapBuyItem.num, slotType, cheapBuyItem.durabilitylvl)
        table.insert(cheapBuyItems, cheapBuyItem)
      end
    end
  end
  OutfitDataLogic.BuyOp(cheapBuyItems, fOnBuyEquipmentCallback)
end

function OutfitDataLogic.SyncBodyContainerProgress()
  local function fOnDepositAssemblySyncBodyContainerCallback(res)
    logwarning("[OutfitDataLogic] 应用方案 步骤3 物资处理 3.1 SyncBodyContainerProgress 快照 快照回包", res and res.result or "无快照请求")
    
    if not res or res and res.result == 0 then
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemMoveContainer)
      OutfitDataLogic.BuyOperateContainerItemsProgress()
    elseif res and res.result ~= 0 then
      OutfitDataLogic.ApplyOutfitError(res, 3.1)
    end
  end
  
  logwarning("[OutfitDataLogic] 应用方案 步骤3 物资处理 3.1 SyncBodyContainerProgress 快照+++++++++++++++++++++++++++")
  local bWeaponReady, weaponGidMap = OutfitDataLogic.CheckWeaponsReady()
  local bContainerReady = OutfitDataLogic.CheckContainerReady()
  logwarning(string.format("[OutfitDataLogic] 应用方案 步骤3 物资处理 3.1 SyncBodyContainerProgress 快照 准备情况==> 武器 = %s, 容器 = %s", bWeaponReady, bContainerReady))
  if bContainerReady then
    local snapshots = {}
    local gidsMap = {}
    
    local function fFindItemGids(id)
      local allItems = Server.InventoryServer:GetItemsById(id)
      declare_if_nil(gidsMap, id, {})
      for _, item in ipairs(allItems) do
        local result = true
        local inSlot = item.InSlot
        if inSlot and inSlot.SlotType == ESlotType.SafeBoxContainer and Module.Inventory:CheckSafeBoxExpiredStatus() then
          logerror("OutfitDataLogic.SyncBodyContainerProgress fFindItemGids 安全箱过期了， 过滤掉安全箱的快照数据")
          result = false
        end
        if result then
          table.insert(gidsMap[id], item.gid)
        end
      end
    end
    
    local function fCopySlotProps(slotType)
      logwarning("[OutfitDataLogic] 应用方案 步骤3 物资处理 3.1 SyncBodyContainerProgress 快照 操作槽位", slotType)
      local operationSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
      local playerContainerSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
      if operationSlot and playerContainerSlot then
        local bInitSpaces = true
        if slotType ~= ESlotType.Pocket then
          local containerType = playerContainerSlot:GetContainerType()
          local playerEquipContainerSlot = Server.InventoryServer:GetSlot(containerType)
          local equipment = playerEquipContainerSlot:GetEquipItem()
          if not equipment then
            bInitSpaces = false
          elseif slotType == ESlotType.SafeBoxContainer and Module.Inventory:CheckSafeBoxExpiredStatus() then
            logerror("OutfitDataLogic.SyncBodyContainerProgress fCopySlotProps 安全箱过期了， 过滤掉安全箱的快照数据")
            return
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
            local moveNum = 0
            if quickOperationDataInfo and quickOperationDataInfo.itemMainType == EItemType.Bullet and not bWeaponReady then
              logerror(string.format("[OutfitDataLogic] 应用方案 步骤3 物资处理 3.1 SyncBodyContainerProgress 快照 武器还未准备好，方案里容器的子弹推荐失败 ==> 槽位 = %s, id = %s, num = %s, space = %s, pbLocation = (start_x = %s, start_y = %s, x = %s, y = %s, rotate = %s)", slotType, item.id, item.num, space, pbLocation.start_x, pbLocation.start_y, pbLocation.x, pbLocation.y, pbLocation.rotate))
              break
            end
            if quickOperationDataInfo then
              local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(item.gid)
              if quickOperationItemData then
                moveNum = quickOperationItemData.moveNum
                local buyNum = quickOperationItemData.buyNum
                prop.id = item.id
                prop.position = slotType
                prop.loc = pbLocation
                prop.num = moveNum
                prop.gid = nil
                if 0 < prop.num then
                  if originalGid then
                    if table.removebyvalue(gidsMap[item.id], originalGid) == 1 then
                      prop.gid = originalGid
                    elseif #gidsMap[item.id] > 0 then
                      prop.gid = table.remove(gidsMap[item.id])
                    end
                  elseif #gidsMap[item.id] > 0 then
                    prop.gid = table.remove(gidsMap[item.id])
                  end
                end
                if prop.gid then
                  local targetBodyPosPropSnapshot = table.find(snapshots, function(v, k)
                    return v.space == space and v.pos == slotType
                  end)
                  if targetBodyPosPropSnapshot then
                    table.insert(targetBodyPosPropSnapshot.props, prop)
                  end
                else
                  logwarning(string.format("[OutfitDataLogic] 应用方案 步骤3 物资处理 3.1 SyncBodyContainerProgress 快照 找不到仓库gid【需购买】 快照数据：槽位 = %s, id = %s, num = %s, space = %s, pbLocation = (start_x = %s, start_y = %s, x = %s, y = %s, rotate = %s)", slotType, item.id, item.num, space, pbLocation.start_x, pbLocation.start_y, pbLocation.x, pbLocation.y, pbLocation.rotate))
                end
              end
            else
              prop.id = item.id
              prop.position = slotType
              prop.loc = pbLocation
              prop.gid = item.gid
              prop.num = item.num
              moveNum = item.num
              local targetBodyPosPropSnapshot = table.find(snapshots, function(v, k)
                return v.space == space and v.pos == slotType
              end)
              if targetBodyPosPropSnapshot then
                table.insert(targetBodyPosPropSnapshot.props, prop)
              end
            end
            logwarning(string.format("[OutfitDataLogic] 应用方案 步骤3 物资处理 3.1 SyncBodyContainerProgress 快照 快照数据：槽位 = %s, id = %s, gid = %s, moveNum = %s, space = %s, pbLocation = (start_x = %s, start_y = %s, x = %s, y = %s, rotate = %s)", slotType, item.id, prop.gid or "无", moveNum, space, pbLocation.start_x, pbLocation.start_y, pbLocation.x, pbLocation.y, pbLocation.rotate))
          end
        end
      end
    end
    
    local allQuickOperationData = Module.ArmedForce:GetAllQuickOperationDataInfo()
    for id, quickOperationData in pairs(allQuickOperationData) do
      fFindItemGids(id)
    end
    for _, slotType in ipairs(OutfitDataLogic.ContainerTypeList) do
      fCopySlotProps(slotType)
    end
    if not table.isempty(snapshots) then
      Server.ArmedForceServer:ReqDepositAssemblySyncBodyContainer(snapshots, fOnDepositAssemblySyncBodyContainerCallback)
    else
      fOnDepositAssemblySyncBodyContainerCallback()
    end
  else
    logerror("[OutfitDataLogic] 应用方案 步骤3 物资处理 3.1 SyncBodyContainerProgress 快照 容器还未准备好，方案推荐失败！！！")
    OutfitDataLogic.ApplyOutfitError(nil, 3.1)
  end
end

function OutfitDataLogic.BuyOperateContainerItemsProgress()
  local function fOnBuyOperateContainerItemsCallback(bSuccess)
    LogAnalysisTool.DoSendPresetPriceFluctuationFlowLog()
    
    Timer.DelayCall(0.1, function()
      logwarning("[OutfitDataLogic] 应用方案 步骤3 物资处理 3.2 购买物资回包", bSuccess == nil and "无bSuccess" or bSuccess)
      logwarning("[OutfitDataLogic] 应用方案 步骤3 物资处理 结束 ！！！*************")
      if bSuccess then
        OutfitDataLogic.FinishOperationOutfit()
      else
        OutfitDataLogic.ApplyOutfitError(nil, 3.2)
      end
    end)
  end
  
  logwarning("[OutfitDataLogic] 应用方案 步骤3 物资处理 3.2 BuyOperateContainerItemsProgress 购买物资+++++++++++++++++++++++++++")
  local cheapBuyItems = {}
  local bInSOLChallengeMode = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  local limitedItemInfos = {}
  local allQuickOperationDataInfo = Module.ArmedForce.Field:GetAllQuickOperationDataInfo()
  for id, quickOperationDataInfo in pairs(allQuickOperationDataInfo) do
    local totalBuyNum = quickOperationDataInfo:GetBuyNum()
    if 0 < totalBuyNum then
      local bCanBuyItem = true
      if bInSOLChallengeMode then
        local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
        if goods and not goods:GetIsSufficient() then
          table.insert(limitedItemInfos, {id = id, originalNum = totalBuyNum})
          logwarning("[OutfitDataLogic] BuyOperateContainerItemsProgress 竞技场模式，道具余量不足（售罄/超限），剔除购买", id, totalBuyNum)
          bCanBuyItem = false
          bExistBuyLimit = true
        end
      end
      if bCanBuyItem then
        local allMatchItems = Server.InventoryServer:GetItemsById(id, ESlotGroup.OutFit)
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
              logwarning(string.format("[OutfitDataLogic] 应用方案 步骤3 物资处理 3.2 BuyOperateContainerItemsProgress 购买物资 容器道具数据：槽位 = %s, id = %s, buyNum = %s, space = %s, pbLocation = (start_x = %s, start_y = %s, x = %s, y = %s, rotate = %s)", pbLocation.pos, id, buyNum, pbLocation.space_id, pbLocation.start_x, pbLocation.start_y, pbLocation.x, pbLocation.y, pbLocation.rotate))
            end
          end
        end
      end
    end
  end
  OutfitDataLogic.BuyOp(cheapBuyItems, fOnBuyOperateContainerItemsCallback)
end

function OutfitDataLogic.FinishOperationOutfit()
  logwarning("[OutfitDataLogic] 应用方案 步骤4 关闭界面清除数据 4 FinishOperationOutfit 应用顺利成功！！！ 关闭界面清除数据+++++++++++++++++++++++++++")
  if bExistBuyLimit then
    logwarning("[OutfitDataLogic] FinishOperationOutfit 存在超限道具被剔除")
  end
  Server.InventoryServer:ClearSlotGroup(ESlotGroup.OutFit)
  Module.ArmedForce.Field:ClearMapPos2FitSampleItem()
  Module.ArmedForce.Config.evtApplyOutfitFinished:Invoke()
  logwarning("[OutfitDataLogic] 应用方案 步骤4 关闭界面清除数据 4 FinishOperationOutfit 关闭界面清除数据 结束!!!")
end

function OutfitDataLogic.GenOperateList()
  local operateList = {
    unEquip = {},
    equip = {},
    buy = {},
    carry = {},
    buyAndCarry = {},
    buyAndAssembly = {}
  }
  for _, slotType in ipairs(OutfitDataLogic.OutfitTypeList) do
    local presetData = Module.ArmedForce.Field:GetMapPos2FitPresetData(slotType)
    local playerSlot = Server.InventoryServer:GetSlot(slotType)
    local equipItem_player = playerSlot:GetEquipItem()
    if presetData then
      if ItemHelperTool.IsSOLWeaponSlotType(slotType) then
        if presetData.weaponData.propInfo then
          local targetGid = 0
          if not presetData.weaponData.curPropInfo.bNeedBuy then
            targetGid = presetData.weaponData.curPropInfo.gid
            if equipItem_player and targetGid == equipItem_player.gid then
              if ArmedForceExpiredLogic.CheckExpired(equipItem_player) then
                logwarning(string.format("[OutfitDataLogic] 应用方案 生成数据 武器处理 当前槽位[%s], 已过期武器直接卸下 gid = %s", slotType, equipItem_player.gid))
                operateList.unEquip[slotType] = {
                  gid = equipItem_player.gid,
                  num = equipItem_player.num
                }
              else
                logwarning(string.format("[OutfitDataLogic] 应用方案 生成数据 武器处理 当前槽位[%s], 推荐的武器和找到的武器一致[%s] gid = %s, equipItem_player.gid = %s", slotType, equipItem_player.name, targetGid, equipItem_player.gid))
              end
            else
              operateList.equip[slotType] = {
                gid = presetData.weaponData.curPropInfo.gid,
                num = 1
              }
            end
          else
            operateList.buy[slotType] = {
              id = presetData.weaponData.propInfo.id,
              num = 1
            }
          end
          if not table.isempty(presetData.weaponData.goodsList) then
            for socketGUID, goods in pairs(presetData.weaponData.goodsList) do
              local id = goods:GetItemId()
              local mainType = ItemHelperTool.GetMainTypeById(id)
              if mainType == EItemType.Adapter then
                table.insert(operateList.buyAndAssembly, {
                  id = id,
                  num = 1,
                  pos_guid = socketGUID,
                  target_gid = targetGid,
                  target_id = presetData.weaponData.propInfo.id,
                  target_buy_gid = slotType
                })
              end
            end
          end
        elseif equipItem_player then
          operateList.unEquip[slotType] = {
            gid = equipItem_player.gid,
            num = equipItem_player.num
          }
        end
      else
        local invItemData = presetData.invPresetItems[1]
        if slotType == ESlotType.BulletLeft or slotType == ESlotType.BulletRight then
          if 0 < presetData.invNum then
            local inventoryItem = Server.InventoryServer:GetItemByGid(invItemData.gid, ESlotGroup.Player)
            local id = inventoryItem.id
            operateList.equip[slotType] = {
              id = id,
              num = presetData.invNum
            }
          end
          if 0 < presetData.needBuyNum then
            local item = presetData.goods:GetItem()
            operateList.buy[slotType] = {
              id = item.id,
              num = presetData.needBuyNum
            }
          end
        else
          if equipItem_player and (invItemData and equipItem_player.gid ~= invItemData.gid or presetData.invNum == 0 and presetData.needBuyNum == 0) then
            operateList.unEquip[slotType] = {
              gid = equipItem_player.gid,
              num = equipItem_player.num
            }
          end
          if equipItem_player and invItemData and equipItem_player.gid == invItemData.gid and not ItemHelperTool.IsSOLWeaponSlotType(slotType) then
            if ArmedForceExpiredLogic.CheckExpired(equipItem_player) then
              logwarning(string.format("[OutfitDataLogic] GenOperateList 身上已装备的道具已过期，卸下返回仓库 slotType=%s, name=%s, gid=%s", slotType, equipItem_player.name, equipItem_player.gid))
              operateList.unEquip[slotType] = {
                gid = equipItem_player.gid,
                num = equipItem_player.num
              }
            end
          elseif invItemData then
            operateList.equip[slotType] = {
              gid = invItemData.gid,
              num = invItemData.num
            }
          elseif presetData.goods and 0 < presetData.needBuyNum then
            local buyData
            if slotType == ESlotType.Helmet or slotType == ESlotType.BreastPlate then
              local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(slotType)
              if equipPosition then
                local propInfo = equipPosition.load_props[1]
                if propInfo and propInfo.health_max then
                  local durabilitylvl = Server.AuctionServer:GetArmorDurabilitylvlByDurability(propInfo.id, propInfo.health_max)
                  if durabilitylvl == 0 and Server.ComparePriceServer:GetIsInAuctionFailover() then
                    durabilitylvl = 1
                  end
                  if 0 < durabilitylvl then
                    logwarning("OutfitDataLogic.GenOperateList 所需购买的护具 所选的耐久档次信息", propInfo.id, propInfo.health_max, durabilitylvl)
                    buyData = {
                      id = propInfo.id,
                      num = presetData.needBuyNum,
                      durabilitylvl = durabilitylvl
                    }
                    operateList.buy[slotType] = buyData
                  else
                    logerror("OutfitDataLogic.GenOperateList 所需购买的护具没 durabilitylvl 信息", propInfo.id, propInfo.health_max)
                  end
                else
                  logerror("OutfitDataLogic.GenOperateList 所需购买的护具没 propInfo 或 propInfo.health_max 信息", propInfo, propInfo and propInfo.health_max)
                end
              else
                logerror("OutfitDataLogic.GenOperateList 所需购买的护具没 equipPosition 信息")
              end
            else
              buyData = {
                id = presetData.goods:GetItemId(),
                num = presetData.needBuyNum
              }
              operateList.buy[slotType] = buyData
            end
          end
        end
      end
    elseif equipItem_player then
      operateList.unEquip[slotType] = {
        gid = equipItem_player.gid,
        num = equipItem_player.num
      }
    end
  end
  if operateList.equip[ESlotType.MainWeaponLeft] and operateList.equip[ESlotType.MainWeaponRight] then
    local equipMainWeaponLeftGid = operateList.equip[ESlotType.MainWeaponLeft].gid
    local equipMainWeaponLeftWeaponItem = Server.InventoryServer:GetItemByGid(equipMainWeaponLeftGid, ESlotGroup.Player)
    local equipMainWeaponLeftSrcPos = equipMainWeaponLeftWeaponItem and equipMainWeaponLeftWeaponItem.InSlot.SlotType
    local equipMainWeaponRightGid = operateList.equip[ESlotType.MainWeaponRight].gid
    local equipMainWeaponRightWeaponItem = Server.InventoryServer:GetItemByGid(equipMainWeaponRightGid, ESlotGroup.Player)
    local equipMainWeaponRightSrcPos = equipMainWeaponRightWeaponItem and equipMainWeaponRightWeaponItem.InSlot.SlotType
    if equipMainWeaponLeftSrcPos == ESlotType.MainWeaponRight and equipMainWeaponRightSrcPos == ESlotType.MainWeaponLeft then
      logerror("OutfitDataLogic.GenOperateList 装备的两把武器涉及到交换，只需保留一条equip请求")
      operateList.equip[ESlotType.MainWeaponRight] = nil
    end
  end
  for slotType, equipData in pairs(operateList.equip) do
    if equipData.gid then
      local item = Server.InventoryServer:GetItemByGid(equipData.gid, ESlotGroup.Player)
      if item and ArmedForceExpiredLogic.CheckExpired(item) then
        logwarning(string.format("[OutfitDataLogic] GenOperateList 过期道具不应用，卸下返回仓库 slotType=%s, name=%s, gid=%s", slotType, item.name, equipData.gid))
        operateList.equip[slotType] = nil
        local playerSlot = Server.InventoryServer:GetSlot(slotType)
        local old_equipItem = playerSlot:GetEquipItem()
        if old_equipItem then
          operateList.unEquip[slotType] = {
            gid = old_equipItem.gid,
            num = old_equipItem.num
          }
        end
      end
    end
  end
  return operateList
end

function OutfitDataLogic.PDoAssembleGunReq(finalPreset)
  return Promise:NewIns(function(resolve, fReject)
    local function fOnResCallback(res, gun)
      resolve(res)
    end
    
    local dataType = ItemOperaTool.CheckRunSolChallengeMode() and WAssemblyType.WAssemblyTypeRoll or WAssemblyType.WAssemblyTypeSOL
    Server.GunsmithServer:CSWAssemblyDepositPropUpdateReq(finalPreset, fOnResCallback, nil, nil, 0, nil, nil, nil, false, dataType)
  end)
end

function OutfitDataLogic.BuyOp(cheapBuyItems, fCallback)
  if not table.isempty(cheapBuyItems) then
    LogAnalysisTool.SetPresetPriceFluctuationFlowValueByStr("PresetScene", PresetScene.PresetScene_Recommend)
    Module.ComparePrice:DoCheapBuyBatch(cheapBuyItems, CSCheapBuyScene.CheapBuyScene_PresetRecommend, fCallback)
  elseif fCallback then
    fCallback(true)
  end
end

function OutfitDataLogic.RecordOutfitQuickOperationDatas(subViewType)
  local function fSlotPropsProcess(slotType)
    local operationSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
    
    local newEquipPosition = {
      position = slotType,
      load_props = {}
    }
    if operationSlot then
      local items = operationSlot:GetItems()
      if items and not table.isempty(items) then
        for _, item in pairs(items) do
          local propInfo = item:GetRawPropInfo()
          table.insert(newEquipPosition.load_props, propInfo)
        end
      end
    end
    OutfitDataLogic.UpdateOutfitEquipPosition(newEquipPosition, false)
  end
  
  local function fWeaponSlotBulletPropsProcess(slotType)
    local operationSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
    local weaponItem = operationSlot:GetEquipItem()
    local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(slotType)
    if equipPosition and equipPosition.load_props[1] and weaponItem then
      local weaponPropInfo = equipPosition.load_props[1]
      weaponPropInfo.weapon.load_bullets = {}
      local bullets = WeaponAssemblyTool.GetWeaponBullets(weaponItem:GetRawPropInfo())
      deepcopy(weaponPropInfo.weapon.load_bullets, bullets)
    end
    OutfitDataLogic.UpdateOutfitEquipPosition(equipPosition, false)
  end
  
  for _, slotType in ipairs(OutfitDataLogic.ContainerTypeList) do
    fSlotPropsProcess(slotType)
  end
  if subViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
    for _, slotType in ipairs(OutfitDataLogic.WeaponTypeList) do
      fWeaponSlotBulletPropsProcess(slotType)
    end
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemMoveContainer)
  Module.ArmedForce.Config.evtFinishQuickOperationData:Invoke()
end

function OutfitDataLogic.GenCurOperationOutfit(outfitID)
  local curOperationOutfit = {}
  curOperationOutfit.items = {}
  if outfitID == 1 then
    local LoadCurEquipment = OutfitDataLogic.GenCurOperationOutfitFromCurrentAssembly()
    deepcopy(curOperationOutfit.items, LoadCurEquipment)
    OutfitDataLogic.InitOutfitSafeBox(curOperationOutfit.items)
    OutfitDataLogic.TrySetOutfitPropInfoGid_Container(curOperationOutfit)
  elseif 1 < outfitID then
    Module.ArmedForce.Field:ClearMapGid2UsedNum()
    for _, slotType in ipairs(OutfitDataLogic.OutfitTypeList) do
      local propInfo = OutfitDataLogic.TryGetSystemOutfitPropInfo_Equip(outfitID, slotType)
      local equipPosition = {
        position = slotType,
        load_props = {}
      }
      if propInfo then
        table.insert(equipPosition.load_props, propInfo)
      end
      table.insert(curOperationOutfit.items, equipPosition)
    end
    OutfitDataLogic.InitCustomOutfitArmor(curOperationOutfit.items)
    OutfitDataLogic.InitOutfitSafeBox(curOperationOutfit.items)
    OutfitDataLogic.TryGetSystemOutfitPropInfo_Container(outfitID, curOperationOutfit.items)
  elseif outfitID == 0 then
    local LoadLastEquipment = Server.PresetServer:GetSOLArmedForceLoadLastEquipment()
    deepcopy(curOperationOutfit.items, LoadLastEquipment)
    OutfitDataLogic.InitOutfitSafeBox(curOperationOutfit.items)
    OutfitDataLogic.TrySetOutfitPropInfoGid_Container(curOperationOutfit)
  elseif outfitID < 0 then
    local index = -outfitID - 1
    local customOutfit = Server.PresetServer:GetSOLArmedForceOutfit(index)
    deepcopy(curOperationOutfit.items, customOutfit.items)
    OutfitDataLogic.InitCustomOutfitArmor(curOperationOutfit.items, customOutfit.durability_lvls)
    OutfitDataLogic.InitOutfitSafeBox(curOperationOutfit.items)
    OutfitDataLogic.TrySetOutfitPropInfoGid_Container(curOperationOutfit)
  end
  table.sort(curOperationOutfit, function(a, b)
    return a.position < b.position
  end)
  return curOperationOutfit
end

function OutfitDataLogic.GenCurOperationOutfitFromCurrentAssembly()
  local loadCurEquipment = {}
  for _, slotType in ipairs(OutfitDataLogic.OutfitTypeList) do
    local equipPosition = {
      position = slotType,
      load_props = {}
    }
    local playerSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
    if playerSlot then
      local equipItem = playerSlot:GetEquipItem()
      if equipItem then
        local propInfo = {}
        local rawPropInfo = equipItem:GetRawPropInfo()
        if rawPropInfo then
          deepcopy(propInfo, rawPropInfo)
          table.insert(equipPosition.load_props, propInfo)
        end
      end
    end
    table.insert(loadCurEquipment, equipPosition)
  end
  for _, slotType in ipairs(OutfitDataLogic.ContainerTypeList) do
    local equipPosition = {
      position = slotType,
      load_props = {}
    }
    local playerContainerSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
    if playerContainerSlot then
      local items = playerContainerSlot:GetItems()
      if items then
        for _, item in pairs(items) do
          local propInfo = {}
          local rawPropInfo = item:GetRawPropInfo()
          if rawPropInfo then
            deepcopy(propInfo, rawPropInfo)
            table.insert(equipPosition.load_props, propInfo)
          end
        end
      end
    end
    table.insert(loadCurEquipment, equipPosition)
  end
  table.sort(loadCurEquipment, function(a, b)
    return a.position < b.position
  end)
  return loadCurEquipment
end

function OutfitDataLogic.TrySetOutfitPropInfoGid_Container(curOperationOutfit)
  local function fSetItemGid(slotType)
    local equipPosition = table.find(curOperationOutfit.items, function(v, k)
      return v.position == slotType
    end)
    if equipPosition then
      for _, propInfo in ipairs(equipPosition.load_props) do
        propInfo.gid = GetGid()
        local itemMainType = ItemHelperTool.GetMainTypeById(propInfo.id)
        if itemMainType == EItemType.Medicine then
          local ItemHealthInfo = ItemConfigTool.GetHealthInfoById(propInfo.id)
          if ItemHealthInfo ~= nil then
            propInfo.health = ItemHealthInfo.Durability
            propInfo.health_max = ItemHealthInfo.Durability
          else
            logerror("OutfitDataLogic.TrySetOutfitPropInfoGid_Container ItemHealthInfo is nil", propInfo.id)
          end
        end
      end
    end
  end
  
  for _, slotType in ipairs(OutfitDataLogic.ContainerTypeList) do
    fSetItemGid(slotType)
  end
end

function OutfitDataLogic.InitOutfitSafeBox(equipPositions)
  local containerItemId
  local equipPosition = table.find(equipPositions, function(v, k)
    return v.position == ESlotType.SafeBox
  end)
  if not equipPosition then
    equipPosition = {
      position = ESlotType.SafeBox,
      load_props = {}
    }
    table.insert(equipPositions, equipPosition)
  else
    equipPosition.load_props = {}
  end
  local safeBoxSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBox, ESlotGroup.Player)
  if safeBoxSlot then
    local equipItem = safeBoxSlot:GetEquipItem()
    if equipItem and equipItem:GetRawPropInfo() then
      local itemFeature = equipItem:GetFeature(EFeatureType.Equipment)
      if not itemFeature:GetExpiredStatus() then
        containerItemId = equipItem.id
        local prop = {}
        deepcopy(prop, equipItem:GetRawPropInfo())
        table.insert(equipPosition.load_props, prop)
      end
    end
  end
  local safeBoxContainerEquipPosition = table.find(equipPositions, function(v, k)
    return v.position == ESlotType.SafeBoxContainer
  end)
  if safeBoxContainerEquipPosition and not table.isempty(safeBoxContainerEquipPosition.load_props) then
    if containerItemId then
      local tempSlot = ItemSlot:New(ESlotType.SafeBoxContainer, ESlotGroup.None, containerItemId)
      if tempSlot then
        local index = #safeBoxContainerEquipPosition.load_props
        while 0 < index do
          local propInfo = safeBoxContainerEquipPosition.load_props[index]
          local pbLocation = propInfo.loc
          if not OutfitDataLogic.CheckLocationValidInSlot(pbLocation, tempSlot) then
            table.removebyvalue(safeBoxContainerEquipPosition.load_props, propInfo)
          end
          index = index - 1
        end
      end
    else
      safeBoxContainerEquipPosition.load_props = {}
      logerror("OutfitDataLogic.InitOutfitSafeBox containerItemId is nil")
    end
  end
end

function OutfitDataLogic.InitOutfitKeyChainSlot()
  local keyChainoutFitSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain, ESlotGroup.OutFit)
  keyChainoutFitSlot:ResetSlot()
  local keyChainContaineroutFitSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer, ESlotGroup.OutFit)
  keyChainContaineroutFitSlot:ResetSlot()
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain, ESlotGroup.Player)
  if keyChainSlot then
    local equipItem = keyChainSlot:GetEquipItem()
    if equipItem then
      local propInfo = {}
      deepcopy(propInfo, equipItem:GetRawPropInfo())
      local item = ItemBase:New(equipItem.id)
      item:SetRawPropInfo(propInfo)
      item:AddToSlot(keyChainoutFitSlot, false)
      Server.InventoryServer:AddItemToList(item, keyChainoutFitSlot)
    end
  end
  local keyChainContainerSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer, ESlotGroup.Player)
  if keyChainContainerSlot then
    local items = keyChainContainerSlot:GetItems()
    if items then
      for _, key in ipairs(items) do
        local propInfo = {}
        deepcopy(propInfo, key:GetRawPropInfo())
        local item = ItemBase:New(key.id)
        item:SetRawPropInfo(propInfo)
        item:AddToSlot(keyChainContaineroutFitSlot, false)
        Server.InventoryServer:AddItemToList(item, keyChainContaineroutFitSlot)
      end
    end
  end
end

function OutfitDataLogic.InitCustomOutfitArmor(items, durability_lvls)
  local durability_lvl_map = {}
  if durability_lvls then
    for _, equipDurabilityLvl in ipairs(durability_lvls) do
      durability_lvl_map[equipDurabilityLvl.id] = equipDurabilityLvl.level
    end
  end
  for _, equipPosition in ipairs(items) do
    local pos = equipPosition.position
    if pos == ESlotType.Helmet or pos == ESlotType.BreastPlate then
      local propInfo = equipPosition.load_props[1]
      if propInfo then
        local id = propInfo.id
        local durability
        if durability_lvl_map[id] then
          durability = Server.AuctionServer:GetArmorDurability(id, durability_lvl_map[id]) or 0
        else
          durability = Server.AuctionServer:GetArmorDurability(id, 1) or 0
        end
        if durability == 0 then
          local armorFunctionTable
          if pos == ESlotType.Helmet then
            armorFunctionTable = ItemConfigTool.GetHelmetArmorFunctionById(id)
          elseif pos == ESlotType.BreastPlate then
            armorFunctionTable = ItemConfigTool.GetBodyArmorFunctionById(id)
          end
          if armorFunctionTable then
            durability = armorFunctionTable.MaxDurability
          end
        end
        propInfo.health = durability
        propInfo.health_max = durability
      end
    end
  end
end

function OutfitDataLogic.CheckLocationValidInSlot(pbLocation, slot)
  local space = pbLocation.space_id
  local x = pbLocation.start_x
  local y = pbLocation.start_y
  local length = pbLocation.x
  local height = pbLocation.y
  local spaceLength, spaceHeight = slot:GetSlotSize(space)
  return spaceLength >= length + x and spaceHeight >= height + y
end

function OutfitDataLogic.UsedCurOperationOutfit(curOperationOutfit, bRefreshPresetData)
  bRefreshPresetData = setdefault(bRefreshPresetData, true)
  ArmedForceDataLogic.GenInvPresetItemDataMap()
  Module.ArmedForce.Field:ClearMapPos2FitPresetData()
  Module.ArmedForce:ClearQuickOperationDataInfo()
  Module.ArmedForce.Field:ClearMapGid2UsedNum()
  Module.ArmedForce.Field:SetShowQuickOperationTipsed(true)
  if not curOperationOutfit then
    return
  end
  for _, slotType in ipairs(OutfitDataLogic.OutfitTypeList) do
    local outFitSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
    outFitSlot:ResetSlot()
  end
  local safeBoxoutFitSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBox, ESlotGroup.OutFit)
  safeBoxoutFitSlot:ResetSlot()
  for _, slotType in ipairs(OutfitDataLogic.ContainerTypeList) do
    local outFitSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
    outFitSlot:ResetSlot()
    local containerType = outFitSlot:GetContainerType()
    local equipPosition = table.find(curOperationOutfit.items, function(v, k)
      return v.position == containerType
    end)
    if slotType == ESlotType.Pocket then
      outFitSlot:InitPocketContainer()
    elseif equipPosition then
      do
        local propinfo = equipPosition.load_props[1]
        if propinfo then
          local equipId = propinfo.id
          outFitSlot:InitContainerByEquipmentId(equipId)
        end
      end
    end
  end
  local items = curOperationOutfit.items
  local weaponEquipPositions = {}
  for _, equipPosition in ipairs(items) do
    if table.contains(OutfitDataLogic.WeaponTypeList, equipPosition.position) and not table.isempty(equipPosition.load_props) then
      table.insert(weaponEquipPositions, equipPosition)
    else
      OutfitDataLogic.TryUsedOutfitByEquipPosition(equipPosition)
    end
  end
  if not table.isempty(weaponEquipPositions) then
    table.sort(weaponEquipPositions, function(a, b)
      return a.position == 114
    end)
    OutfitDataLogic.TryUsedOutfitByEquipPosition_Weapons(weaponEquipPositions)
  end
  if bRefreshPresetData then
    OutfitDataLogic.PresetMapPos2FitPresetData()
  end
end

function OutfitDataLogic.TryUsedOutfitByEquipPosition_Weapons(weaponEquipPositions)
  local usedGidMap = {}
  local targetPropInfos = {}
  local curPropInfos = {}
  local bCanDisassemble = Module.SystemSetting:GetDisassembleGun()
  if bCanDisassemble == nil then
    logwarning("OutfitDataLogic.TryUsedOutfitByEquipPosition_Weapons bCanDisassemble is nil, fallback to true!")
    bCanDisassemble = true
  end
  logwarning("OutfitDataLogic.TryUsedOutfitByEquipPosition_Weapons bCanDisassemble", bCanDisassemble)
  for _, equipPosition in ipairs(weaponEquipPositions) do
    local targetPropInfo = equipPosition.load_props[1]
    table.insert(targetPropInfos, targetPropInfo)
    local curPropInfo
    local invItems = Server.InventoryServer:GetItemsById(targetPropInfo.id, ESlotGroup.Player)
    if invItems and not table.isempty(invItems) then
      local similarityList = {}
      for key, itembase in pairs(invItems) do
        if not usedGidMap[itembase.gid] then
          local srcPropInfo = itembase:GetRawPropInfo()
          local bValid = true
          if not bCanDisassemble and not Module.Gunsmith:IsContainRawSolution(srcPropInfo, targetPropInfo) then
            bValid = false
          end
          if bValid and equipPosition.position == ESlotType.Pistrol then
            local bCanFold = ItemMatchConditionTool.CheckWeaponCanFoldByPropInfo(srcPropInfo, equipPosition.position)
            if not bCanFold then
              bValid = false
              logwarning("[OutfitDataLogic] TryUsedOutfitByEquipPosition_Weapons 手枪槽仓库枪不可折叠，跳过", itembase.id, itembase.name, itembase.gid)
            end
          end
          if bValid then
            local similarity = OutfitDataLogic.GetWeaponPropInfoSimilarity(srcPropInfo, targetPropInfo)
            table.insert(similarityList, {item = itembase, similarity = similarity})
          end
        end
      end
      if not table.isempty(similarityList) then
        table.sort(similarityList, function(a, b)
          return a.similarity > b.similarity
        end)
        local similarityData = similarityList[1]
        curPropInfo = similarityData.item:GetRawPropInfo()
        usedGidMap[curPropInfo.gid] = true
      else
        local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(targetPropInfo.id)
        curPropInfo = goods:GetItem():GetRawPropInfo()
        curPropInfo.bNeedBuy = true
      end
    else
      local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(targetPropInfo.id)
      curPropInfo = goods:GetItem():GetRawPropInfo()
      curPropInfo.bNeedBuy = true
    end
    if curPropInfo then
      table.insert(curPropInfos, curPropInfo)
    else
      logerror("OutfitDataLogic.TryUsedOutfitByEquipPosition_Weapons 找不到curPropInfo", targetPropInfo.id, equipPosition.position)
    end
  end
  if #targetPropInfos ~= #curPropInfos then
    logerror("OutfitDataLogic.TryUsedOutfitByEquipPosition_Weapons #targetPropInfos ~= #curPropInfos 长度不一致")
    return
  end
  local bSuccess, newPropInfos, lockPartsInfos = Module.Gunsmith:GetLocksPartsFromPropInfos(curPropInfos, targetPropInfos, ESlotGroup.Player, true, false)
  if bSuccess and #newPropInfos == #lockPartsInfos and #newPropInfos == #weaponEquipPositions then
    for i, equipPosition in ipairs(weaponEquipPositions) do
      local slotType = equipPosition.position
      local curPropInfo = curPropInfos[i]
      local targetPropInfo = targetPropInfos[i]
      local newPropInfo = newPropInfos[i]
      local lockPartsInfo = lockPartsInfos[i]
      local id = newPropInfo.id
      local needItemNum = newPropInfo.num
      local needBuyNum = needItemNum
      local fitPresetData
      if newPropInfo then
        fitPresetData = {
          id = id,
          invPresetItems = {},
          invNum = 0,
          goods = nil,
          needBuyNum = 0,
          needNum = needItemNum,
          weaponData = {
            propInfo = nil,
            curPropInfo = curPropInfo,
            bCanBuyAll = true,
            goodsList = {}
          }
        }
        local goodsList = {}
        if curPropInfo.bNeedBuy then
          lockPartsInfo[0] = curPropInfo.id
          loginfo("[OutfitDataLogic] 推荐配装 #武器#-------------来源【购买】", " |道具id:", curPropInfo.id, " |道具Gid:", curPropInfo.gid)
        else
          loginfo("[OutfitDataLogic] 推荐配装 #武器#-------------来源【仓库】", " |道具id:", curPropInfo.id, " |道具Gid:", curPropInfo.gid)
        end
        local itemName = ItemConfigTool.GetItemName(curPropInfo.id)
        loginfo("[OutfitDataLogic] 推荐配装 #武器#-------------", "|槽位:", slotType, " |道具名:", itemName, " |道具id:", curPropInfo.id, " |道具Gid:", curPropInfo.gid)
        loginfo("【")
        for socketGUID, id in pairs(lockPartsInfo) do
          local itemName = ItemConfigTool.GetItemName(id)
          local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
          goodsList[socketGUID] = goods
          loginfo("[OutfitDataLogic] 推荐配装 #武器缺失配件#-------------", "|socketGUID:", socketGUID, " |道具名:", itemName, " |道具id:", id)
        end
        loginfo("】")
        OutfitDataLogic._WeaponPropInfoOtherDataProcess(newPropInfo, targetPropInfo)
        fitPresetData.weaponData.curPropInfo = curPropInfo
        fitPresetData.weaponData.propInfo = newPropInfo
        fitPresetData.weaponData.goodsList = goodsList
      end
      Module.ArmedForce.Field:SetMapPos2FitPresetData(slotType, fitPresetData)
    end
    for i, equipPosition in ipairs(weaponEquipPositions) do
      local slotType = equipPosition.position
      local fitPresetData = Module.ArmedForce.Field:GetMapPos2FitPresetData(slotType)
      if fitPresetData and fitPresetData.weaponData and fitPresetData.weaponData.propInfo then
        OutfitDataLogic.UnloadWeaponBullets(fitPresetData.weaponData)
      end
    end
    for i, equipPosition in ipairs(weaponEquipPositions) do
      local slotType = equipPosition.position
      local fitPresetData = Module.ArmedForce.Field:GetMapPos2FitPresetData(slotType)
      if fitPresetData and fitPresetData.weaponData and fitPresetData.weaponData.propInfo then
        OutfitDataLogic.FillWeaponBullets(fitPresetData.weaponData)
      end
    end
  end
end

function OutfitDataLogic.CheckWeaponCondition(scrPropInfo, destPropInfo)
  if not scrPropInfo then
    logerror("OutfitDataLogic.CheckWeaponCondition scrPropInfo is nil")
    return false
  elseif not destPropInfo then
    logerror("OutfitDataLogic.CheckWeaponCondition destPropInfo is nil")
    return false
  end
  local id = destPropInfo.id
  logwarning("[OutfitDataLogic] CheckWeaponCondition id = ", id)
  local lhs, rhs
  lhs = WeaponAssemblyTool.PropInfo_To_Desc(scrPropInfo)
  local gunItem = WeaponAssemblyTool.GetPresetPreviewGunFromRecId(id)
  if gunItem then
    rhs = gunItem:GetModularDesc()
    if lhs and rhs then
      local bEqual = WeaponHelperTool.CompareWeaponDescription(lhs, rhs, EModularWeaponDescCompare.SolutionCompare)
      if bEqual then
        return true, 1
      end
    else
      logerror("[OutfitDataLogic] CheckWeaponCondition 标准预设 lhs and rhs is nil")
    end
  else
    logerror("[OutfitDataLogic] CheckWeaponCondition gunItem is nil")
  end
  rhs = WeaponAssemblyTool.PropInfo_To_Desc(destPropInfo)
  if lhs and rhs then
    local bEqual = WeaponHelperTool.CompareWeaponDescription(lhs, rhs, EModularWeaponDescCompare.SolutionCompare)
    if bEqual then
      return true, 2
    end
  else
    logerror("[OutfitDataLogic] CheckWeaponCondition 目标方案 lhs and rhs is nil")
  end
  return false
end

function OutfitDataLogic.GetWeaponPropInfoSimilarity(scrPropInfo, destPropInfo)
  local function fGetSimilarity(scrProp, destProp)
    local similarity = 0
    
    if scrProp.id == destProp.id then
      similarity = similarity + 1
    end
    for _, scrChild in ipairs(scrProp.components) do
      for _, destChild in ipairs(destProp.components) do
        if destChild.slot == scrChild.slot then
          similarity = similarity + fGetSimilarity(scrChild.prop_data, destChild.prop_data)
        end
      end
    end
    return similarity
  end
  
  local similarity = fGetSimilarity(scrPropInfo, destPropInfo)
  return similarity
end

function OutfitDataLogic._WeaponPropInfoOtherDataProcess(newPropInfo, targetPropInfo)
  deepcopy(newPropInfo.weapon.load_bullets, targetPropInfo.weapon.load_bullets)
end

function OutfitDataLogic.TryUsedOutfitByEquipPosition(equipPosition)
  local slotType = equipPosition.position
  if table.contains(OutfitDataLogic.OutfitTypeList, slotType) then
    OutfitDataLogic.TryUsedOutfitByEquipPosition_Equip(equipPosition)
  elseif table.contains(OutfitDataLogic.ContainerTypeList, slotType) then
    OutfitDataLogic.TryUsedOutfitByEquipPosition_Container(equipPosition)
  elseif slotType == ESlotType.SafeBox then
    OutfitDataLogic.TryUsedOutfitByEquipPosition_SafeBox(equipPosition)
  end
end

function OutfitDataLogic.TryUsedOutfitByEquipPosition_Equip(equipPosition)
  local slotType = equipPosition.position
  local fitPresetData
  local propInfo = equipPosition.load_props[1]
  if propInfo then
    fitPresetData = OutfitDataLogic.TryGetFitPresetDataProcessByPropInfo(propInfo, slotType)
  end
  Module.ArmedForce.Field:SetMapPos2FitPresetData(slotType, fitPresetData)
end

function OutfitDataLogic.TryUsedOutfitByEquipPosition_SafeBox(equipPosition)
  local slotType = equipPosition.position
  local fitPresetData
  local propInfo = equipPosition.load_props[1]
  if propInfo then
    fitPresetData = {
      id = propInfo.id,
      invPresetItems = {},
      invNum = 1,
      goods = nil,
      needBuyNum = 0,
      needNum = 1
    }
    local safeBoxSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBox, ESlotGroup.Player)
    if safeBoxSlot then
      local equipItem = safeBoxSlot:GetEquipItem()
      if equipItem then
        table.insert(fitPresetData.invPresetItems, {
          gid = equipItem.gid,
          num = 1
        })
      end
    end
  end
  Module.ArmedForce.Field:SetMapPos2FitPresetData(slotType, fitPresetData)
end

function OutfitDataLogic.TryGetFitPresetDataProcessByPropInfo(propInfo, slotType)
  local id = propInfo.id
  local needItemNum = propInfo.num
  local needBuyNum = needItemNum
  local fitPresetData = {
    id = id,
    invPresetItems = {},
    invNum = 0,
    goods = nil,
    needBuyNum = 0,
    needNum = needItemNum,
    weaponData = ItemHelperTool.IsSOLWeaponSlotType(slotType) and {
      propInfo = nil,
      bCanBuyAll = true,
      goodsList = {}
    } or nil
  }
  if slotType then
    if ItemHelperTool.IsSOLWeaponSlotType(slotType) then
      local presetPropInfo = {}
      deepcopy(presetPropInfo, propInfo)
      OutfitDataLogic.GenPresetWeaponData(fitPresetData.weaponData, nil, presetPropInfo)
      if fitPresetData.weaponData.propInfo and fitPresetData.weaponData.bCanBuyAll then
        local itemName = ItemConfigTool.GetItemName(fitPresetData.weaponData.propInfo.id)
        loginfo("[OutfitDataLogic] 推荐配装 #武器#-------------", " |道具名:", itemName, " |道具id:", fitPresetData.weaponData.propInfo.id, " |道具仓库Gid:", fitPresetData.weaponData.propInfo.InventoryGid, " |是否能全买:", fitPresetData.weaponData.bCanBuyAll)
        if not table.isempty(fitPresetData.weaponData.goodsList) then
          for socketGUID, goods in pairs(fitPresetData.weaponData.goodsList) do
            local goodsName = ItemConfigTool.GetItemName(goods:GetItemId())
            loginfo("[OutfitDataLogic] 推荐配装 #武器需要购买配件#-------------", " |道具id:", goods:GetItemId(), " |道具名:", goodsName, " |道具数量:", 1)
          end
        end
      end
    else
      local invItems = Module.ArmedForce.Field:GetMapPos2InvPresetItemDataByPosAndType(slotType, "Id")[id]
      if invItems then
        for _, item in ipairs(invItems) do
          if OutfitDataLogic.CheckItemConditions(item, slotType) and 0 < needBuyNum then
            local usedNum = Module.ArmedForce.Field:GetMapGid2UsedNum(item.gid)
            local remainNum = item.num - usedNum
            if 0 < remainNum and item.itemMainType == EItemType.Equipment and (item.itemSubType == EEquipmentType.Helmet or item.itemSubType == EEquipmentType.BreastPlate) then
              local itemFeature = item:GetFeature()
              if itemFeature then
                local curOutfitID = Module.ArmedForce.Field:GetCurOperationOutfitID()
                if curOutfitID == 1 and (itemFeature.maxDurability ~= propInfo.health_max or itemFeature.curDurability ~= propInfo.health) then
                  remainNum = 0
                end
              end
            end
            if 0 < remainNum then
              local optNum = math.min(needBuyNum, remainNum)
              table.insert(fitPresetData.invPresetItems, {
                gid = item.gid,
                num = optNum
              })
              needBuyNum = needBuyNum - optNum
              fitPresetData.invNum = fitPresetData.invNum + optNum
              Module.ArmedForce.Field:SetMapGid2UsedNum(item.gid, optNum)
              loginfo("[OutfitDataLogic] 推荐配装-------------仓库精准符合条件:", " |槽位:", slotType, " |道具id:", item.id, " |道具名:", item.name, " |道具gid:", item.gid, " |道具数量:", optNum)
            end
          end
        end
      end
      if 0 < needBuyNum then
        local newGoods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
        if OutfitDataLogic.CheckItemConditions(newGoods:GetItem(), slotType) then
          fitPresetData.needBuyNum = needBuyNum
          fitPresetData.goods = newGoods
          if fitPresetData.goods then
            local item = fitPresetData.goods:GetItem()
            loginfo("[OutfitDataLogic] 推荐配装----￥￥￥------商品精准符合条件:", " |道具id:", item.id, " |道具名字:", item.name, " |道具数量:", needBuyNum, " |道具MinPrice:", fitPresetData.goods:GetMinPrice())
          else
            loginfo("[OutfitDataLogic] 推荐配装----￥￥￥------没找到商品精准符合条件的道具！！！")
          end
        end
      end
    end
  end
  return fitPresetData
end

function OutfitDataLogic.GenPresetWeaponData(weaponData, assemblyPresetInfo, presetPropInfo)
  local propInfo
  if assemblyPresetInfo then
    local itemId = assemblyPresetInfo.ItemId
    local pos = assemblyPresetInfo.Position
    propInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(itemId)
  else
    propInfo = presetPropInfo
  end
  if not propInfo then
    logerror("OutfitDataLogic.GenPresetWeaponData  propInfo为空！！！", itemId)
    return
  end
  local fSetUsedNum = CreateCallBack(Module.ArmedForce.Field.SetMapGid2UsedNum, Module.ArmedForce.Field)
  local fGetUsedNum = CreateCallBack(Module.ArmedForce.Field.GetMapGid2UsedNum, Module.ArmedForce.Field)
  local fSetBoughtNum = CreateCallBack(Module.ArmedForce.Field.SetMapId2BoughtNum, Module.ArmedForce.Field)
  local fGetBoughtNum = CreateCallBack(Module.ArmedForce.Field.GetMapId2BoughtNum, Module.ArmedForce.Field)
  local bCanRecommend, presetWeaponPropInfo, bCanBuyAll, goodsList = Module.ComparePrice:GenSOLPresetWeaponPropInfo(propInfo, true, nil, fSetUsedNum, fGetUsedNum, fSetBoughtNum, fGetBoughtNum)
  if bCanRecommend then
    weaponData.bCanBuyAll = bCanBuyAll
    weaponData.propInfo = presetWeaponPropInfo
    weaponData.goodsList = goodsList
    if presetWeaponPropInfo.InventoryGid == 0 and not presetWeaponPropInfo.goods then
      logerror("[OutfitDataLogic] GenPresetWeaponData", Module.ArmedForce.Config.Loc.MissingWeaponReceiverRecommendationFailed)
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.MissingWeaponReceiverRecommendationFailed, 2)
    elseif not bCanBuyAll then
      logerror("[OutfitDataLogic] GenPresetWeaponData", Module.ArmedForce.Config.Loc.MissingWeaponParts)
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.MissingWeaponParts)
    end
  end
end

function OutfitDataLogic.FillWeaponBullets(weaponData)
  local curPropInfo = weaponData.curPropInfo
  local weaponPropInfo = weaponData.propInfo
  local bullets = WeaponAssemblyTool.GetWeaponBullets(weaponPropInfo)
  if bullets and not table.isempty(bullets) then
    for _, bullet in ipairs(bullets) do
      local needNum = bullet.num
      while 0 < needNum do
        local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(bullet.id)
        if not quickOperationDataInfo then
          quickOperationDataInfo = QuickOperationDataBulletStruct:NewIns(bullet.id)
          Module.ArmedForce.Field:SetQuickOperationDataInfo(quickOperationDataInfo)
        end
        local maxStackCount = quickOperationDataInfo:GetMaxStackCount()
        local operateNum = QuickOperationLogic.TryGetOperateNum(quickOperationDataInfo, needNum, maxStackCount)
        local equipItem = {
          id = weaponPropInfo.id,
          gid = weaponPropInfo.gid,
          num = weaponPropInfo.num
        }
        if operateNum ~= 0 then
          needNum = needNum - operateNum
          local remainDepositoryNum = quickOperationDataInfo:GetDepositoryNum()
          if 0 < remainDepositoryNum then
            local operateDepositoryNum = math.min(remainDepositoryNum, operateNum)
            quickOperationDataInfo:CalculateWeaponBulletMoveNum(equipItem, operateDepositoryNum)
            operateNum = operateNum - operateDepositoryNum
          end
          if 0 < operateNum then
            quickOperationDataInfo:CalculateWeaponBulletBuyNum(equipItem, operateNum)
          end
        else
          quickOperationDataInfo:CalculateWeaponBulletBuyNum(equipItem, needNum)
          logerror("[OutfitDataLogic] FillWeaponBullets", weaponPropInfo.id, bullet.id, bullet.num, needNum, operateNum)
          break
        end
      end
    end
  end
end

function OutfitDataLogic.UnloadWeaponBullets(weaponData)
  local curPropInfo = weaponData.curPropInfo
  if not curPropInfo.bNeedBuy then
    local playerWeapon = Server.InventoryServer:GetItemByGid(curPropInfo.gid, ESlotGroup.Player)
    if playerWeapon then
      local bullets = WeaponAssemblyTool.GetWeaponBullets(playerWeapon:GetRawPropInfo())
      for _, bullet in ipairs(bullets) do
        local operateNum = bullet.num
        local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(bullet.id)
        if not quickOperationDataInfo then
          quickOperationDataInfo = QuickOperationDataBulletStruct:NewIns(bullet.id)
          Module.ArmedForce.Field:SetQuickOperationDataInfo(quickOperationDataInfo)
        end
        if 0 < operateNum then
          quickOperationDataInfo:AddWeaponBulletMoveNum(playerWeapon, operateNum)
          local bulletItem = {
            id = bullet.id,
            gid = bullet.gid,
            num = bullet.num
          }
          quickOperationDataInfo:RemoveWeaponBulletMoveNum(playerWeapon, bulletItem, operateNum)
          quickOperationDataInfo:CalculateMoveNum(bulletItem, -operateNum)
        end
      end
    end
  end
end

function OutfitDataLogic.TryUsedOutfitByEquipPosition_Container(equipPosition)
  for _, propInfo in ipairs(equipPosition.load_props) do
    local id = propInfo.id
    local gid = propInfo.gid
    local itemMainType = ItemHelperTool.GetMainTypeById(id)
    local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(id)
    if not quickOperationDataInfo then
      local quickOperationDataStructClass
      if itemMainType == EItemType.Medicine then
        quickOperationDataStructClass = QuickOperationDataMedicineStruct
      elseif itemMainType == EItemType.Bullet then
        quickOperationDataStructClass = QuickOperationDataBulletStruct
      end
      if quickOperationDataStructClass then
        quickOperationDataInfo = quickOperationDataStructClass:NewIns(id)
        Module.ArmedForce.Field:SetQuickOperationDataInfo(quickOperationDataInfo)
      end
    end
    if quickOperationDataInfo then
      local operateItem = {
        id = propInfo.id,
        gid = gid,
        num = propInfo.num
      }
      QuickOperationLogic.CalculateOperateNum(quickOperationDataInfo, operateItem, operateItem.num, true)
      local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(gid)
      if quickOperationItemData then
        local buyNum = quickOperationItemData.buyNum
        local bNeedBuy = 0 < buyNum
        local bChanged = propInfo.bNeedBuy ~= bNeedBuy
        if bChanged then
          propInfo.bNeedBuy = bNeedBuy
        end
      end
    end
  end
end

function OutfitDataLogic.PresetMapPos2FitPresetData(inSlotType)
  if inSlotType then
    OutfitDataLogic._PresetFitPresetData_Equip(inSlotType)
  else
    Server.InventoryServer:ClearSlotGroup(ESlotGroup.OutFit)
    for _, outfitSlotType in ipairs(OutfitDataLogic.OutfitTypeList) do
      OutfitDataLogic._PresetFitPresetData_Equip(outfitSlotType)
    end
    OutfitDataLogic._PresetFitPresetData_Equip(ESlotType.SafeBox)
    OutfitDataLogic.InitOutfitKeyChainSlot()
    OutfitDataLogic._PresetFitQuickOperationData_Container()
  end
  Module.ArmedForce.Config.evtPresetFitSampleItemFinished:Invoke()
  Server.InventoryServer:CalculateAllCarryItemsWeight()
  CheckEquipLogic.CheckEquipmentBeforEnterGameProcess()
end

function OutfitDataLogic._PresetFitPresetData_Equip(slotType)
  local presetData = Module.ArmedForce.Field:GetMapPos2FitPresetData(slotType)
  local targetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
  if presetData and (not (presetData.weaponData or table.isempty(presetData.invPresetItems)) or presetData.goods or presetData.weaponData and presetData.weaponData.propInfo) then
    if ItemHelperTool.IsSOLWeaponSlotType(slotType) then
      local weaponData = presetData.weaponData
      local propInfo = weaponData.propInfo
      local item = ItemBase:New(propInfo.id)
      item:SetRawPropInfo(propInfo)
      local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
      local bNeedBuyWeaponBullet = false
      for _, bulletPropInfo in ipairs(bullets) do
        local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(bulletPropInfo.id)
        local weaponBulletBuyNum = quickOperationDataInfo:GetWeaponBulletBuyNum()
        if 0 < weaponBulletBuyNum then
          bNeedBuyWeaponBullet = true
          break
        end
      end
      item.bNeedBuy = not table.isempty(presetData.weaponData.goodsList) or bNeedBuyWeaponBullet
      ItemOperaTool.DoEquipPresetItem(item, targetSlot, item.bNeedBuy)
    else
      local item
      local invPresetItemData = presetData.invPresetItems[1]
      if invPresetItemData then
        item = Server.InventoryServer:GetItemByGid(invPresetItemData.gid, ESlotGroup.Player)
      end
      if not item then
        item = presetData.goods and presetData.goods:GetItem()
        local itemMainType = ItemHelperTool.GetMainTypeById(item.id)
        local itemSubType = ItemHelperTool.GetSubTypeById(item.id)
        if itemMainType == EItemType.Equipment and (itemSubType == EEquipmentType.Helmet or itemSubType == EEquipmentType.BreastPlate) then
          local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(slotType)
          if equipPosition then
            local propInfo = equipPosition.load_props[1]
            if propInfo then
              item = ItemBase:New(item.id)
              item:SetRawPropInfo(propInfo)
            end
          end
        end
        item.bNeedBuy = true
      end
      ItemOperaTool.DoEquipPresetItem(item, targetSlot, presetData.goods)
    end
  else
    local equipItem = targetSlot:GetEquipItem()
    if equipItem then
      ItemOperaTool.DoRemovePresetItem(equipItem)
    end
  end
end

function OutfitDataLogic._PresetFitQuickOperationData_Container()
  local curOperationOutfit = Module.ArmedForce.Field:GetCurOperationOutfit()
  local items = curOperationOutfit.items
  for _, outfitSlotType in ipairs(OutfitDataLogic.ContainerTypeList) do
    local equipPosition = table.find(items, function(v, k)
      return v.position == outfitSlotType
    end)
    if equipPosition then
      for _, propInfo in ipairs(equipPosition.load_props) do
        local itemMainType = ItemHelperTool.GetMainTypeById(propInfo.id)
        if itemMainType == EItemType.Medicine or itemMainType == EItemType.Bullet then
          local operateItem = ItemBase:New(propInfo.id)
          local newPropInfo = {}
          deepcopy(newPropInfo, propInfo)
          local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(propInfo.id)
          local itemMainType = ItemHelperTool.GetMainTypeById(propInfo.id)
          if itemMainType == EItemType.Medicine and quickOperationDataInfo then
            local prop = quickOperationDataInfo:GetDepositoryPropInfo()
            if prop then
              newPropInfo.originalGid = prop.originalGid
              newPropInfo.health = prop.health
              newPropInfo.health_max = prop.health_max
            end
          end
          operateItem:SetRawPropInfo(newPropInfo)
          if operateItem then
            local targetSlot = Server.InventoryServer:GetSlot(equipPosition.position, ESlotGroup.OutFit)
            operateItem:AddToSlot(targetSlot)
            Server.InventoryServer:AddItemToList(operateItem, targetSlot)
            local targetLoc = targetSlot:SetItemPosFromPb(operateItem, newPropInfo.loc)
            operateItem:FreshRawPropInfoByLoc(targetLoc)
          end
        end
      end
    end
  end
end

function OutfitDataLogic.TryGetSystemOutfitPropInfo_Equip(outfitID, slotType)
  local propInfo
  local assemblyPresetInfo = Module.ArmedForce.Field:GetAssemblyPresetInfoByPlanKey("Equipment", string.format("%s_%s", slotType, outfitID))
  if assemblyPresetInfo then
    if ItemHelperTool.IsSOLWeaponSlotType(slotType) then
      local itemId = assemblyPresetInfo.ItemId
      propInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(itemId)
      loginfo(string.format("[OutfitDataLogic] TryGetSystemOutfitPropInfo_Equip 推荐 系统方案：%s , 槽位：%s -------------需要数量:%s", outfitID, slotType, assemblyPresetInfo.ItemNum))
      local name = ItemConfigTool.GetItemName(propInfo.id)
      loginfo(string.format("[OutfitDataLogic] TryGetSystemOutfitPropInfo_Equip 推荐 系统推荐武器 槽位:%s, 道具名:%s, id:%s", slotType, name, propInfo.id))
    else
      local invPresetItemGids, needBuyNum = OutfitDataLogic.TryGetFitPresetItemsFromInventory(assemblyPresetInfo)
      loginfo(string.format("[OutfitDataLogic] TryGetSystemOutfitPropInfo_Equip 推荐 系统方案：%s , 槽位：%s -------------还需要购买数量:%s", outfitID, slotType, needBuyNum))
      if not table.isempty(invPresetItemGids) then
        local invPresetItemData = invPresetItemGids[1]
        if invPresetItemData then
          local inventoryItem = Server.InventoryServer:GetItemByGid(invPresetItemData.gid, ESlotGroup.Player)
          if inventoryItem then
            propInfo = {}
            deepcopy(propInfo, inventoryItem:GetRawPropInfo())
            loginfo(string.format("[OutfitDataLogic] TryGetSystemOutfitPropInfo_Equip 推荐 系统仓库道具 槽位:%s, 道具名:%s, id:%s, gid:%s", slotType, inventoryItem.name, propInfo.id, propInfo.gid))
          end
        end
      else
        loginfo("[OutfitDataLogic] TryGetSystemOutfitPropInfo_Equip 推荐-------------没找到仓库精准符合条件的道具！！！")
      end
      if 0 < needBuyNum then
        local goods, canBuyNum = OutfitDataLogic.TryGetFitPresetItemsFromGoods(assemblyPresetInfo, needBuyNum)
        if goods then
          local item = goods:GetItem()
          propInfo = {
            id = item.id,
            num = canBuyNum
          }
          loginfo("[OutfitDataLogic] TryGetSystemOutfitPropInfo_Equip 推荐----￥￥￥------商品精准符合条件:", " |道具id:", item.id, " |道具名字:", item.name, " |道具数量:", needBuyNum, " |道具MinPrice:", goods:GetMinPrice())
        else
          loginfo("[OutfitDataLogic] TryGetSystemOutfitPropInfo_Equip 推荐----￥￥￥------没找到商品精准符合条件的道具！！！")
        end
      end
    end
  end
  return propInfo
end

function OutfitDataLogic.TryGetFitPresetItemsFromInventory(assemblyPresetInfo)
  local invPresetItemGids = {}
  local pos = assemblyPresetInfo.Position
  local itemId = assemblyPresetInfo.ItemId
  local itemQuality = assemblyPresetInfo.ItemQuality
  local itemLevel = assemblyPresetInfo.Level
  local needItemNum = assemblyPresetInfo.ItemNum or 1
  local subType = assemblyPresetInfo.subType
  local needBuyNum = needItemNum
  if itemQuality and itemQuality ~= 0 then
    local invItems = Module.ArmedForce.Field:GetMapPos2InvPresetItemDataByPosAndType(pos, "Quality")[itemQuality]
    if invItems then
      if itemId and itemId ~= 0 then
        table.sort(invItems, function(itemA, itemB)
          if itemA.id == itemId and itemA.id == itemB.id then
            local singleDynamicGuidePriceA = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(itemA)
            local singleDynamicGuidePriceB = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(itemB)
            return singleDynamicGuidePriceA > singleDynamicGuidePriceB
          else
            return itemA.id < itemB.id
          end
        end)
      end
      for _, item in ipairs(invItems) do
        if OutfitDataLogic.CheckItemConditions(item, pos) and 0 < needBuyNum then
          local usedNum = Module.ArmedForce.Field:GetMapGid2UsedNum(item.gid)
          local remainNum = item.num - usedNum
          if 0 < remainNum then
            local optNum = math.min(needBuyNum, remainNum)
            table.insert(invPresetItemGids, {
              gid = item.gid,
              num = optNum
            })
            needBuyNum = needBuyNum - optNum
            Module.ArmedForce.Field:SetMapGid2UsedNum(item.gid, optNum)
          end
        end
      end
    end
  elseif itemId and itemId ~= 0 then
    local invItems = Module.ArmedForce.Field:GetMapPos2InvPresetItemDataByPosAndType(pos, "Id")[itemId]
    if invItems then
      for _, item in ipairs(invItems) do
        if OutfitDataLogic.CheckItemConditions(item, pos) and 0 < needBuyNum then
          local usedNum = Module.ArmedForce.Field:GetMapGid2UsedNum(item.gid)
          local remainNum = item.num - usedNum
          if 0 < remainNum then
            local optNum = math.min(needBuyNum, remainNum)
            table.insert(invPresetItemGids, {
              gid = item.gid,
              num = optNum
            })
            needBuyNum = needBuyNum - optNum
            Module.ArmedForce.Field:SetMapGid2UsedNum(item.gid, optNum)
          end
        end
      end
    end
  end
  return invPresetItemGids, needBuyNum
end

function OutfitDataLogic.TryGetFitPresetItemsFromGoods(assemblyPresetInfo, needBuyNum)
  local goods
  local resultNeedBuyNum = 0
  local pos = assemblyPresetInfo.Position
  local itemId = assemblyPresetInfo.ItemId
  local itemQuality = assemblyPresetInfo.ItemQuality
  local itemLevel = assemblyPresetInfo.Level
  local subType = assemblyPresetInfo.subType
  
  local function fCheckAndGetMatchQuality(id)
    local matchGoods
    if itemQuality and itemQuality ~= 0 then
      local quality = ItemConfigTool.GetItemQuality(id)
      if quality == itemQuality then
        local newGoods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
        matchGoods = newGoods
      end
    end
    return matchGoods
  end
  
  local function fCheckAndGetMatchLevel(id)
    local matchGoods
    if itemLevel and itemLevel ~= 0 and subType then
      local bulletCfg = WeaponHelperTool.GetAmmoConfig(id)
      if bulletCfg then
        local level = bulletCfg.PenetrateLevel
        local bulletType = bulletCfg.Type
        if level == itemLevel and bulletType == subType then
          local newGoods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
          matchGoods = newGoods
        end
      end
    end
    return matchGoods
  end
  
  if itemQuality and itemQuality ~= 0 or itemLevel and itemLevel ~= 0 and subType then
    if itemId and itemId ~= 0 then
      if itemQuality and itemQuality ~= 0 then
        local matchGoods = fCheckAndGetMatchQuality(itemId)
        if matchGoods and matchGoods:GetIsUnlock() then
          goods = matchGoods
          resultNeedBuyNum = needBuyNum
        end
      elseif itemLevel and itemLevel ~= 0 and subType then
        local matchGoods = fCheckAndGetMatchLevel(itemId)
        if matchGoods and matchGoods:GetIsUnlock() then
          goods = matchGoods
          resultNeedBuyNum = needBuyNum
        end
      end
    end
    if not goods then
      local matchIds = {}
      local typeInfo = Module.ArmedForce.Config.SlotType2Type[pos]
      if typeInfo then
        matchIds = Server.AuctionServer:GetSaleIdListFromType(typeInfo.mainType, typeInfo.subType)
      end
      table.sort(matchIds, function(a, b)
        local aDynamicGuidePrice = Server.ShopServer:GetShopDynamicGuidePrice(a)
        local bDynamicGuidePrice = Server.ShopServer:GetShopDynamicGuidePrice(b)
        if not aDynamicGuidePrice or not bDynamicGuidePrice then
          return false
        else
          return aDynamicGuidePrice < bDynamicGuidePrice
        end
      end)
      for index, id in ipairs(matchIds) do
        local matchGoods
        if itemQuality and itemQuality ~= 0 then
          matchGoods = fCheckAndGetMatchQuality(id)
        elseif itemLevel and itemLevel ~= 0 and subType then
          matchGoods = fCheckAndGetMatchLevel(id)
        end
        if matchGoods then
          goods = matchGoods
          resultNeedBuyNum = needBuyNum
          if matchGoods and matchGoods:GetIsUnlock() then
            break
          end
        end
      end
    end
  elseif itemId and itemId ~= 0 then
    local newGoods = Module.ArmedForce.Field:GetMapArmedForceGoods(itemId)
    if newGoods then
      goods = newGoods
      resultNeedBuyNum = needBuyNum
    end
  end
  return goods, resultNeedBuyNum
end

function OutfitDataLogic.CheckItemConditions(item, slotType)
  local bFit = true
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  local healthFeature = item:GetFeature(EFeatureType.Health)
  if equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
    local checkData = Module.ArmedForce.Field:GetEquipmentCheckData(Module.ArmedForce.Config.EAbnormalType.InsufficientDurability, slotType)
    if checkData and checkData.switch and checkData.checkValue and MathUtil.GetTheSecondDecimal(equipmentFeature:GetDurabilityPercent()) <= MathUtil.GetTheSecondDecimal(checkData.checkValue) then
      bFit = false
    end
  elseif healthFeature and healthFeature:GetDurabilityPercent() <= 0.5 then
    bFit = false
  end
  return bFit
end

function OutfitDataLogic.TryGetSystemOutfitPropInfo_Container(outfitID, equipPositions)
  OutfitDataLogic.RecommendPresetContainerEquips2Slots(equipPositions)
  if outfitID then
    OutfitDataLogic.TryGetSystemOutfitPropInfo_Container_Medicine(outfitID, equipPositions)
    OutfitDataLogic.TryGetSystemOutfitPropInfo_Container_Bullet(outfitID, equipPositions)
  end
end

function OutfitDataLogic.RecommendPresetContainerEquips2Slots(equipPositions)
  local function fSetSlotView(slotType)
    local presetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
    
    presetSlot:ResetSlot()
    local containerType = presetSlot:GetContainerType()
    local equipPosition = table.find(equipPositions, function(v, k)
      return v.position == containerType
    end)
    if slotType == ESlotType.Pocket then
      presetSlot:InitPocketContainer()
    elseif slotType == ESlotType.SafeBoxContainer then
      local playerEquipContainerSlot = Server.InventoryServer:GetSlot(containerType)
      local equipment = playerEquipContainerSlot:GetEquipItem()
      if equipment then
        presetSlot:InitContainerByEquipmentId(equipment.id)
      end
    elseif equipPosition then
      local propinfo = equipPosition.load_props[1]
      if propinfo then
        local equipId = propinfo.id
        presetSlot:InitContainerByEquipmentId(equipId)
      else
        logerror("OutfitDataLogic.RecommendPresetContainerEquips2Slots equipPosition ==》 propinfo is nil!!!")
      end
    end
  end
  
  for _, slotType in ipairs(OutfitDataLogic.ContainerTypeList) do
    fSetSlotView(slotType)
  end
end

function OutfitDataLogic.TryGetSystemOutfitPropInfo_Container_Medicine(outfitID, equipPositions)
  local medicineDatas = OutfitDataLogic._GenMedicineQuickOperationDatas(outfitID)
  for id, medicineData in pairs(medicineDatas) do
    local needNum = medicineData.num
    local slotIncreaseDataMap = {}
    needNum = OutfitDataLogic.TryIncreaseToSlot(id, needNum, slotIncreaseDataMap)
    OutfitDataLogic._SlotIncreaseDataMap2EquipPosition(slotIncreaseDataMap, equipPositions)
  end
end

function OutfitDataLogic.TryGetSystemOutfitPropInfo_Container_Bullet(outfitID, equipPositions)
  local bulletDatas = OutfitDataLogic._GenBulletQuickOperationDatas(outfitID, equipPositions)
  for weaponSlotType, bulletData in pairs(bulletDatas) do
    local id = bulletData.id
    local needNum = bulletData.num
    local slotIncreaseDataMap = {}
    local weaponEquipPosition = table.find(equipPositions, function(v, k)
      return v.position == weaponSlotType
    end)
    if weaponEquipPosition and weaponEquipPosition.load_props[1] then
      local weaponPropInfo = weaponEquipPosition.load_props[1]
      local capacity = WeaponAssemblyTool.GetWeaponCapacity(weaponPropInfo)
      local bulletPropInfo = pb.PropInfo:New()
      bulletPropInfo.id = id
      bulletPropInfo.gid = GetGid()
      bulletPropInfo.num = capacity
      table.insert(weaponPropInfo.weapon.load_bullets, bulletPropInfo)
    end
    needNum = OutfitDataLogic.TryIncreaseToSlot(id, needNum, slotIncreaseDataMap)
    OutfitDataLogic._SlotIncreaseDataMap2EquipPosition(slotIncreaseDataMap, equipPositions)
  end
end

function OutfitDataLogic._SlotIncreaseDataMap2EquipPosition(slotIncreaseDataMap, equipPositions)
  for slotType, slotIncreaseData in pairs(slotIncreaseDataMap) do
    local equipPosition = table.find(equipPositions, function(v, k)
      return v.position == slotType
    end)
    if not equipPosition then
      equipPosition = {
        position = slotType,
        load_props = {}
      }
      table.insert(equipPositions, equipPosition)
    end
    for index, itemViewData in ipairs(slotIncreaseData) do
      local item = itemViewData.item
      local operateNum = itemViewData.operateNum
      if item then
        local propInfo = item:GetRawPropInfo()
        table.insert(equipPosition.load_props, propInfo)
      end
    end
  end
end

function OutfitDataLogic._GenMedicineQuickOperationDatas(outfitID)
  local needRecommendQuickOperationDatas = {}
  local drugAssemblyPresetInfo = Module.ArmedForce.Field:GetAssemblyPresetInfoByPlanKey("Drug", tostring(outfitID))
  if drugAssemblyPresetInfo then
    for _, presetInfo in ipairs(drugAssemblyPresetInfo) do
      local id = presetInfo.ItemId
      local num = presetInfo.ItemNum
      local bTransaction = Server.AuctionServer:CheckIsInSaleList(id)
      if bTransaction then
        local data = {id = id, num = num}
        needRecommendQuickOperationDatas[id] = data
      end
    end
  end
  return needRecommendQuickOperationDatas
end

function OutfitDataLogic._GenBulletQuickOperationDatas(outfitID, equipPositions)
  local needRecommendQuickOperationDatas = {}
  
  local function fCheckMatchLevel(itemLevel, id)
    if itemLevel and itemLevel ~= 0 then
      local bulletCfg = WeaponHelperTool.GetAmmoConfig(id)
      if bulletCfg then
        local level = bulletCfg.PenetrateLevel
        if level == itemLevel then
          return true
        end
      end
    end
    return false
  end
  
  for _, slotType in ipairs(OutfitDataLogic.WeaponTypeList) do
    if equipPositions then
      local equipPosition = table.find(equipPositions, function(v, k)
        return v.position == slotType
      end)
      if equipPosition and equipPosition.load_props[1] then
        local bulletAssemblyPresetInfo = Module.ArmedForce.Field:GetAssemblyPresetInfoByPlanKey("Bullet", string.format("%s_%s", slotType, outfitID))
        if bulletAssemblyPresetInfo then
          local itemLevel = bulletAssemblyPresetInfo.Level
          local num = bulletAssemblyPresetInfo.ItemNum
          local levelMatchId
          if itemLevel and itemLevel ~= 0 then
            local typeInfo = Module.ArmedForce.Config.SlotType2Type[ESlotType.BulletLeft]
            if typeInfo then
              local matchIds = Server.AuctionServer:GetSaleIdListFromType(typeInfo.mainType, typeInfo.subType)
              for _, id in ipairs(matchIds) do
                local bTransaction = Server.AuctionServer:CheckIsInSaleList(id)
                if bTransaction and ammoMgr:IsMatchWeapon(equipPosition.load_props[1].id, id) and fCheckMatchLevel(itemLevel, id) then
                  levelMatchId = id
                  break
                end
              end
            end
          end
          if levelMatchId then
            local data = {id = levelMatchId, num = num}
            needRecommendQuickOperationDatas[slotType] = data
          end
        end
      end
    end
  end
  return needRecommendQuickOperationDatas
end

function OutfitDataLogic.TryIncreaseToSlot(itemId, needNum, slotIncreaseDataMap)
  local function fTryIncreaseToSlot(slotType)
    if 0 < needNum then
      needNum = OutfitDataLogic._TryIncreaseToSlotProcess(itemId, needNum, slotType, slotIncreaseDataMap)
    end
  end
  
  local containersInOrder = OutfitDataLogic.GetContainerOrderByItem(itemId)
  for _, slotType in ipairs(containersInOrder) do
    fTryIncreaseToSlot(slotType)
  end
  return needNum
end

function OutfitDataLogic.GetContainerOrderByItem(itemId)
  local ret = {}
  local ContainerTypeList2 = {
    ESlotType.BagContainer,
    ESlotType.SafeBoxContainer
  }
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  if itemMainType == EItemType.Bullet then
    ret = {
      ESlotType.Pocket,
      ESlotType.ChestHangingContainer,
      table.unpack(ContainerTypeList2)
    }
  else
    ret = {
      ESlotType.ChestHangingContainer,
      ESlotType.Pocket,
      table.unpack(ContainerTypeList2)
    }
  end
  return ret
end

function OutfitDataLogic._TryIncreaseToSlotProcess(itemId, needNum, slotType, slotIncreaseDataMap)
  local maxStackCount = ItemConfigTool.GetMaxStacksNumById(itemId)
  local presetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
  while 0 < needNum do
    local operateNum = math.min(needNum, maxStackCount)
    if operateNum == 0 then
      break
    end
    local operateItem = ItemBase:NewIns(itemId)
    local targetLoc = presetSlot:TryFindLocationForItem(operateItem)
    if targetLoc then
      local prop = pb.PropInfo:New()
      prop.id = itemId
      prop.gid = GetGid()
      prop.num = operateNum
      operateItem:SetRawPropInfo(prop)
      operateItem:FreshRawPropInfoByLoc(targetLoc)
      operateItem:AddToSlot(presetSlot)
      Server.InventoryServer:AddItemToList(operateItem, presetSlot)
      presetSlot:SetItemPosFromLoc(operateItem, targetLoc)
      declare_if_nil(slotIncreaseDataMap, slotType, {})
      table.insert(slotIncreaseDataMap[slotType], {item = operateItem, operateNum = operateNum})
      needNum = needNum - operateNum
    else
      logerror("找不到位置", itemId, operateNum, slotType)
      break
    end
  end
  return needNum
end

function OutfitDataLogic.UpdateOutfitEquipPosition(inEquipPosition, bRefreshPresetData)
  bRefreshPresetData = setdefault(bRefreshPresetData, true)
  local slotType = inEquipPosition.position
  local outFitSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
  local curOperationOutfit = Module.ArmedForce.Field:GetCurOperationOutfit()
  if curOperationOutfit and curOperationOutfit.items then
    for index, equipPosition in ipairs(curOperationOutfit.items) do
      if slotType == equipPosition.position then
        curOperationOutfit.items[index] = inEquipPosition
        break
      end
    end
  end
  if outFitSlot:IsEquipChestAndBagSlot() then
    local containerSlotType = outFitSlot:GetContainerSlotType()
    local equipPosition = table.find(curOperationOutfit.items, function(v, k)
      return v.position == containerSlotType
    end)
    if equipPosition then
      do
        local outFitContainerSlot = Server.InventoryServer:GetSlot(containerSlotType, ESlotGroup.OutFit)
        outFitContainerSlot:ResetSlot()
        if containerSlotType == ESlotType.Pocket then
          outFitContainerSlot:InitPocketContainer()
        elseif containerSlotType == ESlotType.SafeBoxContainer then
          local playerEquipContainerSlot = Server.InventoryServer:GetSlot(slotType)
          local equipment = playerEquipContainerSlot:GetEquipItem()
          if equipment then
            outFitContainerSlot:InitContainerByEquipmentId(equipment.id)
          end
        elseif inEquipPosition then
          local propinfo = inEquipPosition.load_props[1]
          if propinfo then
            local equipId = propinfo.id
            outFitContainerSlot:InitContainerByEquipmentId(equipId)
          end
        end
        equipPosition.load_props = {}
      end
    end
  end
  OutfitDataLogic.UsedCurOperationOutfit(curOperationOutfit, bRefreshPresetData)
  Module.ArmedForce.Config.evtUpdateOutfitEquipPosition:Invoke()
end

function OutfitDataLogic.OnLocalMoveResult(moveCmd)
  local curOperationOutfit = Module.ArmedForce.Field:GetCurOperationOutfit()
  if curOperationOutfit and curOperationOutfit.items then
    local originPos = moveCmd.originLoc.ItemSlot.SlotType
    local targetPos = moveCmd.targetLoc.ItemSlot.SlotType
    if #moveCmd.targetItems > 0 then
      if #moveCmd.targetItems == 1 then
        local targetItem = moveCmd.targetItems[1]
        if moveCmd.item.bindType == targetItem.bindType and moveCmd.item.id == targetItem.id then
          local moveItemGid = moveCmd.item.gid
          local targetItemGid = targetItem.gid
          local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(moveCmd.item.id)
          if quickOperationDataInfo then
            local quickOperationItemData_move = quickOperationDataInfo:GetItemDataByGid(moveItemGid)
            local quickOperationItemData_target = quickOperationDataInfo:GetItemDataByGid(targetItemGid)
            local tatalBuyNum = quickOperationItemData_move.buyNum + quickOperationItemData_target.buyNum
            local tatalMoveNum = quickOperationItemData_move.moveNum + quickOperationItemData_target.moveNum
            assert(tatalBuyNum + tatalMoveNum == moveCmd.item.num + targetItem.num, string.format("本地挪动移动、购买总数量不一致，==> [quickOperationItemData_move buyNum = %s, moveNum = %s], [quickOperationItemData_target buyNum = %s, moveNum = %s], [moveCmd.item.num = %s, targetItem.num = %s]", quickOperationItemData_move.buyNum, quickOperationItemData_move.moveNum, quickOperationItemData_target.buyNum, quickOperationItemData_target.moveNum, moveCmd.item.num, targetItem.num))
            if tatalBuyNum < moveCmd.item.num then
              local moveNum = moveCmd.item.num - tatalBuyNum
              quickOperationDataInfo:SetItemData(moveCmd.item, moveNum, tatalBuyNum)
              quickOperationDataInfo:SetItemData(targetItem, targetItem.num, 0)
            else
              quickOperationDataInfo:SetItemData(moveCmd.item, 0, moveCmd.item.num)
              local buyNum = tatalBuyNum - moveCmd.item.num
              local moveNum = targetItem.num - buyNum
              quickOperationDataInfo:SetItemData(targetItem, moveNum, buyNum)
            end
          end
        end
        OutfitDataLogic.LocalMoveProcess(curOperationOutfit, targetPos, originPos, targetItem)
      else
        for i, targetItem in ipairs(moveCmd.targetItems) do
          OutfitDataLogic.LocalMoveProcess(curOperationOutfit, targetPos, originPos, targetItem)
        end
      end
    end
    OutfitDataLogic.LocalMoveProcess(curOperationOutfit, originPos, targetPos, moveCmd.item)
  end
end

function OutfitDataLogic.LocalMoveProcess(curOperationOutfit, originPos, targetPos, item)
  local originEquipPosition = table.find(curOperationOutfit.items, function(v, k)
    return v.position == originPos
  end)
  local targetEquipPosition
  if originPos == targetPos then
    targetEquipPosition = originEquipPosition
  else
    targetEquipPosition = table.find(curOperationOutfit.items, function(v, k)
      return v.position == targetPos
    end)
    if not targetEquipPosition then
      local targetEquipPosition = {
        position = targetPos,
        load_props = {}
      }
      table.insert(curOperationOutfit.items, targetEquipPosition)
    end
  end
  if originEquipPosition and targetEquipPosition then
    local findPropInfo
    if originEquipPosition.load_props ~= nil and next(originEquipPosition.load_props) ~= nil then
      for i = #originEquipPosition.load_props, 1, -1 do
        local propInfo = originEquipPosition.load_props[i]
        if propInfo.gid == item.gid then
          if originPos == targetPos then
            findPropInfo = propInfo
            break
          end
          findPropInfo = table.remove(originEquipPosition.load_props, i)
          break
        end
      end
    end
    if findPropInfo then
      findPropInfo.loc = item:GetRawPropInfo().loc
      findPropInfo.position = targetPos
      if originPos ~= targetPos then
        table.insert(targetEquipPosition.load_props, findPropInfo)
      end
      if findPropInfo.num ~= item.num then
        findPropInfo.num = item.num
        if findPropInfo.num == 0 then
          table.removeByFunc(targetEquipPosition.load_props, function(v, k)
            return v.gid == item.gid
          end)
        else
          local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(item.id)
          local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(item.gid)
          if quickOperationItemData then
            local buyNum = quickOperationItemData.buyNum
            local bNeedBuy = 0 < buyNum
            local bChanged = findPropInfo.bNeedBuy ~= bNeedBuy
            if bChanged then
              findPropInfo.bNeedBuy = bNeedBuy
              item.bNeedBuy = bNeedBuy
              Module.ArmedForce.Config.evtPresetFitSampleItem:Invoke(targetPos)
            end
          end
        end
      end
    end
  end
end

function OutfitDataLogic.DecreaseItemProcess(operateItem)
  local gid = operateItem.gid
  local num = operateItem.num
  if operateItem.InSlot then
    local slotType = operateItem.InSlot.SlotType
    local curOperationOutfit = Module.ArmedForce.Field:GetCurOperationOutfit()
    local equipPosition = table.find(curOperationOutfit.items, function(v, k)
      return v.position == slotType
    end)
    if equipPosition then
      do
        local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(operateItem.id)
        if quickOperationDataInfo then
          table.removeByFunc(equipPosition.load_props, function(v, k)
            return v.gid == gid
          end)
          QuickOperationLogic.CalculateOperateNum(quickOperationDataInfo, operateItem, -num)
          return true
        end
      end
    end
  else
    logerror("OutfitDataLogic.DecreaseItemProcess operateItem.InSlot is nil!!!!", operateItem and operateItem.name)
  end
  return false
end

function OutfitDataLogic.GetNeedBuyItemsCost()
  local curPriceValue = 0
  local mapPos2FitPresetData = Module.ArmedForce.Field:GetMapPos2FitPresetData()
  
  local function fCalculateCost(presetData, slotType)
    if presetData.weaponData then
      if presetData.weaponData.propInfo and not table.isempty(presetData.weaponData.goodsList) then
        for socketGUID, goods in pairs(presetData.weaponData.goodsList) do
          if goods:GetIsUnlock() then
            local cheapBuyChannel, minPrice, currencyClientType = goods:GetMinPrice()
            if 0 < minPrice then
              local totalPrice = minPrice * 1
              curPriceValue = curPriceValue + totalPrice
            end
          end
        end
      end
    elseif presetData.goods and presetData.goods:GetIsUnlock() and 0 < presetData.needBuyNum then
      local item = presetData.goods:GetItem()
      local itemMainType = ItemHelperTool.GetMainTypeById(item.id)
      local itemSubType = ItemHelperTool.GetSubTypeById(item.id)
      local cheapBuyChannel
      local minPrice = 0
      local currencyClientType
      if itemMainType == EItemType.Equipment and (itemSubType == EEquipmentType.Helmet or itemSubType == EEquipmentType.BreastPlate) then
        local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(slotType)
        if equipPosition then
          local propInfo = equipPosition.load_props[1]
          if propInfo and propInfo.health_max then
            local durabilitylvl = Server.AuctionServer:GetArmorDurabilitylvlByDurability(item.id, propInfo.health_max)
            if durabilitylvl == 0 and Server.ComparePriceServer:GetIsInAuctionFailover() then
              durabilitylvl = 1
            end
            if 0 < durabilitylvl then
              cheapBuyChannel, minPrice, currencyClientType = presetData.goods:GetMinPrice(durabilitylvl)
            end
          end
        end
      else
        cheapBuyChannel, minPrice, currencyClientType = presetData.goods:GetMinPrice()
      end
      if 0 < minPrice then
        local totalPrice = minPrice * presetData.needBuyNum
        curPriceValue = curPriceValue + totalPrice
      end
    end
  end
  
  for _, slotType in ipairs(OutfitDataLogic.OutfitTypeList) do
    local presetData = mapPos2FitPresetData[slotType]
    if presetData then
      fCalculateCost(presetData, slotType)
    end
  end
  local operationPriceValues = QuickOperationLogic.GetQuickOperationDataCost()
  if operationPriceValues then
    for currencyClientType, totalPrice in pairs(operationPriceValues) do
      curPriceValue = curPriceValue + totalPrice
    end
  end
  return curPriceValue
end

function OutfitDataLogic.OpenSaveSchemeWindow()
  Facade.UIManager:AsyncShowUI(UIName2ID.AssemblySaveSchemeWindow, nil, self)
end

function OutfitDataLogic.SaveCustomOutfitReq(index)
  local curOperationOutfit = Module.ArmedForce.Field:GetCurOperationOutfit()
  if not curOperationOutfit then
    local customOutfit = Server.PresetServer:GetSOLArmedForceOutfit(index)
    logerror("OutfitDataLogic.SaveCustomOutfitReq curOperationOutfit is nil!!!", index, customOutfit)
    return
  end
  local posItems = {}
  local durabilityLvls = {}
  for _, equipPosition in ipairs(curOperationOutfit.items) do
    local pos = equipPosition.position
    local loadProps = equipPosition.load_props
    local customOutfitPositionItems = {
      pos = pos,
      items = {}
    }
    for _, propInfo in ipairs(loadProps) do
      local customOutfitItem = {
        prop_id = propInfo.id,
        num = propInfo.num,
        loc = propInfo.loc
      }
      if pos == ESlotType.Helmet or pos == ESlotType.BreastPlate then
        local durabilitylvl = Server.AuctionServer:GetArmorDurabilitylvlByDurability(propInfo.id, propInfo.health_max or 0)
        if 0 < durabilitylvl then
          local equipDurabilityLvl = pb.EquipDurabilityLvl:New()
          equipDurabilityLvl.id = propInfo.id
          equipDurabilityLvl.level = durabilitylvl
          table.insert(durabilityLvls, equipDurabilityLvl)
        end
      elseif table.contains(OutfitDataLogic.WeaponTypeList, pos) then
        customOutfitItem.weapon_design_slot_index = 0
        local recPropInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(propInfo.id))
        if WeaponHelperTool.CompareWeaponPropInfo(recPropInfo, propInfo) then
          customOutfitItem.weapon_design_slot_index = -1
        else
          local solutionData = Server.GunsmithServer:GetDataStore():GetSolutionDataItems(ESlotGroup.Player, propInfo.id)
          if solutionData then
            for _, value in pairs(solutionData) do
              local name, presetPropInfo, data_index = value:GetData()
              if WeaponHelperTool.CompareWeaponPropInfo(presetPropInfo, propInfo) then
                customOutfitItem.weapon_design_slot_index = data_index
                break
              end
            end
          end
        end
        if customOutfitItem.weapon_design_slot_index == 0 and Module.ArmedForce.Field:GetCurOperationOutfitID() == 1 then
          customOutfitItem.gun = propInfo
        end
        customOutfitItem.load_bullets = {}
        local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
        for _, bullet in ipairs(bullets) do
          local customLoadBullet = pb.CustomLoadBullet:New()
          customLoadBullet.prop_id = bullet.id
          customLoadBullet.num = bullet.num
          table.insert(customOutfitItem.load_bullets, customLoadBullet)
        end
      end
      table.insert(customOutfitPositionItems.items, customOutfitItem)
    end
    table.insert(posItems, customOutfitPositionItems)
  end
  Server.PresetServer:UpdateOutfit(index, posItems, durabilityLvls)
end

function OutfitDataLogic.CheckCanPlaceItems(slotType)
  if ItemHelperTool.IsBagSlotType(slotType) then
    local outfitSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
    local equipedOutfitItem = outfitSlot:GetEquipItem()
    if equipedOutfitItem then
      local slot = Server.InventoryServer:GetSlot(slotType)
      local containerSlotType = slot:GetContainerSlotType()
      local containerSlot = Server.InventoryServer:GetSlot(containerSlotType)
      local allItems = containerSlot:GetItems()
      local fakeSlot = ItemSlot:New(containerSlotType, ESlotGroup.None, equipedOutfitItem.id)
      if allItems and next(allItems) then
        local result, mapItem2ActualPos, unfitItems = ItemOperaTool.TryPlaceItems(allItems, fakeSlot)
        if not result and unfitItems and next(unfitItems) then
          local equipedItem = slot:GetEquipItem()
          if equipedItem then
            table.insert(unfitItems, equipedItem)
          end
          local depositorySlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
          result, mapItem2ActualPos, unfitItems = ItemOperaTool.TryPlaceItems(unfitItems, depositorySlot)
          return result
        end
      end
    end
  end
  return true
end

function OutfitDataLogic.SendAnalysisData(analysisType, param)
  if analysisType then
    if analysisType == Module.ArmedForce.Config.EAnalysisType.View then
      if param then
        LogAnalysisTool.ResetPlayerOutFitLogData()
        LogAnalysisTool.SetPlayerOutFitOutfitID(param.OutfitID)
        LogAnalysisTool.DoSendPlayerOutFitViewFlowLog()
      end
    elseif analysisType == Module.ArmedForce.Config.EAnalysisType.Apply then
      if param then
        LogAnalysisTool.ResetPlayerOutFitLogData()
        LogAnalysisTool.SetPlayerOutFitOutfitID(param.OutfitID)
        LogAnalysisTool.SetPlayerOutFitIsNotModify(param.IsNotModify)
        LogAnalysisTool.DoSendPlayerOutFitApplyFlowLog()
      end
    elseif analysisType == Module.ArmedForce.Config.EAnalysisType.Modify then
      if LogAnalysisTool.GetPlayerOutFitOutfitID() ~= 0 and LogAnalysisTool.GetPlayerOutFitIsNotModify() ~= 0 then
        local bDiff, mapSlotType2Diff = OutfitDataLogic.GetCurEquipDiffPreset()
        local bDiffCarry = LogAnalysisTool.GetPlayerOutFitIsModifiedMedicine() ~= 0 or LogAnalysisTool.GetPlayerOutFitIsModifiedOther() ~= 0
        LogAnalysisTool.SetPlayerOutFitIsNotModify((bDiff or bDiffCarry) and 0 or 1)
        for slotType, diff in pairs(mapSlotType2Diff) do
          LogAnalysisTool.SetPlayerOutFitModified(slotType, diff and 1 or 0)
        end
      end
      LogAnalysisTool.DoSendPlayerOutFitModifyAGameFlowLog()
    end
  else
    logerror("OutfitDataLogic.SendAnalysisData LogAnalysisTool Data is nil!")
  end
end

OutfitDataLogic.EAnalysisSlotType = {
  ESlotType.MainWeaponLeft,
  ESlotType.MainWeaponRight,
  ESlotType.Helmet,
  ESlotType.BreastPlate,
  ESlotType.Bag,
  ESlotType.ChestHanging
}

function OutfitDataLogic.GetCurEquipDiffPreset()
  local armId = Server.ArmedForceServer:GetCurUsedArmedForceId()
  local mapSlotType2Diff = {}
  local bModify = false
  for _, slotType in pairs(OutfitDataLogic.EAnalysisSlotType) do
    if ItemHelperTool.IsEquipmentSlotType(slotType) then
      local bDiff = false
      local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(slotType)
      local equipSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
      local equipItem = equipSlot:GetEquipItem()
      local curPropInfo = equipItem and equipItem:GetRawPropInfo() or nil
      local outFitPropInfo = equipPosition and equipPosition.load_props[1] or nil
      if curPropInfo and outFitPropInfo then
        bDiff = curPropInfo.id ~= outFitPropInfo.id
      else
        bDiff = curPropInfo and not outFitPropInfo or not curPropInfo and outFitPropInfo
      end
      if not bModify and bDiff then
        bModify = true
      end
      mapSlotType2Diff[slotType] = bDiff
    end
  end
  return bModify, mapSlotType2Diff
end

function OutfitDataLogic.ResetAnalysisData()
  LogAnalysisTool.ResetPlayerOutFitLogData()
end

function OutfitDataLogic.DoBatchFetchOutfitData(operationOutfit, fCallback)
  if operationOutfit then
    local items = operationOutfit.items
    if items and next(items) then
      local propMap = {}
      local propIds = {}
      local limits = {}
      for _, itemData in ipairs(items) do
        local pos = itemData.position
        local props = itemData.load_props
        if props and not table.isempty(props) then
          for _, propInfo in ipairs(props) do
            local id = propInfo.id
            if ItemHelperTool.GetMainTypeById(id) == EItemType.Receiver then
              local adapterIds = WeaponAssemblyTool.GetItemIDsByPropInfo(propInfo, true, true, true)
              if not table.isempty(adapterIds) then
                for _, id in ipairs(adapterIds) do
                  local optId = id
                  if ItemHelperTool.GetMainTypeById(id) == EItemType.Receiver then
                    local presetId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(optId)
                    if presetId then
                      optId = presetId
                    end
                  end
                  if not propMap[optId] then
                    propMap[optId] = true
                    table.insert(propIds, optId)
                    table.insert(limits, 1)
                  end
                end
              end
            elseif ItemHelperTool.GetSubTypeById(id) ~= EEquipmentType.SafeBox and not propMap[id] then
              propMap[id] = true
              table.insert(propIds, id)
              table.insert(limits, 1)
            end
          end
        end
      end
      if not table.isempty(propIds) then
        Server.AuctionServer:DoBatchFetchSaleList(propIds, fCallback, limits, 50)
      elseif fCallback then
        fCallback()
      end
    else
      if fCallback then
        fCallback()
      end
      logerror("AssemblyHDPresetMainPanel:_CheckAndFetchOutfitData items is nil or isempty !!!")
    end
  else
    logerror("AssemblyHDPresetMainPanel:_CheckAndFetchOutfitData operationOutfit is nil !!!")
  end
end

function OutfitDataLogic.CheckPresetDataSoldOutAbnormal()
  local bSoldOutAbnormal = false
  local bInSOLChallengeMode = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  local mapPos2FitPresetData = Module.ArmedForce.Field:GetMapPos2FitPresetData()
  
  local function fcheck(presetData, slotType)
    if presetData.weaponData then
      if presetData.weaponData.propInfo and not table.isempty(presetData.weaponData.goodsList) then
        for socketGUID, goods in pairs(presetData.weaponData.goodsList) do
          if goods:GetIsUnlock() then
            if bInSOLChallengeMode then
              local shopItem = goods:GetShopItem()
              if shopItem and shopItem:GetCurrentStock() <= 0 then
                bSoldOutAbnormal = true
              end
            elseif not goods:GetIsSufficient() then
              bSoldOutAbnormal = true
            end
          else
            bSoldOutAbnormal = true
          end
        end
      end
    elseif presetData.goods then
      if presetData.goods:GetIsUnlock() and 0 < presetData.needBuyNum then
        if bInSOLChallengeMode then
          local shopItem = presetData.goods:GetShopItem()
          if shopItem and presetData.needBuyNum > shopItem:GetCurrentStock() then
            bSoldOutAbnormal = true
          end
        elseif not presetData.goods:GetIsSufficient() then
          bSoldOutAbnormal = true
        end
      else
        bSoldOutAbnormal = true
      end
    end
  end
  
  for _, slotType in ipairs(OutfitDataLogic.OutfitTypeList) do
    local presetData = mapPos2FitPresetData[slotType]
    if presetData then
      fcheck(presetData, slotType)
      if bSoldOutAbnormal then
        return bSoldOutAbnormal
      end
    end
  end
  local bAllQuickOperationDataInfoSoldOutAbnormal = QuickOperationLogic.CheckAllQuickOperationDataInfoSoldOutAbnormal()
  return bAllQuickOperationDataInfoSoldOutAbnormal
end

function OutfitDataLogic.GeneratesOutfitPlanItemDataList()
  local itemMap = {}
  local itemDataList = {}
  local allQuickOperationDataInfo = Module.ArmedForce.Field:GetAllQuickOperationDataInfo()
  local mapPos2FitPresetData = Module.ArmedForce.Field:GetMapPos2FitPresetData()
  
  local function fInsertData(id, num, durabilitylvl, bNeedBuy)
    table.insert(itemDataList, {
      id = id,
      num = num,
      bNeedBuy = bNeedBuy,
      durabilitylvl = durabilitylvl
    })
  end
  
  local function fProcessPresetData(presetData, slotType)
    local invNum = presetData.invNum
    local needBuyNum = presetData.needBuyNum
    local id = presetData.id
    if presetData.weaponData then
      local weaponPropInfo = presetData.weaponData.propInfo
      local desc = WeaponAssemblyTool.PropInfo_To_Desc(weaponPropInfo)
      local allparts = desc:GetAllParts()
      if allparts then
        for _, value in ipairs(allparts) do
          local partItemID = value.Itemid
          local socketGUID = value.SocketGUID
          local itemName = ItemConfigTool.GetItemName(partItemID)
          local bIsAssemblyPart = WeaponAssemblyTool.IsAssemblyPart(partItemID)
          local mainType = ItemHelperTool.GetMainTypeById(partItemID)
          local bNeedBuy = presetData.weaponData.goodsList[socketGUID]
          logerror(string.format("[OutfitDataLogic.GeneratesOutfitPlanItemDataList] 确认方案【武器】 itemID = %d. itemName = %s, socketGUID = %d ,bIsAssemblyPart = %s, bNeedBuy = %s", partItemID, itemName, socketGUID, bIsAssemblyPart, bNeedBuy))
          if bIsAssemblyPart or mainType == EItemType.Receiver then
            declare_if_nil(itemMap, partItemID, {
              [0] = {buyNum = 0, invNum = 0}
            })
            if bNeedBuy then
              itemMap[partItemID][0].buyNum = itemMap[partItemID][0].buyNum + 1
            else
              itemMap[partItemID][0].invNum = itemMap[partItemID][0].invNum + 1
            end
          end
        end
      end
    else
      local itemName = ItemConfigTool.GetItemName(id)
      local durabilitylvl = 0
      if slotType == ESlotType.BreastPlate or slotType == ESlotType.Helmet then
        local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(slotType)
        if equipPosition then
          local propInfo = equipPosition.load_props[1]
          if propInfo then
            durabilitylvl = Server.AuctionServer:GetArmorDurabilitylvlByDurability(id, propInfo.health_max or 0)
          end
        end
      end
      logerror(string.format("[OutfitDataLogic.GeneratesOutfitPlanItemDataList] 确认方案【装备】 itemID = %d. itemName = %s, durabilitylvl = %d ,invNum = %s, buyNum = %s", id, itemName, durabilitylvl, invNum, needBuyNum))
      declare_if_nil(itemMap, id, {
        [durabilitylvl] = {buyNum = 0, invNum = 0}
      })
      if 0 < invNum then
        itemMap[id][durabilitylvl].invNum = itemMap[id][durabilitylvl].invNum + invNum
      end
      if 0 < needBuyNum then
        itemMap[id][durabilitylvl].buyNum = itemMap[id][durabilitylvl].buyNum + needBuyNum
      end
    end
  end
  
  for _, slotType in ipairs(OutfitDataLogic.OutfitTypeList) do
    local presetData = mapPos2FitPresetData[slotType]
    if presetData then
      fProcessPresetData(presetData, slotType)
    end
  end
  for id, quickOperationDataInfo in pairs(allQuickOperationDataInfo) do
    local itemName = ItemConfigTool.GetItemName(id)
    local buyNum = quickOperationDataInfo:GetBuyNum()
    local moveNum = quickOperationDataInfo:GetMoveNum()
    local allBuyNum = 0
    local allMoveNum = 0
    if quickOperationDataInfo.itemMainType == EItemType.Bullet then
      local weaponBulletBuyNum = quickOperationDataInfo:GetWeaponBulletBuyNum()
      allBuyNum = buyNum + weaponBulletBuyNum
      local weaponBulletMoveNum = quickOperationDataInfo:GetWeaponBulletMoveNum()
      allMoveNum = moveNum + weaponBulletMoveNum
    elseif quickOperationDataInfo.itemMainType == EItemType.Medicine then
      allBuyNum = buyNum
      allMoveNum = moveNum
    end
    logerror(string.format("[OutfitDataLogic.GeneratesOutfitPlanItemDataList] 确认方案【物资】 itemID = %d. itemName = %s, allMoveNum = %s, allBuyNum = %s", id, itemName, allMoveNum, allBuyNum))
    declare_if_nil(itemMap, id, {
      [0] = {buyNum = 0, invNum = 0}
    })
    if 0 < allMoveNum then
      itemMap[id][0].invNum = itemMap[id][0].invNum + allMoveNum
    end
    if 0 < allBuyNum then
      itemMap[id][0].buyNum = itemMap[id][0].buyNum + allBuyNum
    end
  end
  if not table.isempty(itemMap) then
    for id, durabilitylvlDatas in pairs(itemMap) do
      for durabilitylvl, value in pairs(durabilitylvlDatas) do
        if 0 < value.invNum then
          fInsertData(id, value.invNum, durabilitylvl, false)
        end
        if 0 < value.buyNum then
          fInsertData(id, value.buyNum, durabilitylvl, true)
        end
      end
    end
  end
  return itemDataList
end

return OutfitDataLogic
