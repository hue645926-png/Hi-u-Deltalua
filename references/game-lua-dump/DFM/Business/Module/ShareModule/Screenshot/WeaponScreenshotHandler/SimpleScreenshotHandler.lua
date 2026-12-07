-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler
-- Debug sources: @SimpleScreenshotHandler.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponScreenshotHandler = {}

-- Original source @SimpleScreenshotHandler.lua, lines 64-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:AfterFirstScreenshotFinish]
WeaponScreenshotHandler.AfterFirstScreenshotFinish = function(self, ScreenshotName, WithWaterMark)
  if self.mCurAsynState ~= self.mAsynState.WaitFirstScreenshot then
    self:StopThisScreenshot()
    return
  end
  BasicScreenshotHandler.OnFirstScreenshot(self)
  self:ExecuteAfterCallback()
end

-- Original source @SimpleScreenshotHandler.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:EnterPreviewStage]
WeaponScreenshotHandler.EnterPreviewStage = function(self)
  self:DisplaySelectUI()
end

-- Original source @SimpleScreenshotHandler.lua, lines 80-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:StopThisScreenshot]
WeaponScreenshotHandler.StopThisScreenshot = function(self, force)
  force = setdefault(force, false)
  self.mCurAsynState = self.mAsynState.StopTask
  if not force and not self._mIsExecuting then
    return
  end
  BasicScreenshotHandler.StopThisScreenshot(self)
  self:RemovePreviewUIRes()
  self:ExecuteAfterCallback()
  self.mPreCallback = nil
end

-- Original source @SimpleScreenshotHandler.lua, lines 95-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:ExecuteAfterCallback]
WeaponScreenshotHandler.ExecuteAfterCallback = function(self)
  if self.mAfterCallback then
    self.mAfterCallback()
    self.mAfterCallback = nil
    loginfo("Function Share:mAfterCallback Call")
  end
end

-- Original source @SimpleScreenshotHandler.lua, lines 103-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:RemovePreviewUIRes]
WeaponScreenshotHandler.RemovePreviewUIRes = function(self)
  if self.mBasicSharePreviewUI then
    local tempBasicPreviewUI = self.mBasicSharePreviewUI
    self.mBasicSharePreviewUI = nil
    tempBasicPreviewUI:RemoveImageAssert()
    tempBasicPreviewUI:OnExitPanel()
  end
end

-- Original source @SimpleScreenshotHandler.lua, lines 123-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:HidePreviewUI]
WeaponScreenshotHandler.HidePreviewUI = function(self)
  if self.mBasicSharePreviewUI then
    self.mBasicSharePreviewUI:Hide()
  end
end

-- Original source @SimpleScreenshotHandler.lua, lines 129-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:ReleaseAllResource]
WeaponScreenshotHandler.ReleaseAllResource = function(self)
  BasicScreenshotHandler.ReleaseAllResource(self)
  self:RemovePreviewUIRes()
end

-- Original source @SimpleScreenshotHandler.lua, lines 134-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:ExecuteWithWatermarkScreenshotWidge]
WeaponScreenshotHandler.ExecuteWithWatermarkScreenshotWidge = function(self, widget)
  local withUI = Module.Share.Config.EScreenshotShowUI.With
  local withWatermark = Module.Share.Config.EScreenshotWatermark.With
  local nameKey = self:GetWithWatermarkNameKey(self.mNameKey)
  self:TriggerOnceScreenshotCropByWidget(nameKey, withUI, withWatermark, widget)
end

-- Original source @SimpleScreenshotHandler.lua, lines 143-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:ExecuteSimpleScreenshotByWidget]
WeaponScreenshotHandler.ExecuteSimpleScreenshotByWidget = function(self, nameKey, widget)
  local withUI = Module.Share.Config.EScreenshotShowUI.With
  local withWatermark = Module.Share.Config.EScreenshotWatermark.Without
  self.mNameKey = nameKey
  local nameKey = self:GetNoWatermarkNameKey(self.mNameKey)
  self:TriggerOnceScreenshotCropByWidget(nameKey, withUI, withWatermark, widget)
end

return WeaponScreenshotHandler
