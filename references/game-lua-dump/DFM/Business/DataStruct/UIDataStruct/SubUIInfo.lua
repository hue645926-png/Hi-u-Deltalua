-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.UIDataStruct.SubUIInfo
-- Debug source: @SubUIInfo.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/UIDataStruct/SubUIInfo.lua
-- Native chunk: module_bytecode/000120_SubUIInfo.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local SubUIInfo = {}

function SubUIInfo.Create(owner, parent, weakIns, navID, insID, customData)
  local obj = setmetatable({}, {__index = SubUIInfo})
  obj:Init(owner, parent, weakIns, navID, insID, customData)
  return obj
end

function SubUIInfo:Init(owner, parent, weakIns, navID, insID, customData)
  self.weakIns = weakIns
  self.owner = owner
  self.parent = parent
  self.navID = navID
  self.insID = insID
  self.customData = customData
end

function SubUIInfo:GetIns()
  return getfromweak(self.weakIns)
end

function SubUIInfo:GetInsID()
  return self.insID
end

function SubUIInfo:Remove(bForceHideWhenRemove)
  Facade.UIManager:RemoveSubUI(self.owner, self.navID, self.insID, bForceHideWhenRemove)
end

function SubUIInfo.AddSubUI(owner, navID, parent, ...)
  local weakIns, insId = Facade.UIManager:AddSubUI(owner, navID, parent, nil, ...)
  if getfromweak(weakIns) then
    return SubUIInfo.Create(owner, parent, weakIns, navID, insId, nil)
  end
end

return SubUIInfo
