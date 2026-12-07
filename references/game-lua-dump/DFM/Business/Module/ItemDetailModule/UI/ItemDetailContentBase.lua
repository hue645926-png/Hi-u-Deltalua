-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBase
-- Debug sources: @ItemDetailContentBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentBase = {}

-- Original source @ItemDetailContentBase.lua, lines 10-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBase][string:Ctor]
ItemDetailContentBase.Ctor = function(self)
  self._itemInfo = nil
  self._asyncCreateUIHandle = {}
  self._asyncCreateUIInst = 0
  self._funcAfterContentFinish = {}
end

-- Original source @ItemDetailContentBase.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBase][string:SetItem]
ItemDetailContentBase.SetItem = function(self, item, exArgs)
  self._itemInfo = item
end

-- Original source @ItemDetailContentBase.lua, lines 23-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBase][string:_AfterLoadSubUI]
ItemDetailContentBase.AfterLoadSubUI = function(self)
  for _, delayFuncInfo in ipairs(self._funcAfterContentFinish) do
    delayFuncInfo.func(self, unpack(delayFuncInfo.args))
  end
  self._funcAfterContentFinish = {}
end

-- Original source @ItemDetailContentBase.lua, lines 30-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBase][string:_TryCallSelfWaitLoadFunc]
ItemDetailContentBase.TryCallSelfWaitLoadFunc = function(self, func, args)
  if self._asyncCreateUIInst > 0 then
    table.insert(self._funcAfterContentFinish, {func = func, args = args})
  else
    func(self, unpack(args))
  end
end

-- Original source @ItemDetailContentBase.lua, lines 41-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBase][string:_SetProcess]
ItemDetailContentBase.SetProcess = function(self, leftNum, totalNum, processText, processItem)
  local bIsNotValid = leftNum == nil or totalNum == nil or totalNum == 0
  local processTextStr, processPercentStr
  if bIsNotValid then
    processTextStr = Module.ItemDetail.Config.Loc.ItemDetailContentBaseProcessUnlimited
    processPercentStr = 1
  else
    processTextStr = string.format(Module.ItemDetail.Config.Loc.processText, leftNum, totalNum)
    processPercentStr = leftNum / totalNum
  end
  processText:SetText(processTextStr)
  processItem:SetPercent(processPercentStr)
end

-- Original source @ItemDetailContentBase.lua, lines 56-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBase][string:_SetDurabilityProcess]
ItemDetailContentBase.SetDurabilityProcess = function(self, leftNum, totalNum, processText, processItem)
  local bIsNotValid = leftNum == nil or totalNum == nil or totalNum == 0
  local processTextStr, processPercentStr
  if bIsNotValid then
    processTextStr = Module.ItemDetail.Config.Loc.ItemDetailContentBaseProcessUnlimited
    processPercentStr = 1
  else
    if leftNum == 0 then
      processTextStr = Module.ItemDetail.Config.Loc.readyBreak
    else
      processTextStr = string.format(Module.ItemDetail.Config.Loc.processText, leftNum, totalNum)
    end
    processPercentStr = leftNum / totalNum
  end
  processText:SetText(processTextStr)
  processItem:SetPercent(processPercentStr)
end

-- Original source @ItemDetailContentBase.lua, lines 76-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBase][string:PlayInAnim]
ItemDetailContentBase.PlayInAnim = function(self)
end

return ItemDetailContentBase
