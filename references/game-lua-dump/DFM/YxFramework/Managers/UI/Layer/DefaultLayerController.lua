-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.DefaultLayerController
-- Debug sources: @DefaultLayerController.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DefaultLayerController = {}

-- Original source @DefaultLayerController.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.DefaultLayerController][string:Ctor]
DefaultLayerController.Ctor = function(self)
  self._mapLayer2UIList = {}
end

-- Original source @DefaultLayerController.lua, lines 18-32.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.DefaultLayerController][string:_InternalResetLayerUIList]
DefaultLayerController.InternalResetLayerUIList = function(self, layerUIList)
  local bImmediate = true
  local bLuaPendingKill = true
  if layerUIList and next(layerUIList) then
    local length = #layerUIList
    for i = -length, -1 do
      local order = -i
      local layerUI = layerUIList[order]
      if not hasdestroy(layerUI) then
        Facade.UIManager:FinalCloseUI(layerUI, bImmediate, bLuaPendingKill)
      end
    end
  end
end

-- Original source @DefaultLayerController.lua, lines 34-41.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.DefaultLayerController][string:Reset]
DefaultLayerController.Reset = function(self)
  local bImmediate = true
  for layerType, layerUIList in pairs(self._mapLayer2UIList) do
    self:_InternalResetLayerUIList(layerUIList)
  end
  self._mapLayer2UIList = {}
end

-- Original source @DefaultLayerController.lua, lines 46-71.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.DefaultLayerController][string:AddUIByLayerType]
DefaultLayerController.AddUIByLayerType = function(self, uiIns, layerType, ...)
  if layerType then
    local layerList = self:GetLayerList(layerType)
    layerList[#layerList + 1] = uiIns
    local uiNavId = uiIns.UINavID
    local uiSettings = UITable[uiNavId]
    local customZOrderOffset = uiSettings and uiSettings.ZOrderOffset or 0
    local zOrder = UILayer2ZOrder[layerType] + #layerList + customZOrderOffset
    if uiIns.InitExtraData then
      trycall(uiIns.InitExtraData, uiIns, ...)
    end
    if not uiIns:GetParent() and not uiIns:IsInViewport() then
      Facade.UIManager:AddToFrameRoot(uiIns, zOrder, layerType)
    else
      uiIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      uiIns:Show()
      Facade.UIManager:SetZOrderInFrameRoot(uiIns, zOrder)
      logframe("[ DefaultLayerController ] ==================  已经创建过的", uiIns.UINavID, zOrder)
    end
  end
  return uiIns
end

-- Original source @DefaultLayerController.lua, lines 74-80.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.DefaultLayerController][string:RemoveUIByLayerType]
DefaultLayerController.RemoveUIByLayerType = function(self, uiIns, layerType)
  local layerList = self:GetLayerList(layerType)
  table.removebyvalue(layerList, uiIns)
  self:CloseOrRecycle(uiIns, nil, layerType)
end

-- Original source @DefaultLayerController.lua, lines 83-90.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.DefaultLayerController][string:CloseOrRecycle]
DefaultLayerController.CloseOrRecycle = function(self, uiIns, bImmediate, layerType)
  Facade.UIManager:CloseUIObjectByIns(uiIns, bImmediate)
end

-- Original source @DefaultLayerController.lua, lines 92-95.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.DefaultLayerController][string:InternalRemoveUI]
DefaultLayerController.InternalRemoveUI = function(self, uiIns, layerType)
  local layerList = self:GetLayerList(layerType)
  table.removebyvalue(layerList, uiIns)
end

-- Original source @DefaultLayerController.lua, lines 100-104.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.DefaultLayerController][string:GetTopZOrder]
DefaultLayerController.GetTopZOrder = function(self, layerType)
  local layerList = self:GetLayerList(layerType)
  local zOrder = UILayer2ZOrder[layerType] + #layerList
  return zOrder
end

-- Original source @DefaultLayerController.lua, lines 106-112.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.DefaultLayerController][string:GetCurrentViewInLayer]
DefaultLayerController.GetCurrentViewInLayer = function(self, layerType)
  layerType = layerType or EUILayer.Stack
  local layerList = self:GetLayerList(layerType)
  if layerList then
    return layerList[#layerList]
  end
end

-- Original source @DefaultLayerController.lua, lines 114-120.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.DefaultLayerController][string:GetCurrentViewIdInLayer]
DefaultLayerController.GetCurrentViewIdInLayer = function(self, layerType)
  local curView = self:GetCurrentViewInLayer(layerType)
  if curView then
    return curView.UINavID
  end
  return nil
end

-- Original source @DefaultLayerController.lua, lines 156-169.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.DefaultLayerController][string:GetLayerList]
DefaultLayerController.GetLayerList = function(self, layerType)
  if not self._mapLayer2UIList[layerType] then
    self._mapLayer2UIList[layerType] = setmetatable({}, weakmeta)
  end
  return self._mapLayer2UIList[layerType]
end

-- Original source @DefaultLayerController.lua, lines 173-197.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.DefaultLayerController][string:TryGetUIInsByNavID]
DefaultLayerController.TryGetUIInsByNavID = function(self, uiNavId, bIncludeDeactive)
  bIncludeDeactive = setdefault(bIncludeDeactive, false)
  local uiSettings = UITable[uiNavId]
  if uiSettings then
    local layerType = uiSettings.UILayer
    if layerType then
      local layerUIList = self:GetLayerList(layerType)
      if layerUIList and next(layerUIList) then
        for idx, layerUI in ipairs(layerUIList) do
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
  end
end

return DefaultLayerController
