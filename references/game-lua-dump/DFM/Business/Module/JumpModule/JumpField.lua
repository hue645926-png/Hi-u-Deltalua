-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.JumpModule.JumpField
-- Debug sources: @JumpField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpField = {}

-- Original source @JumpField.lua, lines 11-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:Ctor]
JumpField.Ctor = function(self)
  self._jumpInfoStack = {}
  self._bIngnoreStackPop = false
  self._assemblerUIToPopNum = 0
  self._index = 0
  self._jumpSingleDict = {}
  self._currentJumpingIndex = 0
end

-- Original source @JumpField.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:PushJumpInfo]
JumpField.PushJumpInfo = function(self, jumpInfo)
  table.insert(self._jumpInfoStack, jumpInfo)
end

-- Original source @JumpField.lua, lines 28-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:PopSameJumpInfo]
JumpField.PopSameJumpInfo = function(self, newJumpInfo)
  local targetJumpInfo
  local targetIdx = 0
  for idx, jumpInfo in ipairs(self._jumpInfoStack) do
    if jumpInfo.jumpToModule == newJumpInfo.jumpToModule then
      if newJumpInfo.jumpType == JumpConfig.EJumpType.KeepModuleSingle then
        targetJumpInfo = jumpInfo
        targetIdx = idx - 1
        break
      elseif newJumpInfo.jumpType == JumpConfig.EJumpType.ToLast then
        targetJumpInfo = jumpInfo
        targetIdx = idx - 1
      end
    end
  end
  if targetJumpInfo then
    local needDelNum = #self._jumpInfoStack - targetIdx
    while 0 < needDelNum do
      table.remove(self._jumpInfoStack)
      needDelNum = needDelNum - 1
    end
  end
  return targetJumpInfo
end

-- Original source @JumpField.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:GetTopInfo]
JumpField.GetTopInfo = function(self)
  return #self._jumpInfoStack > 0 and self._jumpInfoStack[#self._jumpInfoStack] or nil
end

-- Original source @JumpField.lua, lines 59-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:Pop]
JumpField.Pop = function(self)
  if #self._jumpInfoStack > 0 then
    table.remove(self._jumpInfoStack)
  end
end

-- Original source @JumpField.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:GetIngnoreStackUIPopState]
JumpField.GetIngnoreStackUIPopState = function(self)
  return self._bIngnoreStackPop
end

-- Original source @JumpField.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:SetIngnoreStackUIPopState]
JumpField.SetIngnoreStackUIPopState = function(self, state)
  self._bIngnoreStackPop = state
end

-- Original source @JumpField.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:GetAssemblerUIToPopNum]
JumpField.GetAssemblerUIToPopNum = function(self)
  return self._assemblerUIToPopNum
end

-- Original source @JumpField.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:SetAssemblerUIToPopNum]
JumpField.SetAssemblerUIToPopNum = function(self, num)
  self._assemblerUIToPopNum = num
end

-- Original source @JumpField.lua, lines 84-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:GetNextIndex]
JumpField.GetNextIndex = function(self)
  self._index = self._index + 1
  return self._index
end

-- Original source @JumpField.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:SetCurrentJumpIndex]
JumpField.SetCurrentJumpIndex = function(self, index)
  self._currentJumpingIndex = index
end

-- Original source @JumpField.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:GetCurrentJumpIndex]
JumpField.GetCurrentJumpIndex = function(self)
  return self._currentJumpingIndex
end

-- Original source @JumpField.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:GetCurrentJumpSingleData]
JumpField.GetCurrentJumpSingleData = function(self, index)
  return self._jumpSingleDict[index]
end

-- Original source @JumpField.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:PushJumpSingleData]
JumpField.PushJumpSingleData = function(self, jumpSingleData)
  self._jumpSingleDict[jumpSingleData:GetIndexID()] = jumpSingleData
end

-- Original source @JumpField.lua, lines 107-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:SetJumpSingleStage]
JumpField.SetJumpSingleStage = function(self, index, stage)
  if self._jumpSingleDict[index] then
    self._jumpSingleDict[index]:SetStage(stage)
  end
end

-- Original source @JumpField.lua, lines 113-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:GetJumpSingleCfg]
JumpField.GetJumpSingleCfg = function(self, index)
  if self._jumpSingleDict[index] then
    return self._jumpSingleDict[index]:GetJumpCfg()
  end
  return nil
end

-- Original source @JumpField.lua, lines 120-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpField][string:ClearJumpSingle]
JumpField.ClearJumpSingle = function(self, index)
  if self._jumpSingleDict[index] and self._jumpSingleDict[index]:InEndStage() then
    self._jumpSingleDict[index] = nil
  end
end

return JumpField
