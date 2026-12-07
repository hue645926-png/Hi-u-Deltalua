-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.DFUtil.RedDotAgent
-- Debug source: @RedDotAgent.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/DFUtil/RedDotAgent.lua
-- Native chunk: module_bytecode/000026_RedDotAgent.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local RedDotDataNode = {}
local RedDotAgent = {}

local function Normalize(x)
  return x == true and 1 or x and x or 0
end

function RedDotAgent.New(legacyObserver)
  local obj = {}
  setmetatable(obj, {__index = RedDotAgent})
  obj:Init(legacyObserver)
  return obj
end

function RedDotAgent:Init(legacyObserver)
  self.allDataNodes = {}
  self.pendingDestroyNodes = {}
  self.pendingNotifications = {}
  self.listeners = {}
  self.bBatched = false
  self.legacyObserver = legacyObserver
end

function RedDotAgent:GetDataByKey(key)
  return self.allDataNodes[key] and self.allDataNodes[key].data or false
end

function RedDotAgent.CBool(x)
  if type(x) == "boolean" then
    return x
  end
  if type(x) == "number" then
    return x ~= 0
  end
  return false
end

function RedDotAgent:SetDataByKey(key, data)
  if self.allDataNodes[key] then
    self.allDataNodes[key]:Update(Normalize(data))
  end
end

function RedDotAgent:RemoveNode(key)
  local node = self.allDataNodes[key]
  if node == nil then
    return false
  end
  node:_Clear()
  if not self.bBatched then
    self.allDataNodes[key] = nil
  else
    self.pendingDestroyNodes[key] = node
  end
  return true
end

function RedDotAgent:CreateNode(key, setsBelong)
  if self.allDataNodes[key] then
    return self.allDataNodes[key], false
  end
  local obj = RedDotDataNode.NewNode(self, key)
  self.allDataNodes[key] = obj
  self:Notify(key, 0)
  obj:AddToSets(setsBelong)
  return obj, true
end

function RedDotAgent:CreateSet(key, setsBelong, optMembers)
  if self.allDataNodes[key] then
    return self.allDataNodes[key], false
  end
  local members = {}
  if optMembers then
    for _, member in pairs(optMembers) do
      members[member] = true
    end
  end
  local obj = RedDotDataNode.NewSet(self, key, members)
  self.allDataNodes[key] = obj
  self:Notify(key, 0)
  obj:AddToSets(setsBelong)
  return obj, true
end

function RedDotAgent:StartBatch()
  LogUtil.LogWarning("[RedDotAgent] START BATCH -----------------------")
  self.bBatched = true
end

function RedDotAgent:Notify(key, oldData)
  if self.bBatched then
    if self.pendingNotifications[key] then
      self.pendingNotifications[key].newData = self.allDataNodes[key].data
    else
      self.pendingNotifications[key] = {
        oldData = oldData,
        newData = self.allDataNodes[key].data
      }
    end
  else
    local node = self.allDataNodes[key] or self.pendingDestroyNodes[key]
    if node then
      LogUtil.LogError("[RedDotAgent] Notify() failed, specified node not found: ", key)
    end
    local oldNode = self.allDataNodes[key].oldRedDotNode
    oldNode.reddotFlag = self.allDataNodes[key].data > 0
    oldNode.count = self.allDataNodes[key].data
    oldNode.evtUpdateDots:Invoke()
    LogUtil.LogWarning("[RedDotAgent]            NOTIFY " .. key .. " = " .. tostring(oldNode.reddotFlag) .. " " .. tostring(oldNode.count))
    if self.listeners[key] == nil then
      return
    end
    for listener in pairs(self.listeners[key]) do
      listener(self.allDataNodes[key].data)
    end
  end
end

function RedDotAgent:BatchNotify()
  local notifyList = self.pendingNotifications
  self.pendingNotifications = {}
  LogUtil.LogWarning("[RedDotAgent] BATCH NOTIFY -----------------------")
  self.bBatched = false
  for key in pairs(notifyList) do
    if notifyList[key].newData ~= notifyList[key].oldData then
      self:Notify(key)
    end
  end
  for key, node in pairs(self.pendingDestroyNodes or {}) do
    self.allDataNodes[key] = nil
  end
  self.pendingDestroyNodes = {}
end

function RedDotAgent:ClearAll(bAlsoClearListeners)
  LogUtil.LogWarning("[RedDotAgent] CLEAR ALL -----------------------")
  for key, node in pairs(self.allDataNodes) do
    node.setMembers = nil
    node.inSets = nil
    self:Notify(key, 0)
  end
  self.allDataNodes = {}
  self.pendingNotifications = {}
  self.bBatched = false
  if bAlsoClearListeners then
    self.listeners = {}
  end
end

function RedDotAgent:AddListener(key, func)
  if self.listeners[key] == nil then
    self.listeners[key] = {}
  end
  self.listeners[key][func] = true
  return func
end

function RedDotAgent:AddListenerGetHandle(key, func)
  self:AddListener(key, func)
  return {key, func}
end

function RedDotAgent:RemoveListenerByHandle(handle)
  self:RemoveListener(handle[1], handle[2])
end

function RedDotAgent:RemoveListener(key, func)
  if self.listeners[key] and self.listeners[key][func] then
    self.listeners[key][func] = nil
    if next(self.listeners[key]) == nil then
      self.listeners[key] = nil
    end
  end
end

function RedDotAgent:Get(key)
  return self.allDataNodes[key]
end

function RedDotDataNode.NewNode(owner, key, optParentSets)
  local obj = {}
  setmetatable(obj, {__index = RedDotDataNode})
  obj:Init(owner, key)
  if optParentSets then
    for _, set in pairs(optParentSets) do
      obj:AddToSet(set)
    end
  end
  return obj
end

function RedDotDataNode:AddToSet(setOrKey)
  if not setOrKey then
    return nil
  end
  local set
  if setOrKey.inSets ~= nil then
    set = setOrKey
  else
    set = self.owner.allDataNodes[setOrKey]
  end
  if set.setMembers[self] == true then
    return
  end
  set.setMembers[self] = true
  self.inSets[set] = true
  if self.data > 0 then
    set:SetNudge(true)
  end
  return self
end

function RedDotDataNode:AddToSets(setOrKeys)
  if not setOrKeys then
    return
  end
  for _, setOrKey in pairs(setOrKeys) do
    self:AddToSet(setOrKey)
  end
  return self
end

function RedDotDataNode:Init(owner, key)
  assert(string.find(key, "_", nil, true) == nil, "key must not contain '_', it's a reserved character for legacy ReddotTrieModule")
  self.owner = owner
  self.key = key
  self.data = 0
  self.listeners = {}
  self.setMembers = {}
  self.inSets = {}
  self.getter = nil
  self.oldRedDotNode = self.owner.legacyObserver:AddReddotDataNode(self.key, function()
    return self.data > 0, self.data
  end)
  self.oldRedDotNode.__RedDotAgentNode = self
end

function RedDotDataNode.NewSet(owner, key, setMembers)
  local obj = {}
  setmetatable(obj, {__index = RedDotDataNode})
  obj:Init(owner, key)
  obj.setMembers = setMembers
  
  function obj.getter()
    local newData = 0
    for member in pairs(obj.setMembers) do
      newData = newData + (0 < member.data and 1 or 0)
    end
    return newData
  end
  
  obj.__set = true
  return obj
end

function RedDotDataNode:IsLeaf()
  return self.__set == nil
end

function RedDotDataNode:Update(manualData)
  local oldData = self.data
  local oldState = self.data > 0
  if self.getter then
    assert(manualData == nil, "Getter already provided. Do not use manualData.")
    self.data = Normalize(self.getter())
  else
    self.data = Normalize(manualData)
  end
  local newState = self.data > 0
  if oldState ~= newState then
    self:PropagateToBelongingSets(newState)
    LogUtil.LogWarning("[RedDotAgent] [StateChange] " .. self.key .. " is now " .. (newState and "ON" or "OFF"))
  end
  self.oldRedDotNode.reddotFlag = newState
  self.oldRedDotNode.count = self.data
  if self.data ~= oldData then
    self:Notify(oldData)
  end
end

function RedDotDataNode:SetCheckFunc(func, ...)
  local params = {
    ...
  }
  
  function self.SetCheckFunc()
    func(table.unpack(params))
  end
end

function RedDotDataNode:Notify(oldData)
  self.owner:Notify(self.key, oldData)
end

function RedDotDataNode:PropagateToBelongingSets(newState)
  for set in pairs(self.inSets) do
    set:SetNudge(newState)
  end
end

function RedDotDataNode:SetNudge(isNudgeUp)
  local oldState = self.data > 0
  local oldData = self.data
  self.data = self.data + (isNudgeUp and 1 or -1)
  local newState = self.data > 0
  if oldState ~= newState then
    self:PropagateToBelongingSets(newState)
    self:Notify(oldData)
    LogUtil.LogWarning("[RedDotAgent] [StateChange] " .. self.key .. " is now " .. (newState and "ON" or "OFF"))
  end
end

function RedDotDataNode:_RemoveFromSetSingle(from)
  if not from or not self.inSets[from] then
    return
  end
  self.inSets[from] = nil
  from.setMembers[self] = nil
  if self.data > 0 then
    from:SetNudge(false)
  end
end

function RedDotDataNode:RemoveFromSet(from)
  if from then
    self:_RemoveFromSetSingle(from)
  else
    for set, _ in pairs(self.inSets) do
      self:_RemoveFromSetSingle(set)
    end
  end
end

function RedDotDataNode:_Clear()
  self.getter = nil
  self:Update(0)
  for member in pairs(self.setMembers) do
    member.inSets[self] = nil
  end
  self.setMembers = {}
  for set in pairs(self.inSets) do
    set.setMembers[self] = nil
  end
  self.inSets = {}
end

function RedDotDataNode:RemoveMembers(members)
  if members then
    for _, member in pairs(members) do
      member:RemoveFromSet(self)
    end
  else
    for member, _ in pairs(self.setMembers) do
      member:RemoveFromSet(self)
    end
  end
end

function RedDotDataNode:DestroyMembers(members)
  if members then
    for _, member in pairs(members) do
      self.owner:RemoveNode(member)
    end
  else
    for member, _ in pairs(self.setMembers) do
      self.owner:RemoveNode(member)
    end
  end
end

return RedDotAgent
