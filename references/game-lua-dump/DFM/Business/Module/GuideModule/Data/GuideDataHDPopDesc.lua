-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataHDPopDesc
-- Debug sources: @GuideDataHDPopDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataHDPopDesc = {}

-- Original source @GuideDataHDPopDesc.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDesc][string:Ctor]
GuideDataHDPopDesc.Ctor = function(self)
  self._dialogHandle = nil
end

-- Original source @GuideDataHDPopDesc.lua, lines 18-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDesc][string:Destroy]
GuideDataHDPopDesc.Destroy = function(self)
  if Module.Guide then
    local cfgId = tonumber(self._guideCfg.Args)
    Module.Guide:CloseGuideHDPopFunctionDescUI(cfgId)
  end
end

-- Original source @GuideDataHDPopDesc.lua, lines 25-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDesc][string:OnStartGuide]
GuideDataHDPopDesc.OnStartGuide = function(self)
  local cfgId = tonumber(self._guideCfg.Args)

  local function _callbackOnCloseUI()
    self:EndGuide(#self._guideCfg.NextGuideId)
  end

  Module.Guide:OpenGuideHDPopFunctionDescUI(cfgId, _callbackOnCloseUI)
end

-- Original source @GuideDataHDPopDesc.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDesc][string:OnEndGuide]
GuideDataHDPopDesc.OnEndGuide = function(self, idx)
  local cfgId = tonumber(self._guideCfg.Args)
  Module.Guide:CloseGuideHDPopFunctionDescUI(cfgId)
end

-- Original source @GuideDataHDPopDesc.lua, lines 38-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDesc][string:OnPause]
GuideDataHDPopDesc.OnPause = function(self, uiIns)
  local cfgId = tonumber(self._guideCfg.Args)
  Module.Guide:CommonSetGuideUIValidState(UIName2ID.GuideHDCommonDescUI, cfgId, false)
end

-- Original source @GuideDataHDPopDesc.lua, lines 43-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDesc][string:OnRestart]
GuideDataHDPopDesc.OnRestart = function(self)
  local cfgId = tonumber(self._guideCfg.Args)
  Module.Guide:CommonSetGuideUIValidState(UIName2ID.GuideHDCommonDescUI, cfgId, true)
end

return GuideDataHDPopDesc
