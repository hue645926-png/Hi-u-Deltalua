-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataHDPopWindow
-- Debug sources: @GuideDataHDPopWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataHDPopWindow = {}

-- Original source @GuideDataHDPopWindow.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopWindow][string:Ctor]
GuideDataHDPopWindow.Ctor = function(self)
  self._dialogHandle = nil
end

-- Original source @GuideDataHDPopWindow.lua, lines 18-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopWindow][string:Destroy]
GuideDataHDPopWindow.Destroy = function(self)
  if Module.Guide then
    local cfgId = tonumber(self._guideCfg.Args)
    Module.Guide:CloseGuidePopWindowUI(cfgId)
  end
end

-- Original source @GuideDataHDPopWindow.lua, lines 25-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopWindow][string:OnStartGuide]
GuideDataHDPopWindow.OnStartGuide = function(self)
  local cfgId = tonumber(self._guideCfg.Args)

  local function _callbackOnCloseUI(endReason)
    local branchNum = #self._guideCfg.NextGuideId
    if branchNum == 1 then
      self:EndGuide(branchNum)
      return
    end
    if endReason == GuideConfig.EPopWindowUICloseReason.CloseBtnClicked then
      self:EndGuide(branchNum - 0)
    elseif endReason == GuideConfig.EPopWindowUICloseReason.PlayVideoBtnClicked then
      self:EndGuide(branchNum - 1)
    elseif endReason == GuideConfig.EPopWindowUICloseReason.EscapedBtnClicked then
      self:EndGuide(branchNum - 0)
    else
      assert(false, "Invlaid endReason", endReason)
    end
  end

  Module.Guide:OpenGuidePopWindowUI(cfgId, _callbackOnCloseUI)
end

-- Original source @GuideDataHDPopWindow.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopWindow][string:OnEndGuide]
GuideDataHDPopWindow.OnEndGuide = function(self, idx)
  self:Super():OnEndGuide(idx)
end

-- Original source @GuideDataHDPopWindow.lua, lines 52-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopWindow][string:OnPause]
GuideDataHDPopWindow.OnPause = function(self, uiIns)
  local cfgId = tonumber(self._guideCfg.Args)
  local uiId = UIName2ID.GuideHDPopWindowUI
  local uiIns = GuideLogic.CommonGetCacheGuideUI(uiId, cfgId)
  if uiIns then
    uiIns:_OnGuideDataPause()
    uiIns:SetInputState(false)
  end
end

-- Original source @GuideDataHDPopWindow.lua, lines 63-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopWindow][string:OnRestart]
GuideDataHDPopWindow.OnRestart = function(self)
  local cfgId = tonumber(self._guideCfg.Args)
  local uiId = UIName2ID.GuideHDPopWindowUI
  local uiIns = GuideLogic.CommonGetCacheGuideUI(uiId, cfgId)
  if uiIns then
    uiIns:_OnGuideDataRestart()
    uiIns:SetInputState(true)
  end
end

return GuideDataHDPopWindow
