-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailDescBtn
-- Debug sources: @ItemDetailDescBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailDescBtn = {}

-- Original source @ItemDetailDescBtn.lua, lines 12-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDescBtn][string:Ctor]
ItemDetailDescBtn.Ctor = function(self)
  self._dataList = nil
  self._alignWidget = nil
  self._name = ""
  self._subTitle = nil
  self._openCallback = nil
  self._wtText = self:Wnd("_wtText", UITextBlock)
  self._wtBtn = self:Wnd("_wtTipsBtn", UIButton)
  self._wtBtn:Event("OnClicked", self.OnBtnClicked, self)
end

-- Original source @ItemDetailDescBtn.lua, lines 24-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDescBtn][string:OnInitExtraData]
ItemDetailDescBtn.OnInitExtraData = function(self, dataList, name, subTitle, alignWidget)
  self._dataList = dataList
  self._alignWidget = alignWidget
  self:SetName(name, subTitle)
end

-- Original source @ItemDetailDescBtn.lua, lines 30-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDescBtn][string:OnBtnClicked]
ItemDetailDescBtn.OnBtnClicked = function(self)
  self:SetSelectState(true)
  local handle = Module.CommonTips:ShowDescriptionWindow(self, self._name, nil, self._dataList, self._alignWidget, self._subTitle)
  if handle == nil then
    return
  end
  if self._openCallback then
    safecall(self._openCallback)
  end
end

-- Original source @ItemDetailDescBtn.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDescBtn][string:SetDataList]
ItemDetailDescBtn.SetDataList = function(self, dataList)
  self._dataList = dataList
end

-- Original source @ItemDetailDescBtn.lua, lines 47-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDescBtn][string:SetName]
ItemDetailDescBtn.SetName = function(self, name, subTitle)
  self._name = name
  self._subTitle = subTitle
  if self._wtText then
    self._wtText:SetText(name)
  end
end

-- Original source @ItemDetailDescBtn.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDescBtn][string:SetAlignWidget]
ItemDetailDescBtn.SetAlignWidget = function(self, alignWidget)
  self._alignWidget = alignWidget
end

-- Original source @ItemDetailDescBtn.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDescBtn][string:SetOpenCallback]
ItemDetailDescBtn.SetOpenCallback = function(self, openCallback)
  self._openCallback = openCallback
end

return ItemDetailDescBtn
