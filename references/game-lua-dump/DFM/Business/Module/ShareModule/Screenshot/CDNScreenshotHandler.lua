-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.Screenshot.CDNScreenshotHandler
-- Debug sources: @CDNScreenshotHandler.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CDNScreenshotHandler = {}

-- Original source @CDNScreenshotHandler.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.CDNScreenshotHandler][string:Ctor]
CDNScreenshotHandler.Ctor = function(self)
  self.mCDNId = nil
end

-- Original source @CDNScreenshotHandler.lua, lines 18-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.CDNScreenshotHandler][string:AddNewTask]
CDNScreenshotHandler.AddNewTask = function(self, CDNId, nameKey, preCallback, AfterCallback)
  self.mCDNId = CDNId
  self.mNameKey = nameKey
  self.mPreCallback = preCallback
  self.mAfterCallback = AfterCallback
  if self.mPreCallback then
    self.mPreCallback()
    loginfo("Function CDNScreenshotHandler:AddNewTask Share:mPreCallback Call")
  end
  self:StartScreenshotProcess()
end

-- Original source @CDNScreenshotHandler.lua, lines 37-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.CDNScreenshotHandler][string:DisplaySelectUI]
CDNScreenshotHandler.DisplaySelectUI = function(self)
  local function AfterPreviewUICreate(uiIns)
    self.mBasicSharePreviewUI = uiIns
    
    self.mBasicSharePreviewUI:DisplayScreenshotImage()
    self.mBasicSharePreviewUI:Show()
    local targetCDNKey = "Resource/Texture/SocialShare/" .. tostring(self.mCDNId)
    self.mBasicSharePreviewUI:ReqDisplayCNDNotWatermak(targetCDNKey)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.BasicSharePreview, AfterPreviewUICreate, nil, true, self)
end

return CDNScreenshotHandler
