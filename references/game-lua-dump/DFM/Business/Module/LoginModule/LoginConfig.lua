-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.LoginConfig
-- Debug sources: @LoginConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LoginConfig = {}

-- Original source @LoginConfig.lua, lines 571-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginConfig][string:GetRegisterErrNoOpeningTimeTips]
LoginConfig.GetRegisterErrNoOpeningTimeTips = function(openingNextBeginTime, openingNextEndTime)
  if openingNextBeginTime and 0 < openingNextBeginTime then
    openingNextEndTime = openingNextEndTime and openingNextEndTime or 0
    local param = {
      BeginTime = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(openingNextBeginTime),
      EndTime = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(openingNextEndTime)
    }
    if 0 < openingNextEndTime then
      return StringUtil.Key2StrFormat(LoginConfig.Loc.RegisterErrNoOpeningTimeSpan, param)
    else
      return StringUtil.Key2StrFormat(LoginConfig.Loc.RegisterErrNoOpeningTime, param)
    end
  else
    return LoginConfig.Loc.RegisterErrNoOpening
  end
end

return LoginConfig
