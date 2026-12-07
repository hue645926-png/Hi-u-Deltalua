-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.GCloudSDKLogic
-- Debug sources: @GCloudSDKLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GCloudSDKLogic = {}

-- Original source @GCloudSDKLogic.lua, lines 12-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GCloudSDKLogic][string:UnloadWebBrowser]
GCloudSDKLogic.UnloadWebBrowser = function()
  if GameSdkMgrIns then
    loginfo("GCloudSDKLogic UnloadWebBrowser")
    GameSdkMgrIns:UnloadWebBrowser()
  end
end

-- Original source @GCloudSDKLogic.lua, lines 19-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GCloudSDKLogic][string:LoadWebBrowser]
GCloudSDKLogic.LoadWebBrowser = function()
  if GameSdkMgrIns then
    loginfo("GCloudSDKLogic LoadWebBrowser")
    GameSdkMgrIns:LoadWebBrowser()
  end
end

return GCloudSDKLogic
