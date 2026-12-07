-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController
-- Debug sources: @BackRootLayerController.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BackRootLayerController = {}

-- Original source @BackRootLayerController.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController][string:Ctor]
BackRootLayerController.Ctor = function(self, layerType)
  self._mapStackUIId2BackRootInfo = {}
end

-- Original source @BackRootLayerController.lua, lines 24-25.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController][string:Destroy]
BackRootLayerController.Destroy = function(self)
end

-- Original source @BackRootLayerController.lua, lines 27-32.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController][string:Reset]
BackRootLayerController.Reset = function(self)
  FeatureLayerControllerBase.Reset(self)
  Facade.UIManager:SetEnableWorldRendering(true)
  self:_OnBackRootUIListChanged()
end

-- Original source @BackRootLayerController.lua, lines 34-42.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController][string:TryGetUIInsByNavID]
BackRootLayerController.TryGetUIInsByNavID = function(self, uiNavId, bIncludeDeactive)
  bIncludeDeactive = setdefault(bIncludeDeactive, false)
  local uiSettings = UITable[uiNavId]
  assertlog(uiSettings, "fail to find uisettings by uiNavId")
  local curBackRootView = self:GetNewestUI()
  if curBackRootView and curBackRootView.uiNavId == uiNavId then
    return curBackRootView
  end
end

-- Original source @BackRootLayerController.lua, lines 44-81.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController][string:AddUI]
BackRootLayerController.AddUI = function(self, uiIns, ...)
  local curBackRootView = self:GetNewestUI()
  if curBackRootView and not hasdestroy(curBackRootView) then
    if curBackRootView.UINavID == uiIns.UINavID then
      if uiIns.InitExtraData then
        trycall(uiIns.InitExtraData, uiIns, ...)
      end
      if not curBackRootView:IsInViewport() then
        local zOrder = UILayer2ZOrder[self.layerType] + #self._layerUIList - 1
        Facade.UIManager:AddToFrameRoot(curBackRootView, zOrder, self.layerType)
      else
        curBackRootView:FreshCurrentBG()
      end
      if curBackRootView ~= uiIns then
        local bLuaPendingKill = true
        Facade.UIManager:FinalCloseUI(uiIns, true, bLuaPendingKill)
      end
      self:_OnBackRootUIListChanged()
      return curBackRootView
    else
      self:RemoveUI(curBackRootView)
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
  self:_OnBackRootUIListChanged()
  return uiIns
end

-- Original source @BackRootLayerController.lua, lines 83-103.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController][string:_OnBackRootUIListChanged]
BackRootLayerController.OnBackRootUIListChanged = function(self)
  local curListLength = #self._layerUIList
  local uiIns = 0 < curListLength and self._layerUIList[curListLength] or nil
  if uiIns then
    local uiTokenID = uiIns.UITokenID
    local curLastBackRootUINavID = uiIns.UINavID
    if self._lastViewTokenID and self._lastViewTokenID == uiTokenID then
      loginfo("[Low Memory Log - EVT LayerControll Debug] BackRootLayerController evtBackRootUIChanged.Invoke !!! 复用 BackRootUI uiNavID", curLastBackRootUINavID, "curListLength", curListLength)
    else
      logwarning("[Low Memory Log - EVT LayerControll Debug] BackRootLayerController evtBackRootUIChanged.Invoke !!! 新创建 BackRootUI uiNavID", curLastBackRootUINavID, "curListLength", curListLength)
    end
    trycall(Facade.UIManager.Events.evtBackRootUIChanged.Invoke, Facade.UIManager.Events.evtBackRootUIChanged, curLastBackRootUINavID, curListLength)
    self._lastViewId = curLastBackRootUINavID
    self._lastViewTokenID = uiTokenID
  else
    logwarning("[Low Memory Log - EVT LayerControll Debug] BackRootLayerController evtBackRootUIChanged.Invoke !!! 当前BackRootUI全空 uiNavID", 0, "curListLength", curListLength)
    trycall(Facade.UIManager.Events.evtBackRootUIChanged.Invoke, Facade.UIManager.Events.evtBackRootUIChanged, 0, curListLength)
    self._lastViewId = nil
    self._lastViewTokenID = nil
  end
end

-- Original source @BackRootLayerController.lua, lines 105-109.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController][string:RemoveUI]
BackRootLayerController.RemoveUI = function(self, uiIns)
  self:CloseOrRecycle(uiIns)
  self:_OnBackRootUIListChanged()
end

-- Original source @BackRootLayerController.lua, lines 112-118.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController][string:CloseOrRecycle]
BackRootLayerController.CloseOrRecycle = function(self, uiIns)
  local uiIns, bRecycle = Facade.UIManager:CloseUIObjectByIns(uiIns)
end

-- Original source @BackRootLayerController.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController][string:InternalRemoveUI]
BackRootLayerController.InternalRemoveUI = function(self, uiIns)
  table.removebyvalue(self._layerUIList, uiIns)
end

return BackRootLayerController
