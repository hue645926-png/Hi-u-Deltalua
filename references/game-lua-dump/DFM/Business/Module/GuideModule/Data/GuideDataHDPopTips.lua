-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataHDPopTips
-- Debug sources: @GuideDataHDPopTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataHDPopTips = {}

-- Original source @GuideDataHDPopTips.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopTips][string:Ctor]
GuideDataHDPopTips.Ctor = function(self)
  self._dialogHandle = nil
end

-- Original source @GuideDataHDPopTips.lua, lines 18-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopTips][string:Destroy]
GuideDataHDPopTips.Destroy = function(self)
  if Module.Guide then
    local cfgId = tonumber(self._guideCfg.Args)
    Module.Guide:CloseGuideHDPopTipsUI(cfgId)
  end
end

-- Original source @GuideDataHDPopTips.lua, lines 25-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopTips][string:OnStartGuide]
GuideDataHDPopTips.OnStartGuide = function(self)
  local cfgId = tonumber(self._guideCfg.Args)

  local function callbackOnTipAutoTimeEndWithClose()
    self:EndGuide(#self._guideCfg.NextGuideId)
  end

  Module.Guide:OpenGuideHDPopTipsUI(cfgId, true, callbackOnTipAutoTimeEndWithClose)
end

-- Original source @GuideDataHDPopTips.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopTips][string:OnEndGuide]
GuideDataHDPopTips.OnEndGuide = function(self, idx)
  local cfgId = tonumber(self._guideCfg.Args)
  Module.Guide:CloseGuideHDPopTipsUI(cfgId)
end

-- Original source @GuideDataHDPopTips.lua, lines 39-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopTips][string:OnPause]
GuideDataHDPopTips.OnPause = function(self, uiIns)
end

-- Original source @GuideDataHDPopTips.lua, lines 42-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopTips][string:OnRestart]
GuideDataHDPopTips.OnRestart = function(self)
end

return GuideDataHDPopTips
