-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataWeakClick
-- Debug sources: @GuideDataWeakClick.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataWeakClick = {}

-- Original source @GuideDataWeakClick.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataWeakClick][string:Ctor]
GuideDataWeakClick.Ctor = function(self)
  self._dialogHandle = nil
end

-- Original source @GuideDataWeakClick.lua, lines 18-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataWeakClick][string:Destroy]
GuideDataWeakClick.Destroy = function(self)
  local cfgId = tonumber(self._guideCfg.Args)
  if Module.Guide then
    Module.Guide:CloseGuideWeakClickUINew(cfgId)
  end
end

-- Original source @GuideDataWeakClick.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataWeakClick][string:OnStartGuide].<upvalue:origOnStartGuide>
GuideDataWeakClick.OnStartGuide = function(self)
  local cfgId = tonumber(self._guideCfg.Args)
  Module.Guide:OpenGuideWeakClickUINew(cfgId)
end

-- Original source @GuideDataWeakClick.lua, lines 30-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataWeakClick][string:OnEndGuide]
GuideDataWeakClick.OnEndGuide = function(self, idx)
  local cfgId = tonumber(self._guideCfg.Args)
  Module.Guide:CloseGuideWeakClickUINew(cfgId)
end

-- Original source @GuideDataWeakClick.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataWeakClick][string:OnPause]
GuideDataWeakClick.OnPause = function(self, uiIns)
  Module.Guide:CloseGuideWeakClickUINew(tonumber(self._guideCfg.Args))
end

-- Original source @GuideDataWeakClick.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataWeakClick][string:OnRestart]
GuideDataWeakClick.OnRestart = function(self)
  Module.Guide:OpenGuideWeakClickUINew(tonumber(self._guideCfg.Args))
end

return GuideDataWeakClick
