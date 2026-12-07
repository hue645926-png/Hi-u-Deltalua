-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIImage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIImage = {}

-- Original source @UIImage.lua, lines 11-15.
-- First live path: PRIMARY._G[string:UIImage][string:Ctor]
UIImage.UIImage_Ctor = function(self)
  if UIImage.IconWaitingObj == nil then
    Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, SystemLoadObjPath.ICON_WAITING, self._OnDefaultImageResLoaded, self)
  end
end

-- Original source @UIImage.lua, lines 17-21.
-- First live path: PRIMARY._G[string:UIImage][string:_OnDefaultImageResLoaded]
UIImage.UIImage_OnDefaultImageResLoaded = function(self, mapPath2ResIns)
  local imageAsset
  imageAsset = mapPath2ResIns[SystemLoadObjPath.ICON_WAITING]
  UIImage.IconWaitingObj = imageAsset
end

-- Original source @UIImage.lua, lines 24-44.
-- First live path: PRIMARY._G[string:UIImage][string:StaticAsyncSetImagePath]
UIImage.UIImage_StaticAsyncSetImagePath = function(widget, imagePath, bAutoResize)
  bAutoResize = setdefault(bAutoResize, true)
  if widget == nil then
    logerror("ResImageUtil.StaticAsyncLoadImgObjByPath widget=nil ", debug.traceback())
    return
  end

  local function OnImageLoadFinished(imageAsset, bAutoResize)
    if imageAsset then
      local classname = LAI.GetObjectClassName(imageAsset)
      if classname == "PaperSprite" then
        widget:SetBrushFromAtlasInterface(imageAsset, false)
        if bAutoResize then
          widget:SetBrushSize(imageAsset.BakedSourceDimension)
        end
      else
        widget:SetBrushFromTexture(imageAsset, false)
      end
    end
  end

  return ResImageUtil.StaticAsyncLoadImgObjByPath(imagePath, bAutoResize, OnImageLoadFinished)
end

-- Original source @UIImage.lua, lines 47-49.
-- First live path: PRIMARY._G[string:UIImage][string:AsyncSetImagePath]
UIImage.UIImage_AsyncSetImagePath = function(self, imagePath, bAutoResize)
  return ResImageUtil.AsyncLoadImgObjByPath(imagePath, bAutoResize, self.SetImage, self)
end

-- Original source @UIImage.lua, lines 51-53.
-- First live path: PRIMARY._G[string:UIImage][string:AsyncSetImageID]
UIImage.UIImage_AsyncSetImageID = function(self, imageID, bAutoResize)
  return ResImageUtil.AsyncLoadImgObjByID(imageID, bAutoResize, self.SetImage, self)
end

-- Original source @UIImage.lua, lines 55-79.
-- First live path: PRIMARY._G[string:UIImage][string:SetImage]
UIImage.UIImage_SetImage = function(self, imageAsset, bAutoResize)
  if imageAsset then
    local classname = LAI.GetObjectClassName(imageAsset)
    if classname == "PaperSprite" then
      if self.SetBrushFromAtlasInterface == nil then
        logbox("UIImage:SetImage self.SetBrushFromAtlasInterface == nil ———— classname:", classname, "imageAsset:", imageAsset, debug.traceback())
        logerror("self.loadingImagePath", self.loadingImagePath)
      else
        self:SetBrushFromAtlasInterface(imageAsset, false)
      end
      bAutoResize = setdefault(bAutoResize, true)
      if bAutoResize and self.SetBrushSize ~= nil then
        self:SetBrushSize(imageAsset.BakedSourceDimension)
      end
    elseif classname == "Texture2D" then
      bAutoResize = setdefault(bAutoResize, false)
      self:SetBrushFromTexture(imageAsset, bAutoResize)
    else
      if isvalid(UIImage.IconWaitingObj) and LAI.GetObjectClassName(imageAsset) == "Texture2D" then
        self:SetBrushFromTexture(UIImage.IconWaitingObj, false)
      end
      logbox("UIImage:SetImage 请检查资源格式是否正确———— classname:", classname, "imageAsset:", imageAsset, debug.traceback())
    end
  end
end

return UIImage
