-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.Logic.CommonVideoLogic
-- Debug sources: @CommonVideoLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonVideoLogic = {}

-- Original source @CommonVideoLogic.lua, lines 17-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonVideoLogic][string:CheckMeidaFileExist]
CommonVideoLogic.CheckMeidaFileExist = function(mediaUrl)
  local bIsShipping = UGameVersionUtils.IsShipping()
  local rootPath = ULuaSubsystem:Convert2PublicSavedPath()
  if IsHD() or IsInEditor() then
    if gameSDKManager then
      rootPath = gameSDKManager:GetSavedPath(bIsShipping, "")
    end
  elseif bIsShipping and gameSDKManager then
    rootPath = gameSDKManager:GetSavedPath(bIsShipping, "") .. "/"
  end
  logerror("[CommonVideoLogic] Movie root path:", rootPath)
  mediaUrl = CommonVideoLogic.GetCleanMediaPath(mediaUrl)
  local mediaPath = rootPath .. "Puffer/" .. mediaUrl
  if not IsInEditor() then
    mediaPath = string.gsub(mediaPath, ".bk2", ".bin")
    loginfo("[CheckMeidaFileExist]", mediaPath)
  end
  local ret = ULuaExtension.Ext_FileExists(mediaPath)
  if not ret then
    local version = UGameVersionUtils.GetVersion()
    local dolphinMediaPath = rootPath .. "Dolphin/" .. version .. "/Paks/" .. mediaUrl
    dolphinMediaPath = string.gsub(dolphinMediaPath, ".bk2", ".bin")
    loginfo("[CheckMeidaFileExist]", dolphinMediaPath)
    local dolphinRet = ULuaExtension.Ext_FileExists(dolphinMediaPath)
    if dolphinRet then
      return dolphinRet
    end
    mediaPath = UKismetSystemLibrary.GetProjectContentDirectory() .. mediaUrl
    if not IsInEditor() then
      mediaPath = string.gsub(mediaPath, ".bk2", ".bin")
      loginfo("[CheckMeidaFileExist]", mediaPath)
    end
    ret = ULuaExtension.Ext_FileExists(mediaPath)
  end
  return ret
end

-- Original source @CommonVideoLogic.lua, lines 67-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonVideoLogic][string:CheckDataValid]
CommonVideoLogic.CheckDataValid = function(videoConfigData, bCheckFile)
  local curConfigData = videoConfigData.MediaResList:Get(0)
  if not curConfigData then
    logerror("[CommonVideoLogic][CheckDataValid]", "Get Config Data Failed!")
    return false
  end
  if curConfigData.MediaUrl == "" then
    logwarning("[CommonVideoLogic][CheckDataValid]", "Target Default Video Url Is Empty!")
  end
  local videoUrl = curConfigData.MediaUrl
  if IsHD() and curConfigData.MediaUrl_HD ~= "" then
    videoUrl = curConfigData.MediaUrl_HD
  end
  if IsConsole() and curConfigData.MediaUrl_Console ~= "" then
    videoUrl = curConfigData.MediaUrl_Console
  end
  if videoUrl == "" then
    logerror("[CommonVideoLogic][CheckDataValid]", "Vedio Url Is Empty!", videoConfigRowName)
    return false
  end
  if (not IsHD() and videoConfigData.MediaDownloadType == EMediaDownloadType.EMDT_Web or IsHD() and videoConfigData.MediaDownloadType == EMediaDownloadType.EMDT_PC_Web or videoConfigData.MediaDownloadType == EMediaDownloadType.EMDT_Both_Web) and not IsConsole() then
    return true
  end
  if CommonVideoLogic.CheckMeidaFileExist(videoUrl) then
    return true
  end
  if IsHD() or IsInEditor() then
    logerror("[CommonVideoLogic][CheckDataValid] File Not Find!", videoUrl)
    return false
  end
  if bCheckFile == true then
    return false
  end
  return true
end

-- Original source @CommonVideoLogic.lua, lines 119-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonVideoLogic][string:GetCleanMediaPath]
CommonVideoLogic.GetCleanMediaPath = function(mediaUrl)
  if not string.starts_with(mediaUrl, "./") then
    return mediaUrl
  end
  if not IsInEditor() and string.ends_with(mediaUrl, ".bk2") then
    mediaUrl = string.gsub(mediaUrl, ".bk2", ".bin")
  end
  return mediaUrl:sub(3)
end

return CommonVideoLogic
