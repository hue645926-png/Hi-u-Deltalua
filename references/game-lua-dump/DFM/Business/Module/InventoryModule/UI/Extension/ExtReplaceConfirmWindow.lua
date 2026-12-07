-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindow
-- Debug sources: @ExtReplaceConfirmWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ExtReplaceConfirmWindow = {}

-- Original source @ExtReplaceConfirmWindow.lua, lines 21-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindow][string:Ctor]
ExtReplaceConfirmWindow.Ctor = function(self)
  self._srcExtItem = nil
  self._targetExtItem = nil
  self._wtMainTxt = self:Wnd("wtMainTxt", UIWidgetBase)
  self._wtMainWindow = self:Wnd("wtMainWindow", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCancelBtnClicked, self)
  self._wtMainWindow:BindCloseCallBack(fCallbackIns)
  self._wtMainWindow:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterCancelConfirm, {
    {
      btnText = Module.Inventory.Config.Loc.CancelText,
      fClickCallback = self._OnCancelBtnClicked,
      caller = self
    },
    {
      btnText = Module.Inventory.Config.Loc.ConfirmText,
      fClickCallback = self._OnConfirmBtnClicked,
      caller = self
    }
  })
  self._wtSourceItem = self:Wnd("wtSourceItem", ExtReplaceConfirmWindowItem)
  self._wtTargetItem = self:Wnd("wtTargetItem", ExtReplaceConfirmWindowItem)
end

-- Original source @ExtReplaceConfirmWindow.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindow][string:OnClose]
ExtReplaceConfirmWindow.OnClose = function(self)
end

-- Original source @ExtReplaceConfirmWindow.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindow][string:OnShow]
ExtReplaceConfirmWindow.OnShow = function(self)
  self:PlayAnimation(self.WBP_WarehouseExpansionReplaceTip_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @ExtReplaceConfirmWindow.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindow][string:OnInitExtraData]
ExtReplaceConfirmWindow.OnInitExtraData = function(self, srcItem, targetItem)
  self:Init(srcItem, targetItem)
end

-- Original source @ExtReplaceConfirmWindow.lua, lines 71-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindow][string:Init]
ExtReplaceConfirmWindow.Init = function(self, srcExtItem, targetExtItem)
  self._srcExtItem = srcExtItem
  self._targetExtItem = targetExtItem
  self._wtSourceItem:InitByExtItem(srcExtItem)
  self._wtTargetItem:InitByExtItem(targetExtItem)
end

-- Original source @ExtReplaceConfirmWindow.lua, lines 86-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindow][string:_OnConfirmBtnClicked]
ExtReplaceConfirmWindow.OnConfirmBtnClicked = function(self)
  local targetExtSlot = self._targetExtItem.InSlot
  ItemOperaTool.DoEquipExtItem(self._srcExtItem, targetExtSlot)
  Facade.UIManager:CloseUI(self)
end

-- Original source @ExtReplaceConfirmWindow.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindow][string:_OnCancelBtnClicked]
ExtReplaceConfirmWindow.OnCancelBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @ExtReplaceConfirmWindow.lua, lines 97-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindow][string:OnNavBack]
ExtReplaceConfirmWindow.OnNavBack = function(self)
  self:_OnCancelBtnClicked()
  return true
end

return ExtReplaceConfirmWindow
