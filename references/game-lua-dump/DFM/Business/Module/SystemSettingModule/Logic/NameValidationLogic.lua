-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.NameValidationLogic
-- Debug sources: @NameValidationLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NameValidationLogic = {}

-- Original source @NameValidationLogic.lua, lines 8-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.NameValidationLogic][string:CheckPlayerNameValid]
NameValidationLogic.CheckPlayerNameValid = function(name)
  if name == nil or name == "" then
    logwarning("LoginRegisterLogic CheckPlayerNameValid Error: name empty or nil")
    return ""
  end
  local config = Server.SDKInfoServer:GetPlayerNameConf()
  if config == nil then
    logwarning("LoginRegisterLogic CheckPlayerNameValid Error: No Config")
    NameValidationLogic.ReqAccountUnicodeConf()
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
    local charLength = NameValidationLogic._calculateCharLength(char, count_chars, default_char_num)
    if not NameValidationLogic._isCharInWhiteList(char, whiteList) or NameValidationLogic._isCharInBlackList(char, blackList) then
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

-- Original source @NameValidationLogic.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.NameValidationLogic][string:ReqAccountUnicodeConf]
NameValidationLogic.ReqAccountUnicodeConf = function()
  if not Server.SDKInfoServer:GetPlayerNameConf() then
    Server.AccountServer:ReqAccountUnicodeConf(NameValidationLogic._RecvUnicodeConf)
  end
end

-- Original source @NameValidationLogic.lua, lines 57-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.NameValidationLogic][string:_RecvUnicodeConf]
NameValidationLogic.RecvUnicodeConf = function(res)
  logerror("[NameValidationLogic][RecvUnicodeConf] not error result:", res.result)
  if res.result and res.result == 0 then
    Server.SDKInfoServer:SavePlayerNameConf(res)
  end
end

-- Original source @NameValidationLogic.lua, lines 65-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.NameValidationLogic][string:_isCharInWhiteList]
NameValidationLogic.isCharInWhiteList = function(unicode, whiteList)
  for _, range in ipairs(whiteList) do
    if unicode >= range.minRune and unicode <= range.maxRune then
      return true
    end
  end
  return false
end

-- Original source @NameValidationLogic.lua, lines 75-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.NameValidationLogic][string:_isCharInBlackList]
NameValidationLogic.isCharInBlackList = function(unicode, blackList)
  for _, blackChar in ipairs(blackList) do
    if unicode == blackChar then
      return true
    end
  end
  return false
end

-- Original source @NameValidationLogic.lua, lines 85-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.NameValidationLogic][string:_calculateCharLength]
NameValidationLogic.calculateCharLength = function(unicode, charCountList, defaultNum)
  for _, countItem in ipairs(charCountList) do
    if unicode >= countItem.minRune and unicode <= countItem.maxRune then
      return countItem.charNum
    end
  end
  return defaultNum
end

return NameValidationLogic
