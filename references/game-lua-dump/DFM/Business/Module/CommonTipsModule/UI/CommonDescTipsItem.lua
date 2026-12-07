-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.CommonDescTipsItem
-- Debug sources: @CommonDescTipsItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonDescTipsItem = {}

-- Original source @CommonDescTipsItem.lua, lines 10-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescTipsItem][string:Ctor]
CommonDescTipsItem.Ctor = function(self)
  self._wtTitle = self:Wnd("_wTtile", UITextBlock)
  self._wtDescRichText = self:Wnd("_wContentRichText", UITextBlock)
  self._wtMoneyRichText = self:Wnd("_wMoneyRichText", UITextBlock)
  self._wtBtnPanel = self:Wnd("_wBtnPanel", UIWidgetBase)
  self._wtBtnGoto = self:Wnd("WBP_CommonButtonV3S1", DFCommonButtonOnly)
  self._wtBtnGoto:Event("OnClicked", self._OnGotoBtnClick, self)
  self._wtBtnGoto2 = self:Wnd("WBP_CommonButtonV3S2", DFCommonButtonOnly)
  self._wtBtnGoto2:Event("OnClicked", self._OnGotoBtnClick, self)
  self._wtLineImg = self:Wnd("DFImage_Line", UIImage)
  self._wtItemBox = self:Wnd("WrapBox_97", UIWidgetBase)
  self._data = nil
  self._gotoCallback = nil
end

-- Original source @CommonDescTipsItem.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescTipsItem][string:OnInitExtraData]
CommonDescTipsItem.OnInitExtraData = function(self, data)
  self._data = data
end

-- Original source @CommonDescTipsItem.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescTipsItem][string:OnOpen]
CommonDescTipsItem.OnOpen = function(self)
  self:SetInfo(self._data)
end

-- Original source @CommonDescTipsItem.lua, lines 35-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescTipsItem][string:SetInfo]
CommonDescTipsItem.SetInfo = function(self, data)
  if data == nil then
    return
  end
  if data.title then
    self._wtTitle:SetText(data.title)
  end
  if data.descContent then
    self._wtDescRichText:SetText(data.descContent)
  end
  if data.moneyContent then
    self._wtMoneyRichText:SetText(data.moneyContent)
  end
  if data.btnText then
    self._wtBtnGoto:SetMainTitle(data.btnText)
    self._wtBtnGoto2:SetMainTitle(data.btnText)
  end
  if data.canGet then
    self._wtBtnGoto:Collapsed()
    self._wtBtnGoto2:Visible()
  else
    self._wtBtnGoto:Visible()
    self._wtBtnGoto2:Collapsed()
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtItemBox)
  if data.costList then
    for i = 1, 4 do
      if data.costList[i] then
        local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailNeedItem, self._wtItemBox, nil, data.costList[i])
        local itemIns = getfromweak(weakUIIns)
        if itemIns then
          itemIns:SetSizeBox(70, 70)
        end
      end
    end
  end
  self._gotoCallback = data.btnCallback
  self._wtTitle:SetVisibility(data.title == nil and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible)
  self._wtDescRichText:SetVisibility(data.descContent == nil and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible)
  self._wtMoneyRichText:SetVisibility(data.moneyContent == nil and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible)
  self._wtBtnPanel:SetVisibility(not data.showBtn and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @CommonDescTipsItem.lua, lines 81-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescTipsItem][string:_OnGotoBtnClick]
CommonDescTipsItem.OnGotoBtnClick = function(self)
  if self._gotoCallback then
    safecall(self._gotoCallback, self, self._data)
  end
end

-- Original source @CommonDescTipsItem.lua, lines 87-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescTipsItem][string:SetLineVisible]
CommonDescTipsItem.SetLineVisible = function(self, bVisible)
  if self._wtLineImg then
    self._wtLineImg:SetVisibility(bVisible and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
  end
end

return CommonDescTipsItem
