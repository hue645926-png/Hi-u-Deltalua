-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SafeModule.SafeField
-- Debug sources: @SafeField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeField = {}

-- Original source @SafeField.lua, lines 8-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeField][string:Ctor]
SafeField.Ctor = function(self)
end

-- Original source @SafeField.lua, lines 11-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeField][string:SetNoticeLimited]
SafeField.SetNoticeLimited = function(self, state)
  Facade.ConfigManager:SetBoolean("NoticeLimited", state)
  if state then
    Facade.ConfigManager:SetNumber("LimitedTime", os.time())
  else
    Facade.ConfigManager:SetNumber("LimitedTime", 0)
  end
end

-- Original source @SafeField.lua, lines 20-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeField][string:IsNoticeLimited]
SafeField.IsNoticeLimited = function(self)
  local state = Facade.ConfigManager:GetBoolean("NoticeLimited")
  local timestamp = Facade.ConfigManager:GetNumber("LimitedTime", 0) or 0
  logerror("SafeField:IsNoticeLimited", state, timestamp)
  if state and TimeUtil.IsCurrentInWeek(timestamp) then
    return true
  else
    local lastShowTime = Facade.ConfigManager:GetNumber("LastShowTime", 0)
    if TimeUtil.IsCurrentInDay(lastShowTime) then
      return true
    else
      return false
    end
  end
end

-- Original source @SafeField.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeField][string:SaveShowTime]
SafeField.SaveShowTime = function(self)
  Facade.ConfigManager:SetNumber("LastShowTime", os.time())
end

-- Original source @SafeField.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeField][string:GetLastShowTime]
SafeField.GetLastShowTime = function(self)
  return Facade.ConfigManager:GetNumber("LastShowTime", 0)
end

return SafeField
