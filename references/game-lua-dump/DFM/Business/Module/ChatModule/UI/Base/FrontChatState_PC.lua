-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Base.FrontChatState_PC
-- Debug sources: @FrontChatState_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatState_PC = {}

-- Original source @FrontChatState_PC.lua, lines 10-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatState_PC][string:Ctor]
FrontChatState_PC.Ctor = function(self)
  self.mEnumList = {}
  self.mEnumList = {
    default = {},
    [EUILayer.Stack] = {}
  }
  self.mUILayerPriority = {
    "default",
    EUILayer.Stack
  }
  self.mCount = 0
end

-- Original source @FrontChatState_PC.lua, lines 23-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatState_PC][string:Append]
FrontChatState_PC.Append = function(self, UILayer, uniqueKey, stateValue)
  if not self.mEnumList[UILayer] then
    return
  end
  local element = {key = uniqueKey, stateValue = stateValue}
  table.insert(self.mEnumList[UILayer], element)
  self.mCount = self.mCount + 1
end

-- Original source @FrontChatState_PC.lua, lines 38-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatState_PC][string:Remove]
FrontChatState_PC.Remove = function(self, UILayer, uniqueKey)
  if not self.mEnumList[UILayer] then
    return
  end
  local getValue
  local afterList = {}
  for _, element in ipairs(self.mEnumList[UILayer]) do
    if element.key == uniqueKey then
      getValue = element
      self.mCount = self.mCount - 1
    else
      table.insert(afterList, element)
    end
  end
  self.mEnumList[UILayer] = afterList
  return getValue
end

-- Original source @FrontChatState_PC.lua, lines 61-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatState_PC][string:Tail]
FrontChatState_PC.Tail = function(self)
  local count = self:Count()
  if count <= 0 then
    return nil
  end
  for i = #self.mUILayerPriority, 1, -1 do
    local layerName = self.mUILayerPriority[i]
    local num = #self.mEnumList[layerName]
    if 0 < num then
      return self.mEnumList[layerName][num].stateValue
    end
  end
  return nil
end

-- Original source @FrontChatState_PC.lua, lines 79-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatState_PC][string:SecondToTail]
FrontChatState_PC.SecondToTail = function(self)
  local count = self:Count()
  if count < 2 then
    return nil
  end
  local findLastSign = false
  for i = #self.mUILayerPriority, 1, -1 do
    local layerName = self.mUILayerPriority[i]
    local num = #self.mEnumList[layerName]
    local index = num
    if 0 < num and findLastSign then
      return self.mEnumList[layerName][num].stateValue
    elseif 0 < num and not findLastSign then
      index = num - 1
      findLastSign = true
    end
    if 0 < index then
      return self.mEnumList[layerName][index].stateValue
    end
  end
  return nil
end

-- Original source @FrontChatState_PC.lua, lines 105-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatState_PC][string:RemoveAllElementExceptDefault]
FrontChatState_PC.RemoveAllElementExceptDefault = function(self)
  for i = #self.mUILayerPriority, 2, -1 do
    local layerName = self.mUILayerPriority[i]
    local num = #self.mEnumList[layerName]
    if 0 < num then
      self.mEnumList[layerName] = {}
    end
    self.mCount = self.mCount - num
  end
end

-- Original source @FrontChatState_PC.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatState_PC][string:Count]
FrontChatState_PC.Count = function(self)
  return self.mCount
end

return FrontChatState_PC
