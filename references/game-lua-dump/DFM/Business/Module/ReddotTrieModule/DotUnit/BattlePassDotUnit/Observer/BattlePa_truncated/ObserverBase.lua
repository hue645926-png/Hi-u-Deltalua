-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>
-- Debug sources: @ObserverBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlePa_truncated = {}

-- Original source @ObserverBase.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>][string:_SetType]
BattlePa_truncated.SetType = function(self, newType)
  self._obType = newType or self._obTyp
end

-- Original source @ObserverBase.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>][string:GetType]
BattlePa_truncated.GetType = function(self)
  return self._obType
end

-- Original source @ObserverBase.lua, lines 35-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>][string:AddReddotDataNode]
BattlePa_truncated.AddReddotDataNode = function(self, key, fOptionalCheckFunc, param)
  if self._reddotDataTrie ~= nil then
    return self._reddotDataTrie:AddReddotDataNode(key, fOptionalCheckFunc, param)
  end
end

-- Original source @ObserverBase.lua, lines 41-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>][string:GetReddotDataNodeByKey]
BattlePa_truncated.GetReddotDataNodeByKey = function(self, key)
  if self._reddotDataTrie ~= nil then
    return self._reddotDataTrie:GetDataNodeByKey(key)
  end
end

-- Original source @ObserverBase.lua, lines 47-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>][string:UpdateStaticData]
BattlePa_truncated.UpdateStaticData = function(self, subTrieName)
  if self._reddotDataTrie ~= nil then
    self._reddotDataTrie:UpdateTreeData(subTrieName)
  end
end

-- Original source @ObserverBase.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>][string:AddDynamicDataNode]
BattlePa_truncated.AddDynamicDataNode = function(self, dynamicType, data)
  declare_if_nil(self._dynamicDataNodesMap, dynamicType, {})
  table.insert(self._dynamicDataNodesMap[dynamicType], data)
  return data
end

-- Original source @ObserverBase.lua, lines 61-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>][string:UpdateDynamicDataNodes]
BattlePa_truncated.UpdateDynamicDataNodes = function(self, dynamicType)
  local dynamicDataNodes = self._dynamicDataNodesMap[dynamicType]
  if dynamicDataNodes ~= nil then
    for _, node in pairs(dynamicDataNodes) do
      node:UpdateData()
      ReddotTrieLogic.ResetDataNodeUpdateState(node)
    end
  end
end

-- Original source @ObserverBase.lua, lines 72-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>][string:RemoveDynamicDataNodeByType]
BattlePa_truncated.RemoveDynamicDataNodeByType = function(self, dynamicType)
  if self._dynamicDataNodesMap[dynamicType] ~= nil then
    for _, data in pairs(self._dynamicDataNodesMap[dynamicType]) do
      data:DestroyDataNode()
    end
    self._dynamicDataNodesMap[dynamicType] = nil
  end
end

-- Original source @ObserverBase.lua, lines 81-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>][string:RemoveDynamicDataNode]
BattlePa_truncated.RemoveDynamicDataNode = function(self, dynamicType, dataNode)
  local key = -1
  if self._dynamicDataNodesMap[dynamicType] ~= nil then
    for k, data in pairs(self._dynamicDataNodesMap[dynamicType]) do
      if data == dataNode then
        key = k
        break
      end
    end
    if key ~= -1 then
      dataNode:DestroyDataNode()
      table.remove(self._dynamicDataNodesMap[dynamicType], key)
    else
      loginfo("ObserverBase:RemoveDynamicDataNode(dynamicType, dataNode) 未找到obtype", dynamicType, "中没有对应data")
    end
  end
end

-- Original source @ObserverBase.lua, lines 99-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>][string:DestroyObserver]
BattlePa_truncated.DestroyObserver = function(self)
  self._reddotDataTrie:DestroyTrie()
  self._reddotDataTrie = nil
  for dyType, dyNodes in pairs(self._dynamicDataNodesMap) do
    self:RemoveDynamicDataNodeByType(dyType)
  end
  self._dynamicDataNodesMap = nil
end

return BattlePa_truncated
