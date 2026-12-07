-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.LoginRegisterLogic
-- Debug sources: @LoginRegisterLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LoginRegisterLogic = {}

-- Original source @LoginRegisterLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginRegisterLogic][string:_StartCreatePlayer]
LoginRegisterLogic.StartCreatePlayer = function()
  Module.Login.Config.Events.evtOnStartRegister:Invoke()
end

-- Original source @LoginRegisterLogic.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginRegisterLogic][string:ReqGetRandomName]
LoginRegisterLogic.ReqGetRandomName = function()
  Server.AccountServer:GetRandomName(this._RecvRandomName)
end

-- Original source @LoginRegisterLogic.lua, lines 24-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginRegisterLogic][string:_RecvRandomName]
LoginRegisterLogic.RecvRandomName = function(res)
  logerror("[LoginRegisterLogic][RecvRandomName] result and nickname", res.result, res.nick)
  if res.result and res.result == 0 then
    local randomName = res.nick
    Module.Login.Config.Events.evtGetRandomPlayerName:Invoke(randomName)
  else
    Module.Login.Config.Events.evtGetRandomPlayerName:Invoke("")
  end
end

-- Original source @LoginRegisterLogic.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginRegisterLogic][string:ReqCreatePlayer]
LoginRegisterLogic.ReqCreatePlayer = function(playerName)
  Server.AccountServer:ReqCreatePlayer(playerName, this._CreatePlayerRes)
end

-- Original source @LoginRegisterLogic.lua, lines 38-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginRegisterLogic][string:_CreatePlayerRes]
LoginRegisterLogic.CreatePlayerRes = function(res)
  logerror("[LoginRegisterLogic][CreatePlayerRes] result:", res.result)
  if res.result and res.result == 0 then
    local openId = Server.SDKInfoServer:GetOpenId()
    local nickName = res.game_nick or ""
    local playerAbilityScore = res.capability or 0
    local picUrl = res.pic_url or ""
    local areaId = res.area_id or ""
    Server.PropertyServer:SetAbilityScore(playerAbilityScore)
    Server.AccountServer:SetProfilePicUrl(picUrl or "")
    Server.AccountServer:SaveData(Server.SDKInfoServer:GetOpenId(), areaId)
    Server.SDKInfoServer:SetUserName(nickName)
    local key = Server.SDKInfoServer:GetSelectAddrKey()
    Server.SDKInfoServer:SaveServerAddr(key)
    Server.AccountServer:SetPlayerRegisterState(true)
    Module.Login.Config.Events.evtOnRegisterSuccess:Invoke()
  elseif res.result then
    if res.result == Err.AccountNickInvalid then
      Module.GCloudSDK:LuaReportLoginEvent({
        Login = "InvalidNickName"
      })
    end
    Module.Login.Config.Events.evtOnRegisterFail:Invoke(res)
  else
    logerror("[LoginRegisterLogic][CreatePlayerRes] result:", res.result)
  end
end

-- Original source @LoginRegisterLogic.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginRegisterLogic][string:ReqAccountUnicodeConf]
LoginRegisterLogic.ReqAccountUnicodeConf = function()
  Server.AccountServer:ReqAccountUnicodeConf(this._RecvUnicodeConf)
end

-- Original source @LoginRegisterLogic.lua, lines 68-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginRegisterLogic][string:_RecvUnicodeConf]
LoginRegisterLogic.RecvUnicodeConf = function(res)
  logerror("[LoginRegisterLogic][RecvUnicodeConf] result:", res.result)
  if res.result and res.result == 0 then
    Server.SDKInfoServer:SavePlayerNameConf(res)
    this.ReqGetRandomName()
  end
end

-- Original source @LoginRegisterLogic.lua, lines 77-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginRegisterLogic][string:CheckPlayerNameValid]
LoginRegisterLogic.CheckPlayerNameValid = function(name)
  if name == nil or name == "" then
    return ""
  end
  local config = Server.SDKInfoServer:GetPlayerNameConf()
  if config == nil then
    logwarning("LoginRegisterLogic CheckPlayerNameValid Error: No Config")
    this.ReqAccountUnicodeConf()
    return ""
  end
  local whiteList = config.white_list
  local blackList = config.black_list
  local max_char_num = config.max_char_num
  local default_char_num = config.default_char_num
  local count_chars = config.count_chars
  local totalLength = 0
  local validName = ""
  local errorType = 0
  for _, char in utf8.codes(tostring(name)) do
    local charLength = this._calculateCharLength(char, count_chars, default_char_num)
    if not this._isCharInWhiteList(char, whiteList) or this._isCharInBlackList(char, blackList) then
      errorType = 2
    else
      totalLength = totalLength + charLength
      if max_char_num >= totalLength then
        validName = validName .. utf8.char(char)
      end
    end
  end
  if max_char_num < totalLength then
    errorType = 1
  end
  return errorType, validName
end

-- Original source @LoginRegisterLogic.lua, lines 120-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginRegisterLogic][string:_isCharInWhiteList]
LoginRegisterLogic.isCharInWhiteList = function(unicode, whiteList)
  for _, range in ipairs(whiteList) do
    if unicode >= range.minRune and unicode <= range.maxRune then
      return true
    end
  end
  return false
end

-- Original source @LoginRegisterLogic.lua, lines 130-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginRegisterLogic][string:_isCharInBlackList]
LoginRegisterLogic.isCharInBlackList = function(unicode, blackList)
  for _, blackChar in ipairs(blackList) do
    if unicode == blackChar then
      return true
    end
  end
  return false
end

-- Original source @LoginRegisterLogic.lua, lines 140-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginRegisterLogic][string:_calculateCharLength]
LoginRegisterLogic.calculateCharLength = function(unicode, charCountList, defaultNum)
  for _, countItem in ipairs(charCountList) do
    if unicode >= countItem.minRune and unicode <= countItem.maxRune then
      return countItem.charNum
    end
  end
  return defaultNum
end

return LoginRegisterLogic
