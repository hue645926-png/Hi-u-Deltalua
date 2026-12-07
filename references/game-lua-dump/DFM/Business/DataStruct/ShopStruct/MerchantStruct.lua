-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ShopStruct.MerchantStruct
-- Debug source: @MerchantStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ShopStruct/MerchantStruct.lua
-- Native chunk: module_bytecode/000104_MerchantStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

MerchantStruct = class("MerchantStruct", ReObject)
MerchantStruct._config_is_pool_enable = true

function MerchantStruct:Ctor(traderConfig)
  self:InitMerchantStruct(traderConfig)
end

function MerchantStruct:InitMerchantStruct(traderConfig)
  self.merchantId = traderConfig.TraderID
  self.traderConfig = traderConfig
  self.traderConfig.UnlockRepLv = self.traderConfig.UnlockRepLv or "100001:1"
  local prestigeData = StringUtil.StringSplit(self.traderConfig.UnlockRepLv, ":")
  self.prestigeId = tonumber(prestigeData[1])
  self.unlockPrestigeLv = tonumber(prestigeData[2]) or 0
  if self.traderConfig.TraderTypeIDList then
    self.typeIDList = StringUtil.StringSplit(self.traderConfig.TraderTypeIDList, ",")
  else
    self.typeIDList = StringUtil.StringSplit(NSLOCTEXT("GlobalText", "Lua_GlobalText_MerchantStructNil", "1"), ",")
  end
end

function MerchantStruct:SetMerchantData(merchantData)
  self._merchantData = merchantData
end

function MerchantStruct:GetMerchantData()
  return clone(self._merchantData) or {}
end

function MerchantStruct:GetPrestigeId()
  return self.prestigeId
end

function MerchantStruct:GetUnlockPrestigeLv()
  return self.unlockPrestigeLv
end

function MerchantStruct:GetCurPrestigeLv()
  local curPrestigeData = Server.RoleInfoServer:GetRoleQualityDataByCardId(self.prestigeId)
  return curPrestigeData.level
end

function MerchantStruct:CheckIsPLvUnlockIntimacy()
  local curPrestigeData = Server.RoleInfoServer:GetRoleQualityDataByCardId(self.prestigeId)
  logwarning("MerchantStruct:CheckIsPLvUnlockIntimacy() merchantId:", self.merchantId, "level:", curPrestigeData.level, "unlockPrestigeLv:", self.unlockPrestigeLv)
  if curPrestigeData.level then
    return curPrestigeData.level >= self.unlockPrestigeLv
  else
    logerror("MerchantStruct:CheckIsPLvUnlockIntimacy() merchantId:", self.merchantId, "level is nil")
  end
end

function MerchantStruct:GetPrestigeConfig()
  local curPrestigeConfig = Server.RoleInfoServer:GetRoleQualityConfigByCardId(self.prestigeId)
  return curPrestigeConfig
end

function MerchantStruct:GetPrestigeData()
  local curPrestigeData = Server.RoleInfoServer:GetRoleQualityDataByCardId(self.prestigeId)
  loginfo("MerchantStruct:GetPrestigeData() self.prestigeId = ", self.prestigeId, "level = ", curPrestigeData.level)
  return curPrestigeData
end

return MerchantStruct
