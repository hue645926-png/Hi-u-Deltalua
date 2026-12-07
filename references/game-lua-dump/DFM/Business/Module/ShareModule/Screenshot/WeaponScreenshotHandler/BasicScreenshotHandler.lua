-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler
-- Debug sources: @BasicScreenshotHandler.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponScreenshotHandler = {}

-- Original source @BasicScreenshotHandler.lua, lines 30-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:StartScreenshotProcess]
WeaponScreenshotHandler.StartScreenshotProcess = function(self)
  self._mIsExecuting = true
  self:BeforeFirstScreenshot()
end

-- Original source @BasicScreenshotHandler.lua, lines 59-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:ReleaseScreenTimer]
WeaponScreenshotHandler.ReleaseScreenTimer = function(self)
  if self._ScreenTimerHandler then
    self._ScreenTimerHandler:Release()
    self._ScreenTimerHandler = nil
  end
end

-- Original source @BasicScreenshotHandler.lua, lines 67-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:TriggerOnceScreenshot]
WeaponScreenshotHandler.TriggerOnceScreenshot = function(self, nameKey, withUI, withWatermark)
  nameKey = setdefault(nameKey, "default")
  withUI = setdefault(withUI, Module.Share.Config.EScreenshotShowUI.With)
  withWatermark = setdefault(withWatermark, Module.Share.Config.EScreenshotWatermark.Without)
  Module.CommonWidget.Config.Events.evtHideClickFeedback:Invoke()
  local UDFScreenShotToolManagerIns = UDFScreenShotToolManager.Get(GetGameInstance())
  if UDFScreenShotToolManagerIns then
    UDFScreenShotToolManagerIns:GenerateScreenShot(withUI, nameKey, withWatermark)
  end
end

-- Original source @BasicScreenshotHandler.lua, lines 80-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:TriggerOnceScreenshotCropByWidget]
WeaponScreenshotHandler.TriggerOnceScreenshotCropByWidget = function(self, nameKey, withUI, withWatermark, widget)
  nameKey = setdefault(nameKey, "default")
  withUI = setdefault(withUI, Module.Share.Config.EScreenshotShowUI.With)
  withWatermark = setdefault(withWatermark, Module.Share.Config.EScreenshotWatermark.Without)
  local UDFScreenShotToolManagerIns = UDFScreenShotToolManager.Get(GetGameInstance())
  if UDFScreenShotToolManagerIns then
    UDFScreenShotToolManagerIns:GenerateScreenShotCropByWidget(withUI, nameKey, widget, withWatermark)
  end
end

-- Original source @BasicScreenshotHandler.lua, lines 91-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:DisplayScreenShot]
WeaponScreenshotHandler.DisplayScreenShot = function(self, imageControl, WithWaterMark)
  local UDFScreenShotToolManagerIns = UDFScreenShotToolManager.Get(GetGameInstance())
  if UDFScreenShotToolManagerIns then
    UDFScreenShotToolManagerIns:DisplayScreenShot(imageControl, WithWaterMark)
  end
end

-- Original source @BasicScreenshotHandler.lua, lines 98-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:GetScreenshotFilePath]
WeaponScreenshotHandler.GetScreenshotFilePath = function(self, uniqueName)
  local UDFScreenShotToolManagerIns = UDFScreenShotToolManager.Get(GetGameInstance())
  if UDFScreenShotToolManagerIns and uniqueName then
    return UDFScreenShotToolManagerIns:GetScreenshotFilePath(uniqueName)
  end
  return ""
end

-- Original source @BasicScreenshotHandler.lua, lines 107-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:DeleteScreenshotDir]
WeaponScreenshotHandler.DeleteScreenshotDir = function(self)
  local UDFScreenShotToolManagerIns = UDFScreenShotToolManager.Get(GetGameInstance())
  if UDFScreenShotToolManagerIns then
    UDFScreenShotToolManagerIns:DeleteScreenshotDir()
  end
end

-- Original source @BasicScreenshotHandler.lua, lines 114-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:DeleteTheScreenshotObject]
WeaponScreenshotHandler.DeleteTheScreenshotObject = function(self)
  local UDFScreenShotToolManagerIns = UDFScreenShotToolManager.Get(GetGameInstance())
  if UDFScreenShotToolManagerIns then
    UDFScreenShotToolManagerIns:DeleteTheScreenshotObject()
  end
end

-- Original source @BasicScreenshotHandler.lua, lines 121-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:GenerateScreenShotSpliceWatermark]
WeaponScreenshotHandler.GenerateScreenShotSpliceWatermark = function(self, nameKey, withUI, imgKey)
  nameKey = setdefault(nameKey, "default")
  withUI = setdefault(withUI, Module.Share.Config.EScreenshotShowUI.With)
  local UDFScreenShotToolManagerIns = UDFScreenShotToolManager.Get(GetGameInstance())
  if UDFScreenShotToolManagerIns then
    UDFScreenShotToolManagerIns:GenerateScreenShotSpliceWatermark(withUI, nameKey, imgKey)
  end
end

-- Original source @BasicScreenshotHandler.lua, lines 131-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:RegDisposableBusinessScreenshotFinish]
WeaponScreenshotHandler.RegDisposableBusinessScreenshotFinish = function(self, outCallback, delegateIns, shouldRemoveQR)
  shouldRemoveQR = setdefault(shouldRemoveQR, false)
  self.mShouldRemoveQR = shouldRemoveQR
  self.mDisposableCallback = outCallback
  local UDFScreenShotToolManagerIns = UDFScreenShotToolManager.Get(GetGameInstance())
  if UDFScreenShotToolManagerIns then
    UDFScreenShotToolManagerIns.BusinessScreenshotFinishDelegate:Clear()
    UDFScreenShotToolManagerIns.BusinessScreenshotFinishDelegate:Add(CreateCPlusCallBack(self.DisposableScreenshotCallback, self))
  end
end

-- Original source @BasicScreenshotHandler.lua, lines 142-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:DisposableScreenshotCallback]
WeaponScreenshotHandler.DisposableScreenshotCallback = function(self, ScreenshotName, WithWaterMark)
  local UDFScreenShotToolManagerIns = UDFScreenShotToolManager.Get(GetGameInstance())
  if UDFScreenShotToolManagerIns then
    UDFScreenShotToolManagerIns.BusinessScreenshotFinishDelegate:Clear()
  end
  ULuaExtension.ForceGC()
  if ScreenshotName then
    self:StoreLatestScreenshotName(WithWaterMark, ScreenshotName, self.mShouldRemoveQR)
    self.mShouldRemoveQR = false
  end
  if self.mDisposableCallback then
    self.mDisposableCallback(ScreenshotName, WithWaterMark)
  end
  Module.Share.Config.Events.evtShareAfterScreenshot:Invoke()
  loginfo("Function BasicScreenshotHandler:DisposableScreenshotCallback evtShareAfterScreenshot Invoke")
end

-- Original source @BasicScreenshotHandler.lua, lines 163-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:GetLatestScreenshotName]
WeaponScreenshotHandler.GetLatestScreenshotName = function(self, withWatermark, shouldRemoveQR)
  shouldRemoveQR = setdefault(shouldRemoveQR, false)
  if shouldRemoveQR then
    return self.mUniqueNoQRCodeName
  end
  if withWatermark == Module.Share.Config.EScreenshotWatermark.With then
    return self.mUniqueWithWatermarkName
  else
    return self.mUniqueNoWatermarkName
  end
end

-- Original source @BasicScreenshotHandler.lua, lines 176-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:StoreLatestScreenshotName]
WeaponScreenshotHandler.StoreLatestScreenshotName = function(self, withWatermark, name, shouldRemoveQR)
  shouldRemoveQR = setdefault(shouldRemoveQR, false)
  if shouldRemoveQR then
    self.mUniqueNoQRCodeName = name
    return
  end
  if withWatermark == Module.Share.Config.EScreenshotWatermark.With then
    self.mUniqueWithWatermarkName = name
  else
    self.mUniqueNoWatermarkName = name
  end
end

-- Original source @BasicScreenshotHandler.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:GetNoWatermarkNameKey]
WeaponScreenshotHandler.GetNoWatermarkNameKey = function(self, originKey)
  return originKey .. "_NoWatermark" .. tostring(TimeUtil:GetCurrentTime())
end

-- Original source @BasicScreenshotHandler.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:GetWithWatermarkNameKey]
WeaponScreenshotHandler.GetWithWatermarkNameKey = function(self, originKey)
  return originKey .. "_WithWatermark" .. tostring(TimeUtil:GetCurrentTime())
end

return WeaponScreenshotHandler
