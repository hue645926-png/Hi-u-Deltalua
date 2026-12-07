-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDecBtnComponent
-- Debug sources: @IVDecBtnComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVDecBtnComponent = {}

-- Original source @IVDecBtnComponent.lua, lines 16-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDecBtnComponent][string:Ctor]
IVDecBtnComponent.Ctor = function(self)
  self._wtDispensingBtn = self:Wnd("DispensingBtn", UIButton)
  self._wtDispensingBtn:Event("OnClicked", self._OnDispensingBtnClicked, self)
  self._wtDispensingBtn:Event("OnPressed", self._OnDispensingBtnPressed, self, true)
  self._wtDispensingBtn:Event("OnReleased", self._OnDispensingBtnReleased, self)
  self:SetDefaultVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._bLongPress = false
  self._autoTimerHandle = nil
end

-- Original source @IVDecBtnComponent.lua, lines 29-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDecBtnComponent][string:RefreshComponent]
IVDecBtnComponent.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
end

-- Original source @IVDecBtnComponent.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDecBtnComponent][string:BindDecBtnClickedCallback]
IVDecBtnComponent.BindDecBtnClickedCallback = function(self, fOnDecBtnClicked)
  self._fOnDecBtnClicked = fOnDecBtnClicked
end

-- Original source @IVDecBtnComponent.lua, lines 40-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDecBtnComponent][string:_OnDispensingBtnClicked]
IVDecBtnComponent.OnDispensingBtnClicked = function(self)
  if self._fOnDecBtnClicked then
    self._fOnDecBtnClicked()
  end
end

-- Original source @IVDecBtnComponent.lua, lines 46-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDecBtnComponent][string:_OnDispensingBtnPressed]
IVDecBtnComponent.OnDispensingBtnPressed = function(self)
  self._bLongPress = true
  if self._autoTimerHandle then
    self._autoTimerHandle:Release()
  end
  self._autoTimerHandle = Timer:NewIns(0.2, 0)
  self._autoTimerHandle:AddListener(self._OnDispensingBtnClicked, self)
  self._autoTimerHandle:Start()
end

-- Original source @IVDecBtnComponent.lua, lines 56-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDecBtnComponent][string:_OnDispensingBtnReleased]
IVDecBtnComponent.OnDispensingBtnReleased = function(self)
  if self._bLongPress then
    self._autoTimerHandle:Release()
    self._autoTimerHandle = nil
    self._bLongPress = false
  end
end

return IVDecBtnComponent
