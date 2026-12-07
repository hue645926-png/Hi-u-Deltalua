-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemTypeWidget
-- Debug sources: @ItemTypeWidget.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemTypeWidget = {}

-- Original source @ItemTypeWidget.lua, lines 10-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemTypeWidget][string:Ctor]
ItemTypeWidget.Ctor = function(self)
  self.image = self:Wnd("wItemTypeImage", UIImage)
  self._imageForbid = self:Wnd("Image_364", UIImage)
  self._bSelect = false
  self._childHandle = nil
  self._clickCallback = nil
end

-- Original source @ItemTypeWidget.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemTypeWidget][string:OnInitExtraData]
ItemTypeWidget.OnInitExtraData = function(self)
end

-- Original source @ItemTypeWidget.lua, lines 24-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemTypeWidget][string:SetSelectState]
ItemTypeWidget.SetSelectState = function(self, state)
  self:BpSetSelectState(state)
  self._bSelect = state
  if state == false then
    self._childHandle = nil
  end
end

-- Original source @ItemTypeWidget.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemTypeWidget][string:GetSelectState]
ItemTypeWidget.GetSelectState = function(self)
  return self._bSelect
end

-- Original source @ItemTypeWidget.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemTypeWidget][string:GetChildHandle]
ItemTypeWidget.GetChildHandle = function(self)
  return self._childHandle
end

-- Original source @ItemTypeWidget.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemTypeWidget][string:SetChildHandle]
ItemTypeWidget.SetChildHandle = function(self, childHandle)
  self._childHandle = childHandle
end

-- Original source @ItemTypeWidget.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemTypeWidget][string:SetCallback]
ItemTypeWidget.SetCallback = function(self, callback)
  self._clickCallback = callback
end

-- Original source @ItemTypeWidget.lua, lines 48-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemTypeWidget][string:SetImage]
ItemTypeWidget.SetImage = function(self, imageNormal, imageClicked)
  imageClicked = setdefault(imageClicked, imageNormal)
  if type(imageNormal) ~= "string" then
    imageNormal = FLuaHelper.SoftObjectPtrToString(imageNormal)
  end
  if type(imageClicked) ~= "string" then
    imageClicked = FLuaHelper.SoftObjectPtrToString(imageClicked)
  end
  self.image:AsyncSetImagePath(imageNormal)
  local softPath1 = FSoftObjectPath()
  softPath1:SetPath(imageNormal)
  local softPath2 = FSoftObjectPath()
  softPath2:SetPath(imageClicked)
  self:BpSetRefImage(softPath1, softPath2)
end

-- Original source @ItemTypeWidget.lua, lines 67-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemTypeWidget][string:SetImageByPath]
ItemTypeWidget.SetImageByPath = function(self, imagePath)
  self.image:AsyncSetImagePath(imagePath)
  if self._imageForbid then
    self._imageForbid:Visible()
  end
end

-- Original source @ItemTypeWidget.lua, lines 75-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemTypeWidget][string:_OnBtnTipsClicked]
ItemTypeWidget.OnBtnTipsClicked = function(self)
  if self._clickCallback then
    safecall(self._clickCallback, self)
  end
  return {}
end

-- Original source @ItemTypeWidget.lua, lines 82-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemTypeWidget][string:OnClicked]
ItemTypeWidget.OnClicked = function(self)
  if self._clickCallback then
    safecall(self._clickCallback, self)
  end
end

return ItemTypeWidget
