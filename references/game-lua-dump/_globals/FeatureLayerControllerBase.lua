-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @FeatureLayerControllerBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FeatureLayerControllerBase = {}

-- Original source @FeatureLayerControllerBase.lua, lines 10-15.
-- First live path: PRIMARY._G[string:FeatureLayerControllerBase][string:Ctor]
FeatureLayerControllerBase.FeatureLayerControllerBase_Ctor = function(self, layerType)
  self.layerType = layerType
  self._layerUIList = {}
end

-- Original source @FeatureLayerControllerBase.lua, lines 17-33.
-- First live path: PRIMARY._G[string:FeatureLayerControllerBase][string:_InternalResetLayerUIList]
FeatureLayerControllerBase.FeatureLayerControllerBase_InternalResetLayerUIList = function(self, layerUIList)
  local bImmediate = true
  local bLuaPendingKill = true
  if layerUIList and next(layerUIList) then
    local length = #layerUIList
    for i = -length, -1 do
      local order = -i
      local layerUI = layerUIList[order]
      if not hasdestroy(layerUI) then
        logframe("[ GameFlow Debug ] ******* Lua Clean All UI _InternalResetLayerUIList -------------", self._cname, " Reset FinalCloseUI", layerUI._cname)
        Facade.UIManager:FinalCloseUI(layerUI, bImmediate, bLuaPendingKill)
      else
        logwarning("[ GameFlow Debug ] ******* Lua Clean All UI _InternalResetLayerUIList -------------", self._cname, " Reset but ui hasdestroy", hasdestroy(layerUI))
      end
    end
  end
end

-- Original source @FeatureLayerControllerBase.lua, lines 35-39.
-- First live path: PRIMARY._G[string:FeatureLayerControllerBase][string:Reset]
FeatureLayerControllerBase.FeatureLayerControllerBase_Reset = function(self)
  local layerUIList = self._layerUIList
  self:_InternalResetLayerUIList(layerUIList)
  self._layerUIList = {}
end

-- Original source @FeatureLayerControllerBase.lua, lines 41-43.
-- First live path: PRIMARY._G[string:FeatureLayerControllerBase][string:Destroy]
FeatureLayerControllerBase.FeatureLayerControllerBase_Destroy = function(self)
  self:Reset()
end

-- Original source @FeatureLayerControllerBase.lua, lines 48-53.
-- First live path: PRIMARY._G[string:FeatureLayerControllerBase][string:AddUI]
FeatureLayerControllerBase.FeatureLayerControllerBase_AddUI = function(self, uiIns, ...)
  logerror("[ Virtual Function ] You Must Override This Function")
  self._layerUIList[#self._layerUIList + 1] = uiIns
  return uiIns
end

-- Original source @FeatureLayerControllerBase.lua, lines 56-59.
-- First live path: PRIMARY._G[string:FeatureLayerControllerBase][string:RemoveUI]
FeatureLayerControllerBase.FeatureLayerControllerBase_RemoveUI = function(self, uiIns)
  logerror("[ Virtual Function ] You Must Override This Function")
  Facade.UIManager:FinalCloseUI(uiIns)
end

-- Original source @FeatureLayerControllerBase.lua, lines 61-63.
-- First live path: PRIMARY._G[string:FeatureLayerControllerBase][string:InternalRemoveUI]
FeatureLayerControllerBase.FeatureLayerControllerBase_InternalRemoveUI = function(self, uiIns)
  table.removebyvalue(self._layerUIList, uiIns)
end

-- Original source @FeatureLayerControllerBase.lua, lines 67-70.
-- First live path: PRIMARY._G[string:FeatureLayerControllerBase][string:GetTopZOrder]
FeatureLayerControllerBase.FeatureLayerControllerBase_GetTopZOrder = function(self)
  local zOrder = UILayer2ZOrder[self.layerType] + #self._layerUIList
  return zOrder
end

-- Original source @FeatureLayerControllerBase.lua, lines 72-78.
-- First live path: PRIMARY._G[string:FeatureLayerControllerBase][string:GetNewestUI]
FeatureLayerControllerBase.FeatureLayerControllerBase_GetNewestUI = function(self)
  if self._layerUIList and next(self._layerUIList) then
    return self._layerUIList[#self._layerUIList]
  else
    return nil
  end
end

-- Original source @FeatureLayerControllerBase.lua, lines 81-98.
-- First live path: PRIMARY._G[string:FeatureLayerControllerBase][string:TryGetUIInsByNavID]
FeatureLayerControllerBase.FeatureLayerControllerBase_TryGetUIInsByNavID = function(self, uiNavId, bIncludeDeactive)
  bIncludeDeactive = setdefault(bIncludeDeactive, false)
  if self._layerUIList and next(self._layerUIList) then
    for idx, layerUI in ipairs(self._layerUIList) do
      if not hasdestroy(layerUI) and layerUI.UINavID == uiNavId then
        if bIncludeDeactive and not rawget(layerUI, "_is_enable_") then
          return layerUI
        elseif rawget(layerUI, "_is_enable_") then
          return layerUI
        end
      end
    end
  else
    return nil
  end
end

return FeatureLayerControllerBase
