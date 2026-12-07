-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData
-- Debug sources: @EllpiseItemData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EllpiseItemData = {}

-- Original source @EllpiseItemData.lua, lines 10-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:Ctor]
EllpiseItemData.Ctor = function(self)
  self.socketId = nil
  self.socketGUID = nil
  self.rawLength = 0
  self.length = 0
  self.eAngle = 0
  self.name = nil
  self.uiData = nil
end

-- Original source @EllpiseItemData.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:Destroy]
EllpiseItemData.Destroy = function(self)
  self.uiData = nil
end

-- Original source @EllpiseItemData.lua, lines 24-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:Reset]
EllpiseItemData.Reset = function(self)
  self.socketId = nil
  self.socketGUID = nil
  self.length = 0
  self.eAngle = 0
  self.name = nil
  self.uiData = nil
end

-- Original source @EllpiseItemData.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:SetSocketID]
EllpiseItemData.SetSocketID = function(self, socketID)
  self.socketId = socketID
end

-- Original source @EllpiseItemData.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:SetSocketGUID]
EllpiseItemData.SetSocketGUID = function(self, socketGUID)
  self.socketGUID = socketGUID
end

-- Original source @EllpiseItemData.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:SetRawLength]
EllpiseItemData.SetRawLength = function(self, rawLength)
  self.rawLength = rawLength
end

-- Original source @EllpiseItemData.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:SetLength]
EllpiseItemData.SetLength = function(self, length)
  self.length = length
end

-- Original source @EllpiseItemData.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:SetEAngle]
EllpiseItemData.SetEAngle = function(self, eAngle)
  self.eAngle = eAngle
end

-- Original source @EllpiseItemData.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:SetName]
EllpiseItemData.SetName = function(self, name)
  self.name = name
end

-- Original source @EllpiseItemData.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:SetUIData]
EllpiseItemData.SetUIData = function(self, uiData)
  self.uiData = uiData
end

-- Original source @EllpiseItemData.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:GetSocketID]
EllpiseItemData.GetSocketID = function(self)
  return self.socketId
end

-- Original source @EllpiseItemData.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:GetSocketGUID]
EllpiseItemData.GetSocketGUID = function(self)
  return self.socketGUID
end

-- Original source @EllpiseItemData.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:GetRawLength]
EllpiseItemData.GetRawLength = function(self)
  return self.rawLength
end

-- Original source @EllpiseItemData.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:GetLength]
EllpiseItemData.GetLength = function(self)
  return self.length
end

-- Original source @EllpiseItemData.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:GetEAngle]
EllpiseItemData.GetEAngle = function(self)
  return self.eAngle
end

-- Original source @EllpiseItemData.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:GetName]
EllpiseItemData.GetName = function(self)
  return self.name
end

-- Original source @EllpiseItemData.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Ellipse.EllpiseItemData][string:GetUIData]
EllpiseItemData.GetUIData = function(self)
  return self.uiData
end

return EllpiseItemData
