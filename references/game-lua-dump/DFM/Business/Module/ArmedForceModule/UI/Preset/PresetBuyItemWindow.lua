-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Preset.PresetBuyItemWindow
-- Debug source: @PresetBuyItemWindow.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Preset/PresetBuyItemWindow.lua
-- Native chunk: module_bytecode/000244_PresetBuyItemWindow.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local PresetBuyItemWindow = ui("PresetBuyItemWindow")
local LogAnalysisTool = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.LogAnalysisTool")
local ShopHelperTool = require("DFM.StandaloneLua.BusinessTool.ShopHelperTool")
local PresetSvr = Server.PresetServer
local ArmedForceConfig = Module.ArmedForce.Config

function PresetBuyItemWindow:Ctor()
  self.bEnough = true
  self._preset = nil
  self._lackItems = {}
  self._mapCurrency2BuyPrice = {}
  self._wtBtnClose = self:Wnd("CloseBtn", UIButton)
  self._wtBtnClose:Event("OnClicked", self.OnCloseBtnClick, self)
  self._wtWrapBox = self:Wnd("WrapBox_0", UIWidgetBase)
  self._wtBtnBuyAndApply = self:Wnd("BuyAndApplyBtn", UIButton)
  self._wtBtnBuyAndApply:Event("OnClicked", self.OnBuyAndApplyBtnClick, self)
  self._wtBtnText = self._wtBtnBuyAndApply:Wnd("RichTextBlock_Common", UIWidgetBase)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtPostItemMultiSelected, self.OnPostItemMultiSelected, self)
  self:Wnd("G_Common_PopWindows_01", UIWidgetBase):Wnd("G_Common_PopWindows_Bg", UIWidgetBase):Wnd("Button_0", UIButton):Event("OnClicked", self.OnCloseBtnClick, self)
end

function PresetBuyItemWindow:OnOpen()
  self:RefreshView()
end

function PresetBuyItemWindow:OnClose()
  Module.CommonWidget:SetSelectedMode(false)
end

function PresetBuyItemWindow:OnInitExtraData(curPreset)
  self._presetId = curPreset.presetId
  self._preset = curPreset
  self._lackItems = self._preset:GetLackItems()
  Module.CommonWidget:SetSelectedMode(true)
end

function PresetBuyItemWindow:RefreshView()
  Facade.UIManager:ClearSubUIByParent(self, self._wtWrapBox)
  for _, item in ipairs(self._lackItems) do
    local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.PresetBuyItemView, self._wtWrapBox)
    local newItemWidget = getfromweak(weakUIIns)
    newItemWidget:InitItem(item)
    local shopItem = Server.ShopServer:GetPurchaseShopItemById(item.id)
    if shopItem then
      local bCanBuy = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, 1)
      Module.CommonWidget:SetItemMultiSelected(item, bCanBuy)
    else
      Module.CommonWidget:SetItemMultiSelected(item, false)
    end
  end
  self:_CalcCurrentTotalPrice()
end

function PresetBuyItemWindow:OnPostItemMultiSelected(item)
  self:_CalcCurrentTotalPrice()
end

function PresetBuyItemWindow:_CalcCurrentTotalPrice()
  print("PresetBuyItemWindow:_CalcCurrentTotalPrice")
  self._mapCurrency2BuyPrice = {}
  local selectItems = Module.CommonWidget:GetSelectedItems()
  for _, item in ipairs(selectItems) do
    local price, currencyClientType = Server.ShopServer:GetShopBuyPriceByItem(item)
    if not self._mapCurrency2BuyPrice[currencyClientType] then
      self._mapCurrency2BuyPrice[currencyClientType] = 0
    end
    self._mapCurrency2BuyPrice[currencyClientType] = self._mapCurrency2BuyPrice[currencyClientType] + price
  end
  self.bEnough = true
  for currencyClientType, price in pairs(self._mapCurrency2BuyPrice) do
    if price > Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType) then
      self.bEnough = false
    end
  end
  self:OnTotalPriceChanged()
end

function PresetBuyItemWindow:OnTotalPriceChanged()
  self:UpdateBtnText()
end

function PresetBuyItemWindow:UpdateBtnText()
  local finalRichStr = ""
  for currencyClientType, price in pairs(self._mapCurrency2BuyPrice) do
    local richPriceStr = ShopHelperTool.GetCurrencyRichTextByClientType(currencyClientType, price)
    finalRichStr = finalRichStr .. richPriceStr .. " "
  end
  self._wtBtnText:SetText(string.format(ArmedForceConfig.Loc.BuyAndApplyBtnText, finalRichStr))
end

function PresetBuyItemWindow:OnCloseBtnClick()
  Facade.UIManager:CloseUI(self)
  ArmedForceConfig.evtBuyLackItemWindowClosed:Invoke(false)
end

function PresetBuyItemWindow:OnBuyAndApplyBtnClick()
  if self.bEnough then
    local selectItems = Module.CommonWidget:GetSelectedItems()
    local buyItems = {}
    for _, item in ipairs(selectItems) do
      table.insert(buyItems, item)
    end
    PresetSvr:ApplyPreset(self._preset, buyItems)
    Facade.UIManager:CloseUI(self)
    ArmedForceConfig.evtBuyLackItemWindowClosed:Invoke(true)
  else
    local totalBankNoteCost = 0
    for currencyClientType, price in pairs(self._mapCurrency2BuyPrice) do
      if ShopHelperTool.CheckIsAllBankNote(currencyClientType) then
        totalBankNoteCost = totalBankNoteCost + price
      end
    end
    local needBankNoteNum = totalBankNoteCost - Server.InventoryServer:GetPlayerCurrencyNum(ECurrencyClientType.OnlyUnBind)
    if 0 < needBankNoteNum then
      local function OnBuyBankNoteFin()
        local selectItems = Module.CommonWidget:GetSelectedItems()
        
        local buyItems = {}
        for _, Item in ipairs(selectItems) do
          table.insert(buyItems, Item)
        end
        PresetSvr:ApplyPreset(self._preset, buyItems)
        Facade.UIManager:CloseUI(self)
        ArmedForceConfig.evtBuyLackItemWindowClosed:Invoke(true)
      end
      
      ShopHelperTool.ConfirmExchangeBankNote(needBankNoteNum, OnBuyBankNoteFin)
    else
      ShopHelperTool.ShowNotEnoughTipByCurrencyType(ECurrencyClientType.AimenGold)
    end
  end
end

return PresetBuyItemWindow
