-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.PropertyServer
-- Debug sources: @PropertyServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PropertyServer = {}

-- Original source @PropertyServer.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:FetchAllProperty].<upvalue:log>
PropertyServer.FetchAllProperty = function(...)
  print("", "[PropertyServer]", ...)
end

-- Original source @PropertyServer.lua, lines 24-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:Ctor]
PropertyServer.Ctor = function(self)
  self.Events = {
    evtPlayerAbilityScoreChanged = LuaEvent:NewIns("PropertyServer.evtPlayerAbilityScoreChanged")
  }
  self._attributeNameDt = Facade.TableManager:GetTable("AttributeName")
  self._mapType2AttrName = {}
  for k, v in pairs(self._attributeNameDt) do
    self._mapType2AttrName[v.AttributeID] = v.AttributeName
  end
  self.GPAttributeSetSpeed = {}
  self.GPAttributeSetHealth = {}
  self.GPAttributeSetSpeed.Speed = 0
  self.GPAttributeSetSpeed.Moveable = 0
  self.GPAttributeSetSpeed.RuntimeMaxSpeed = 0
  self.GPAttributeSetSpeed.StandBasicSpeed = 0
  self.GPAttributeSetSpeed.CrouchBasicSpeed = 0
  self.GPAttributeSetSpeed.ProneBasicSpeed = 0
  self.GPAttributeSetSpeed.SprintBasicSpeed = 0
  self.GPAttributeSetSpeed.JumpZVelocity = 0
  self.GPAttributeSetSpeed.Stamina = 0
  self.GPAttributeSetSpeed.MaxStamina = 0
  self.GPAttributeSetHealth.MaxHealth = 0
  self.GPAttributeSetHealth.Health = 0
  self.GPAttributeSetHealth.MaxHeadHealth = 0
  self.GPAttributeSetHealth.HeadHealth = 0
  self.GPAttributeSetHealth.MaxThoraxHealth = 0
  self.GPAttributeSetHealth.ThoraxHealth = 0
  self.GPAttributeSetHealth.MaxStomachHealth = 0
  self.GPAttributeSetHealth.StomachHealth = 0
  self.GPAttributeSetHealth.MaxRightArmHealth = 0
  self.GPAttributeSetHealth.RightArmHealth = 0
  self.GPAttributeSetHealth.MaxLeftArmHealth = 0
  self.GPAttributeSetHealth.LeftArmHealth = 0
  self.GPAttributeSetHealth.MaxRightLegHealth = 0
  self.GPAttributeSetHealth.RightLegHealth = 0
  self.GPAttributeSetHealth.MaxLeftLegHealth = 0
  self.GPAttributeSetHealth.LeftLegHealth = 0
  self.GPAttributeSetHealth.IsAlive = 0
  self._mapName2Attributes = {}
  self._propertyProtoInfo = 0
  self._playerAbilityScore = 0
  self._mapHeroLoadLevel2Weight = {}
  self._curHeroLoadLevel = 1
end

-- Original source @PropertyServer.lua, lines 76-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:FetchServerData]
PropertyServer.FetchServerData = function(self)
  self:FetchAllProperty()
  self:FetchAttributeGetConfig()
end

-- Original source @PropertyServer.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:OnLoadingLogin2Frontend]
PropertyServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:FetchServerData()
end

-- Original source @PropertyServer.lua, lines 93-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:OnLoadingFrontend2Game]
PropertyServer.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @PropertyServer.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:GetPlayerAbilityScore]
PropertyServer.GetPlayerAbilityScore = function(self)
  return self._playerAbilityScore
end

-- Original source @PropertyServer.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:GetPropertyInfo]
PropertyServer.GetPropertyInfo = function(self)
  return self._propertyProtoInfo
end

-- Original source @PropertyServer.lua, lines 104-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:FetchAllProperty]
PropertyServer.FetchAllProperty__L104_176 = function(self, fCallBackIns)
  local function OnCSAttrGetPlayerInfoRes(res)
    self._propertyProtoInfo = res
    
    self._mapName2Attributes = {}
    if not self._propertyProtoInfo.attrs then
      log("PropertyServer:FetchAllProperty self._propertyProtoInfo.attrs为空")
      return
    end
    for i, attr in ipairs(self._propertyProtoInfo.attrs) do
      if attr.type and self._mapType2AttrName[attr.type] then
        self:SetRawAttr(attr)
        local attrName = self._mapType2AttrName[attr.type]
        local Part = string.match(attrName, "%.Max(.-)Health$")
        if Part then
          if not string.isempty(Part) then
            local partId = MapAttrName2BodyPart[Part]
            if not self._mapName2Attributes[partId] then
              self._mapName2Attributes[partId] = AttributeStruct:New(partId)
            end
            self._mapName2Attributes[partId]:SetMaxValue(attr.value)
          end
        else
          Part = string.match(attrName, ".*%.(.-)Health$")
          if not string.isempty(Part) then
            local partId = MapAttrName2BodyPart[Part]
            if not self._mapName2Attributes[partId] then
              self._mapName2Attributes[partId] = AttributeStruct:New(partId)
            end
            self._mapName2Attributes[partId]:SetCurValue(attr.value)
          end
        end
      end
    end
    local partId = EAttrBodyPart.EAttrBodyPart_All
    self._mapName2Attributes[partId] = AttributeStruct:New(partId)
    self._mapName2Attributes[partId]:SetCurValue(0)
    self._mapName2Attributes[partId]:SetMaxValue(0)
    self.RawBuffs = self._propertyProtoInfo.buffs
    self.Buffs = {}
    self.GlobalBuffs = {}
    for _, Buff in ipairs(self.RawBuffs) do
      local NewBuff = BuffStruct:New(Buff)
      for __, Attribute in pairs(self._mapName2Attributes) do
        if Attribute.BodyPart == NewBuff.BodyPart then
          Attribute:AddBuff(NewBuff)
        end
      end
      if Buff.body_part == 0 then
        table.insert(self.GlobalBuffs, NewBuff)
      end
      table.insert(self.Buffs, NewBuff)
    end
    if fCallBackIns then
      fCallBackIns(res)
    end
  end

  local Req = pb.CSAttrGetPlayerInfoReq:New()
  Req:Request(OnCSAttrGetPlayerInfoRes)
end

-- Original source @PropertyServer.lua, lines 178-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:FetchAttributeGetConfig]
PropertyServer.FetchAttributeGetConfig = function(self, fCallBackIns)
  local function OnCSAttributeGetConfigRes(res)
    if res.result == 0 then
      self._mapHeroLoadLevel2Weight = {}
      
      for _, weightInfo in pairs(res.load_configs) do
        self._mapHeroLoadLevel2Weight[weightInfo.load_level] = {
          littleWeight = weightInfo.little_weight,
          middleWeight = weightInfo.middle_weight,
          overWeight = weightInfo.over_weight
        }
      end
    end
  end

  local Req = pb.CSAttributeGetConfigReq:New()
  Req:Request(OnCSAttributeGetConfigRes, {bEnableHighFrequency = true})
end

-- Original source @PropertyServer.lua, lines 195-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:GetRoleLoad]
PropertyServer.GetRoleLoad = function(self, heroLevel)
  if heroLevel and self._mapHeroLoadLevel2Weight[heroLevel] then
    return self._mapHeroLoadLevel2Weight[heroLevel].littleWeight or 0, self._mapHeroLoadLevel2Weight[heroLevel].middleWeight or 0, self._mapHeroLoadLevel2Weight[heroLevel].overWeight or 0
  end
  return 15, 50, 70
end

-- Original source @PropertyServer.lua, lines 205-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:GetTotalDmg]
PropertyServer.GetTotalDmg = function(self)
  local TotalDmg = 0
  for Part, attr in pairs(self._mapName2Attributes) do
    TotalDmg = TotalDmg + attr:GetDamage()
  end
  return TotalDmg
end

-- Original source @PropertyServer.lua, lines 214-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:IsDamaged]
PropertyServer.IsDamaged = function(self)
  return self:GetTotalDmg() ~= 0
end

-- Original source @PropertyServer.lua, lines 218-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:IsDebuff]
PropertyServer.IsDebuff = function(self)
  for _, Buff in ipairs(self.Buffs) do
    if Buff:IsDebuff() then
      return true
    end
  end
  return false
end

-- Original source @PropertyServer.lua, lines 229-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:SetRawAttr]
PropertyServer.SetRawAttr = function(self, attrValue)
  local attrName = self._mapType2AttrName[attrValue.type]
  local _, MainAttr, SubAttr = StringUtil.Split(attrName, "%.")
  if not self[MainAttr] then
    self[MainAttr] = {}
  end
  self[MainAttr][SubAttr] = attrValue.value
end

-- Original source @PropertyServer.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:GetAttributeNameByType]
PropertyServer.GetAttributeNameByType = function(self, type)
  return self._mapType2AttrName[type]
end

-- Original source @PropertyServer.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:GetAttributeByName]
PropertyServer.GetAttributeByName = function(self, BodyPartId)
  return self._mapName2Attributes[BodyPartId]
end

-- Original source @PropertyServer.lua, lines 246-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:GetStamina]
PropertyServer.GetStamina = function(self)
  return self.GPAttributeSetSpeed.Stamina
end

-- Original source @PropertyServer.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:GetMaxStamina]
PropertyServer.GetMaxStamina = function(self)
  return self.GPAttributeSetSpeed.MaxStamina
end

-- Original source @PropertyServer.lua, lines 254-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PropertyServer][string:SetAbilityScore]
PropertyServer.SetAbilityScore = function(self, Score)
  self._playerAbilityScore = Score
  self.Events.evtPlayerAbilityScoreChanged:Invoke()
end

return PropertyServer
