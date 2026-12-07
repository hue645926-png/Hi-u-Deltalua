-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.Screenshot.PlatformTriggerScreenshot
-- Debug sources: @PlatformTriggerScreenshot.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlatformTriggerScreenshot = {}

-- Original source @PlatformTriggerScreenshot.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.PlatformTriggerScreenshot][string:Ctor]
PlatformTriggerScreenshot.Ctor = function(self)
  self.mBasicBottomSmallUI = nil
end

-- Original source @PlatformTriggerScreenshot.lua, lines 18-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.PlatformTriggerScreenshot][string:OnFirstScreenshot]
PlatformTriggerScreenshot.OnFirstScreenshot = function(self)
  local withUI = Module.Share.Config.EScreenshotShowUI.With
  local nameKey = self:GetNoWatermarkNameKey(self.mNameKey)
  self.mCurAsynState = self.mAsynState.WaitFirstScreenshot
  self:RegDisposableBusinessScreenshotFinish(CreateCallBack(self.AfterFirstScreenshotFinish, self))
  self:GenerateScreenShotSpliceWatermark(nameKey, withUI, Module.Share:GetChannelWatermarkCDNKey())
end

-- Original source @PlatformTriggerScreenshot.lua, lines 27-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.PlatformTriggerScreenshot][string:DisplaySelectUI]
PlatformTriggerScreenshot.DisplaySelectUI = function(self)
  self:HidePreviewUI()

  local function AfterBottomSmallUICreate(uiIns)
    self.mBasicBottomSmallUI = uiIns
    self.mBasicBottomSmallUI:StartHideCountDown()
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.BasicBottomSmall, AfterBottomSmallUICreate, nil, self)
end

return PlatformTriggerScreenshot
