-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.Navigation.CommonNavigationSelector
-- Debug sources: @CommonNavigationSelector.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonNavigationSelector = {}

-- Original source @CommonNavigationSelector.lua, lines 13-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Navigation.CommonNavigationSelector][string:Ctor]
CommonNavigationSelector.Ctor = function(self)
  self._wtSelectorRoot = self:Wnd("SelectorRoot", UILightWidget)
  self:InjectLua()
  self._styleUIIns = {}
end

-- Original source @CommonNavigationSelector.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Navigation.CommonNavigationSelector][string:Imp_OnStyleChanged]
CommonNavigationSelector.Imp_OnStyleChanged = function(self, newStyle)
  self:_ChangeStyle(newStyle)
  if self._curStyleUIIns then
    self._curStyleUIIns:PlayStyleEffect()
  end
end

-- Original source @CommonNavigationSelector.lua, lines 27-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Navigation.CommonNavigationSelector][string:_ChangeStyle]
CommonNavigationSelector.ChangeStyle = function(self, newStyle)
  if self._curStyle ~= newStyle and newStyle then
    self._curStyle = newStyle
    if self._curStyleUIIns then
      self._curStyleUIIns:Hide()
      self._curStyleUIIns:ResetState()
      self._curStyleUIIns = nil
    end
    local foundIns = self._styleUIIns[newStyle]
    if foundIns then
      foundIns:Show()
      self._curStyleUIIns = foundIns
      return
    end
    local newId = CommonWidgetConfig.NavigationSelectorStyle[newStyle]
    if newId then
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, newId, self._wtSelectorRoot)
      local newIns = getfromweak(weakUIIns)
      UIUtil.SetWidgetToParent_Full(newIns, self._wtSelectorRoot)
      self._styleUIIns[newStyle] = newIns
      self._curStyleUIIns = newIns
    else
      logerror("CommonNavigationSelector:_ChangeStyle invalid style:", newStyle)
    end
  end
end

-- Original source @CommonNavigationSelector.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Navigation.CommonNavigationSelector][string:OnOpen]
CommonNavigationSelector.OnOpen = function(self)
  self:_ChangeStyle("Default")
end

-- Original source @CommonNavigationSelector.lua, lines 61-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Navigation.CommonNavigationSelector][string:OnClose]
CommonNavigationSelector.OnClose = function(self)
  self:Unbind()
  self._styleUIIns = {}
  self._curStyleUIIns = nil
  Facade.UIManager:RemoveSubUIByParent(self, self._wtSelectorRoot)
  Facade.UIManager:ClearSubUIByParent(self, self._wtSelectorRoot)
end

-- Original source @CommonNavigationSelector.lua, lines 72-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Navigation.CommonNavigationSelector][string:OnHide]
CommonNavigationSelector.OnHide = function(self)
end

return CommonNavigationSelector
