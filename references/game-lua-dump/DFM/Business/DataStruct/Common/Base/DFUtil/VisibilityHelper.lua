-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.DFUtil.VisibilityHelper
-- Debug source: @VisibilityHelper.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/DFUtil/VisibilityHelper.lua
-- Native chunk: module_bytecode/000027_VisibilityHelper.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local VisibilityHelper = {}

function VisibilityHelper.Create(owner)
  local obj = {}
  setmetatable(obj, {__index = VisibilityHelper})
  obj:Init(owner)
  return obj
end

function VisibilityHelper:Init(owner)
  self._visibilityModeMap = {}
  self.owner = owner
  
  function self.owner.SetWidgetVisibilityMode(owner, ...)
    self:SetWidgetVisibilityMode(...)
  end
  
  function self.owner.SetWidgetVisibility(owner, ...)
    self:SetWidgetVisibility(...)
  end
end

function VisibilityHelper:SetWidgetVisibilityMode(widget, mode, ...)
  local params = {
    widget,
    mode,
    ...
  }
  assert(#params % 2 == 0)
  for i = 1, #params, 2 do
    self._visibilityModeMap[params[i]] = params[i + 1]
  end
end

function VisibilityHelper:SetWidgetVisibility(widget, mode, ...)
  local params = {
    widget,
    mode,
    ...
  }
  assert(#params % 2 == 0)
  for i = 1, #params, 2 do
    local _w = params[i]
    local _m = params[i + 1]
    local visibility
    if type(_m) ~= "string" then
      visibility = _m and (self._visibilityModeMap[_w] or "SelfHitTestInvisible") or "Collapsed"
    else
      visibility = _m
    end
    visibility = ESlateVisibility[visibility]
    _w:SetVisibility(visibility)
  end
end

return VisibilityHelper
