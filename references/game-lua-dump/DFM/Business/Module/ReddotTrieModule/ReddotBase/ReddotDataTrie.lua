-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataTrie
-- Debug sources: @ReddotDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotDataTrie = {}

-- Original source @ReddotDataTrie.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataTrie][string:AddReddotDataNode].<upvalue:log>
ReddotDataTrie.AddReddotDataNode = function(...)
  print(" >>>>>>>>>>>>>> [ReddotTrieModule] >> ReddotDataNode >> ", ...)
end

-- Original source @ReddotDataTrie.lua, lines 15-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataTrie][string:New]
ReddotDataTrie.New = function(self, obType)
  local obj = {}
  setmetatable(obj, self)
  self.__index = self
  obj.obType = obType
  obj.separator = "_"
  obj.rootNode = ReddotDataNode:New(obj.obType)
  obj.reddotDataNodeMap = setmetatable({}, metatable_value)
  return obj
end

-- Original source @ReddotDataTrie.lua, lines 27-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataTrie][string:AddReddotDataNode]
ReddotDataTrie.AddReddotDataNode__L27_74 = function(self, key, fOptionalCheckFunc, param)
  local dataNodeInfo = {fCheckFunc = fOptionalCheckFunc, param = param}
  if self:GetDataNodeByKey(key) ~= nil then
    loginfo("更新路径为" .. key .. "的数据节点")
    local node = self:GetDataNodeByKey(key)
    node:SetData(dataNodeInfo)
    node:UpdateBackwards()
    ReddotTrieLogic.ResetDataNodeUpdateState(self.rootNode)
    return node
  end
  local names = string.split(key, self.separator)
  if #names == 0 then
    log("key=" .. key .. "无效")
    return nil
  end
  local parentNode = self.rootNode
  local newNode = ReddotDataNode:New(self.obType, names[#names])
  for i = 1, #names - 1 do
    local newParent = parentNode:GetChildByName(names[i])
    if newParent == nil then
      newParent = ReddotDataNode:New(self.obType, names[i])
      newParent.parent = parentNode
      parentNode:AddChildDataNode(newParent)
      parentNode = newParent
    else
      parentNode = newParent
    end
  end
  parentNode:AddChildDataNode(newNode)
  dataNodeInfo = {
    parent = parentNode,
    fCheckFunc = fOptionalCheckFunc,
    param = param
  }
  newNode:SetData(dataNodeInfo)
  newNode:UpdateBackwards()
  ReddotTrieLogic.ResetDataNodeUpdateState(self.rootNode)
  self.reddotDataNodeMap[key] = newNode
  return newNode
end

-- Original source @ReddotDataTrie.lua, lines 77-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataTrie][string:UpdateTreeData]
ReddotDataTrie.UpdateTreeData = function(self, subTrieName)
  if subTrieName then
    local subTrie = self.reddotDataNodeMap[subTrieName]
    if subTrie then
      subTrie:UpdateBackwards()
      subTrie:UpdateData()
      ReddotTrieLogic.ResetDataNodeUpdateState(self.rootNode)
    end
  elseif self.rootNode ~= nil then
    self.rootNode:UpdateData()
    ReddotTrieLogic.ResetDataNodeUpdateState(self.rootNode)
  end
end

-- Original source @ReddotDataTrie.lua, lines 93-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataTrie][string:GetDataNodeByKey]
ReddotDataTrie.GetDataNodeByKey = function(self, key)
  key = setdefault(key, "")
  if key == "" then
    return self.rootNode
  end
  return self.reddotDataNodeMap[key]
end

-- Original source @ReddotDataTrie.lua, lines 102-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataTrie][string:DestroyTrie]
ReddotDataTrie.DestroyTrie = function(self)
  self.reddotDataNodeMap = setdefault(self.reddotDataNodeMap, {})
  for _, dataNode in pairs(self.reddotDataNodeMap) do
    dataNode:DestroyDataNode()
  end
  self.rootNode = nil
  self.reddotDataNodeMap = {}
end

-- Original source @ReddotDataTrie.lua, lines 124-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataTrie][string:GenerateSubTrie]
ReddotDataTrie.GenerateSubTrie = function(self, manifest)
  if self.rootNode == nil then
    self.rootNode = ReddotDataNode:New(self.obType)
  end
  local subTrieRoots = {}
  local subTrieNodesMap = {}
  for _, subTrie in pairs(manifest.subTries) do
    local subTrieRoot, subTrieMap = self:AnalysisSubTrie(subTrie, self.obType)
    table.insert(subTrieRoots, subTrieRoot)
    for key, node in pairs(subTrieMap) do
      subTrieNodesMap[key] = node
    end
  end
  for _, subTrieRootNode in pairs(subTrieRoots) do
    self.rootNode:AddChildDataNode(subTrieRootNode)
    subTrieRootNode.parent = self.rootNode
  end
  self:SetNodeDataByChild(self.rootNode)
  self.reddotDataNodeMap = subTrieNodesMap
end

-- Original source @ReddotDataTrie.lua, lines 145-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataTrie][string:SetNodeDataByChild]
ReddotDataTrie.SetNodeDataByChild = function(self, node)
  if node.fCheckFunc == nil and #node.childList == 0 then
    node.reddotFlag = false
    node.count = 0
  end
  local newFlag = false
  local newCount = 0
  for _, child in pairs(node.childList) do
    newFlag = newFlag or child.reddotFlag
    child.count = setdefault(child.count, 0)
    newCount = newCount + child.count
  end
  node.reddotFlag = newFlag
  node.count = newCount
end

-- Original source @ReddotDataTrie.lua, lines 161-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataTrie][string:AnalysisSubTrie]
ReddotDataTrie.AnalysisSubTrie = function(self, subTrie, obType)
  local keyNames = subTrie.keyNames
  local checkFuncNames = subTrie.checkFuncNames
  local trie = ReddotDataTrie:New(obType)
  if subTrie.rootCheckFunc ~= nil then
    trie:AddReddotDataNode(subTrie.rootName, self[subTrie.rootCheckFunc])
  else
    trie:AddReddotDataNode(subTrie.rootName, nil)
  end

  local function fAddChildNodes(keyList, key, node, d)
    if not self.CheckKeyName(subTrie.keyNames, d) then
      return
    end
    local curKey = string.format(subTrie.keyNames[d], table.unpack(keyList))
    local checkFuncName = checkFuncNames[d]
    local param = key
    local fCheckFunc = checkFuncName and self[checkFuncName] or nil
    if not fCheckFunc and #keyNames == d then
      logerror("ReddotDataTrie:AnalysisSubTrie 没有叶子节点checkFunc方法，请检查")
      return
    end
    trie:AddReddotDataNode(curKey, fCheckFunc, param)
    if node.childNodes ~= nil then
      for k, childNode in pairs(node.childNodes) do
        local newKeyList = {}
        for _, v in pairs(keyList) do
          table.insert(newKeyList, v)
        end
        table.insert(newKeyList, k)
        fAddChildNodes(newKeyList, k, childNode, d + 1)
      end
    end
  end

  local depth = 1
  for key, childNode in pairs(subTrie.childNodes) do
    fAddChildNodes({key}, key, childNode, depth)
  end
  return trie.rootNode.childList[1], trie.reddotDataNodeMap
end

-- Original source @ReddotDataTrie.lua, lines 210-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataTrie][string:CheckKeyName]
ReddotDataTrie.CheckKeyName = function(keyNames, depth)
  local key = keyNames[depth]
  local searchStr = "%%s"
  local count = select(2, key:gsub(searchStr, ""))
  if count ~= depth then
    logerror("ReddotDataTrie:CheckKeyName(keyNames, depth)" .. "keyName在" .. depth .. "深度的%s数量不符")
    return false
  end
  return true
end

return ReddotDataTrie
