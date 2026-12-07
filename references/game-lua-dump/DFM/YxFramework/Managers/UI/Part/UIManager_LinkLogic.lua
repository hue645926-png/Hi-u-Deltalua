-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Part.UIManager_LinkLogic
-- Debug sources: @UIManager_LinkLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_LinkLogic = {}

-- Original source @UIManager_LinkLogic.lua, lines 36-41.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LinkLogic][string:Ctor]
UIManager_LinkLogic.Ctor = function(self)
  self._transitionHandle = nil
  self._mapUIID2TransitionHandle = {}
  self._mapLinkSubStage2Entered = {}
  self._bHidingLayersBelowPop = false
end

-- Original source @UIManager_LinkLogic.lua, lines 43-56.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LinkLogic][string:Destroy]
UIManager_LinkLogic.Destroy = function(self)
  if self._transitionHandle then
    Timer.CancelDelay(self._transitionHandle)
    self._transitionHandle = nil
  end
  if self._mapUIID2TransitionHandle and next(self._mapUIID2TransitionHandle) then
    for uiId, transitionHandle in pairs(self._mapUIID2TransitionHandle) do
      if transitionHandle then
        Timer.CancelDelay(transitionHandle)
      end
    end
  end
  self._mapUIID2TransitionHandle = {}
end

return UIManager_LinkLogic
