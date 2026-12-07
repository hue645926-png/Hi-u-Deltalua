-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailModelPanel
-- Debug sources: @ItemDetailModelPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailModelPanel = {}

-- Original source @ItemDetailModelPanel.lua, lines 11-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailModelPanel][string:Ctor]
ItemDetailModelPanel.Ctor = function(self)
  self._wtItemDetailViewImage = self:Wnd("_wtItemDetailViewImage", UIWidgetBase)
  self._wtModelImg = self._wtItemDetailViewImage:Wnd("_wtModelImg", UIImage)
  self._wtGoToBtn.Button_Common:Event("OnClicked", self._OnWeaponBtnClick, self)
  if DFHD_LUA == 1 then
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultSecondary)
  else
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.HideInfo)
  end
  Module.CommonBar:RegStackUITopBarTitle(self, Module.ItemDetail.Config.Loc.itemDetailTitle)
end

-- Original source @ItemDetailModelPanel.lua, lines 25-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailModelPanel][string:OnInitExtraData]
ItemDetailModelPanel.OnInitExtraData = function(self, itemStruct, bShowBtn)
  if itemStruct == nil then
    logerror(" ItemDetailModelPanel OnInitExtraData : itemStruct is nil ")
    return
  end
  self._itemStruct = itemStruct
  self._wtItemNameText:SetText(self._itemStruct.name)
  self._wtItemDescText:SetText(self._itemStruct.description)
  if bShowBtn then
    self._wtGoToBtn:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtGoToBtn:SetVisibility(ESlateVisibility.Visible)
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponCompWrapBox)
  local weaponFeature = self._itemStruct:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    local propInfo = self._itemStruct.rawPropInfo
    if propInfo then
      local components = propInfo.components
      for _, comp in pairs(components) do
        local info = {
          gid = comp.prop_data.gid,
          id = comp.prop_data.id,
          slot = comp.slot,
          num = comp.prop_data.num,
          propData = comp.prop_data
        }
        Facade.UIManager:AddSubUI(self, UIName2ID.ItemViewParts, self._wtWeaponCompWrapBox, nil, info)
      end
    end
  end
end

-- Original source @ItemDetailModelPanel.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailModelPanel][string:OnClose]
ItemDetailModelPanel.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtWeaponCompWrapBox)
end

-- Original source @ItemDetailModelPanel.lua, lines 63-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailModelPanel][string:OnOpen]
ItemDetailModelPanel.OnOpen = function(self)
  PartsDisplayTool.CreateSceneCaptureAndChangeDynamicMaterial(self._wtModelImg)
  PartsDisplayTool.RefreshPartsDisplayObj(self._itemStruct)
  local weaponFeature = self._itemStruct:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    self._wtGoToBtn:SetVisibility(ESlateVisibility.Visible)
    self._wtGoToBtn.RichTextBlock_Common:SetText(string.format(Module.ItemDetail.Config.Loc.defaultBtnStyle, Module.ItemDetail.Config.Loc.goToAssembly))
  else
    self._wtGoToBtn:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailModelPanel.lua, lines 76-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailModelPanel][string:_OnWeaponBtnClick]
ItemDetailModelPanel.OnWeaponBtnClick = function(self)
  local weaponFeature = self._itemStruct:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
    local uiParam = GunsmithUIParam.SetFromItemBase(self._itemStruct, ESlotGroup.Player)
    Module.Gunsmith:OpenGunsmithMainUI(uiParam)
  else
    Facade.UIManager:CloseUI(self)
  end
end

return ItemDetailModelPanel
