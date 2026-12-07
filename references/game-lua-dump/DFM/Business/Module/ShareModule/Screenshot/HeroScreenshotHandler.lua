-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.Screenshot.HeroScreenshotHandler
-- Debug sources: @HeroScreenshotHandler.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroScreenshotHandler = {}

-- Original source @HeroScreenshotHandler.lua, lines 13-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.HeroScreenshotHandler][string:AddNewTask]
HeroScreenshotHandler.AddNewTask = function(self, CDNId, nameKey, preCallback, AfterCallback, SocialSceneType, skinId)
  self.mSocialSceneType = SocialSceneType
  self.mSkinId = skinId
  CDNScreenshotHandler.AddNewTask(self, CDNId, nameKey, preCallback, AfterCallback)
end

-- Original source @HeroScreenshotHandler.lua, lines 19-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.HeroScreenshotHandler][string:DisplaySelectUI]
HeroScreenshotHandler.DisplaySelectUI = function(self)
  local function AfterPreviewUICreate(uiIns)
    self.mBasicSharePreviewUI = uiIns
    
    self.mBasicSharePreviewUI:DisplayScreenshotImage()
    self.mBasicSharePreviewUI:Show()
    local targetCDNKey = "Resource/Texture/SocialShare/" .. tostring(self.mCDNId)
    self.mBasicSharePreviewUI:ReqDisplayCNDNotWatermak(targetCDNKey)
    self.mBasicSharePreviewUI:SetCollectionNumDesc(self:GetDescText())
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.HeroSharePreview, AfterPreviewUICreate, nil, self.mSkinId, true, self)
end

-- Original source @HeroScreenshotHandler.lua, lines 34-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.HeroScreenshotHandler][string:GetDescText]
HeroScreenshotHandler.GetDescText = function(self)
  if not self.mSocialSceneType then
    return ""
  end
  return Module.Share:GetShareSceneParamConfig(self.mSocialSceneType)
end

-- Original source @HeroScreenshotHandler.lua, lines 42-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.HeroScreenshotHandler][string:ApplyReportShareLog]
HeroScreenshotHandler.ApplyReportShareLog = function(self, buttonType)
  local shareType = self.mSocialSceneType
  if not shareType then
    return
  end
  Server.FrontEndChatServer:ReqReportShareLog(shareType, buttonType, self.mSkinId)
end

return HeroScreenshotHandler
