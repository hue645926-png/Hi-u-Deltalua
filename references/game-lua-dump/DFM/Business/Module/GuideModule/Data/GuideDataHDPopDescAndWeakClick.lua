-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick
-- Debug sources: @GuideDataHDPopDescAndWeakClick.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataHDPopDescAndWeakClick = {}

-- Original source @GuideDataHDPopDescAndWeakClick.lua, lines 14-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:Ctor]
GuideDataHDPopDescAndWeakClick.Ctor = function(self)
  self._dialogHandle = nil
  local cfg = self:GetGuideCfg()
  local cfgId = tonumber(cfg.Args)
  local popFunctionCfg = Module.Guide.Config.TableGuidePopFunctionDescConfig[cfgId]
  self.popDescID = cfgId
  self.clikID = popFunctionCfg.ClickConfigId[1]
end

-- Original source @GuideDataHDPopDescAndWeakClick.lua, lines 24-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:Destroy]
GuideDataHDPopDescAndWeakClick.Destroy = function(self)
  if Module.Guide then
    local cfgId = tonumber(self._guideCfg.Args)
    Module.Guide:CloseGuideHDPopFunctionDescAndWeakClickUI(cfgId)
  end
end

-- Original source @GuideDataHDPopDescAndWeakClick.lua, lines 31-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:OnStartGuide]
GuideDataHDPopDescAndWeakClick.OnStartGuide = function(self)
  local cfgId = tonumber(self._guideCfg.Args)

  local function _callbackOnCloseUI()
    self:EndGuide(#self._guideCfg.NextGuideId)
  end

  Module.Guide:OpenGuideHDPopFunctionDescAndWeakClickUI(cfgId, _callbackOnCloseUI)
end

-- Original source @GuideDataHDPopDescAndWeakClick.lua, lines 43-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:OnEndGuide]
GuideDataHDPopDescAndWeakClick.OnEndGuide = function(self, idx)
  local cfgId = tonumber(self._guideCfg.Args)
  Module.Guide:CloseGuideHDPopFunctionDescAndWeakClickUI(cfgId)
end

-- Original source @GuideDataHDPopDescAndWeakClick.lua, lines 48-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:OnPause]
GuideDataHDPopDescAndWeakClick.OnPause = function(self, uiIns)
  local cfgId = tonumber(self._guideCfg.Args)
  Module.Guide:SetPopFunctionDescAndWeakClickUIValidState(cfgId, false)
end

-- Original source @GuideDataHDPopDescAndWeakClick.lua, lines 53-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:OnRestart]
GuideDataHDPopDescAndWeakClick.OnRestart = function(self)
  local cfgId = tonumber(self._guideCfg.Args)
  Module.Guide:SetPopFunctionDescAndWeakClickUIValidState(cfgId, true)
end

-- Original source @GuideDataHDPopDescAndWeakClick.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:OnInputTypeChanged]
GuideDataHDPopDescAndWeakClick.OnInputTypeChanged = function(self, inputType)
  Module.Guide:OpenGuideHDWeakClickUI(self.clikID, self.popDescID)
end

return GuideDataHDPopDescAndWeakClick
