-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @BHDHelperTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BHDHelperTool = {}

-- Original source @BHDHelperTool.lua, lines 17-38.
-- First live path: PRIMARY._G[string:BHDHelperTool][string:GetLocalBHDClientVersion]
BHDHelperTool.BHDHelperTool_GetLocalBHDClientVersion = function(self)
  local bhdVersion = ""
  local path1 = FPaths.ProjectDir() .. "BlackHawkDown/version.json"
  if IsConsole() then
    path1 = UDFBHDHelper.GetDlcRootPath() .. "/version.json"
  end
  local path2 = "../../../../DFMSource/BlackHawkDown/version.json"
  local data1 = JsonConverter.Json2Table(path1)
  if data1 and data1.version then
    bhdVersion = tostring(data1.version)
    loginfo("【BHDHelper】bhdVersion = ", bhdVersion)
  end
  if bhdVersion == "" and _WITH_EDITOR == 1 then
    local data2 = JsonConverter.Json2Table(path2)
    if data2 and data2.version then
      bhdVersion = tostring(data2.version)
      loginfo("【BHDHelper】bhdVersion = ", bhdVersion)
    end
  end
  return bhdVersion
end

-- Original source @BHDHelperTool.lua, lines 40-65.
-- First live path: PRIMARY._G[string:BHDHelperTool][string:GetReleaseBHDPath]
BHDHelperTool.BHDHelperTool_GetReleaseBHDPath = function(self)
  if PLATFORM_WINDOWS then
    local bInstalled, dicID, downloadPath
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        bInstalled = Module.DFOnlineService:GetIsBHDDLCInstalled()
        downloadPath = Module.DFOnlineService:GetBHDDlcInstallDir()
      else
        bInstalled, dicID, downloadPath = Module.WeGameSDK:GetIsBHDDLCInstalled()
      end
    end
    if not bInstalled then
      logerror("LobbyBHDModule:LaunchUE5 WeGameSDK没有下载BHD DLC，请检查是否安装")
    end
    return downloadPath
  end
  if ConsoleDlc then
    return ConsoleDlc:GetDLCRoot(ConsoleDlc.BHDDlcName)
  end
  return nil
end

-- Original source @BHDHelperTool.lua, lines 67-80.
-- First live path: PRIMARY._G[string:BHDHelperTool][string:GetTestBHDPath]
BHDHelperTool.BHDHelperTool_GetTestBHDPath = function(self)
  local path = ""
  if _WITH_EDITOR == 1 then
    local rootDir = UBlueprintPathsLibrary.RootDir()
    if rootDir and string.find(rootDir, "DFMEditor") then
      path = "../../../../DFMSource/BlackHawkDown/"
    else
      path = FPaths.ProjectDir() .. "BlackHawkDown/"
    end
  else
    path = FPaths.ProjectDir() .. "BlackHawkDown/"
  end
  return path
end

return BHDHelperTool
