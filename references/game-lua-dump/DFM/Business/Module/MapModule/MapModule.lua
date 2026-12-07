-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MapModule.MapModule
-- Debug sources: @MapModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MapModule = {}

-- Original source @MapModule.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MapModule.MapModule][string:Ctor]
MapModule.Ctor = function(self)
  loginfo("MapModule:Ctor")
end

-- Original source @MapModule.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MapModule.MapModule][string:OnInitModule]
MapModule.OnInitModule = function(self)
  self:BindLevelLoadingEvent()
end

-- Original source @MapModule.lua, lines 19-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MapModule.MapModule][string:OnLoadModule]
MapModule.OnLoadModule = function(self)
end

-- Original source @MapModule.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MapModule.MapModule][string:OnDestroyModule]
MapModule.OnDestroyModule = function(self)
  self:DestroyMapHUD()
  self:UnBindLevelLoadingEvent()
end

-- Original source @MapModule.lua, lines 28-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MapModule.MapModule][string:OnGameFlowChangeLeave]
MapModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    self:DestroyMapHUD()
  end
end

-- Original source @MapModule.lua, lines 34-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MapModule.MapModule][string:ShowMapHUD]
MapModule.ShowMapHUD = function(self)
  local function loadMiniMapFinCall(uiIns)
    self._MiniMapPanel = uiIns
  end

  local function loadBigMapFinCall(uiIns)
    self._BigMapPanel = uiIns
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.MiniMapPanel, loadMiniMapFinCall)
  Facade.UIManager:AsyncShowUI(UIName2ID.BigMapPanel, loadBigMapFinCall)
end

-- Original source @MapModule.lua, lines 47-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MapModule.MapModule][string:DestroyMapHUD]
MapModule.DestroyMapHUD = function(self)
  if self._MiniMapPanel then
    Facade.UIManager:CloseUI(self._MiniMapPanel)
    self._MiniMapPanel = nil
  end
  if self._BigMapPanel then
    Facade.UIManager:CloseUI(self._BigMapPanel)
    self._BigMapPanel = nil
  end
end

-- Original source @MapModule.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MapModule.MapModule][string:BindLevelLoadingEvent]
MapModule.BindLevelLoadingEvent = function(self)
  UDFMGameLoadingManager.GetGameLoadingManager(GetWorld()).OnGameLoadingFinishedCallLuaSettlement:Add(self._OnLevelLoadingFinished, self)
end

-- Original source @MapModule.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MapModule.MapModule][string:UnBindLevelLoadingEvent]
MapModule.UnBindLevelLoadingEvent = function(self)
  UDFMGameLoadingManager.GetGameLoadingManager(GetWorld()).OnGameLoadingFinishedCallLuaSettlement:Remove(self._OnLevelLoadingFinished, self)
end

return MapModule
