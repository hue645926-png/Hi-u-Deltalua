-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopTypeIconView
-- Debug sources: @ShopTypeIconView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopTypeIconView = {}

-- Original source @ShopTypeIconView.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopTypeIconView][string:Ctor]
ShopTypeIconView.Ctor = function(self)
  self._wtImgTypeIcon = self:Wnd("wtImgTypeIcon", UIImage)
  self._wtTbTypeName = self:Wnd("wtTbTypeName", UITextBlock)
end

-- Original source @ShopTypeIconView.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopTypeIconView][string:OnClose]
ShopTypeIconView.OnClose = function(self)
  loginfo("ShopTypeIconView:OnClose")
end

-- Original source @ShopTypeIconView.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopTypeIconView][string:OnInitExtraData]
ShopTypeIconView.OnInitExtraData = function(self, typeID)
  self:RefreshByTypeID(typeID)
end

-- Original source @ShopTypeIconView.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopTypeIconView][string:RefreshByTypeID]
ShopTypeIconView.RefreshByTypeID = function(self, typeID)
  self:SetIconType(typeID)
  self._wtImgTypeIcon:SetColorAndOpacity(self.BP_normalColor)
end

-- Original source @ShopTypeIconView.lua, lines 28-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopTypeIconView][string:SetIconType]
ShopTypeIconView.SetIconType = function(self, typeID)
  local bArenaShop = Module.Shop.Field:GetShopType() == Server.ShopServer.ShopType.Arena
  local traderType = bArenaShop and Module.Shop.Config.tabTraderTypeArena or Module.Shop.Config.tabTraderType
  local typeInfo = traderType[typeID]
  if typeInfo then
    if typeInfo.TraderTypeIconPath then
      self._wtImgTypeIcon:AsyncSetImagePath(typeInfo.TraderTypeIconPath)
    end
    if typeInfo.TraderTypeName then
      self._wtTbTypeName:SetText(typeInfo.TraderTypeName)
      if self._wtTbTypeName.PlayAnim_ComputeTextBlock then
        self._wtTbTypeName:PlayAnim_ComputeTextBlock()
      end
    end
  end
end

return ShopTypeIconView
