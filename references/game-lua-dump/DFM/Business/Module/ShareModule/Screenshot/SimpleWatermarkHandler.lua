-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.Screenshot.SimpleWatermarkHandler
-- Debug sources: @SimpleWatermarkHandler.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SimpleWatermarkHandler = {}

-- Original source @SimpleWatermarkHandler.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.SimpleWatermarkHandler][string:Ctor]
SimpleWatermarkHandler.Ctor = function(self)
  self.mNameKey = nil
  self.mBasicSharePreviewUI = nil
  self.mBasicShareSelectUI = nil
  self.mPreCallback = nil
  self.mAfterCallback = nil
end

-- Original source @SimpleWatermarkHandler.lua, lines 22-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.SimpleWatermarkHandler][string:DisplaySelectUI]
SimpleWatermarkHandler.DisplaySelectUI = function(self)
  local function AfterPreviewUICreate(uiIns)
    self.mBasicSharePreviewUI = uiIns
    
    self.mBasicSharePreviewUI:DisplayScreenshotImage()
    self.mBasicSharePreviewUI:Show()
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.SimpleWatermarkPreview, AfterPreviewUICreate, nil, false, self)
end

return SimpleWatermarkHandler
