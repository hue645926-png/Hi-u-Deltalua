-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic
-- Debug sources: @UIManager_NavigationLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_NavigationLogic = {}

-- Original source @UIManager_NavigationLogic.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:Ctor]
UIManager_NavigationLogic.Ctor = function(self)
  self:InitNavigationLogic()
  self._hNavigationChangedFocus = nil
  self._selectorID = nil
  self._selectorIns = nil
  self._selectorInsHandle = nil
end

-- Original source @UIManager_NavigationLogic.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:Destroy]
UIManager_NavigationLogic.Destroy = function(self)
  self:UninitNavigationLogic()
end

-- Original source @UIManager_NavigationLogic.lua, lines 26-38.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:InitNavigationLogic]
UIManager_NavigationLogic.InitNavigationLogic = function(self)
  local navMgr = UGPUINavigationManager.Get(GetGameInstance())
  if navMgr then
    self._hNavigationChangedFocus = navMgr.OnNavigationChangedFocusEvent:Add(self._OnNavigationChangedFocus, self)
    self:AddLuaEvent(self.Events.evtPopUIBeforeChange, self._OnPopViewBeforeChange, self)
    self:AddLuaEvent(self.Events.evtPopUIChanged, self._OnPopUIChanged, self)
    self:AddLuaEvent(self.Events.evtStackUIBeforeChange, self._OnStackViewBeforeChange, self)
    self:AddLuaEvent(self.Events.evtStackUIChanged, self._OnStackViewChange, self)
  end
end

-- Original source @UIManager_NavigationLogic.lua, lines 40-54.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:UninitNavigationLogic]
UIManager_NavigationLogic.UninitNavigationLogic = function(self)
  local navMgr = UGPUINavigationManager.Get(GetGameInstance())
  if navMgr and self._hNavigationChangedFocus then
    navMgr.OnNavigationChangedFocusEvent:Remove(self._hNavigationChangedFocus)
    self._hNavigationChangedFocus = nil
  end
  self:RemoveLuaEvent(self.Events.evtPopUIBeforeChange)
  self:RemoveLuaEvent(self.Events.evtPopUIChanged)
  self:RemoveLuaEvent(self.Events.evtStackUIBeforeChangePhase2)
  self:RemoveLuaEvent(self.Events.evtStackUIChanged)
end

-- Original source @UIManager_NavigationLogic.lua, lines 56-59.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:RegisterNavigationSelectorUI]
UIManager_NavigationLogic.RegisterNavigationSelectorUI = function(self, uiNavID)
  self._selectorID = uiNavID
end

-- Original source @UIManager_NavigationLogic.lua, lines 61-71.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:_CreateSelectorIns]
UIManager_NavigationLogic.CreateSelectorIns = function(self)
  self:_CloseSelectorIns()
  if self._selectorID then
    local function fFinishCallback(uiIns)
      self._selectorIns = uiIns
      
      self._selectorIns:Bind()
      self._selectorIns:HideSelector()
    end
    
    self._selectorInsHandle = self:AsyncCreateSubUI(self._selectorID, fFinishCallback)
  end
end

-- Original source @UIManager_NavigationLogic.lua, lines 73-82.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:_CloseSelectorIns]
UIManager_NavigationLogic.CloseSelectorIns = function(self)
  if self._selectorIns and not hasdestroy(self._selectorIns) then
    self._selectorIns:Unbind()
    self._selectorIns = nil
  end
  if self._selectorInsHandle then
    self:CloseUIByHandle(self._selectorInsHandle)
    self._selectorInsHandle = nil
  end
end

-- Original source @UIManager_NavigationLogic.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:ClearNavigationSelector]
UIManager_NavigationLogic.ClearNavigationSelector = function(self)
  self:_CloseSelectorIns()
end

-- Original source @UIManager_NavigationLogic.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:CreateNavigationSelector]
UIManager_NavigationLogic.CreateNavigationSelector = function(self)
  self:_CreateSelectorIns()
end

-- Original source @UIManager_NavigationLogic.lua, lines 100-118.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:RecoverUINavigation]
UIManager_NavigationLogic.RecoverUINavigation = function(self)
  local popController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
  local targetUI = popController:TryGetLastPopUIModal(true, true)
  if not targetUI then
    local stackUI = Facade.UIManager:GetCurrentStackUI()
    targetUI = getfromweak(stackUI)
  end
  if targetUI then
    local navMgr = UGPUINavigationManager.Get(GetGameInstance())
    if navMgr then
      return navMgr:RestoreFocus(targetUI, false)
    end
  end
  return false
end

-- Original source @UIManager_NavigationLogic.lua, lines 121-126.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:_OnStackViewBeforeChange]
UIManager_NavigationLogic.OnStackViewBeforeChange = function(self)
  local navMgr = UGPUINavigationManager.Get(GetGameInstance())
  if navMgr then
    navMgr:OnStackUIPreChange()
  end
end

-- Original source @UIManager_NavigationLogic.lua, lines 128-135.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:_OnStackViewChange]
UIManager_NavigationLogic.OnStackViewChange = function(self, operaViewId, operaAction)
  local navMgr = UGPUINavigationManager.Get(GetGameInstance())
  if navMgr then
    local stackUI = Facade.UIManager:GetCurrentStackUI()
    local targetUI = getfromweak(stackUI)
    navMgr:OnStackUIChange(targetUI)
  end
end

-- Original source @UIManager_NavigationLogic.lua, lines 137-152.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:_OnPopUIChanged]
UIManager_NavigationLogic.OnPopUIChanged = function(self, curLastPopIdx, bModal, bAdd)
  if self._bModalState then
    local popController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
    local targetUI = popController:TryGetLastPopUIModal(true, true)
    local stackUI = Facade.UIManager:GetCurrentStackUI()
    local targetStackUI = getfromweak(stackUI)
    if not iscppvalid(targetStackUI) then
      targetStackUI = nil
    end
    local navMgr = UGPUINavigationManager.Get(GetGameInstance())
    if navMgr then
      navMgr:OnPopUIChanged(targetUI, targetStackUI, bAdd)
    end
  end
end

-- Original source @UIManager_NavigationLogic.lua, lines 154-162.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_NavigationLogic][string:_OnPopViewBeforeChange]
UIManager_NavigationLogic.OnPopViewBeforeChange = function(self, curLastPopIdx, bModal)
  self._bModalState = bModal
  if self._bModalState then
    local navMgr = UGPUINavigationManager.Get(GetGameInstance())
    if navMgr then
      navMgr:OnPopUIPreChange()
    end
  end
end

return UIManager_NavigationLogic
