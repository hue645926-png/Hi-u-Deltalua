-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActXYClubModule.OpActXYClubModule
-- Debug sources: @OpActXYClubModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActXYClubModule = {}

-- Original source @OpActXYClubModule.lua, lines 22-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXYClubModule.OpActXYClubModule][string:OnInitModule]
OpActXYClubModule.OnInitModule = function(self)
end

-- Original source @OpActXYClubModule.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXYClubModule.OpActXYClubModule][string:OnDestroyModule]
OpActXYClubModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @OpActXYClubModule.lua, lines 45-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXYClubModule.OpActXYClubModule][string:OnGameFlowChangeLeave]
OpActXYClubModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @OpActXYClubModule.lua, lines 64-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXYClubModule.OpActXYClubModule][string:OnLoadingLogin2Frontend]
OpActXYClubModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @OpActXYClubModule.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXYClubModule.OpActXYClubModule][string:ShowMainPanel]
OpActXYClubModule.ShowMainPanel = function(self, ...)
  return OpActXYClubLogic.ShowMainPanelProcess(...)
end

-- Original source @OpActXYClubModule.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXYClubModule.OpActXYClubModule][string:CloseMainPanel]
OpActXYClubModule.CloseMainPanel = function(self)
  return OpActXYClubLogic.CloseMainPanelProcess()
end

-- Original source @OpActXYClubModule.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXYClubModule.OpActXYClubModule][string:DoSomeThing]
OpActXYClubModule.DoSomeThing = function(self, ...)
  return OpActXYClubLogic.DoSomeThingProcess(...)
end

-- Original source @OpActXYClubModule.lua, lines 90-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXYClubModule.OpActXYClubModule][string:OpenXinYueClub]
OpActXYClubModule.OpenXinYueClub = function(self)
  local chType = "0"
  local appId = "0"
  if Server.SDKInfoServer:GetChannel() == 1 then
    chType = "2"
    appId = "wx39308a0a1bd83d22"
  elseif Server.SDKInfoServer:GetChannel() == 2 then
    chType = "1"
    appId = "1110543085"
  end
  local params = {
    gid = "1464",
    pid = "167",
    reg = "1",
    plat = tostring(Server.AccountServer:GetPlatIdType() - 100),
    ch = chType,
    area = "36",
    part = "36",
    openid = Server.SDKInfoServer:GetOpenIdStr(),
    appid = appId,
    role = Server.SDKInfoServer:GetOpenIdStr(),
    msdkt = Server.SDKInfoServer:GetToken(),
    t = tostring(os.time()),
    r = tostring(math.random(1000, 10000)),
    ava = Server.SDKInfoServer:GetPictureUrl(),
    nick = Server.SDKInfoServer:GetUserName(),
    channelid = Server.SDKInfoServer:GetConfigChannelId()
  }
  print(params)

  local function genCode()
    local paramsJson = Json.encode(params)
    print(paramsJson)
    local base64String = StringUtil.Base64Encode(paramsJson)
    local base64String = string.gsub(base64String, "+", "-")
    local base64String = string.gsub(base64String, "/", "_")
    local base64String = string.gsub(base64String, "=", "")
    local md5String = string.lower(LuaExtension.String2UpperMD5(base64String .. "Bui1tin#t@Clu8"))
    local signString = string.sub(md5String, 9, 24)
    local code = base64String .. signString
    return code
  end

  local url = string.format("https://api.xinyue.qq.com/builtin/dispatch?code=%s", genCode())
  logerror("OpenXinYueClub url:", url)
  Module.GCloudSDK:OpenUrl(url, 3, false, true, "", false)
end

return OpActXYClubModule
