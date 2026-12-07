-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Data.QuickOperationDataBulletStruct
-- Debug source: @QuickOperationDataBulletStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Data/QuickOperationDataBulletStruct.lua
-- Native chunk: module_bytecode/000181_QuickOperationDataBulletStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local QuickOperationDataBaseStruct = require("DFM.Business.Module.ArmedForceModule.Data.QuickOperationDataBaseStruct")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local QuickOperationDataBulletStruct = class("QuickOperationDataBulletStruct", QuickOperationDataBaseStruct)

function QuickOperationDataBulletStruct:InitData()
  self._curWeaponBulletBuyNum = 0
  self._curWeaponBulletMoveNum = 0
end

function QuickOperationDataBulletStruct:CalculateWeaponBulletBuyNum(item, num)
  declare_if_nil(self._itemDatas, item.gid, {
    id = item.id,
    gid = item.gid,
    moveNum = 0,
    buyNum = 0
  })
  self._itemDatas[item.gid].buyNum = self._itemDatas[item.gid].buyNum + num
  self:CheckAndFreedItemData(item)
  self._curWeaponBulletBuyNum = self._curWeaponBulletBuyNum + num
end

function QuickOperationDataBulletStruct:GetWeaponBulletBuyNum()
  return self._curWeaponBulletBuyNum
end

function QuickOperationDataBulletStruct:AddWeaponBulletMoveNum(item, num)
  declare_if_nil(self._itemDatas, item.gid, {
    id = item.id,
    gid = item.gid,
    moveNum = 0,
    buyNum = 0
  })
  self._itemDatas[item.gid].moveNum = self._itemDatas[item.gid].moveNum + num
  self:CheckAndFreedItemData(item)
  self._curWeaponBulletMoveNum = self._curWeaponBulletMoveNum + num
end

function QuickOperationDataBulletStruct:CalculateWeaponBulletMoveNum(item, num)
  self:AddWeaponBulletMoveNum(item, num)
  self._curDepositoryNum = self._curDepositoryNum - num
end

function QuickOperationDataBulletStruct:CalculateWeaponBulletMoveNum_Outfit(item, num)
  self:AddWeaponBulletMoveNum(item, num)
end

function QuickOperationDataBulletStruct:RemoveWeaponBulletMoveNum(weaponItem, item, num)
  declare_if_nil(self._itemDatas, item.gid, {
    id = item.id,
    gid = item.gid,
    moveNum = 0,
    buyNum = 0
  })
  declare_if_nil(self._itemDatas, weaponItem.gid, {
    id = weaponItem.id,
    gid = weaponItem.gid,
    moveNum = 0,
    buyNum = 0
  })
  self._itemDatas[item.gid].moveNum = self._itemDatas[item.gid].moveNum + num
  self._itemDatas[weaponItem.gid].moveNum = self._itemDatas[weaponItem.gid].moveNum - num
  self._curWeaponBulletMoveNum = self._curWeaponBulletMoveNum - num
  self._curMoveNum = self._curMoveNum + num
  self._curOperationNum = self._curOperationNum + num
  self:CheckAndFreedItemData(item)
  self:CheckAndFreedItemData(weaponItem)
end

function QuickOperationDataBulletStruct:RemoveWeaponBulletMoveNum_Outfit(weaponItem, item, num)
  self:RemoveWeaponBulletMoveNum(weaponItem, item, num)
end

function QuickOperationDataBulletStruct:RemoveWeaponBulletBuyNum(weaponItem, item, num)
  declare_if_nil(self._itemDatas, item.gid, {
    id = item.id,
    gid = item.gid,
    moveNum = 0,
    buyNum = 0
  })
  declare_if_nil(self._itemDatas, weaponItem.gid, {
    id = weaponItem.id,
    gid = weaponItem.gid,
    moveNum = 0,
    buyNum = 0
  })
  self._itemDatas[item.gid].buyNum = self._itemDatas[item.gid].buyNum + num
  self._itemDatas[weaponItem.gid].buyNum = self._itemDatas[weaponItem.gid].buyNum - num
  self._curWeaponBulletBuyNum = self._curWeaponBulletBuyNum - num
  self._curBuyNum = self._curBuyNum + num
  self._curOperationNum = self._curOperationNum + num
  self:CheckAndFreedItemData(item)
  self:CheckAndFreedItemData(weaponItem)
end

function QuickOperationDataBulletStruct:GetWeaponBulletMoveNum()
  return self._curWeaponBulletMoveNum
end

function QuickOperationDataBulletStruct:GetAddNum()
  if self.item:IsBullet() then
    local ammoDataTable = Facade.TableManager:GetTable("WeaponPart/AmmoDataTable")
    local num = 0
    if ammoDataTable then
      for _, value in pairs(ammoDataTable) do
        if self.id == value.ItemId then
          local ammoRow = Module.ArmedForce.Config.equipmentAmmoRecommendTable[value.Type]
          assert(ammoRow, "QuickOperationDataBulletStruct:GetAddNum There is no bullet of this type in the list :" .. value.Type)
          if ammoRow then
            num = ammoRow.AddNum
          end
          break
        end
      end
    end
    return num
  end
  return QuickOperationDataBaseStruct.GetAddNum(self)
end

function QuickOperationDataBulletStruct:Redistribution()
  logwarning(string.format("QuickOperationDataBaseStruct:Redistribution id = %s 重新分配开始++++++++++++++++++++++++++++", self.id))
  local curDepositoryNum = 0
  local curBuyNum = 0
  local curMoveNum = 0
  local curWeaponBulletBuyNum = 0
  local curWeaponBulletMoveNum = 0
  local groupId = self:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
  local allMatchItems = Server.InventoryServer:GetItemsById(self.id, groupId)
  for gid, item in pairs(allMatchItems) do
    local result = true
    local inSlot = item.InSlot
    if inSlot and inSlot.SlotType == ESlotType.SafeBoxContainer and Module.Inventory:CheckSafeBoxExpiredStatus() then
      logerror("QuickOperationDataBulletStruct:Redistribution 安全箱过期了， 过滤掉安全箱里的仓库数量")
      result = false
    end
    if result then
      curDepositoryNum = curDepositoryNum + item.num
    end
  end
  
  local function fCalculateWeaponBullets(slotType)
    local weaponSlot = Server.InventoryServer:GetSlot(slotType, groupId)
    if weaponSlot then
      local weapon = weaponSlot:GetEquipItem()
      if weapon then
        local propInfo = weapon:GetRawPropInfo()
        local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
        for _, bulletPropInfo in ipairs(bullets) do
          if bulletPropInfo.id == self.id then
            curDepositoryNum = curDepositoryNum + bulletPropInfo.num
          end
        end
      end
    end
  end
  
  fCalculateWeaponBullets(ESlotType.MainWeaponLeft)
  fCalculateWeaponBullets(ESlotType.MainWeaponRight)
  fCalculateWeaponBullets(ESlotType.Pistrol)
  for gid, itemData in pairs(self._itemDatas) do
    local moveNum = itemData.moveNum
    local buyNum = itemData.buyNum
    if 0 < curDepositoryNum then
      local moveOperateNum = math.min(moveNum, curDepositoryNum)
      curDepositoryNum = curDepositoryNum - moveOperateNum
      if 0 < buyNum then
        local buyOperateNum = math.min(buyNum, curDepositoryNum)
        moveOperateNum = moveOperateNum + buyOperateNum
        curDepositoryNum = curDepositoryNum - buyOperateNum
        buyNum = buyNum - buyOperateNum
      end
      if itemData.id == self.id then
        curMoveNum = curMoveNum + moveOperateNum
        curBuyNum = curBuyNum + buyNum
      else
        curWeaponBulletMoveNum = curWeaponBulletMoveNum + moveOperateNum
        curWeaponBulletBuyNum = curWeaponBulletBuyNum + buyNum
      end
      if moveOperateNum ~= itemData.moveNum or buyNum ~= itemData.buyNum then
        logwarning(string.format("QuickOperationDataBulletStruct:Redistribution itemData id = %s, gid = %s, 数据刷新 moveNum: %s => %s, buyNum: %s => %s", itemData.id, itemData.gid, itemData.moveNum, moveOperateNum, itemData.buyNum, buyNum))
      end
      itemData.moveNum = moveOperateNum
      itemData.buyNum = buyNum
    elseif itemData.id == self.id then
      curMoveNum = curMoveNum + moveNum
      curBuyNum = curBuyNum + buyNum
    else
      curWeaponBulletMoveNum = curWeaponBulletMoveNum + moveNum
      curWeaponBulletBuyNum = curWeaponBulletBuyNum + buyNum
    end
  end
  if self._curDepositoryNum ~= math.max(0, curDepositoryNum) or self._curMoveNum ~= curMoveNum or self._curBuyNum ~= curBuyNum or self._curWeaponBulletBuyNum ~= curWeaponBulletBuyNum or self._curWeaponBulletMoveNum ~= curWeaponBulletMoveNum then
    logwarning(string.format("QuickOperationDataBulletStruct:Redistribution itemData id = %s, 数据刷新 curDepositoryNum: %s => %s, curMoveNum: %s => %s, curBuyNum: %s => %s", self.id, self._curDepositoryNum, math.max(0, curDepositoryNum), self._curMoveNum, curMoveNum, self._curBuyNum, curBuyNum))
  end
  self._curDepositoryNum = math.max(0, curDepositoryNum)
  self._curBuyNum = curBuyNum
  self._curMoveNum = curMoveNum
  self._curWeaponBulletBuyNum = curWeaponBulletBuyNum
  self._curWeaponBulletMoveNum = curWeaponBulletMoveNum
  Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(self.id)
end

return QuickOperationDataBulletStruct
