-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.WeaponMaintainancePanel
-- Debug sources: @WeaponMaintainancePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponMaintainancePanel = {}

-- Original source @WeaponMaintainancePanel.lua, lines 13-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponMaintainancePanel][string:Ctor]
WeaponMaintainancePanel.Ctor = function(self)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows):BindCloseCallBack(fCallbackIns)
  self._wtOldItemDetailView = self:Wnd("_wOldItemView", ItemDetailView)
  self._wtNewItemDetailView = self:Wnd("_wNewItemView", ItemDetailView)
  self._wtMaintainanceBtn = self:Wnd("_wMaintainanceBtn", CommonButton)
  self._wtMaintainanceBtn:BindClickEvent(self._OnRepairBtnClick, self)
  self._item = nil
end

-- Original source @WeaponMaintainancePanel.lua, lines 26-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponMaintainancePanel][string:OnInitExtraData]
WeaponMaintainancePanel.OnInitExtraData = function(self, maintainanceItem)
  self._item = maintainanceItem
  local weaponFeature = maintainanceItem:GetFeature(EFeatureType.Weapon)
  self._wtOldItemDetailView:SetPriceVisible(true)
  self._wtOldItemDetailView:SetItemBindBtnInVisible()
  self._wtOldItemDetailView:SetLabelMarkBtnVisible(false)
  self._wtOldItemDetailView:SetWeaponShowState(ItemDetailConfig.ETipsWeaponShowState.PoorNotShowDiff)
  self._wtOldItemDetailView:UpdateItem(maintainanceItem, false)
  local newItem = ItemBase:NewIns(maintainanceItem.id, 1, maintainanceItem.gid)
  local tPropinfo = clone(maintainanceItem:GetRawPropInfo())
  newItem:SetRawPropInfo(tPropinfo)
  weaponFeature = newItem:GetFeature(EFeatureType.Weapon)
  weaponFeature:SetIngnorePoorWeaponState(true)
  self._wtNewItemDetailView:SetPriceVisible(true)
  self._wtNewItemDetailView:SetItemBindBtnInVisible()
  self._wtNewItemDetailView:SetLabelMarkBtnVisible(false)
  self._wtNewItemDetailView:SetWeaponShowState(ItemDetailConfig.ETipsWeaponShowState.NormalShowDiff)
  self._wtNewItemDetailView:UpdateItem(newItem, false)
  self._wtNewItemDetailView:SetTitleDiffShow(true, true)
  local priceIconText = ECurrencyClientType2RichIconTxtV2[ECurrencyClientType.OnlyUnBind]
  local needNum = 0
  local poorWeaponCfg = PoorWeaponConfig[weaponFeature:GetPoorWeaponId()]
  if poorWeaponCfg then
    needNum = poorWeaponCfg.GunPrice
  else
    logwarning("PoorWeaponConfig is nil, poorWeaponId:", weaponFeature:GetPoorWeaponId())
  end
  local btnText = priceIconText .. string.format(ItemDetailConfig.Loc.maintainance, needNum)
  self._wtMaintainanceBtn:SetText(btnText)
  if self:IsMoneyEnough() then
    self._wtMaintainanceBtn:SetBtnStyle(0)
  else
    self._wtMaintainanceBtn:SetBtnStyle(1)
  end
end

-- Original source @WeaponMaintainancePanel.lua, lines 65-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponMaintainancePanel][string:_OnRepairBtnClick]
WeaponMaintainancePanel.OnRepairBtnClick = function(self)
  if self:IsMoneyEnough() then
    Server.InventoryServer:DoRepairItem(self._item)
    Facade.UIManager:CloseUI(self)
  else
    Module.CommonTips:ShowSimpleTip(ServerTipCode.MaintainanceFail)
  end
end

-- Original source @WeaponMaintainancePanel.lua, lines 74-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponMaintainancePanel][string:IsMoneyEnough]
WeaponMaintainancePanel.IsMoneyEnough = function(self)
  local curLeftMoney = Module.Currency:GetNumByItemId(ECurrencyItemId.UnBindBankNote)
  local needMoney = Server.ShopServer:GetShopBuyPriceById(self._item:GetFeature(EFeatureType.Weapon):GetPoorWeaponId())
  return curLeftMoney >= needMoney
end

-- Original source @WeaponMaintainancePanel.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponMaintainancePanel][string:_OnCloseBtnClicked]
WeaponMaintainancePanel.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

return WeaponMaintainancePanel
