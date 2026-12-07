-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GunsmithStruct.GunsmithSkinInfoData
-- Debug source: @GunsmithSkinInfoData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GunsmithStruct/GunsmithSkinInfoData.lua
-- Native chunk: module_bytecode/000056_GunsmithSkinInfoData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local CounterEvent = require("DFM.Business.DataStruct.Common.CounterEvent")
local GunsmithSkinInfoData = class("GunsmithSkinInfoData", LuaObject)
GunsmithSkinInfoData.EC2SCSWAssemblySkinInfoGetReqHandleID = {
  Count = 3,
  CSWAssemblySkinInfoGetRes = 100,
  CSDepositGetPropsRes = 200,
  CSMPDepositGetPropsRes = 300
}

function GunsmithSkinInfoData:Ctor()
  self._skininfos = {}
  local cocunt = GunsmithSkinInfoData.EC2SCSWAssemblySkinInfoGetReqHandleID.Count
  self._handleCounterEvent = CounterEvent:NewIns(cocunt, false)
  self._handleCounterEvent:BindCallbcak(CreateCallBack(self._OnBuildWeaponInfo2Inventory, self))
end

function GunsmithSkinInfoData:Destroy()
  self._skininfos = nil
end

function GunsmithSkinInfoData:Reset()
  self._skininfos = {}
  self._handleCounterEvent:Reset()
end

function GunsmithSkinInfoData:ProcessHandleCounterEvnet(id)
  self._handleCounterEvent:Invoke(id)
end

function GunsmithSkinInfoData:SetSkinInfos(infos)
  if infos == nil then
    return
  end
  for _, value in ipairs(infos) do
    self:UpdateSkinInfo(value)
  end
end

function GunsmithSkinInfoData:UpdateSkinInfo(info, bNotifyInventoryUpdate)
  if info == nil then
    return
  end
  local skinID = info.skin_id
  local cached = self:GetSkinInfo(skinID)
  if cached == nil then
    self._skininfos[skinID] = info
  else
    cached.skin_id = info.skin_id
    cached.color = info.color
    cached.funcs = info.funcs
    cached.unlocked_funcs = info.unlocked_funcs
    cached.transmog = info.transmog
  end
  bNotifyInventoryUpdate = setdefault(bNotifyInventoryUpdate, false)
  if not bNotifyInventoryUpdate then
    return
  end
end

function GunsmithSkinInfoData:GetSkinInfo(skinID)
  local skinInfo = self._skininfos[skinID]
  return skinInfo
end

function GunsmithSkinInfoData:_OnBuildWeaponInfo2Inventory()
end

return GunsmithSkinInfoData
