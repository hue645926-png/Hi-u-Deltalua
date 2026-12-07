-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Preset.PresetBuyItemView
-- Debug source: @PresetBuyItemView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Preset/PresetBuyItemView.lua
-- Native chunk: module_bytecode/000243_PresetBuyItemView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local RuntimeIconTool = require("DFM.StandaloneLua.BusinessTool.RuntimeIconTool")
local ShopHelperTool = require("DFM.StandaloneLua.BusinessTool.ShopHelperTool")
local PresetBuyItemView = ui("PresetBuyItemView")
local ArmedForceConfig = Module.ArmedForce.Config

function PresetBuyItemView:Ctor()
  self.bSelected = false
  self._wtImgQuality = self:Wnd("ItemView_Quality_Rectangle", UIWidgetBase):Wnd("LeftBottomAngle", UIImage)
  self._wtItemIcon = self:Wnd("ItemView_Image", UIWidgetBase):Wnd("ItemIcon", UIImage)
  self._wtBottomRightText = self:Wnd("ItemView_NumbText", UIWidgetBase):Wnd("BottomRightText", UITextBlock)
  self._wtMainSwitcher = self:Wnd("WidgetSwitcher_0", UIWidgetSwitcher)
  self._wtMultSelected = self:Wnd("ItemView_MultSelected", UIWidgetBase)
  self._wtSwitcher = self._wtMultSelected:Wnd("wtMainSwitcher", UIWidgetSwitcher)
  self._wtlockCanvas = self:Wnd("LockStatus", UIWidgetBase)
  self._wtunlockText = self._wtlockCanvas:Wnd("RichText", UITextBlock)
  self._wtBtnClick = self:Wnd("ButtonClick", UIButton)
  self._wtBtnClick:Event("OnClicked", self.OnBtnClick, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtPostItemMultiSelected, self.OnPostItemMultiSelected, self)
end

function PresetBuyItemView:OnOpen()
end

function PresetBuyItemView:OnPostItemMultiSelected(item)
  if item == self.item then
    local bItemMultiSelected = Module.CommonWidget:CheckItemMultiSelected(item)
    self:SetSelected(bItemMultiSelected)
  end
end

function PresetBuyItemView:SetSelected(bSelected)
  if bSelected then
    self._wtMainSwitcher:SetActiveWidgetIndex(1)
    self._wtSwitcher:SetActiveWidgetIndex(1)
  else
    self._wtSwitcher:SetActiveWidgetIndex(0)
    self._wtMainSwitcher:SetActiveWidgetIndex(0)
  end
  self.bSelected = bSelected
end

function PresetBuyItemView:SetSelfInteractive()
  self:SetCppValue("bHandleDoubleClick", false)
  self:SetCppValue("bHandleLongPress", false)
  self:SetCppValue("bHandleDrag", false)
end

function PresetBuyItemView:InitItem(item)
  self.item = item
  RuntimeIconTool.SetItemIcon(item, self._wtItemIcon)
  ItemBaseTool.SetQualityColor(self._wtImgQuality, item)
  self._wtBottomRightText:HitTestInvisible()
  local buyPrice = ShopHelperTool.GetShopBuyPriceRichTextByItem(item)
  self._wtBottomRightText:SetText(buyPrice)
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(item.id)
  if shopItem then
    if shopItem:GetIsUnlock() then
      self._wtlockCanvas:Collapsed()
    else
      self._wtunlockText:SetText(shopItem:GetUnlockLvText())
      self._wtlockCanvas:HitTestInvisible()
    end
  else
    self._wtlockCanvas:Collapsed()
  end
end

function PresetBuyItemView:OnBtnClick()
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(self.item.id)
  local bOnSell = Server.ShopServer:CheckItemIdIsOnSell(self.item.id)
  if bOnSell then
    if shopItem:GetIsUnlock() then
      if not self.item then
        logerror("A ItemView has been reset, but onclicked is still called. Find bug.")
        return
      end
      if Module.CommonWidget:IsInMultiSelectedMode() then
        local bCurrentMultiSelected = Module.CommonWidget:CheckItemMultiSelected(self.item)
        Module.CommonWidget:SetItemMultiSelected(self.item, not bCurrentMultiSelected, true)
      else
        Module.CommonWidget:SetItemMultiSelected(self.item, false)
      end
    else
      local unlockTipStr = string.format(Module.Shop.Config.Loc.NotUnlockTip, shopItem.item.name)
      Module.CommonTips:ShowSimpleTip(unlockTipStr)
    end
  else
    Module.CommonTips:ShowSimpleTip(ArmedForceConfig.Loc.ItemNotSoldInShop)
  end
end

return PresetBuyItemView
