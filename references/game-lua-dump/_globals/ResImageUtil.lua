-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ResImageUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ResImageUtil = {}

-- Original source @ResImageUtil.lua, lines 15-59.
-- First live path: PRIMARY._G[string:ResImageUtil][string:AsyncLoadImgObjByPath]
ResImageUtil.ResImageUtil_AsyncLoadImgObjByPath = function(imagePath, bAutoResize, fOnLoadFinishedCallback, loadCaller)
  if loadCaller.usingImagePath ~= nil and loadCaller.usingImagePath == imagePath and (imagePath == nil or loadCaller.loadingImagePath == imagePath) then
    return
  end
  bAutoResize = setdefault(bAutoResize, true)
  if imagePath == nil then
    logerror("ResImageUtil.AsyncLoadImgObjByPath: imagePath is nil, ", debug.traceback())
    return
  end
  if type(imagePath) ~= "string" then
    imagePath = imagePath.AssetPathName
  end
  local imageAssetCache = Facade.UIManager.stubUIImageRes:TryGetResByPath(imagePath)
  local fOnImageLoadFinished = CreateCallBack(function(loadCaller, mapPath2ResIns)
    if loadCaller.loadingImagePath ~= imagePath then
      logerror(">>>> xhz >>>> ResImageUtil.AsyncLoadImgObjByPath.fOnImageLoadFinished: Resource load error:", loadCaller.loadingImagePath, imagePath)
      return
    end
    if not mapPath2ResIns[imagePath] then
      logerror(">>>> xhz >>>> ResImageUtil.AsyncLoadImgObjByPath.fOnImageLoadFinished: Resource load failed:", loadCaller.loadingImagePath)
    end
    local _, imageAsset = next(mapPath2ResIns)
    if fOnLoadFinishedCallback then
      fOnLoadFinishedCallback(loadCaller, imageAsset, bAutoResize)
    end
    loadCaller.usingImagePath = imagePath
    loadCaller.loadingImagePath = nil
  end, loadCaller)
  loadCaller.loadingImagePath = imagePath
  if imageAssetCache == nil then
    return Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, imagePath, fOnImageLoadFinished)
  else
    local mapPath2ResIns = {
      [imagePath] = imageAssetCache
    }
    trycall(fOnImageLoadFinished, mapPath2ResIns)
  end
end

-- Original source @ResImageUtil.lua, lines 61-64.
-- First live path: PRIMARY._G[string:ResImageUtil][string:ClearLoadImgObjPath]
ResImageUtil.ResImageUtil_ClearLoadImgObjPath = function(loadCaller)
  loadCaller.usingImagePath = nil
  loadCaller.loadingImagePath = nil
end

-- Original source @ResImageUtil.lua, lines 66-78.
-- First live path: PRIMARY._G[string:ResImageUtil][string:AsyncLoadImgObjByID]
ResImageUtil.ResImageUtil_AsyncLoadImgObjByID = function(imageID, bAutoResize, fOnLoadFinishedCallback, loadCaller)
  local table = Facade.TableManager:GetTable(uiImageConfigTable)
  if table then
    local configRow = table[imageID]
    if configRow then
      local imagePath = configRow.Path
      if imagePath ~= "" then
        return ResImageUtil.AsyncLoadImgObjByPath(imagePath, bAutoResize, fOnLoadFinishedCallback, loadCaller)
      end
    end
  end
  return nil
end

-- Original source @ResImageUtil.lua, lines 80-92.
-- First live path: PRIMARY._G[string:ResImageUtil][string:GetImgPathByID]
ResImageUtil.ResImageUtil_GetImgPathByID = function(imageID)
  local table = Facade.TableManager:GetTable(uiImageConfigTable)
  if table then
    local configRow = table[imageID]
    if configRow then
      local imagePath = configRow.Path
      if imagePath ~= "" then
        return imagePath
      end
    end
  end
  return nil
end

-- Original source @ResImageUtil.lua, lines 94-115.
-- First live path: PRIMARY._G[string:ResImageUtil][string:StaticAsyncLoadImgObjByPath]
ResImageUtil.ResImageUtil_StaticAsyncLoadImgObjByPath = function(imagePath, bAutoResize, fOnLoadFinishedCallback, priority)
  bAutoResize = setdefault(bAutoResize, true)
  priority = setdefault(priority, 0)
  if imagePath == nil then
    logerror("ResImageUtil.StaticAsyncLoadImgObjByPath = ", imagePath)
    return
  end

  local function OnImageLoadFinished(mapPath2ResIns)
    local imageAsset
    if type(imagePath) == "string" then
      imageAsset = mapPath2ResIns[imagePath]
    else
      imageAsset = mapPath2ResIns[imagePath.AssetPathName]
    end
    if fOnLoadFinishedCallback then
      fOnLoadFinishedCallback(imageAsset, bAutoResize)
    end
  end

  return Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, imagePath, OnImageLoadFinished, nil, priority)
end

return ResImageUtil
