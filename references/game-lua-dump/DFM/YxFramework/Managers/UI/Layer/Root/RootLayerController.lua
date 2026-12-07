-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.Root.RootLayerController
-- Debug sources: @RootLayerController.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RootLayerController = {}

-- Original source @RootLayerController.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Root.RootLayerController][string:Ctor]
RootLayerController.Ctor = function(self, layerType)
  self._mapGameFlow2UIId = {}
end

-- Original source @RootLayerController.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Root.RootLayerController][string:Destroy]
RootLayerController.Destroy = function(self)
  self:Reset()
end

-- Original source @RootLayerController.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Root.RootLayerController][string:Reset]
RootLayerController.Reset = function(self)
  FeatureLayerControllerBase.Reset(self)
end

-- Original source @RootLayerController.lua, lines 22-49.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Root.RootLayerController][string:AddUI]
RootLayerController.AddUI = function(self, uiIns, ...)
  local curRootView = self:GetNewestUI()
  if curRootView then
    if curRootView.UINavID == uiIns.UINavID then
      logwarning("[LayerControll Debug] RootLayerController:AddUI 当前RootUI已打开过", uiIns)
      return uiIns
    else
      self:RemoveUI(curRootView)
    end
  end
  local zOrder = UILayer2ZOrder[self.layerType] + #self._layerUIList
  if uiIns.InitExtraData then
    trycall(uiIns.InitExtraData, uiIns, ...)
  end
  if not uiIns:IsInViewport() then
    Facade.UIManager:AddToFrameRoot(uiIns, zOrder, self.layerType)
  else
    uiIns:Show()
  end
  uiIns:SelfHitTestInvisible()
  self._layerUIList[#self._layerUIList + 1] = uiIns
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  self._mapGameFlow2UIId[gameFlowType] = uiIns.UINavID
  return uiIns
end

-- Original source @RootLayerController.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Root.RootLayerController][string:RemoveUI]
RootLayerController.RemoveUI = function(self, uiIns)
  Facade.UIManager:FinalCloseUI(uiIns)
end

-- Original source @RootLayerController.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Root.RootLayerController][string:InternalRemoveUI]
RootLayerController.InternalRemoveUI = function(self, uiIns)
  table.removebyvalue(self._layerUIList, uiIns)
end

-- Original source @RootLayerController.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Root.RootLayerController][string:TryGetUINavIDByGameFlowType]
RootLayerController.TryGetUINavIDByGameFlowType = function(self, gameFlowType)
  return self._mapGameFlow2UIId[gameFlowType]
end

return RootLayerController
