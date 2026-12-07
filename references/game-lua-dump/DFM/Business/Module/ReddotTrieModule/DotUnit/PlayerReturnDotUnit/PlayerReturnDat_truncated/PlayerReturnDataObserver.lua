-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.PlayerReturnDotUnit.PlayerReturnDat<truncated>
-- Debug sources: @PlayerReturnDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnDat_truncated = {}

-- Original source @PlayerReturnDataObserver.lua, lines 15-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.PlayerReturnDotUnit.PlayerReturnDat<truncated>][string:Init]
PlayerReturnDat_truncated.Init = function(self)
  logwarning("[PlayerReturnDataObserver] PlayerReturnDataObserver init")
  self.name = "PlayerReturn"
  self._obType = EReddotTrieObserverType.PlayerReturn
  self._reddotDataTrie = ReddotDataTrie:New(EReddotTrieObserverType.PlayerReturn)
  self.manager = RedDotAgent.New(self)
  self:Update()
end

-- Original source @PlayerReturnDataObserver.lua, lines 27-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.PlayerReturnDotUnit.PlayerReturnDat<truncated>][string:Update]
PlayerReturnDat_truncated.Update = function(self)
  self.manager:StartBatch()
  self.manager:ClearAll()
  self.manager:CreateNode("Root")
  for armedForceMode = 1, 2 do
    local modeKey = "Mode" .. tostring(armedForceMode)
    local modeSubset = self.manager:CreateNode(modeKey, {"Root"})
    for subType in pairs(IPlayerReturnSubActivity.GetRegisteredTypes()) do
      local impl = IPlayerReturnSubActivity.Get(subType, armedForceMode)
      local actvNode = impl:InitRedDotStructure(self.manager)
      actvNode:AddToSet(modeSubset)
    end
  end
  self.manager:BatchNotify()
end

-- Original source @PlayerReturnDataObserver.lua, lines 45-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.PlayerReturnDotUnit.PlayerReturnDat<truncated>][string:DestroyObserver]
PlayerReturnDat_truncated.DestroyObserver = function(self)
  logwarning("[PlayerReturnDataObserver] destroy")
  self:RemoveAllLuaEvent(true)
  ObserverBase.DestroyObserver(self)
  self.manager = nil
end

-- Original source @PlayerReturnDataObserver.lua, lines 52-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.PlayerReturnDotUnit.PlayerReturnDat<truncated>][string:_DumpLog]
PlayerReturnDat_truncated.DumpLog = function(self)
  if self.manager then
    for k, v in pairs(self.manager.allDataNodes) do
      logwarning("[PlayerReturnDataObserver] --- " .. tostring(k) .. " = " .. tostring(v.data))
    end
  else
    logwarning("[PlayerReturnDataObserver] manager not present!")
  end
end

return PlayerReturnDat_truncated
