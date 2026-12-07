-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndClick
-- Debug sources: @GuideDataHDPopDescAndClick.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataHDPopDescAndClick = {}

-- Original source @GuideDataHDPopDescAndClick.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndClick][string:Ctor]
GuideDataHDPopDescAndClick.Ctor = function(self)
  local cfg = self:GetGuideCfg()
  local cfgId = tonumber(cfg.Args)
  local popFunctionCfg = Module.Guide.Config.TableGuidePopFunctionDescConfig[cfgId]
  self.popDescID = cfgId
  self.clikID = popFunctionCfg.ClickConfigId[1]
end

-- Original source @GuideDataHDPopDescAndClick.lua, lines 22-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndClick][string:Destroy]
GuideDataHDPopDescAndClick.Destroy = function(self)
  if Module.Guide then
    local cfgId = tonumber(self._guideCfg.Args)
    Module.Guide:CloseGuideHDPopFunctionDescAndClickUI(cfgId)
  end
end

-- Original source @GuideDataHDPopDescAndClick.lua, lines 29-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndClick][string:OnStartGuide]
GuideDataHDPopDescAndClick.OnStartGuide = function(self)
  local cfgId = tonumber(self._guideCfg.Args)

  local function _callbackOnCloseUI()
    self:EndGuide(#self._guideCfg.NextGuideId)
  end

  Module.Guide:OpenGuideHDPopFunctionDescAndClickUI(cfgId, _callbackOnCloseUI)
end

-- Original source @GuideDataHDPopDescAndClick.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndClick][string:OnEndGuide]
GuideDataHDPopDescAndClick.OnEndGuide = function(self, idx)
  local cfgId = tonumber(self._guideCfg.Args)
  Module.Guide:CloseGuideHDPopFunctionDescAndClickUI(cfgId)
end

-- Original source @GuideDataHDPopDescAndClick.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndClick][string:OnPause]
GuideDataHDPopDescAndClick.OnPause = function(self, uiIns)
  local cfgId = tonumber(self._guideCfg.Args)
  Module.Guide:SetPopFunctionDescAndClickUIValidState(cfgId, false)
end

-- Original source @GuideDataHDPopDescAndClick.lua, lines 47-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndClick][string:OnRestart]
GuideDataHDPopDescAndClick.OnRestart = function(self)
  local cfgId = tonumber(self._guideCfg.Args)
  Module.Guide:SetPopFunctionDescAndClickUIValidState(cfgId, true)
end

-- Original source @GuideDataHDPopDescAndClick.lua, lines 52-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndClick][string:OnInputTypeChanged]
GuideDataHDPopDescAndClick.OnInputTypeChanged = function(self, inputType)
  Module.Guide:OpenGuideHDClickUI(self.clikID, self.popDescID)
end

return GuideDataHDPopDescAndClick
