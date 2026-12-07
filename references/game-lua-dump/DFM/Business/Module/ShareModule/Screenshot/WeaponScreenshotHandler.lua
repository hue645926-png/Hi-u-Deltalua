-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler
-- Debug sources: @WeaponScreenshotHandler.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponScreenshotHandler = {}

-- Original source @WeaponScreenshotHandler.lua, lines 14-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:Ctor]
WeaponScreenshotHandler.Ctor = function(self)
end

-- Original source @WeaponScreenshotHandler.lua, lines 17-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:AddNewTask]
WeaponScreenshotHandler.AddNewTask = function(self, itemId, itemInfo, nameKey, preCallback, AfterCallback, isWeaponUnlock)
  self.mItemId = itemId
  self.mItemInfo = itemInfo
  self.mNameKey = nameKey
  self.mPreCallback = preCallback
  self.mAfterCallback = AfterCallback
  self.mIsWeaponUnlock = isWeaponUnlock
  if self.mPreCallback then
    self.mPreCallback()
    loginfo("Function WeaponScreenshotHandler:AddNewTask Share:mPreCallback Call")
  end
  self:StartScreenshotProcess()
end

-- Original source @WeaponScreenshotHandler.lua, lines 33-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:GetCDNId]
WeaponScreenshotHandler.GetCDNId = function(self)
  local skinInfoList = Module.Collection.Config.WeaponSkinConfig
  local skinInfo = skinInfoList[self.mItemId]
  if not skinInfo then
    skinInfoList = Module.Collection.Config.MeleeWeaponSkinConfig
    skinInfo = skinInfoList[self.mItemId]
  end
  if not skinInfo then
    return ""
  end
  return skinInfo.SocialShareCDN
end

-- Original source @WeaponScreenshotHandler.lua, lines 49-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:BeforeFirstScreenshot]
WeaponScreenshotHandler.BeforeFirstScreenshot = function(self)
  local CDNId = self:GetCDNId()
  self.mCDNId = CDNId
  local isCDN = string.len(CDNId) ~= 0 or CDNId ~= ""
  self.mIsCDN = isCDN
  local targetSubStage = self:ResetUITableSubStage(self.mItemInfo)

  local function AfterPreviewUICreate(uiIns)
    self.mBasicSharePreviewUI = uiIns
    if self.mIsCDN then
      self.mBasicSharePreviewUI:Show()
      SimpleScreenshotHandler.BeforeFirstScreenshot(self)
    else
      self:ExtraUISettingsByKv(targetSubStage)
      self.mBasicSharePreviewUI:Hide()
      self.mBasicSharePreviewUI:ShowWeapon()
    end
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.WeaponSharePreview, AfterPreviewUICreate, nil, self.mItemId, self.mItemInfo, isCDN, self)
end

-- Original source @WeaponScreenshotHandler.lua, lines 73-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:OnFirstScreenshot]
WeaponScreenshotHandler.OnFirstScreenshot = function(self)
  if self.mIsCDN then
    BasicScreenshotHandler.OnFirstScreenshot(self)
  else
    Timer.DelayCall(0.1, function()
      Module.Share.Config.Events.evtShareBeforeScreenshot:Invoke()
      loginfo("Function WeaponScreenshotHandler:OnFirstScreenshot evtShareBeforeScreenshot Invoke")
      SimpleScreenshotHandler.OnFirstScreenshot(self)
    end, self)
  end
end

-- Original source @WeaponScreenshotHandler.lua, lines 88-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:DisplaySelectUI]
WeaponScreenshotHandler.DisplaySelectUI = function(self)
  if self.mIsCDN then
    local targetCDNKey = "Resource/Texture/SocialShare/" .. tostring(self.mCDNId)
    self.mBasicSharePreviewUI:ReqDisplayCNDNotWatermak(targetCDNKey)
    self.mBasicSharePreviewUI:DisplayScreenshotImage()
    self:ExecuteAfterCallback()
  else
    self.mBasicSharePreviewUI:DisplayScreenshotImage()
    self.mBasicSharePreviewUI:Show()
  end
end

-- Original source @WeaponScreenshotHandler.lua, lines 101-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:AfterWeaponSceneDisplay]
WeaponScreenshotHandler.AfterWeaponSceneDisplay = function(self)
  if self.mBasicSharePreviewUI then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIScreenShot)
    self:OnFirstScreenshot()
  end
end

-- Original source @WeaponScreenshotHandler.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:ForceEndThisTask]
WeaponScreenshotHandler.ForceEndThisTask = function(self)
  self:StopThisScreenshot(true)
end

-- Original source @WeaponScreenshotHandler.lua, lines 112-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:ApplyReportShareLog]
WeaponScreenshotHandler.ApplyReportShareLog = function(self, buttonType)
  local shareType
  if Module.Share:IsMysticalOrange(self.mItemId) then
    shareType = self.mIsWeaponUnlock and Module.Share.Config.ESocialShareSceneEnum.GetMysticalWeapon or Module.Share.Config.ESocialShareSceneEnum.MysticalWeaponAsset
  elseif Module.Share:IsMeleeWeapon(self.mItemInfo) then
    shareType = self.mIsWeaponUnlock and Module.Share.Config.ESocialShareSceneEnum.GetMeleeWeapon or Module.Share.Config.ESocialShareSceneEnum.MeleeWeaponAsset
  elseif Module.Share:IsNoMysticalOrangeOrPurple(self.mItemId) then
    shareType = self.mIsWeaponUnlock and Module.Share.Config.ESocialShareSceneEnum.GetHighLevelWeapon or Module.Share.Config.ESocialShareSceneEnum.HighLevelWeaponAsset
  else
    shareType = self.mIsWeaponUnlock and Module.Share.Config.ESocialShareSceneEnum.GetLowLevelWeapon or Module.Share.Config.ESocialShareSceneEnum.LowLevelWeaponAsset
  end
  if not shareType then
    return
  end
  Server.FrontEndChatServer:ReqReportShareLog(shareType, buttonType, self.mItemId)
end

-- Original source @WeaponScreenshotHandler.lua, lines 135-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:ResetUITableSubStage]
WeaponScreenshotHandler.ResetUITableSubStage = function(self, itemInfo)
  if not itemInfo then
    return nil
  end
  if not self.mIsCDN then
    local targetSubStage = Module.Share:IsMeleeWeapon(self.mItemInfo) and ESubStage.CollectionKnife or ESubStage.HallCollectionNew
    UITable[UIName2ID.WeaponSharePreview].LinkSubStage = targetSubStage
    return targetSubStage
  end
  return nil
end

-- Original source @WeaponScreenshotHandler.lua, lines 160-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.WeaponScreenshotHandler][string:ExtraUISettingsByKv]
WeaponScreenshotHandler.ExtraUISettingsByKv = function(self, targetSubStage)
  if not targetSubStage then
    return
  end
  if not self.mIsCDN and uiIns and uiIns.OverrideUISettingsByKv then
    uiIns:OverrideUISettingsByKv("LinkSubStage", targetSubStage)
  end
end

return WeaponScreenshotHandler
