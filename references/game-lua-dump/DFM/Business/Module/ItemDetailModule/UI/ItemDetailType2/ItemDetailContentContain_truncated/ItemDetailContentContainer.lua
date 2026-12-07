-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentContain<truncated>
-- Debug sources: @ItemDetailContentContainer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentContain_truncated = {}

-- Original source @ItemDetailContentContainer.lua, lines 17-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentContain<truncated>][string:Ctor]
ItemDetailContentContain_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._wtContainerSizeText = self:Wnd("wDesc", UITextBlock)
  self._wtStoreTypePanel = self:Wnd("wHelmetHearingDamageItem_1", UIWidgetBase)
  self._wtStoreTypeText = self:Wnd("wHearingDamageText_1", UITextBlock)
end

-- Original source @ItemDetailContentContainer.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentContain<truncated>][string:OnShow]
ItemDetailContentContain_truncated.OnShow = function(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailContentContainer.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentContain<truncated>][string:OnHide]
ItemDetailContentContain_truncated.OnHide = function(self)
end

-- Original source @ItemDetailContentContainer.lua, lines 44-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentContain<truncated>][string:SetItem]
ItemDetailContentContain_truncated.SetItem = function(self, item)
  self._itemInfo = item
  self:_SetContainerDetail()
end

-- Original source @ItemDetailContentContainer.lua, lines 50-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentContain<truncated>][string:_SetContainerDetail]
ItemDetailContentContain_truncated.SetContainerDetail = function(self)
  local extDesRow = ItemConfigTool.GetExtentionBoxDescRowById(self._itemInfo.id)
  if extDesRow then
    self._wtContainerSizeText:SetText(string.format("%d<customstyle color=\"C002\">(%dx%d)</>", extDesRow.GainPosLength * extDesRow.GainPosWidth, extDesRow.GainPosLength, extDesRow.GainPosWidth))
    local typeIconPaths, typeTipsTexts = ItemHelperTool.GetTypeIconAndTipsByExtItemId(self._itemInfo.id)
    if #typeIconPaths == 0 then
      self._wtStoreTypePanel:SetVisibility(ESlateVisibility.Collapsed)
    else
      local str = ""
      local isOne = true
      for _, name in ipairs(typeTipsTexts) do
        if isOne then
          str = name
          isOne = false
        else
          str = str .. string.format(", %s", name)
        end
      end
      self._wtStoreTypeText:SetText(str)
      self._wtStoreTypePanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  else
    logerror("ExtensionBoxDesc表格中传入的extItemId没有对应的配置，请检查")
  end
end

return ItemDetailContentContain_truncated
