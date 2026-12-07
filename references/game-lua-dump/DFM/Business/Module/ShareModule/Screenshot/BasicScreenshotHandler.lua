-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.Screenshot.BasicScreenshotHandler
-- Debug sources: @BasicScreenshotHandler.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BasicScreenshotHandler = {}

-- Original source @BasicScreenshotHandler.lua, lines 14-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.BasicScreenshotHandler][string:Ctor]
BasicScreenshotHandler.Ctor = function(self)
  self._ScreenTimerHandler = nil
  self._mIsExecuting = false
  self.mFirstSreenshotInterval = 0.1
  self.mSecondSreenshotInterval = 0.03
  self.mUniqueNoWatermarkName = nil
  self.mUniqueWithWatermarkName = nil
  self.mUniqueNoQRCodeName = nil
end

-- Original source @BasicScreenshotHandler.lua, lines 35-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.BasicScreenshotHandler][string:BeforeFirstScreenshot]
BasicScreenshotHandler.BeforeFirstScreenshot = function(self)
  Module.Share.Config.Events.evtShareBeforeScreenshot:Invoke()
  loginfo("Function BasicScreenshotHandler:BeforeFirstScreenshot evtShareBeforeScreenshot Invoke")
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIScreenShot)
  self:ReleaseScreenTimer()
  self:OnFirstScreenshot()
end

-- Original source @BasicScreenshotHandler.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.BasicScreenshotHandler][string:OnFirstScreenshot]
BasicScreenshotHandler.OnFirstScreenshot = function(self)
  self:EnterPreviewStage()
end

-- Original source @BasicScreenshotHandler.lua, lines 48-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.BasicScreenshotHandler][string:EnterPreviewStage]
BasicScreenshotHandler.EnterPreviewStage = function(self)
end

-- Original source @BasicScreenshotHandler.lua, lines 51-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.BasicScreenshotHandler][string:StopThisScreenshot]
BasicScreenshotHandler.StopThisScreenshot = function(self)
  self:ReleaseScreenTimer()
  self._mIsExecuting = false
  self:ReleaseAllResource()
  Module.Share.Config.Events.evtShareFlowFinish:Invoke()
  loginfo("Function BasicScreenshotHandler:StopThisScreenshot evtShareFlowFinish Invoke")
end

-- Original source @BasicScreenshotHandler.lua, lines 198-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.BasicScreenshotHandler][string:ReleaseAllResource]
BasicScreenshotHandler.ReleaseAllResource = function(self)
  local UDFScreenShotToolManagerIns = UDFScreenShotToolManager.Get(GetGameInstance())
  if UDFScreenShotToolManagerIns then
    UDFScreenShotToolManagerIns.BusinessScreenshotFinishDelegate:Clear()
  end
  self.mUniqueWithWatermarkName = nil
  self.mUniqueNoWatermarkName = nil
  self.mUniqueNoQRCodeName = nil
  self.mShouldRemoveQR = false
  self:DeleteTheScreenshotObject()
  self:DeleteScreenshotDir()
end

return BasicScreenshotHandler
