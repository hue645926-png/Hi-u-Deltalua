-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.Screenshot.SimpleScreenshotHandler
-- Debug sources: @SimpleScreenshotHandler.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SimpleScreenshotHandler = {}

-- Original source @SimpleScreenshotHandler.lua, lines 13-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.SimpleScreenshotHandler][string:Ctor]
SimpleScreenshotHandler.Ctor = function(self)
  self.mNameKey = nil
  self.mBasicSharePreviewUI = nil
  self.mPreCallback = nil
  self.mAfterCallback = nil
  self.mAsynState = {
    NewTask = 1,
    WaitFirstScreenshot = 2,
    WaitSecondScreenshot = 3,
    StopTask = 4
  }
  self.mCurAsynState = self.mAsynState.StopTask
end

-- Original source @SimpleScreenshotHandler.lua, lines 29-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.SimpleScreenshotHandler][string:AddNewTask]
SimpleScreenshotHandler.AddNewTask = function(self, nameKey, preCallback, AfterCallback, shareTypeValue)
  self.mNameKey = nameKey
  self.mPreCallback = preCallback
  self.mAfterCallback = AfterCallback
  self.mShareTypeValue = shareTypeValue
  self.mCurAsynState = self.mAsynState.NewTask
  self:StartScreenshotProcess()
end

-- Original source @SimpleScreenshotHandler.lua, lines 39-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.SimpleScreenshotHandler][string:BeforeFirstScreenshot]
SimpleScreenshotHandler.BeforeFirstScreenshot = function(self)
  if self.mPreCallback then
    self.mPreCallback()
    loginfo("Function SimpleScreenshotHandler:BeforeFirstScreenshot Share:mPreCallback Call")
  end
  if self.mNameKey == "RoleInfoRecord" and not IsBuildRegionCN() then
    Timer.DelayCall(0.3, BasicScreenshotHandler.BeforeFirstScreenshot, self)
  else
    BasicScreenshotHandler.BeforeFirstScreenshot(self)
  end
end

-- Original source @SimpleScreenshotHandler.lua, lines 54-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.SimpleScreenshotHandler][string:OnFirstScreenshot]
SimpleScreenshotHandler.OnFirstScreenshot = function(self)
  local withUI = Module.Share.Config.EScreenshotShowUI.With
  local withWatermark = Module.Share.Config.EScreenshotWatermark.Without
  local nameKey = self:GetNoWatermarkNameKey(self.mNameKey)
  self.mCurAsynState = self.mAsynState.WaitFirstScreenshot
  self:RegDisposableBusinessScreenshotFinish(CreateCallBack(self.AfterFirstScreenshotFinish, self))
  self:TriggerOnceScreenshot(nameKey, withUI, withWatermark)
end

-- Original source @SimpleScreenshotHandler.lua, lines 113-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.SimpleScreenshotHandler][string:DisplaySelectUI]
SimpleScreenshotHandler.DisplaySelectUI = function(self)
  local function AfterPreviewUICreate(uiIns)
    self.mBasicSharePreviewUI = uiIns
    
    self.mBasicSharePreviewUI:DisplayScreenshotImage()
    self.mBasicSharePreviewUI:Show()
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.BasicSharePreview, AfterPreviewUICreate, nil, false, self)
end

-- Original source @SimpleScreenshotHandler.lua, lines 153-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.SimpleScreenshotHandler][string:ApplyReportShareLog]
SimpleScreenshotHandler.ApplyReportShareLog = function(self, buttonType)
  local shareType = self.mShareTypeValue
  if not shareType then
    return
  end
  Server.FrontEndChatServer:ReqReportShareLog(shareType, buttonType)
end

return SimpleScreenshotHandler
