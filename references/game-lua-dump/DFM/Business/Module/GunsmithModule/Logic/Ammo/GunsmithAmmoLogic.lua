-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Ammo.GunsmithAmmoLogic
-- Debug sources: @GunsmithAmmoLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithAmmoLogic = {}

-- Original source @GunsmithAmmoLogic.lua, lines 15-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Ammo.GunsmithAmmoLogic][string:OneBulletOperateCmdReq]
GunsmithAmmoLogic.OneBulletOperateCmdReq = function(operateType, bulletID, bulletGID, bulletNum, weaponID, weaponGUID, groupID)
  local lastCommonds = {}
  local commonds = GunsmithAmmoLogic.AddBulletOperateCmd(lastCommonds, operateType, bulletID, bulletGID, bulletNum, weaponID, weaponGUID, groupID)
  local bIsNotValid = table.isempty(commonds)
  if bIsNotValid then
    return false
  end
  Server.GunsmithServer:CSDepositOperateBulletReq(commonds)
  return true
end

-- Original source @GunsmithAmmoLogic.lua, lines 28-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Ammo.GunsmithAmmoLogic][string:AddBulletOperateCmd]
GunsmithAmmoLogic.AddBulletOperateCmd = function(lastCommonds, operateType, bulletID, bulletGID, bulletNum, weaponID, weaponGUID, groupID)
  if lastCommonds == nil or type(lastCommonds) ~= "table" then
    logerror("GunsmithAmmoLogic.AddBulletOperateCmd --- lastCommonds is error!!!")
    return lastCommonds
  end
  local commond = pb.BulletOperateCmd:New()
  commond.op_type = operateType
  commond.bullet_id = bulletID
  commond.bullet_gid = bulletGID
  commond.bullet_op_num = bulletNum
  commond.target_gun_rec_id = weaponID
  commond.target_gun_rec_gid = weaponGUID
  if not GunsmithAmmoLogic.IsValidBulletOperateCmd(lastCommonds, commond, groupID) then
    return lastCommonds
  end
  table.insert(lastCommonds, commond)
  return lastCommonds
end

-- Original source @GunsmithAmmoLogic.lua, lines 51-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Ammo.GunsmithAmmoLogic][string:IsValidBulletOperateCmd]
GunsmithAmmoLogic.IsValidBulletOperateCmd = function(commonds, commond, groupID)
  groupID = setdefault(groupID, ESlotGroup.Player)
  local operateType = commond.op_type
  local bulletID = commond.bullet_id
  local bulletGID = commond.bullet_gid
  local bulletNum = commond.bullet_op_num
  local weaponID = commond.target_gun_rec_id
  local weaponGUID = commond.target_gun_rec_gid
  if operateType ~= BulletOperateType.eBulletOperate_Load and operateType ~= BulletOperateType.eBulletOperate_UnLoad then
    logerror("GunsmithAmmoLogic.IsValidBulletOperateCmd --- operateType:%d is error!!!", operateType)
    LuaGlobalEvents.evtManagerShowTip:Invoke(Module.Gunsmith.Config.Loc.GunsmithAmmoTipsOperateLimit)
    return false
  end
  local weaponItemBase = GunsmithUIContextLogic.GetItem(nil, weaponGUID, groupID)
  if isinvalid(weaponItemBase) then
    logerror("GunsmithAmmoLogic.IsValidBulletOperateCmd --- weaponGUID:%d is error!!!", weaponGUID)
    LuaGlobalEvents.evtManagerShowTip:Invoke(Module.Gunsmith.Config.Loc.GunsmithAmmoTipsParamsError)
    return false
  end
  if weaponItemBase.id ~= weaponID then
    logerror("GunsmithAmmoLogic.IsValidBulletOperateCmd --- weaponID:%d is error!!!", weaponID)
    weaponID = weaponItemBase.id
    commond.target_gun_rec_id = weaponItemBase.id
    LuaGlobalEvents.evtManagerShowTip:Invoke(Module.Gunsmith.Config.Loc.GunsmithAmmoTipsParamsError)
  end
  local bIsMatchWeapon = ammoMgr:IsMatchWeapon(weaponID, bulletID)
  if not bIsMatchWeapon then
    logerror("GunsmithAmmoLogic.IsValidBulletOperateCmd --- bulletID:%d is not match weaponID:%d!!!", bulletID, weaponID)
    LuaGlobalEvents.evtManagerShowTip:Invoke(Module.Gunsmith.Config.Loc.GunsmithAmmoTipsNotMatchWeapon)
    return false
  end
  local propInfo = weaponItemBase:GetRawPropInfo()
  local magazineCapacity = WeaponAssemblyTool.GetWeaponCapacity(propInfo)
  if magazineCapacity <= 0 then
    logerror("GunsmithAmmoLogic.IsValidBulletOperateCmd --- weaponGUID:%d magazineCapacity is 0!!!", weaponGUID)
    LuaGlobalEvents.evtManagerShowTip:Invoke(Module.Gunsmith.Config.Loc.GunsmithAmmoTipsInventoryErrorData)
    return false
  end
  if operateType == BulletOperateType.eBulletOperate_UnLoad then
    local currentBulletNum = GunsmithAmmoLogic.GetCurrentBulletNum(commonds, weaponGUID, propInfo, magazineCapacity)
    if bulletNum > currentBulletNum then
      logerror("GunsmithAmmoLogic.IsValidBulletOperateCmd --- weaponGUID:%d currentBulletNum:%d < bulletNum:%d UnLoad is error!!!", weaponGUID, currentBulletNum, bulletNum)
      LuaGlobalEvents.evtManagerShowTip:Invoke(Module.Gunsmith.Config.Loc.GunsmithAmmoTipsMoreUnload)
      return false
    end
  elseif bulletNum > magazineCapacity then
    bulletNum = magazineCapacity
    commond.bullet_op_num = magazineCapacity
  end
  return true
end

-- Original source @GunsmithAmmoLogic.lua, lines 123-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Ammo.GunsmithAmmoLogic][string:GetCurrentBulletNum]
GunsmithAmmoLogic.GetCurrentBulletNum = function(commonds, weaponGUID, propInfo, magazineCapacity)
  local currentBulletNum = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(propInfo)
  if commonds then
    for _, commond in pairs(commonds) do
      if weaponGUID == commond.target_gun_rec_gid then
        if commond.op_type == BulletOperateType.eBulletOperate_Load then
          currentBulletNum = currentBulletNum + commond.bullet_op_num
          currentBulletNum = math.min(currentBulletNum, magazineCapacity)
        elseif commond.op_type == BulletOperateType.eBulletOperate_UnLoad then
          currentBulletNum = currentBulletNum - commond.bullet_op_num
        end
      end
    end
  end
  return currentBulletNum
end

return GunsmithAmmoLogic
