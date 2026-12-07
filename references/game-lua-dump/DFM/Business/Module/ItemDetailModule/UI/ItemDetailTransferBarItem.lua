-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailTransferBarItem
-- Debug sources: @ItemDetailTransferBarItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailTransferBarItem = {}

-- Original source @ItemDetailTransferBarItem.lua, lines 10-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTransferBarItem][string:Ctor]
ItemDetailTransferBarItem.Ctor = function(self)
  self._wtButton = self:Wnd("DFButton_0", UIButton)
  self._wtButton:Event("OnClicked", self.OnItemClicked, self)
  self._wtIcon = self:Wnd("DFImage_64", UIImage)
  self._wtName = self:Wnd("DFTextBlock_78", UITextBlock)
  self._clickCallback = nil
  self._paramsDict = nil
  self._data = nil
end

-- Original source @ItemDetailTransferBarItem.lua, lines 36-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTransferBarItem][string:SetData]
ItemDetailTransferBarItem.SetData = function(self, data)
  if not data then
    logwarning("ItemDetailTransferBarItem:SetData data is nil")
    return
  end
  local cfg = data.transBtnType
  if cfg then
    self._clickCallback = cfg.fOnClick
    self._paramsDict = data.paramsDict
    self._data = data
    self._wtName:SetText(cfg.txt)
    self:Bp_SetImage(cfg.iconIdx)
  end
end

-- Original source @ItemDetailTransferBarItem.lua, lines 53-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTransferBarItem][string:OnItemClicked]
ItemDetailTransferBarItem.OnItemClicked = function(self)
  if self._clickCallback then
    self._clickCallback(self._data.item, self._paramsDict)
  end
end

-- Original source @ItemDetailTransferBarItem.lua, lines 59-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTransferBarItem][string:OnClose]
ItemDetailTransferBarItem.OnClose = function(self)
end

return ItemDetailTransferBarItem
