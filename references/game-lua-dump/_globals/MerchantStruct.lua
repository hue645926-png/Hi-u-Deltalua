-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @MerchantStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MerchantStruct = {}

-- Original source @MerchantStruct.lua, lines 6-8.
-- First live path: PRIMARY._G[string:MerchantStruct][string:Ctor]
MerchantStruct.MerchantStruct_Ctor = function(self, traderConfig)
  self:InitMerchantStruct(traderConfig)
end

-- Original source @MerchantStruct.lua, lines 11-23.
-- First live path: PRIMARY._G[string:MerchantStruct][string:InitMerchantStruct]
MerchantStruct.MerchantStruct_InitMerchantStruct = function(self, traderConfig)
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

-- Original source @MerchantStruct.lua, lines 25-27.
-- First live path: PRIMARY._G[string:MerchantStruct][string:SetMerchantData]
MerchantStruct.MerchantStruct_SetMerchantData = function(self, merchantData)
  self._merchantData = merchantData
end

-- Original source @MerchantStruct.lua, lines 29-31.
-- First live path: PRIMARY._G[string:MerchantStruct][string:GetMerchantData]
MerchantStruct.MerchantStruct_GetMerchantData = function(self)
  return clone(self._merchantData) or {}
end

-- Original source @MerchantStruct.lua, lines 33-35.
-- First live path: PRIMARY._G[string:MerchantStruct][string:GetPrestigeId]
MerchantStruct.MerchantStruct_GetPrestigeId = function(self)
  return self.prestigeId
end

-- Original source @MerchantStruct.lua, lines 37-39.
-- First live path: PRIMARY._G[string:MerchantStruct][string:GetUnlockPrestigeLv]
MerchantStruct.MerchantStruct_GetUnlockPrestigeLv = function(self)
  return self.unlockPrestigeLv
end

-- Original source @MerchantStruct.lua, lines 41-44.
-- First live path: PRIMARY._G[string:MerchantStruct][string:GetCurPrestigeLv]
MerchantStruct.MerchantStruct_GetCurPrestigeLv = function(self)
  local curPrestigeData = Server.RoleInfoServer:GetRoleQualityDataByCardId(self.prestigeId)
  return curPrestigeData.level
end

-- Original source @MerchantStruct.lua, lines 47-55.
-- First live path: PRIMARY._G[string:MerchantStruct][string:CheckIsPLvUnlockIntimacy]
MerchantStruct.MerchantStruct_CheckIsPLvUnlockIntimacy = function(self)
  local curPrestigeData = Server.RoleInfoServer:GetRoleQualityDataByCardId(self.prestigeId)
  logwarning("MerchantStruct:CheckIsPLvUnlockIntimacy() merchantId:", self.merchantId, "level:", curPrestigeData.level, "unlockPrestigeLv:", self.unlockPrestigeLv)
  if curPrestigeData.level then
    return curPrestigeData.level >= self.unlockPrestigeLv
  else
    logerror("MerchantStruct:CheckIsPLvUnlockIntimacy() merchantId:", self.merchantId, "level is nil")
  end
end

-- Original source @MerchantStruct.lua, lines 58-61.
-- First live path: PRIMARY._G[string:MerchantStruct][string:GetPrestigeConfig]
MerchantStruct.MerchantStruct_GetPrestigeConfig = function(self)
  local curPrestigeConfig = Server.RoleInfoServer:GetRoleQualityConfigByCardId(self.prestigeId)
  return curPrestigeConfig
end

-- Original source @MerchantStruct.lua, lines 64-68.
-- First live path: PRIMARY._G[string:MerchantStruct][string:GetPrestigeData]
MerchantStruct.MerchantStruct_GetPrestigeData = function(self)
  local curPrestigeData = Server.RoleInfoServer:GetRoleQualityDataByCardId(self.prestigeId)
  loginfo("MerchantStruct:GetPrestigeData() self.prestigeId = ", self.prestigeId, "level = ", curPrestigeData.level)
  return curPrestigeData
end

return MerchantStruct
