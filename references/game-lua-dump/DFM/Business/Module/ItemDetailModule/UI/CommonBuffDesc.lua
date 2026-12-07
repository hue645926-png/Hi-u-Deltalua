-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.CommonBuffDesc
-- Debug sources: @CommonBuffDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBuffDesc = {}

-- Original source @CommonBuffDesc.lua, lines 8-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonBuffDesc][string:Ctor]
CommonBuffDesc.Ctor = function(self)
  self._wtTextDesc = self:Wnd("wTextDesc", UITextBlock)
  self._electricityPanel = self:Wnd("DFCanvasPanel_103", UIWidgetBase)
  self._electricityImg1 = self:Wnd("Image1", UIImage)
  self._electricityImg2 = self:Wnd("Image2", UIImage)
  self._electricityImg3 = self:Wnd("Image3", UIImage)
  self._electricityImg4 = self:Wnd("Image4", UIImage)
  self._electricityImgTab = {}
  table.insert(self._electricityImgTab, self._electricityImg1)
  table.insert(self._electricityImgTab, self._electricityImg2)
  table.insert(self._electricityImgTab, self._electricityImg3)
  table.insert(self._electricityImgTab, self._electricityImg4)
  self._electricityImgLeft = self:Wnd("Image5", UIImage)
  self._electricityImgDian = self:Wnd("DFImage_168", UIImage)
  self._buffDesc = ""
  self._bIsNotDebuff = false
  self._num = 0
end

-- Original source @CommonBuffDesc.lua, lines 31-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonBuffDesc][string:OnClose]
CommonBuffDesc.OnClose = function(self)
end

-- Original source @CommonBuffDesc.lua, lines 37-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonBuffDesc][string:OnInitExtraData]
CommonBuffDesc.OnInitExtraData = function(self, buffDesc, bIsNotDebuff, num)
  self._buffDesc = setdefault(buffDesc, "")
  self._bIsNotDebuff = setdefault(bIsNotDebuff, true)
  self._num = setdefault(num, 4)
  self:OnProcessUpdateUI()
end

-- Original source @CommonBuffDesc.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonBuffDesc][string:OnOpen]
CommonBuffDesc.OnOpen = function(self)
  self:OnProcessUpdateUI()
end

-- Original source @CommonBuffDesc.lua, lines 48-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonBuffDesc][string:OnProcessUpdateUI]
CommonBuffDesc.OnProcessUpdateUI = function(self)
  self:_InternalUpdateDescUI()
  self:_InternalUpdateElectricityPanelUI()
  self:_InternalUpdateElectricityImgTabUI()
end

-- Original source @CommonBuffDesc.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonBuffDesc][string:_InternalUpdateDescUI]
CommonBuffDesc.InternalUpdateDescUI = function(self)
  self._wtTextDesc:SetText(self._buffDesc)
end

-- Original source @CommonBuffDesc.lua, lines 58-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonBuffDesc][string:_InternalUpdateElectricityPanelUI]
CommonBuffDesc.InternalUpdateElectricityPanelUI = function(self)
  local bIsValid = self._num ~= 0
  if not bIsValid then
    self._electricityPanel:Collapsed()
    self._electricityImgDian:SelfHitTestInvisible()
    return
  end
  self._electricityPanel:SelfHitTestInvisible()
  self._electricityImgDian:Collapsed()
  local ImgIconPathLeft = ""
  local linerColor
  if self._num >= 4 then
    ImgIconPathLeft = Module.ItemDetail.Config.ArrowsFullValue
    if self._bIsNotDebuff then
      linerColor = Facade.ColorManager:GetLinerColor("LightPositive")
    else
      linerColor = Facade.ColorManager:GetLinerColor("LightNegative")
    end
  else
    ImgIconPathLeft = Module.ItemDetail.Config.ArrowsNormlValue
    linerColor = Facade.ColorManager:GetLinerColor("Basic_White(30%)")
  end
  self._electricityImgLeft:SetColorAndOpacity(linerColor)
  self._electricityImgLeft:AsyncSetImagePath(ImgIconPathLeft)
  if self._bIsNotDebuff then
    self._electricityImgLeft:SetRenderScale(FVector2D(1, 1))
  else
    self._electricityImgLeft:SetRenderScale(FVector2D(1, -1))
  end
end

-- Original source @CommonBuffDesc.lua, lines 94-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonBuffDesc][string:_InternalUpdateElectricityImgTabUI]
CommonBuffDesc.InternalUpdateElectricityImgTabUI = function(self)
  local bIsValid = self._num ~= 0 and not table.isempty(self._electricityImgTab)
  if not bIsValid then
    return
  end

  local function fUpdateImgTab(index, tabWidget)
    local bIsValidWidget = isvalid(tabWidget)
    if not bIsValidWidget then
      return
    end
    local linerColor
    local imgIconPath = Module.ItemDetail.Config.ElectricHasValue
    local bIsBasic = index > self._num
    if bIsBasic then
      linerColor = Facade.ColorManager:GetLinerColor("Basic_White")
      imgIconPath = Module.ItemDetail.Config.ElectricNotValue
    elseif self._bIsNotDebuff then
      linerColor = Facade.ColorManager:GetLinerColor("LightPositive")
    else
      linerColor = Facade.ColorManager:GetLinerColor("LightNegative")
    end
    tabWidget:SetColorAndOpacity(linerColor)
    tabWidget:AsyncSetImagePath(imgIconPath)
  end

  for k, widget in ipairs(self._electricityImgTab) do
    fUpdateImgTab(k, widget)
  end
end

return CommonBuffDesc
