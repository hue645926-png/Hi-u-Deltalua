-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIManager_LayerLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_LayerLogic = {}

-- Original source @UIManager_LayerLogic.lua, lines 152-157.
-- First live path: PRIMARY.debug.registry[number:144]
UIManager_LayerLogic.UIManager_LayerLogic = function(self, newSizeX, newSizeY)
  logwarning("[ 统一根节点RootUI Debug ]------------------------ ** RootUpdate - OnViewportResized **")
  if self._viewportPersistentRootUI and not hasdestroy(self._viewportPersistentRootUI) then
    self._viewportPersistentRootUI:ForceUpdateSafeZone()
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 159-164.
-- First live path: PRIMARY.debug.registry[number:146]
UIManager_LayerLogic.UIManager_LayerLogic__L159_164 = function(self)
  logwarning("[ 统一根节点RootUI Debug ]------------------------ ** RootUpdate - OnLuaSafeZoneChanged **")
  if self._viewportPersistentRootUI and not hasdestroy(self._viewportPersistentRootUI) then
    self._viewportPersistentRootUI:ForceUpdateSafeZone()
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 176-184.
-- First live path: PRIMARY.debug.registry[number:142]
UIManager_LayerLogic.UIManager_LayerLogic__L176_184 = function(self, viewportPersistentRootUI)
  logframe("UIManager:_OnPersistentRootFinished()", viewportPersistentRootUI)
  if isvalid(self._gpUIManagerIns) then
    self._viewportPersistentRootUI = viewportPersistentRootUI
    self._viewportPersistentRootUI:AddCloseCallBack(self._ClosePersistentFrameRootUI, self)
    self:_ActivatePersistentLayer()
  end
end

return UIManager_LayerLogic
