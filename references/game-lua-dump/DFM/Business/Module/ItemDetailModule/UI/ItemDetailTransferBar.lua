-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailTransferBar
-- Debug sources: @ItemDetailTransferBar.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailTransferBar = {}

-- Original source @ItemDetailTransferBar.lua, lines 10-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTransferBar][string:Ctor]
ItemDetailTransferBar.Ctor = function(self)
  self._wtItem_1 = self:Wnd("WBP_ItemDetail_TransferBarItem", UIWidgetBase)
  self._wtItem_2 = self:Wnd("WBP_ItemDetail_TransferBarItem_1", UIWidgetBase)
  self._wtItem_3 = self:Wnd("WBP_ItemDetail_TransferBarItem_2", UIWidgetBase)
  self._wtItem_4 = self:Wnd("WBP_ItemDetail_TransferBarItem_3", UIWidgetBase)
  self._wtItems = {
    self._wtItem_1,
    self._wtItem_2,
    self._wtItem_3,
    self._wtItem_4
  }
  self._showData = nil
end

-- Original source @ItemDetailTransferBar.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTransferBar][string:OnShowBegin]
ItemDetailTransferBar.OnShowBegin = function(self)
  self:UpdateContent()
end

-- Original source @ItemDetailTransferBar.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTransferBar][string:OnInitExtraData]
ItemDetailTransferBar.OnInitExtraData = function(self, showData)
  self._showData = showData
end

-- Original source @ItemDetailTransferBar.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTransferBar][string:UpdateData]
ItemDetailTransferBar.UpdateData = function(self, showData)
  self._showData = showData
  self:UpdateContent()
end

-- Original source @ItemDetailTransferBar.lua, lines 46-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTransferBar][string:UpdateContent]
ItemDetailTransferBar.UpdateContent = function(self)
  if not self._showData then
    logwarning("ItemDetailTransferBar:UpdateContent, show data is nil")
    return
  end
  if #self._showData == 0 then
    logwarning("ItemDetailTransferBar:UpdateContent, show data num is 0")
    return
  end
  local showNum = #self._showData
  for idx, item in ipairs(self._wtItems) do
    if idx > showNum then
      item:SetVisibility(ESlateVisibility.Collapsed)
    else
      item:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      local data = self._showData[idx]
      item:SetData(data)
    end
  end
end

-- Original source @ItemDetailTransferBar.lua, lines 70-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTransferBar][string:OnClose]
ItemDetailTransferBar.OnClose = function(self)
end

return ItemDetailTransferBar
