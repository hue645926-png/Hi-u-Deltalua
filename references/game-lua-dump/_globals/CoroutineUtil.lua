-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CoroutineUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CoroutineUtil = {}

-- Original source @CoroutineUtil.lua, lines 11-15.
-- First live path: PRIMARY._G[string:CoroutineUtil][string:SafeCoroutine]
CoroutineUtil.CoroutineUtil_SafeCoroutine = function(ins, func, ...)
  local handle = Facade.CoroutineManager:Create(func)
  handle:SetOwner(ins)
  return handle, handle:Resume(...)
end

-- Original source @CoroutineUtil.lua, lines 17-22.
-- First live path: PRIMARY._G[string:CoroutineUtil][string:YieldPlayAnim]
CoroutineUtil.CoroutineUtil_YieldPlayAnim = function(ui, animation, loopNum, mode)
  loopNum = setdefault(loopNum, 1)
  mode = setdefault(mode, EUMGSequencePlayMode.Forward)
  ui:PlayWidgetAnim(animation, loopNum, mode)
end

-- Original source @CoroutineUtil.lua, lines 24-37.
-- First live path: PRIMARY._G[string:CoroutineUtil][string:Delay]
CoroutineUtil.CoroutineUtil_Delay = function(time, ...)
  local handle = Facade.CoroutineManager:GetHandle()
  if not hasdestroy(handle) and handle:IsValid() then
    local function f(delta)
      if not hasdestroy(handle) and handle:IsValid() then
        return handle:Resume(delta)
      end
    end
    
    Timer.DelayCall(time, f)
    return handle:Yield(...)
  else
    assertlog(false)
  end
end

-- Original source @CoroutineUtil.lua, lines 40-87.
-- First live path: PRIMARY._G[string:CoroutineUtil][string:LoadAssetFromPath]
CoroutineUtil.CoroutineUtil_LoadAssetFromPath = function(Path, bCacheAsset)
  bCacheAsset = setdefault(bCacheAsset, false)
  if cacheAssets[Path] then
    return cacheAssets[Path]
  end
  local ObjectSoftPath = FSoftObjectPath()
  if type(Path) == "string" then
    if string.isempty(Path) then
      return
    end
    ObjectSoftPath:SetPath(Path)
  else
    local PathName = Path.AssetPathName
    if PathName then
      ObjectSoftPath:SetPath(Path.AssetPathName)
    else
      return
    end
  end
  local handle = Facade.CoroutineManager:GetHandle()
  if handle and handle:IsValid() then
    local function f()
      if handle:IsValid() then
        local Asset = ObjectSoftPath:ResolveObject()
        
        return handle:Resume(Asset)
      end
    end
    
    handle.StreamableHandle = ULuautils.RequestAsyncLoad(ObjectSoftPath, f)
    if bCacheAsset then
      cacheAssets[Path] = handle:Yield(handle.StreamableHandle)
      return cacheAssets[Path]
    else
      return handle:Yield(handle.StreamableHandle)
    end
  else
    logerror("slua loadobject: ", ObjectSoftPath.AssetPathName)
  end
end

-- Original source @CoroutineUtil.lua, lines 100-124.
-- First live path: PRIMARY._G[string:CoroutineUtil][string:Download]
CoroutineUtil.CoroutineUtil_Download = function(Url, SavePath, OnRequestProgress)
  local handle = Facade.CoroutineManager:GetHandle()
  if handle and handle:IsValid() then
    local DownloadProxy = URuntimeFilesDownloaderLibrary.CreateDownloader()
    
    local function f1(Result)
      if handle:IsValid() then
        return handle:Resume(Result)
      end
    end
    
    DownloadProxy.OnResult:Add(f1)
    if OnRequestProgress then
      DownloadProxy.OnProgress:Add(OnRequestProgress)
    end
    DownloadProxy:DownloadFile(Url, SavePath, 10485760)
    return handle:Yield(DownloadProxy)
  else
    assertlog(false)
  end
end

-- Original source @CoroutineUtil.lua, lines 127-159.
-- First live path: PRIMARY._G[string:CoroutineUtil][string:RequestUrl]
CoroutineUtil.CoroutineUtil_RequestUrl = function(Url, Content, OnRequestProgress)
  local handle = Facade.CoroutineManager:GetHandle()
  if handle and handle:IsValid() then
    local HttpModule = FHttpModule.Get()
    local NewHttpRequest = HttpModule:CreateRequest()
    handle.HttpBindDelegate = NewHttpRequest:OnProcessRequestComplete()
    handle.RequestProgressDelegate = NewHttpRequest:OnRequestProgress()
    
    local function f(HttpRequest, HttpResponse, bSucceeded)
      if handle:IsValid() then
        local bResponseCodeSucceeded = HttpResponse:IsResponseCodeOk()
        return handle:Resume(HttpRequest, HttpResponse, bResponseCodeSucceeded)
      end
    end
    
    handle.HttpBindDelegate:Bind(f)
    if OnRequestProgress then
      handle.RequestProgressDelegate:Bind(OnRequestProgress)
    end
    NewHttpRequest:SetURL(Url)
    if Content then
      NewHttpRequest:SetHeader("Content-Type", Content)
    end
    NewHttpRequest:SetVerb("Get")
    NewHttpRequest:ProcessRequest()
    return handle:Yield(NewHttpRequest)
  else
    assertlog(false)
  end
end

-- Original source @CoroutineUtil.lua, lines 161-178.
-- First live path: PRIMARY._G[string:CoroutineUtil][string:UnzipArchive]
CoroutineUtil.CoroutineUtil_UnzipArchive = function(ArchivePath, TargetPath, OnUnzipProgress)
  local handle = Facade.CoroutineManager:GetHandle()
  if handle and handle:IsValid() then
    local function f(bSuccess, NumberOfFilesUnzipped)
      if handle:IsValid() then
        return handle:Resume(bSuccess, NumberOfFilesUnzipped)
      end
    end
    
    local UZipLibrary = import("ZipLibrary")
    local UnZipper = UZipLibrary.UnzipArchiveSimple(ArchivePath, TargetPath)
    UnZipper.OnFilesUnzippedDynamicEvent:Add(f)
    UnZipper.OnFileUnzippedDynamicEvent:Add(OnUnzipProgress)
    return handle:Yield(UnZipper)
  else
    assertlog(false)
  end
end

return CoroutineUtil
