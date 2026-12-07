-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCommonProgressBarOnly.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCommonProgressBarOnly = {}

-- Original source @DFCommonProgressBarOnly.lua, lines 15-24.
-- First live path: PRIMARY._G[string:DFCommonProgressBarOnly][string:Ctor]
DFCommonProgressBarOnly.DFCommonProgressBarOnly_Ctor = function(self)
  if DFHD_LUA == 1 then
    self.wtCommonProgressBar = self:Wnd("DFCommonProgressBar_PCOnly", UIWidgetBase)
  end
  if self.wtCommonProgressBar == nil then
    self.wtCommonProgressBar = self:Wnd("DFCommonProgressBar", UIWidgetBase)
  end
  UIThemeUtil.CheckIfAutoApplyTheme(self)
end

-- Original source @DFCommonProgressBarOnly.lua, lines 26-27.
-- First live path: PRIMARY._G[string:DFCommonProgressBarOnly][string:OnClose]
DFCommonProgressBarOnly.DFCommonProgressBarOnly_OnClose = function(self)
end

-- Original source @DFCommonProgressBarOnly.lua, lines 29-34.
-- First live path: PRIMARY._G[string:DFCommonProgressBarOnly][string:LerpToPercent]
DFCommonProgressBarOnly.DFCommonProgressBarOnly_LerpToPercent = function(self, startPercent, targetPercent)
  if type(startPercent) ~= "number" or type(targetPercent) ~= "number" then
    return
  end
  self.wtCommonProgressBar:LerpToPercent(startPercent, targetPercent)
end

return DFCommonProgressBarOnly
