-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode
-- Debug sources: @ReddotDataNode.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotDataNode = {}

-- Original source @ReddotDataNode.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:UpdateBackwards].<upvalue:log>
ReddotDataNode.UpdateBackwards = function(...)
  loginfo(" >>>>>>>>>>>>>> [ReddotTrieModule] >> ReddotDataNode >> ", ...)
end

-- Original source @ReddotDataNode.lua, lines 14-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:New]
ReddotDataNode.New = function(self, obType, name, fCheckFunc, param, isDynamic)
  local obj = {}
  setmetatable(obj, self)
  self.__index = self
  obj.obType = obType
  obj.name = name or ""
  obj.parent = nil
  obj.childList = {}
  obj.reddotFlag = false
  obj.count = 0
  obj.fCheckFunc = fCheckFunc or nil
  obj.param = param or nil
  obj.isDynamic = isDynamic or false
  obj.evtUpdateDots = LuaEvent:NewIns("ReddotDataNode.updateEvent")
  local newFlag, newCount = obj:CheckReddotData()
  obj.reddotFlag = newFlag or false
  obj.count = newCount or 0
  obj:SetIsUpdated(false)
  return obj
end

-- Original source @ReddotDataNode.lua, lines 35-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:SetData]
ReddotDataNode.SetData = function(self, dataInfo)
  self.parent = dataInfo.parent or self.parent
  self.fCheckFunc = dataInfo.fCheckFunc or self.fCheckFunc
  self.param = dataInfo.param or self.param
  self.isDynamic = dataInfo.isDynamic or self.isDynamic
end

-- Original source @ReddotDataNode.lua, lines 48-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:UpdateData]
ReddotDataNode.UpdateData = function(self)
  local newFlag, newCount = self:CheckReddotData()
  if not self.oldFlag and not newFlag then
    return
  else
    self:UpdateChildData()
    if Module.ReddotTrie:GetNeedPrintAllData() then
      loginfo(self:GetFullKey() .. "显示状态:", self.reddotFlag, self.count)
    end
  end
end

-- Original source @ReddotDataNode.lua, lines 61-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:UpdateChildData]
ReddotDataNode.UpdateChildData = function(self)
  for _, child in pairs(self.childList) do
    local flag = child:UpdateData()
  end
end

-- Original source @ReddotDataNode.lua, lines 70-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:CheckReddotData]
ReddotDataNode.CheckReddotData = function(self)
  if not self:GetIsUpdated() then
    if self.fCheckFunc == nil and #self.childList == 0 then
      self:SetFlagAndCount(false, 0)
    elseif self.fCheckFunc == nil then
      local newFlag = false
      local newCount = 0
      for _, child in pairs(self.childList) do
        local childFlag, childCount = child:CheckReddotData()
        newFlag = newFlag or childFlag
        if childCount ~= nil then
          newCount = newCount + childCount
        end
      end
      self:SetFlagAndCount(newFlag, newCount)
    else
      local result, flag, count = trycall(self.fCheckFunc, self.param)
      if not result or flag == nil then
        logwarning("ReddotDataNode:CheckReddotDataFlag: 请检查" .. self.name .. "对应check方法是否补充完整")
        return false, 0
      end
      count = setdefault(count, 0)
      self:SetFlagAndCount(flag, count)
    end
  end
  return self.reddotFlag, self.count
end

-- Original source @ReddotDataNode.lua, lines 100-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:SetFlagAndCount]
ReddotDataNode.SetFlagAndCount = function(self, flag, count)
  self.oldFlag = self.reddotFlag
  self.oldCount = self.count
  if self.reddotFlag ~= flag or self.count ~= count then
    self.reddotFlag = flag
    self.count = count
    self.evtUpdateDots:Invoke()
  end
  self:SetIsUpdated(true)
end

-- Original source @ReddotDataNode.lua, lines 111-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:UpdateBackwards]
ReddotDataNode.UpdateBackwards__L111_121 = function(self)
  local newFlag, newCount = self:CheckReddotData()
  if self.oldFlag ~= newFlag or self.oldCount ~= newCount then
    if Module.ReddotTrie:GetNeedPrintAllData() then
      log(self:GetFullKey() .. "UpdateBackwards显示状态:", self.reddotFlag, self.count)
    end
    if self.parent ~= nil then
      self.parent:UpdateBackwards()
    end
  end
end

-- Original source @ReddotDataNode.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:GetReddotFlag]
ReddotDataNode.GetReddotFlag = function(self)
  return self.reddotFlag
end

-- Original source @ReddotDataNode.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:GetReddotCount]
ReddotDataNode.GetReddotCount = function(self)
  return self.count
end

-- Original source @ReddotDataNode.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:GetUpdateEvent]
ReddotDataNode.GetUpdateEvent = function(self)
  return self.evtUpdateDots
end

-- Original source @ReddotDataNode.lua, lines 135-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:GetFullKey]
ReddotDataNode.GetFullKey = function(self)
  local seperator = Module.ReddotTrie.Config.Seperator
  local key = self.name
  local node = self.parent
  while node ~= nil and node.parent ~= nil do
    key = node.name .. seperator .. key
    node = node.parent
  end
  return key
end

-- Original source @ReddotDataNode.lua, lines 146-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:GetChildByName]
ReddotDataNode.GetChildByName = function(self, name)
  for _, node in pairs(self.childList) do
    if node.name == name then
      return node
    end
  end
  return nil
end

-- Original source @ReddotDataNode.lua, lines 156-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:AddChildDataNode]
ReddotDataNode.AddChildDataNode = function(self, dataNode)
  local node = self:GetChildByName(dataNode.name)
  if node == nil then
    table.insert(self.childList, dataNode)
  else
    table.remove(self.childList, table.keyof(self.childList, node))
    node:DestroyDataNode()
    table.insert(self.childList, dataNode)
  end
end

-- Original source @ReddotDataNode.lua, lines 167-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:DestroyDataNode]
ReddotDataNode.DestroyDataNode = function(self)
  self.parent = nil
  self.childList = nil
  self.fCheckFunc = nil
  self.fGetCountFunc = nil
  self.reddotNodeList = setmetatable({}, weakmeta_value)
  self.evtUpdateDots:RemoveAllListener()
end

-- Original source @ReddotDataNode.lua, lines 176-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:SetIsUpdated]
ReddotDataNode.SetIsUpdated = function(self, bIsUpdated)
  self.isUpdated = bIsUpdated
  if bIsUpdated == false then
    self.oldFlag = self.reddotFlag
    self.oldCount = self.count
  end
end

-- Original source @ReddotDataNode.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDataNode][string:GetIsUpdated]
ReddotDataNode.GetIsUpdated = function(self)
  return self.isUpdated
end

return ReddotDataNode
