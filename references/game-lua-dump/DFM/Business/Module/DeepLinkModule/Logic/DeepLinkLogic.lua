-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic
-- Debug sources: @DeepLinkLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DeepLinkLogic = {}

-- Original source @DeepLinkLogic.lua, lines 17-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:OnInitModule]
DeepLinkLogic.OnInitModule = function()
  DeepLinkField = Module.DeepLink.Field
  if DeepLink and DeepLink.GetDeepLink then
    DeepLinkField._deepLinkMgr = DeepLink.GetDeepLink()
  end
  local deepLinkDelegate = DeepLinkLogic.GetDeepLinkDelegate()
  if deepLinkDelegate then
    loginfo("Register deep link handle")
    deepLinkDelegate:Add(DeepLinkLogic.OnDeepLinkCallBack)
  end
  DeepLinkLogic.AddCallBackFunction(DeepLinkLogic.OpenUrlByMSDK)
end

-- Original source @DeepLinkLogic.lua, lines 36-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:OnDestroyModule]
DeepLinkLogic.OnDestroyModule = function()
  local deepLinkDelegate = DeepLinkLogic.GetDeepLinkDelegate()
  if deepLinkDelegate then
    deepLinkDelegate:Remove(DeepLinkLogic.OnDeepLinkCallBack)
  end
  DeepLinkLogic.ClearDeepLinkMap()
  if DeepLinkField then
    DeepLinkField._callBackTable = {}
  end
  if DeepLinkField and DeepLinkField._deepLinkMgr then
    DeepLinkField._deepLinkMgr = nil
  end
end

-- Original source @DeepLinkLogic.lua, lines 55-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:AddCallBackFunction]
DeepLinkLogic.AddCallBackFunction = function(callBack)
  if DeepLinkField and DeepLinkField._callBackTable then
    DeepLinkField._callBackTable[DeepLinkField._index] = callBack
    DeepLinkField._index = DeepLinkField._index + 1
    DeepLinkLogic.OnDeepLinkCallBack()
    return DeepLinkField._index - 1
  end
  return nil
end

-- Original source @DeepLinkLogic.lua, lines 66-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:RemoveCallBackFunction]
DeepLinkLogic.RemoveCallBackFunction = function(handle)
  if DeepLinkField and DeepLinkField._callBackTable then
    DeepLinkField._callBackTable[handle] = nil
  end
end

-- Original source @DeepLinkLogic.lua, lines 94-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:GetDeepLinkMap]
DeepLinkLogic.GetDeepLinkMap = function()
  if DeepLinkField and DeepLinkField._deepLinkMgr then
    return DeepLinkField._deepLinkMgr.DeepLinkMap
  end
  return nil
end

-- Original source @DeepLinkLogic.lua, lines 102-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:GetLastDeepLinkUrl]
DeepLinkLogic.GetLastDeepLinkUrl = function()
  if DeepLink then
    return DeepLink.GetLastDeepLinkUrl()
  end
  return ""
end

-- Original source @DeepLinkLogic.lua, lines 110-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:ClearDeepLinkMap]
DeepLinkLogic.ClearDeepLinkMap = function()
  local deepLinkMap = DeepLinkLogic.GetDeepLinkMap()
  if deepLinkMap then
    deepLinkMap:Clear()
  end
end

-- Original source @DeepLinkLogic.lua, lines 119-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:OpenUrlByMSDK]
DeepLinkLogic.OpenUrlByMSDK = function(absoluteUrl)
  loginfo("absoluteUrl is " .. absoluteUrl)
  local params = DeepLinkLogic.GetURLParams(absoluteUrl)
  if params and params[1] == "1" and params[2] then
    local jumpURL = DeepLinkLogic.DecodeURL(params[2])
    loginfo("jumpURL is " .. jumpURL)
    Module.GCloudSDK:OpenUrl(jumpURL, 3, false, true, "", false)
    return true
  end
end

-- Original source @DeepLinkLogic.lua, lines 132-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:GetDeepLinkDelegate]
DeepLinkLogic.GetDeepLinkDelegate = function()
  if DeepLinkField and DeepLinkField._deepLinkMgr then
    return DeepLinkField._deepLinkMgr.OnDeepLinkDelegate
  end
  return nil
end

-- Original source @DeepLinkLogic.lua, lines 142-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:GetURLParams]
DeepLinkLogic.GetURLParams = function(url)
  local start_index, end_index = url:find("?gamedata=JUMPOPEx_")
  if start_index and end_index then
    local paramstr = url:sub(end_index + 1)
    loginfo("paramstr is " .. paramstr)
    return DeepLinkLogic.Split(paramstr, "_")
  end
  return nil
end

-- Original source @DeepLinkLogic.lua, lines 155-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:Split]
DeepLinkLogic.Split = function(str, reps)
  local resultStrList = {}
  string.gsub(str, "[^" .. reps .. "]+", function(w)
    table.insert(resultStrList, w)
  end)
  return resultStrList
end

-- Original source @DeepLinkLogic.lua, lines 166-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:DecodeURL]
DeepLinkLogic.DecodeURL = function(url)
  url = string.gsub(url, "%%(%x%x)", function(h)
    return string.char(tonumber(h, 16))
  end)
  return url
end

-- Original source @DeepLinkLogic.lua, lines 174-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.Logic.DeepLinkLogic][string:EncodeURL]
DeepLinkLogic.EncodeURL = function(url)
  url = string.gsub(url, "([^%w%.%-_~ ])", function(c)
    return string.format("%%%02X", string.byte(c))
  end)
  return string.gsub(url, " ", "+")
end

return DeepLinkLogic
