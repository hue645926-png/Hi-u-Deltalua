-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.ConfirmItemsWindow
-- Debug sources: @ConfirmItemsWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ConfirmItemsWindow = {}

-- Original source @ConfirmItemsWindow.lua, lines 17-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmItemsWindow][string:Ctor]
ConfirmItemsWindow.Ctor = function(self)
  self._wtTbLabel = self:Wnd("wtTbLabel", UITextBlock)
  self._wtWbItemContainer = self:Wnd("wbItemContainer", UIWidgetBase)
  self._wtMainWindow = self:Wnd("wtMainWindow", CommonConfirmWindow)
end

-- Original source @ConfirmItemsWindow.lua, lines 30-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmItemsWindow][string:OnInitExtraData]
ConfirmItemsWindow.OnInitExtraData = function(self, text, onConfirm, onCancel, cancelText, confirmText, itemIdNumList, bNeedClose)
  bNeedClose = setdefault(bNeedClose, false)
  if text then
    self._wtTbLabel:SetText(text)
    self._wtTbLabel:SelfHitTestInvisible()
  end
  self:BindConfirmCallBack(onConfirm, bNeedClose)
  self:BindCancleCallBack(onCancel, bNeedClose)
  self._wtMainWindow:SetCancelText(cancelText)
  self._wtMainWindow:SetConfirmText(confirmText)
  if itemIdNumList then
    for _, costItemNumInfo in ipairs(itemIdNumList) do
      local newItem = ItemBase:New(costItemNumInfo.itemId, costItemNumInfo.num, nil, false)
      local weakUIIns, instanceId = Module.CommonWidget:CreateIVCommonItemTemplate(self, self._wtWbItemContainer, nil, nil)
      local itemView = getfromweak(weakUIIns)
      itemView:InitItem(newItem)
      itemView.Slot:SetPadding(FMargin(0, 0, 10, 0))
      itemView:SetVisibility(ESlateVisibility.HitTestInvisible)
    end
  else
  end
end

-- Original source @ConfirmItemsWindow.lua, lines 53-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmItemsWindow][string:BindConfirmCallBack]
ConfirmItemsWindow.BindConfirmCallBack = function(self, onConfirm, bNeedClose)
  local function confirmCallback()
    if onConfirm then
      onConfirm()
    end
    if bNeedClose then
      Facade.UIManager:CloseUI(self)
    end
  end

  self._wtMainWindow:BindConfirmCallBack(confirmCallback)
end

-- Original source @ConfirmItemsWindow.lua, lines 65-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmItemsWindow][string:BindCancleCallBack]
ConfirmItemsWindow.BindCancleCallBack = function(self, onCancel, bNeedClose)
  local function cancleCallback()
    if onCancel then
      onCancel()
    end
    if bNeedClose then
      Facade.UIManager:CloseUI(self)
    end
  end

  self._wtMainWindow:BindCancelCallBack(cancleCallback)
end

-- Original source @ConfirmItemsWindow.lua, lines 77-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmItemsWindow][string:OnOpen]
ConfirmItemsWindow.OnOpen = function(self)
end

-- Original source @ConfirmItemsWindow.lua, lines 80-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmItemsWindow][string:OnNavBack]
ConfirmItemsWindow.OnNavBack = function(self)
  Facade.UIManager:CloseUI(self)
  return true
end

return ConfirmItemsWindow
