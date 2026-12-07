-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.ShareModule
-- Debug sources: @ShareModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShareModule = {}

-- Original source @ShareModule.lua, lines 30-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:Ctor]
ShareModule.Ctor = function(self)
  self.mSimpleScreenshotHandler = nil
  self.mCDNScreenshotHandler = nil
  self.mHeroScreenshotHandler = nil
  self.mWeaponScreenshotHandler = nil
  self.mPlatformTriggerScreenshot = nil
  self.mSimpleWatermarkHandler = nil
  self.mIsMpMode = nil
end

-- Original source @ShareModule.lua, lines 45-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:OnInitModule]
ShareModule.OnInitModule = function(self)
  self.mSimpleScreenshotHandler = SimpleScreenshotHandler:NewIns()
  self.mCDNScreenshotHandler = CDNScreenshotHandler:NewIns()
  self.mHeroScreenshotHandler = HeroScreenshotHandler:NewIns()
  self.mWeaponScreenshotHandler = WeaponScreenshotHandler:NewIns()
  self.mPlatformTriggerScreenshot = PlatformTriggerScreenshot:NewIns()
  self.mSimpleWatermarkHandler = SimpleWatermarkHandler:NewIns()
  self.mHasListenScreenCapture = false
  self.mHasAfterLogin = false
  self.mCanSolFirstShare = true
  self.mCanMpFirstShare = true
  self.mIsFirstWeaponScene = true
end

-- Original source @ShareModule.lua, lines 65-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:OnLoadModule]
ShareModule.OnLoadModule = function(self)
end

-- Original source @ShareModule.lua, lines 76-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:OnDestroyModule]
ShareModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
  self:ClearShareCallbackListen()
  self.mSimpleScreenshotHandler:StopThisScreenshot()
  self.mCDNScreenshotHandler:StopThisScreenshot()
  self.mHeroScreenshotHandler:StopThisScreenshot()
  self.mWeaponScreenshotHandler:StopThisScreenshot()
  self.mPlatformTriggerScreenshot:StopThisScreenshot()
  self.mSimpleWatermarkHandler:StopThisScreenshot()
  self.mSimpleScreenshotHandler:Release()
  self.mCDNScreenshotHandler:Release()
  self.mHeroScreenshotHandler:Release()
  self.mWeaponScreenshotHandler:Release()
  self.mPlatformTriggerScreenshot:Release()
  self.mSimpleWatermarkHandler:Release()
end

-- Original source @ShareModule.lua, lines 97-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:OnGameFlowChangeLeave]
ShareModule.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @ShareModule.lua, lines 101-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:OnGameFlowChangeEnter]
ShareModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall then
    self.mHasAfterLogin = true
  end
  if gameFlowType == EGameFlowStageType.Lobby then
    self.mIsMpMode = true
  elseif Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    self.mIsMpMode = false
  end
  if (gameFlowType == EGameFlowStageType.ModeHall or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby) and not IsConsole() then
    self:AddPlatformScreenshotListen()
    self:DFMReqLoadCDNWatermarkImg(self:GetChannelWatermarkCDNKey())
    self:ReqCanTriggerFirstReward()
    self.mIsFirstWeaponScene = true
  end
  if gameFlowType == EGameFlowStageType.LobbyToGame or gameFlowType == EGameFlowStageType.SafeHouseToGame then
    self:RemovePlatformScreenshotListen()
  end
end

-- Original source @ShareModule.lua, lines 161-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ShowMainPanel]
ShareModule.ShowMainPanel = function(self, ...)
  return ShareLogic.ShowMainPanelProcess(...)
end

-- Original source @ShareModule.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:CloseMainPanel]
ShareModule.CloseMainPanel = function(self)
  return ShareLogic.CloseMainPanelProcess()
end

-- Original source @ShareModule.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:DoSomeThing]
ShareModule.DoSomeThing = function(self, ...)
  return ShareLogic.DoSomeThingProcess(...)
end

-- Original source @ShareModule.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:GetSimpleScreenshotHandler]
ShareModule.GetSimpleScreenshotHandler = function(self)
  return self.mSimpleScreenshotHandler
end

-- Original source @ShareModule.lua, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:GetCDNScreenshotHandler]
ShareModule.GetCDNScreenshotHandler = function(self)
  return self.mCDNScreenshotHandler
end

-- Original source @ShareModule.lua, lines 182-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ApplySimpleScreenshot]
ShareModule.ApplySimpleScreenshot = function(self, theNameKey, preCallback, AfterCallback, shareTypeValue)
  if self.mSimpleScreenshotHandler then
    self.mSimpleScreenshotHandler:AddNewTask(theNameKey, preCallback, AfterCallback, shareTypeValue)
    self.mSimpleScreenshotHandler:ApplyReportShareLog(Module.Share.Config.EShareButtonType.ShareButton)
  end
end

-- Original source @ShareModule.lua, lines 194-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ApplyCDNScreenshot]
ShareModule.ApplyCDNScreenshot = function(self, CDNId, theNameKey, preCallback, AfterCallback)
  if self.mCDNScreenshotHandler and CDNId and string.len(CDNId) > 0 then
    self.mCDNScreenshotHandler:AddNewTask(CDNId, theNameKey, preCallback, AfterCallback)
  elseif not VersionUtil.IsShipping() and (not CDNId or not (string.len(CDNId) > 0)) then
    Module.CommonTips:ShowSimpleTip("CDNId is empty")
  end
end

-- Original source @ShareModule.lua, lines 206-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ApplyHeroScreenshot]
ShareModule.ApplyHeroScreenshot = function(self, CDNId, theNameKey, preCallback, AfterCallback, SocialSceneType, skinId)
  if self.mHeroScreenshotHandler and CDNId and string.len(CDNId) > 0 then
    self.mHeroScreenshotHandler:AddNewTask(CDNId, theNameKey, preCallback, AfterCallback, SocialSceneType, skinId)
    self.mHeroScreenshotHandler:ApplyReportShareLog(Module.Share.Config.EShareButtonType.ShareButton)
  elseif not VersionUtil.IsShipping() and (not CDNId or not (string.len(CDNId) > 0)) then
    Module.CommonTips:ShowSimpleTip("非Shipping包提示：策划未配置CDN图片！")
  end
end

-- Original source @ShareModule.lua, lines 222-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:NoTargetImageSend]
ShareModule.NoTargetImageSend = function(self, channel, thumbPath, imagePath)
  channel = Module.Share.Config.EChannelMapShareChannelStr[channel]
  if not channel then
    logerror("horis:" .. "why give a invalid channel param in NoTargetImageSend func")
    return
  end
  local extraInfo = {}
  local extraJson = Json.encode(extraInfo)
  local contentType = Module.Login.Config.MSDKFriendReqType.kMSDKFriendReqTypeIMG
  logerror("horis:" .. extraJson)
  self:AddShareCallbackListen()
  self:ChannelSendImageMessage(channel, contentType, "", "", "", "", thumbPath, "", imagePath)
end

-- Original source @ShareModule.lua, lines 241-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:BasicImageShare]
ShareModule.BasicImageShare = function(self, channel, imagePath)
  channel = Module.Share.Config.EChannelMapShareChannelStr[channel]
  if not channel then
    logerror("horis:" .. "why give a invalid channel param in BasicImageShare func")
    return
  end
  local contentType = Module.Login.Config.MSDKFriendReqType.kMSDKFriendReqTypeIMG
  self:ChannelShareImage(channel, contentType, imagePath)
  self:AddShareCallbackListen()
end

-- Original source @ShareModule.lua, lines 259-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:GlobalImageShare]
ShareModule.GlobalImageShare = function(self, channel, imagePath)
  channel = Module.Share.Config.EChannelMapShareChannelStr[channel]
  if not channel then
    logerror("ShareModule GlobalImageShare InvalidChannel: ", channel)
    return
  else
    loginfo("ShareModule GlobalImageShare Channel:", channel)
  end
  local contentType = Module.Share.Config.INTLFriendRegType.kReqImage
  self:ChannelShareImage(channel, contentType, imagePath)
  self:AddShareCallbackListen()
end

-- Original source @ShareModule.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ChannelShare]
ShareModule.ChannelShare = function(self, channel, type, user, title, desc, imagePath, thumbPath, mediaPath, link, extraJson)
  ShareLogic.ChannelShare(channel, type, user, title, desc, imagePath, thumbPath, mediaPath, link, extraJson)
end

-- Original source @ShareModule.lua, lines 277-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ChannelSendImageMessage]
ShareModule.ChannelSendImageMessage = function(self, channel, contentType, user, title, desc, link, thumbPath, extraJson, imagePath)
  ShareLogic.ChannelSendImageMessage(channel, contentType, user, title, desc, link, thumbPath, extraJson, imagePath)
end

-- Original source @ShareModule.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ChannelShareImage]
ShareModule.ChannelShareImage = function(self, channel, contentType, imagePath)
  ShareLogic.ChannelShareImage(channel, contentType, imagePath)
end

-- Original source @ShareModule.lua, lines 286-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:WechatNativeSend]
ShareModule.WechatNativeSend = function(self, channel, thumbPath)
  if channel ~= EChannelType.kChannelWechat then
    return
  end
  self:AddShareCallbackListen()
  channel = Module.Share.Config.EChannelMapShareChannelStr[channel]
  ShareLogic.WechatNativeSend(channel, thumbPath)
end

-- Original source @ShareModule.lua, lines 297-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:WechatNativeShare]
ShareModule.WechatNativeShare = function(self, channel)
  if channel ~= EChannelType.kChannelWechat then
    return
  end
  self:AddShareCallbackListen()
  channel = Module.Share.Config.EChannelMapShareChannelStr[channel]
  ShareLogic.WechatNativeShare(channel)
end

-- Original source @ShareModule.lua, lines 309-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ShouldDisplayShareBtn_Weapon]
ShareModule.ShouldDisplayShareBtn_Weapon = function(self, itemId)
  if not itemId then
    return false
  end
  if itemId and ItemHelperTool.GetQualityTypeById(itemId) == ItemConfig.EWeaponSkinQualityType.Unknown then
    return false
  end
  return true
end

-- Original source @ShareModule.lua, lines 322-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:IsMeleeWeapon]
ShareModule.IsMeleeWeapon = function(self, itemInfo)
  return itemInfo.itemSubType == ItemConfig.EWeaponItemType.Melee
end

-- Original source @ShareModule.lua, lines 327-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:IsMysticalOrange]
ShareModule.IsMysticalOrange = function(self, itemId)
  return ItemHelperTool.GetQualityTypeById(itemId) == ItemConfig.EWeaponSkinQualityType.Orange and ItemHelperTool.IsMysticalSkin(itemId)
end

-- Original source @ShareModule.lua, lines 333-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:IsNoMysticalOrangeOrPurple]
ShareModule.IsNoMysticalOrangeOrPurple = function(self, itemId)
  if ItemHelperTool.IsMysticalSkin(itemId) then
    return false
  end
  return ItemHelperTool.GetQualityTypeById(itemId) == ItemConfig.EWeaponSkinQualityType.Orange or ItemHelperTool.GetQualityTypeById(itemId) == ItemConfig.EWeaponSkinQualityType.Purple
end

-- Original source @ShareModule.lua, lines 343-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:IsNoMysticalBlueOrGreen]
ShareModule.IsNoMysticalBlueOrGreen = function(self, itemId)
  return ItemHelperTool.GetQualityTypeById(itemId) == ItemConfig.EWeaponSkinQualityType.Blue or ItemHelperTool.GetQualityTypeById(itemId) == ItemConfig.EWeaponSkinQualityType.Green
end

-- Original source @ShareModule.lua, lines 348-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ReqShareWeapon]
ShareModule.ReqShareWeapon = function(self, itemId, itemInfo, theNameKey, preCallback, AfterCallback, isWeaponUnlock)
  isWeaponUnlock = setdefault(isWeaponUnlock, false)
  if not itemInfo then
    return
  end
  if self.mWeaponScreenshotHandler then
    self.mWeaponScreenshotHandler:AddNewTask(itemId, itemInfo, theNameKey, preCallback, AfterCallback, isWeaponUnlock)
    self.mWeaponScreenshotHandler:ApplyReportShareLog(Module.Share.Config.EShareButtonType.ShareButton)
  end
end

-- Original source @ShareModule.lua, lines 374-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:AddPlatformScreenshotListen]
ShareModule.AddPlatformScreenshotListen = function(self)
  if self.mHasListenScreenCapture and self.mHasAfterLogin then
    return
  end
  logerror("ShareModule_AddPlatformScreenshotListen0", UIScreenCapture.GetScreenCapture())
  if UIScreenCapture.GetScreenCapture() and UIScreenCapture.GetScreenCapture().OnScreenCaptureDelegate then
    UIScreenCapture.GetScreenCapture().OnScreenCaptureDelegate:Add(self.OnPlatformScreenshotCallback, self)
    self.mHasListenScreenCapture = true
  end
end

-- Original source @ShareModule.lua, lines 387-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:RemovePlatformScreenshotListen]
ShareModule.RemovePlatformScreenshotListen = function(self)
  if not self.mHasListenScreenCapture then
    return
  end
  logerror("ShareModule_RemovePlatformScreenshotListen0", UIScreenCapture.GetScreenCapture())
  if UIScreenCapture.GetScreenCapture() and UIScreenCapture.GetScreenCapture().OnScreenCaptureDelegate then
    UIScreenCapture.GetScreenCapture().OnScreenCaptureDelegate:Remove(self.OnPlatformScreenshotCallback, self)
    self.mHasListenScreenCapture = false
  end
end

-- Original source @ShareModule.lua, lines 400-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:OnPlatformScreenshotCallback]
ShareModule.OnPlatformScreenshotCallback = function(self)
  logerror("ShareModule_OnPlatformScreenshotCallback0", SwitchSystemID.SubShareScreenshot)
  logerror("ShareModule_OnPlatformScreenshotCallback1", self:FuncPointUnLock(SwitchSystemID.SubShareScreenshot, nil))
  if not self:FuncPointUnLock(SwitchSystemID.SubShareScreenshot, nil) then
    return
  end
  self.mPlatformTriggerScreenshot:AddNewTask("PlatformScreenshot", nil, nil)
  Server.FrontEndChatServer:ReqReportShareLog(Module.Share.Config.ESocialShareSceneEnum.PlatformScreenshot, Module.Share.Config.EShareButtonType.ShareButton)
end

-- Original source @ShareModule.lua, lines 416-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ReqPlatformScreenshot]
ShareModule.ReqPlatformScreenshot = function(self)
  self:OnPlatformScreenshotCallback()
end

-- Original source @ShareModule.lua, lines 420-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ReqSimpleWatermarkScreenshot]
ShareModule.ReqSimpleWatermarkScreenshot = function(self, theNameKey, preCallback, AfterCallback, SocialSceneType)
  if self.mSimpleWatermarkHandler then
    self.mSimpleWatermarkHandler:AddNewTask(theNameKey, preCallback, AfterCallback, SocialSceneType)
    self.mSimpleWatermarkHandler:ApplyReportShareLog(Module.Share.Config.EShareButtonType.ShareButton)
  end
end

-- Original source @ShareModule.lua, lines 439-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:FuncPointUnLock]
ShareModule.FuncPointUnLock = function(self, pointId, object)
  local moduleId = SwitchSystemID.SwitchSyetemSocialShare
  local checkResult = Module.ModuleSwitcher:CheckModuleSwitcher(moduleId, nil)
  loginfo("ShareModule.FuncPointUnLock SwitchSyetemSocialShare CheckResult: ", checkResult)
  if checkResult ~= EFirstLockResult.Open then
    if object then
      object:Collapsed()
    end
    return false
  end
  Module.ModuleSwitcher:SetObjectModuleSwitcher(object, nil, pointId, nil)
  checkResult = Module.ModuleSwitcher:CheckModuleSwitcher(pointId, nil)
  loginfo("ShareModule.FuncPointUnLock ", pointId, "; CheckResult: ", checkResult)
  return checkResult == EFirstLockResult.Open
end

-- Original source @ShareModule.lua, lines 460-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:IfFilePermissionGranted]
ShareModule.IfFilePermissionGranted = function(self)
  if Module.Permission:IfPermissionGranted(DFPermissionType.AccessAlbum) then
    return true
  end

  local function AfterPermissionApply()
  end

  Module.Permission:AsyncRequestPermissions(DFPermissionType.AccessAlbum, AfterPermissionApply)
  return false
end

-- Original source @ShareModule.lua, lines 472-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:DownloadShareImageLocal]
ShareModule.DownloadShareImageLocal = function(self, imagePath)
  if not imagePath or string.len(imagePath) <= 0 then
    return
  end
  local fileMgr = UIFileMgr.GetFileMgr()
  if fileMgr then
    fileMgr:SaveToAlbum(imagePath)
  end
end

-- Original source @ShareModule.lua, lines 486-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ApplyReceiveFirstShareReward]
ShareModule.ApplyReceiveFirstShareReward = function(self)
  local function AfterSucceedGetFirstReward(rewardList)
    local singleReward = rewardList[1]
    
    if not singleReward then
      return
    end
    if self:IsMpMode() then
      self.mCanMpFirstShare = false
    else
      self.mCanSolFirstShare = false
    end
    local itemId = singleReward.item_id
    local itemNum = singleReward.item_cnt
    local itemIns = ItemBase:NewIns(itemId, itemNum)
    Module.Reward:OpenRewardPanel(Module.Share.Config.Loc.FirstShareReceiveAward, nil, {itemIns})
  end

  logerror("ShareModule_ApplyReceiveFirstShareReward0000000", self:IsMpMode())
  local rewardId = 1
  if self:IsMpMode() then
    rewardId = 2
  end
  Server.FrontEndChatServer:ReqGetFirstShareReward(AfterSucceedGetFirstReward, rewardId)
end

-- Original source @ShareModule.lua, lines 519-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:CanTriggerFirstReward]
ShareModule.CanTriggerFirstReward = function(self)
  local result = self.mCanSolFirstShare
  if self:IsMpMode() then
    result = self.mCanMpFirstShare
  end
  if not result then
    return false, nil, nil
  end
  local itemId = 17020000010
  local itemNum = 10000
  if self:IsMpMode() then
    itemNum = 2
  end
  return true, itemId, itemNum
end

-- Original source @ShareModule.lua, lines 540-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ReqCanTriggerFirstReward]
ShareModule.ReqCanTriggerFirstReward = function(self)
  local rewardId = 1
  local isMpMode = self:IsMpMode()
  if self:IsMpMode() then
    rewardId = 2
  end

  local function AfterGetFristRewardSignal(result)
    if isMpMode then
      self.mCanMpFirstShare = result
    else
      self.mCanSolFirstShare = result
    end
  end

  Server.FrontEndChatServer:CanTriggerFirstRewardGet(AfterGetFristRewardSignal, rewardId)
end

-- Original source @ShareModule.lua, lines 561-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:IsMpMode]
ShareModule.IsMpMode = function(self)
  return self.mIsMpMode
end

-- Original source @ShareModule.lua, lines 566-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ReqReportShareLog]
ShareModule.ReqReportShareLog = function(self, shareTypeId, buttonType, ExtraInfo)
  Server.FrontEndChatServer:ReqReportShareLog(shareTypeId, buttonType, ExtraInfo)
end

-- Original source @ShareModule.lua, lines 570-575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:DFMReqLoadCDNWatermarkImg]
ShareModule.DFMReqLoadCDNWatermarkImg = function(self, imgKey)
  local UDEScreenshotToolManageIns = UDFScreenShotToolManager.Get(GetGameInstance())
  if UDEScreenshotToolManageIns then
    UDEScreenshotToolManageIns:DFMReqLoadCDNwatermarkImg(imgKey)
  end
end

-- Original source @ShareModule.lua, lines 577-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:GetChannelWatermarkCDNKey]
ShareModule.GetChannelWatermarkCDNKey = function(self)
  if IsBuildRegionCN() then
    local loginChannel = Server.SDKInfoServer:GetChannel()
    if loginChannel == EChannelType.kChannelQQ then
      return "Resource/Texture/SocialShare/" .. tostring("C=080FA3569E3AFFC595A587689E5EAB1FAD9561FDA37BA0786A55FC11A68CCE76.png")
    elseif loginChannel == EChannelType.kChannelWechat then
      return "Resource/Texture/SocialShare/" .. tostring("C=F4D0E4685B3DC54C7028F01147AD8871AD9561FDA37BA0786A55FC11A68CCE76.png")
    else
      return "Resource/Texture/SocialShare/" .. tostring("C=080FA3569E3AFFC595A587689E5EAB1FAD9561FDA37BA0786A55FC11A68CCE76.png")
    end
  else
    return "Resource/Texture/SocialShare/" .. tostring("C=CC1E373A71AEFFB5081E6F6127BFB1EA9E802624BAE7A48BDD36FF1FFE09CAEB.png")
  end
end

-- Original source @ShareModule.lua, lines 593-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:AddShareCallbackListen]
ShareModule.AddShareCallbackListen = function(self)
  self:ClearShareCallbackListen()
  GameFriendMgr.OnBaseResultNotifyEvent:Add(CreateCPlusCallBack(Module.Share.TriggerShareCallback, Module.Share))
  self:BeforeGetFirstShareReward()
end

-- Original source @ShareModule.lua, lines 601-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:BeforeGetFirstShareReward]
ShareModule.BeforeGetFirstShareReward = function(self)
  local UGameLoginIns = UGameLogin.Get(GetGameInstance())
  local loginChannel = Server.SDKInfoServer:GetChannel()
  if loginChannel == EChannelType.kChannelQQ then
    if not UGameLoginIns:IsQQInstalled() then
      if PLATFORM_ANDROID then
        Module.CommonTips:ShowSimpleTip(Module.Share.Config.Loc.NeedInstallQQ)
      end
      return
    end
  elseif loginChannel == EChannelType.kChannelWechat and not UGameLoginIns:IsWechatInstalled() then
    return
  end
  self:ApplyReceiveFirstShareReward()
end

-- Original source @ShareModule.lua, lines 622-641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:TriggerShareCallback]
ShareModule.TriggerShareCallback = function(self, method_id, ret_code, ret_msg, third_code, third_msg, extra_json)
  logerror("ShareModule_TriggerShareCallback", ret_code)
  self:ClearShareCallbackListen()
  if ret_code == 0 then
    Module.CommonTips:ShowSimpleTip(Module.Share.Config.Loc.ShareAppReturnSucceed)
  elseif ret_code == 15 then
    local loginChannel = Server.SDKInfoServer:GetChannel()
    if loginChannel == EChannelType.kChannelQQ then
      Module.CommonTips:ShowSimpleTip(Module.Share.Config.Loc.NeedInstallQQ)
    elseif loginChannel == EChannelType.kChannelWechat then
      Module.CommonTips:ShowSimpleTip(Module.Share.Config.Loc.NeedInstallWeChat)
    end
    return
  end
end

-- Original source @ShareModule.lua, lines 643-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:ClearShareCallbackListen]
ShareModule.ClearShareCallbackListen = function(self)
  GameFriendMgr.OnBaseResultNotifyEvent:Clear()
end

-- Original source @ShareModule.lua, lines 649-664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:GetShareSceneConfig]
ShareModule.GetShareSceneConfig = function(self, shareTypeId)
  if not Module.Share.Config.SocialShareSceneConfig then
    return nil
  end
  local retureValue = {}
  for _, sceneConfig in pairs(Module.Share.Config.SocialShareSceneConfig) do
    if sceneConfig.ShareSceneID == shareTypeId then
      retureValue.ShareSceneID = sceneConfig.ShareSceneID
      retureValue.Param1 = sceneConfig.Param1
      break
    end
  end
  return retureValue
end

-- Original source @ShareModule.lua, lines 666-678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:GetShareSceneParamConfig]
ShareModule.GetShareSceneParamConfig = function(self, shareTypeId)
  if not Module.Share.Config.SocialShareSceneConfig then
    return nil
  end
  for _, sceneConfig in pairs(Module.Share.Config.SocialShareSceneConfig) do
    if sceneConfig.ShareSceneID == shareTypeId then
      return sceneConfig.Param1
    end
  end
  return nil
end

-- Original source @ShareModule.lua, lines 681-695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:GetShareParamConfig]
ShareModule.GetShareParamConfig = function(self, modeId)
  if not Module.Share.Config.SocialShareParamConfig then
    return nil
  end
  local retureValue = {}
  for _, paramConfig in pairs(Module.Share.Config.SocialShareParamConfig) do
    if paramConfig.ID == modeId then
      retureValue.ParamValue = paramConfig.ParamValue
      break
    end
  end
  return retureValue
end

-- Original source @ShareModule.lua, lines 697-702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:GetNativeShareDesc]
ShareModule.GetNativeShareDesc = function(self)
  local shareTypeId = Module.Share.Config.ESocialShareSceneEnum.GetLowLevelWeapon
  local shareSceneConfig = self:GetShareSceneConfig(shareTypeId)
  local haveWeaponNum = Server.CollectionServer:GetOwnedWeaponSkinNum() or 1
  return tostring(StringUtil.Key2StrFormat(shareSceneConfig.Param1, {value1 = haveWeaponNum}))
end

-- Original source @ShareModule.lua, lines 706-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:IsFirstWeaponScene]
ShareModule.IsFirstWeaponScene = function(self)
  return self.mIsFirstWeaponScene
end

-- Original source @ShareModule.lua, lines 710-712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:FinishFirstWeaponScene]
ShareModule.FinishFirstWeaponScene = function(self)
  self.mIsFirstWeaponScene = false
end

-- Original source @ShareModule.lua, lines 714-716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareModule][string:OpenGameSafeProgram]
ShareModule.OpenGameSafeProgram = function(self, url)
  ShareLogic.OpenGameSafeProgram(url)
end

return ShareModule
