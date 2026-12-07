-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataServer
-- Debug sources: @GuideDataServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataServer = {}

-- Original source @GuideDataServer.lua, lines 17-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataServer][string:Destroy]
GuideDataServer.Destroy = function(self)
end

-- Original source @GuideDataServer.lua, lines 20-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataServer][string:OnStartGuide]
GuideDataServer.OnStartGuide = function(self)
  local function callback()
    self:EndGuide()
  end

  if GuideConfig.FlagOnlyClient then
    callback()
  else
    Server.GuideServer:ResetGuidePrepare(self._guideCfg.GuideStageId, callback)
  end
end

return GuideDataServer
