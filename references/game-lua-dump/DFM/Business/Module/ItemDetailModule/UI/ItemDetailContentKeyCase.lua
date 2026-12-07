-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCase
-- Debug sources: @ItemDetailContentKeyCase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentKeyCase = {}

-- Original source @ItemDetailContentKeyCase.lua, lines 15-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCase][string:Ctor]
ItemDetailContentKeyCase.Ctor = function(self)
  self._itemInfo = nil
  self._wtBagCapacityPanel = self:Wnd("Capacity", UIWidgetBase)
  self._wtBagCapacity = self._wtBagCapacityPanel:Wnd("wDesc", UITextBlock)
end

-- Original source @ItemDetailContentKeyCase.lua, lines 62-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCase][string:SetItem]
ItemDetailContentKeyCase.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetKeyCaseDetail()
end

-- Original source @ItemDetailContentKeyCase.lua, lines 68-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCase][string:_SetKeyCaseDetail]
ItemDetailContentKeyCase.SetKeyCaseDetail = function(self)
  local keyBoxCfgList = ItemConfigTool.GetKeyBoxCfgListId(self._itemInfo.id)
  if keyBoxCfgList[1] and keyBoxCfgList[1].DefaultSlotNum then
    self._wtBagCapacity:SetText(StringUtil.PluralTextFormat(Module.ItemDetail.Config.Loc.keySpaceCapacity2, {
      SlotNum = keyBoxCfgList[1].DefaultSlotNum
    }))
  end
end

-- Original source @ItemDetailContentKeyCase.lua, lines 179-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCase][string:SetBigTipsAlignWidget]
ItemDetailContentKeyCase.SetBigTipsAlignWidget = function(self, widget)
  self._alignWidget = widget
end

-- Original source @ItemDetailContentKeyCase.lua, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCase][string:PlayInAnim]
ItemDetailContentKeyCase.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.WBP_ContentKeyCase_in)
end

-- Original source @ItemDetailContentKeyCase.lua, lines 188-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCase][string:OnClose]
ItemDetailContentKeyCase.OnClose = function(self)
end

return ItemDetailContentKeyCase
