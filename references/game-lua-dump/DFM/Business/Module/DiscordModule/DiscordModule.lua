-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.DiscordModule.DiscordModule
-- Debug sources: @DiscordModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DiscordModule = {}

-- Original source @DiscordModule.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DiscordModule.DiscordModule][string:Ctor]
DiscordModule.Ctor = function(self)
end

-- Original source @DiscordModule.lua, lines 20-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DiscordModule.DiscordModule][string:OnInitModule]
DiscordModule.OnInitModule = function(self)
  self:ClearActivityProperty()
  self:SetActivityData({
    {
      type = 5,
      value = os.time()
    }
  })
  self:UpdateActivity()
end

-- Original source @DiscordModule.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DiscordModule.DiscordModule][string:OnDestroyModule]
DiscordModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @DiscordModule.lua, lines 50-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DiscordModule.DiscordModule][string:OnGameFlowChangeLeave]
DiscordModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @DiscordModule.lua, lines 69-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DiscordModule.DiscordModule][string:OnLoadingLogin2Frontend]
DiscordModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @DiscordModule.lua, lines 85-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DiscordModule.DiscordModule][string:UpdateActivity]
DiscordModule.UpdateActivity = function(self)
  if DiscordObj then
    DiscordObj:UpdateActivity()
  end
end

-- Original source @DiscordModule.lua, lines 92-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DiscordModule.DiscordModule][string:ClearActivity]
DiscordModule.ClearActivity = function(self)
  if DiscordObj then
    DiscordObj:ClearActivity()
  end
end

-- Original source @DiscordModule.lua, lines 99-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DiscordModule.DiscordModule][string:ClearActivityProperty]
DiscordModule.ClearActivityProperty = function(self)
  if DiscordObj then
    DiscordObj:ClearActivityProperty()
  end
end

-- Original source @DiscordModule.lua, lines 111-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DiscordModule.DiscordModule][string:SetActivityData]
DiscordModule.SetActivityData = function(self, data)
  if DiscordObj and data and type(data) == "table" then
    for _, activityData in pairs(data) do
      if type(activityData.value) == "string" then
        DiscordObj:SetActivityDataByString(activityData.type, activityData.value)
      elseif type(activityData.type) == "number" then
        DiscordObj:SetActivityDataByInt64(activityData.type, activityData.value)
      elseif type(activityData.type) == "boolean" then
        DiscordObj:SetActivityDataByBool(activityData.type, activityData.value)
      end
    end
  end
end

return DiscordModule
