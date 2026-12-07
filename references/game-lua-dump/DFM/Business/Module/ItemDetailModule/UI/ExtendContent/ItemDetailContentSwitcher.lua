-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentSwitcher
-- Debug sources: @ItemDetailContentSwitcher.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentSwitcher = {}

-- Original source @ItemDetailContentSwitcher.lua, lines 11-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentSwitcher][string:Ctor]
ItemDetailContentSwitcher.Ctor = function(self)
  self._wtDrawBtn = self:Wnd("WBP_CommonMainTabLiveS3", CommonCheckDrawTab)
  self._wtDrawBtn:Event("OnClicked", self._OnDrawBtnClicked, self)
  self._wtDrawBtn:SetArrowTypeAndState(ECommonArrowType.SelectedDown, false)
  self.evtContentDrawStateChanged = LuaEvent:NewIns("ItemDetailView.evtContentDrawStateChanged", false)
  self._bDrawOpen = false
  self._openText = nil
  self._closeTxt = nil
end

-- Original source @ItemDetailContentSwitcher.lua, lines 22-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentSwitcher][string:UpdateDrawState]
ItemDetailContentSwitcher.UpdateDrawState = function(self, bDrawOpen, openText, closeText)
  self._openText = openText
  self._closeTxt = closeText
  self:OnDrawStateFresh(bDrawOpen)
end

-- Original source @ItemDetailContentSwitcher.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentSwitcher][string:_OnDrawBtnClicked]
ItemDetailContentSwitcher.OnDrawBtnClicked = function(self, bIsSelected)
  self:OnDrawStateFresh(not self._bDrawOpen)
end

-- Original source @ItemDetailContentSwitcher.lua, lines 32-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentSwitcher][string:OnDrawStateFresh]
ItemDetailContentSwitcher.OnDrawStateFresh = function(self, bDrawOpen)
  self._bDrawOpen = bDrawOpen
  if bDrawOpen then
    if self._openText then
      self._wtDrawBtn:SetTabTitle(self._openText)
    end
  elseif self._closeTxt then
    self._wtDrawBtn:SetTabTitle(self._closeTxt)
  end
  self.evtContentDrawStateChanged:Invoke(self._bDrawOpen)
end

-- Original source @ItemDetailContentSwitcher.lua, lines 49-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentSwitcher][string:OnInitExtraData]
ItemDetailContentSwitcher.OnInitExtraData = function(self, fOnDrawStateChanged, caller)
  if fOnDrawStateChanged then
    self:BindDrawStateChangedEvt(fOnDrawStateChanged, caller)
  end
end

-- Original source @ItemDetailContentSwitcher.lua, lines 55-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentSwitcher][string:OnClose]
ItemDetailContentSwitcher.OnClose = function(self)
  self._bDrawOpen = false
  self.evtContentDrawStateChanged:RemoveAllListener()
  self.evtContentDrawStateChanged:Release()
  self.evtContentDrawStateChanged = nil
end

-- Original source @ItemDetailContentSwitcher.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentSwitcher][string:BindDrawStateChangedEvt]
ItemDetailContentSwitcher.BindDrawStateChangedEvt = function(self, fOnDrawClose, caller)
  self.evtContentDrawStateChanged:Bind(fOnDrawClose, caller)
end

return ItemDetailContentSwitcher
