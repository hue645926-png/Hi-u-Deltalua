-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.OneSDKLogic
-- Debug sources: @OneSDKLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OneSDKLogic = {}

-- Original source @OneSDKLogic.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.OneSDKLogic][string:RemoveListeners]
OneSDKLogic.RemoveListeners = function()
end

-- Original source @OneSDKLogic.lua, lines 20-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.OneSDKLogic][string:InitWhenLoginSuccess]
OneSDKLogic.InitWhenLoginSuccess = function()
  if PLATFORM_WINDOWS then
    _OneSDK:SetEnableHttpDns(true)
  else
    _OneSDK:SetEnableHttpDns(true)
  end
  local openId = Server.SDKInfoServer:GetOpenIdStr()
  this.SetOpenId(openId)
end

-- Original source @OneSDKLogic.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.OneSDKLogic][string:SetOpenId]
OneSDKLogic.SetOpenId = function(openId)
  return _OneSDK:SetOpenId(openId)
end

-- Original source @OneSDKLogic.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.OneSDKLogic][string:GetAddressByName]
OneSDKLogic.GetAddressByName = function(Domain)
  return _OneSDK:GetAddressByName(Domain)
end

return OneSDKLogic
