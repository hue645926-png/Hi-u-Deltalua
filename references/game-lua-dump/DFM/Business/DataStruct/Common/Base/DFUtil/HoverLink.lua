-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.DFUtil.HoverLink
-- Debug source: @HoverLink.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/DFUtil/HoverLink.lua
-- Native chunk: module_bytecode/000024_HoverLink.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local HoverLink = {}

function HoverLink.New(optCombinedCallback)
  local obj = setmetatable({}, {__index = HoverLink})
  obj:Init(optCombinedCallback)
  return obj
end

function HoverLink:Init(optCombinedCallback)
  self._combinedCallback = optCombinedCallback
  self._hoverCnt = 0
  self._namedHoverWidgetStates = {}
end

function HoverLink:GetState()
  if self._hoverCnt > 0 then
    return true
  end
  for widget, state in pairs(self._namedHoverWidgetStates) do
    if state then
      return true
    end
  end
  return false
end

function HoverLink:_IncHover(sourceWidget)
  local prevState = self:GetState()
  if sourceWidget then
    self._namedHoverWidgetStates[sourceWidget] = true
  else
    self._hoverCnt = self._hoverCnt + 1
  end
  if prevState ~= self:GetState() then
    self._combinedCallback(true, sourceWidget, self)
  end
end

function HoverLink:_DecHover(sourceWidget)
  local prevState = self:GetState()
  if sourceWidget then
    self._namedHoverWidgetStates[sourceWidget] = false
  else
    self._hoverCnt = self._hoverCnt - 1
  end
  if prevState ~= self:GetState() then
    self._combinedCallback(false, sourceWidget, self)
  end
end

function HoverLink:MakeHoverBinding(sourceWidget)
  return function()
    self:_IncHover(sourceWidget)
  end
end

function HoverLink:MakeUnhoverBinding(sourceWidget)
  return function()
    self:_DecHover(sourceWidget)
  end
end

function HoverLink:MakeToggleBinding(sourceWidget)
  return function(bToggle)
    if bToggle then
      self:_IncHover(sourceWidget)
    else
      self:_DecHover(sourceWidget)
    end
  end
end

return HoverLink
