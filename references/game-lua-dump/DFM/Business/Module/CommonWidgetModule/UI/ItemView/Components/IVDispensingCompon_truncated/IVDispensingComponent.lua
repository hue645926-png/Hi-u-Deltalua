-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>
-- Debug sources: @IVDispensingComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVDispensingCompon_truncated = {}

-- Original source @IVDispensingComponent.lua, lines 16-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>][string:Ctor]
IVDispensingCompon_truncated.Ctor = function(self)
  self._wtErrorCanvasPanel = self:Wnd("DFCanvasPanel_103", UIWidgetBase)
  self._wtDispensingBtn = self:Wnd("DispensingBtn", UIButton)
  self._wtDispensingBtn:Event("OnClicked", self._OnDispensingBtnClicked, self)
  self._wtDispensingBtn:Event("OnPressed", self._OnDispensingBtnPressed, self, true)
  self._wtDispensingBtn:Event("OnReleased", self._OnDispensingBtnReleased, self)
  self._wtNum = self:Wnd("DFTextBlock_73", UITextBlock)
  self:SetDefaultVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._bLongPress = false
  self._autoTimerHandle = nil
end

-- Original source @IVDispensingComponent.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>][string:RefreshComponent]
IVDispensingCompon_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
end

-- Original source @IVDispensingComponent.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>][string:BindDispensingBtnClickedCallback]
IVDispensingCompon_truncated.BindDispensingBtnClickedCallback = function(self, fOnDispensingBtnClicked)
  self._fOnDispensingBtnClicked = fOnDispensingBtnClicked
end

-- Original source @IVDispensingComponent.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>][string:SetNum]
IVDispensingCompon_truncated.SetNum = function(self, num)
  self._wtNum:SelfHitTestInvisible()
  self._wtNum:SetText(num)
end

-- Original source @IVDispensingComponent.lua, lines 46-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>][string:SetNumOnly]
IVDispensingCompon_truncated.SetNumOnly = function(self, num)
  if num and num ~= "" then
    self._wtNum:SelfHitTestInvisible()
    self._wtNum:SetText(num)
  else
    self._wtNum:Collapsed()
  end
end

-- Original source @IVDispensingComponent.lua, lines 55-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>][string:_OnDispensingBtnClicked]
IVDispensingCompon_truncated.OnDispensingBtnClicked = function(self)
  if self._fOnDispensingBtnClicked then
    self._fOnDispensingBtnClicked()
  end
end

-- Original source @IVDispensingComponent.lua, lines 61-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>][string:_OnDispensingBtnPressed]
IVDispensingCompon_truncated.OnDispensingBtnPressed = function(self)
  self._bLongPress = true
  if self._autoTimerHandle then
    self._autoTimerHandle:Release()
  end
  self._autoTimerHandle = Timer:NewIns(0.2, 0)
  self._autoTimerHandle:AddListener(self._OnDispensingBtnClicked, self)
  self._autoTimerHandle:Start()
end

-- Original source @IVDispensingComponent.lua, lines 71-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>][string:_OnDispensingBtnReleased]
IVDispensingCompon_truncated.OnDispensingBtnReleased = function(self)
  if self._bLongPress then
    self._autoTimerHandle:Release()
    self._autoTimerHandle = nil
    self._bLongPress = false
  end
end

-- Original source @IVDispensingComponent.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>][string:ShowErrorTips]
IVDispensingCompon_truncated.ShowErrorTips = function(self)
  self._wtErrorCanvasPanel:SelfHitTestInvisible()
end

-- Original source @IVDispensingComponent.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>][string:CloseErrorTips]
IVDispensingCompon_truncated.CloseErrorTips = function(self)
  self._wtErrorCanvasPanel:Collapsed()
end

-- Original source @IVDispensingComponent.lua, lines 87-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>][string:PlayFlashAni]
IVDispensingCompon_truncated.PlayFlashAni = function(self)
  if self.WBP_SlotCompDispensing_Flash then
    self:PlayAnimation(self.WBP_SlotCompDispensing_Flash, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @IVDispensingComponent.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDispensingCompon<truncated>][string:GetErrorCanvasPanel]
IVDispensingCompon_truncated.GetErrorCanvasPanel = function(self)
  return self._wtErrorCanvasPanel
end

return IVDispensingCompon_truncated
