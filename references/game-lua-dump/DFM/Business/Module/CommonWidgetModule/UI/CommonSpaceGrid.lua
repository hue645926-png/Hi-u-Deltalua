-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonSpaceGrid
-- Debug sources: @CommonSpaceGrid.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonSpaceGrid = {}

-- Original source @CommonSpaceGrid.lua, lines 9-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonSpaceGrid][string:Ctor]
CommonSpaceGrid.Ctor = function(self)
  self._wtImageArray = {}
  for i = 1, 4 do
    self._wtImageArray[i] = {}
    for j = 1, 4 do
      self._wtImageArray[i][j] = nil
    end
  end
  self._wtImageArray[1][1] = self:Wnd("Image_1", UIImage)
  self._wtImageArray[1][2] = self:Wnd("Image_2", UIImage)
  self._wtImageArray[1][3] = self:Wnd("Image_3", UIImage)
  self._wtImageArray[1][4] = self:Wnd("Image_4", UIImage)
  self._wtImageArray[2][1] = self:Wnd("Image_5", UIImage)
  self._wtImageArray[2][2] = self:Wnd("Image_6", UIImage)
  self._wtImageArray[2][3] = self:Wnd("Image_7", UIImage)
  self._wtImageArray[2][4] = self:Wnd("Image_8", UIImage)
  self._wtImageArray[3][1] = self:Wnd("Image_9", UIImage)
  self._wtImageArray[3][2] = self:Wnd("Image_10", UIImage)
  self._wtImageArray[3][3] = self:Wnd("Image_11", UIImage)
  self._wtImageArray[3][4] = self:Wnd("Image_12", UIImage)
  self._wtImageArray[4][1] = self:Wnd("Image_13", UIImage)
  self._wtImageArray[4][2] = self:Wnd("Image_14", UIImage)
  self._wtImageArray[4][3] = self:Wnd("Image_15", UIImage)
  self._wtImageArray[4][4] = self:Wnd("Image_16", UIImage)
  self:DarkGridAllGrid()
  self._length = 0
  self._width = 0
end

-- Original source @CommonSpaceGrid.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonSpaceGrid][string:OnInitExtraData]
CommonSpaceGrid.OnInitExtraData = function(self, length, width)
  self._length = length
  self._width = width
end

-- Original source @CommonSpaceGrid.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonSpaceGrid][string:OnOpen]
CommonSpaceGrid.OnOpen = function(self)
  self:LightGridBySize(self._length, self._width)
end

-- Original source @CommonSpaceGrid.lua, lines 55-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonSpaceGrid][string:LightGridBySize]
CommonSpaceGrid.LightGridBySize = function(self, length, width)
  self:DarkGridAllGrid()
  if length < 1 or width < 1 or 4 < length or 4 < width then
    return
  end
  for i = 1, length do
    for j = 1, width do
      if self.BP_HighLightColor and i < 4 and j < 4 and self._wtImageArray[i][j] ~= nil then
        self._wtImageArray[i][j]:SetColorAndOpacity(self.BP_HighLightColor)
      end
    end
  end
end

-- Original source @CommonSpaceGrid.lua, lines 77-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonSpaceGrid][string:DarkGridAllGrid]
CommonSpaceGrid.DarkGridAllGrid = function(self)
  for i = 1, 4 do
    for j = 1, 4 do
      if self.BP_DarkColor then
        self._wtImageArray[i][j]:SetColorAndOpacity(self.BP_DarkColor)
      end
    end
  end
end

return CommonSpaceGrid
