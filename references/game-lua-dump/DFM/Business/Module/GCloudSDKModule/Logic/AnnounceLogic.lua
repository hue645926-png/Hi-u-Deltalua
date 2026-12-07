-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic
-- Debug sources: @AnnounceLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AnnounceLogic = {}

-- Original source @AnnounceLogic.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:OnLoadNoticeData_Internal_INTL].<upvalue:log>
AnnounceLogic.OnLoadNoticeData_Internal_INTL = function(...)
  loginfo("[AnnounceLogic]", ...)
end

-- Original source @AnnounceLogic.lua, lines 24-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:AddListeners]
AnnounceLogic.AddListeners = function()
  local ins = GameSDKMgr.GetGameAnnounceIns(GetGameInstance())
  if ins then
    ins.onLoadNoticeDataDelegate:Clear()
    ins.onLoadNoticeDataDelegate:Add(AnnounceLogic.OnLoadNoticeData)
  end
end

-- Original source @AnnounceLogic.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:SetAnnounceFunctionEnable]
AnnounceLogic.SetAnnounceFunctionEnable = function(flg)
  Facade.ConfigManager:SetString("announcementFunctionEnable", flg and "1" or "0")
end

-- Original source @AnnounceLogic.lua, lines 36-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:GetAnnounceFunctionEnable]
AnnounceLogic.GetAnnounceFunctionEnable = function()
  return true
end

-- Original source @AnnounceLogic.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:SetHasShowEmergencyAnnounce]
AnnounceLogic.SetHasShowEmergencyAnnounce = function(bHasShow)
  Facade.ConfigManager:SetString("hasShowEmergencyAnnounce", bHasShow and "1" or "0")
end

-- Original source @AnnounceLogic.lua, lines 46-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:RemoveListeners]
AnnounceLogic.RemoveListeners = function()
  local ins = GameSDKMgr.GetGameAnnounceIns(GetGameInstance())
  if ins then
    ins.onLoadNoticeDataDelegate:Clear()
  end
end

-- Original source @AnnounceLogic.lua, lines 53-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:LoadNoticeData]
AnnounceLogic.LoadNoticeData = function()
  log("AnnounceLogic.LoadNoticeData")
  local noticeGroup = "0"
  local language = LocalizeTool.GetCurrentCulture()
  if REGION_CN then
    language = "zh-CN"
  elseif string.starts_with(language, "zh") then
    language = "zh-Hans"
    if IsBuildRegionGlobal() then
      language = "zh-HK"
    elseif IsBuildRegionGA() then
      language = "zh-TW"
    end
  end
  local AppSetting = import("AppSetting").Get()
  local region = AppSetting.AnnounceDefaultRegion
  if region == "" then
    region = nil
  end
  local partition = ""
  local serverType = 1
  if VersionUtil.IsPreRelease() then
    serverType = 2
  end
  local ret, mainVersion = AnnounceLogic.GetAppMainVersion()
  if ret == false then
    logerror("[AnnounceLogic] Get Invalid AppVersion!!!!!")
    return
  end
  local params = {ServerType = serverType, MainVersion = mainVersion}
  local extra = tostring(StringUtil.Key2StrFormat("{\"servertype\":\"{ServerType}\",\"mainversion\":\"{MainVersion}\"}", params))
  loginfo("[AnnounceLogic] [ExtraData]", extra)
  local ins = GameSDKMgr.GetGameAnnounceIns(GetGameInstance())
  if ins then
    ins:LoadNoticeData(noticeGroup, language, region, partition, extra, 180)
  end
end

-- Original source @AnnounceLogic.lua, lines 136-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:GetAppMainVersion]
AnnounceLogic.GetAppMainVersion = function()
  if bEnableDebugMode then
    return true, DebugVersion.AppMainVersion
  end
  local appVersion = VersionUtil.GetVersionFull()
  local versionList = string.split(appVersion, ".")
  local mainVersion = "None"
  if versionList and #versionList == 4 then
    mainVersion = versionList[1] .. "." .. versionList[2]
  end
  if mainVersion == "None" then
    logerror("[AnnounceLogic][GetAppMainVersion] Get Invalid AppVersion!!!!!", appVersion)
    return false, mainVersion
  end
  return true, mainVersion
end

-- Original source @AnnounceLogic.lua, lines 157-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:GetAppSubVersion]
AnnounceLogic.GetAppSubVersion = function()
  if bEnableDebugMode then
    return true, DebugVersion.AppSubVersion
  end
  local appVersion = VersionUtil.GetVersionFull()
  local versionList = string.split(appVersion, ".")
  local subVersion = "None"
  if versionList and #versionList == 4 then
    subVersion = versionList[3]
  end
  if subVersion == "None" then
    logerror("[AnnounceLogic][GetAppSubVersion] Get Invalid AppSubVersion!!!!!", appVersion)
    return false, subVersion
  end
  return true, subVersion
end

-- Original source @AnnounceLogic.lua, lines 178-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:GetResVersion]
AnnounceLogic.GetResVersion = function()
  if bEnableDebugMode then
    return true, DebugVersion.ResVersion
  end
  local resFullVersion = VersionUtil.GetResVersion()
  if resFullVersion == "" then
    logerror("[AnnounceLogic][GetResVersion] Get res fullversion failed, get empty version, return 0!")
    return true, "0"
  end
  local versionList = string.split(resFullVersion, ".")
  local resVersion = "None"
  if versionList and #versionList == 4 then
    resVersion = versionList[4]
  end
  if resVersion == "None" then
    logerror("[AnnounceLogic][GetResVersion] Get Invalid resFullVersion!!!!!", resFullVersion)
    return false, resVersion
  end
  loginfo("[AnnounceLogic][GetResVersion] Get client res version:", resVersion)
  return true, resVersion
end

-- Original source @AnnounceLogic.lua, lines 209-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:GetIsAnnounceUsable]
AnnounceLogic.GetIsAnnounceUsable = function(extraData)
  local forceAppVersion = extraData:Get("forceappversion")
  if forceAppVersion == "true" then
    local targetAppVersion = extraData:Get("appversion")
    if targetAppVersion == VersionUtil:GetAppVersion() then
      logerror("[AnnounceLogic][GetIsAnnounceUsable] Get Force App Version Announce!!! Version:", targetAppVersion)
      return true
    end
  end
  local ret, subVersion = AnnounceLogic.GetAppSubVersion()
  if ret == false then
    logerror("[AnnounceLogic][GetIsAnnounceUsable] not AppSubVersion Configuration!!!!")
    return false
  end
  local currentAppVersionNum = tonumber(subVersion)
  if not currentAppVersionNum then
    logerror("[AnnounceLogic][GetIsAnnounceUsable] Convert currentResVersionNum tonumber failed!!!")
    return false
  end
  local resRet, resVersion = AnnounceLogic.GetResVersion()
  if resRet == false then
    logerror("[AnnounceLogic][GetIsAnnounceUsable] not ResVersion Configuration!!!!")
    return false
  end
  local currentResVersionNum = tonumber(resVersion)
  if not currentResVersionNum then
    logerror("[AnnounceLogic][GetIsAnnounceUsable] Convert currentResVersion tonumber failed!!!")
    return false
  end
  logerror(StringUtil.SequentialFormat("[AnnounceLogic][GetIsAnnounceUsable] currentResVersionNum:{0} currentResVersion:{1}", currentAppVersionNum, currentResVersionNum))
  local maxAppVersionNum = 0
  local maxsubversion = extraData:Get("maxsubversion")
  if maxsubversion then
    maxAppVersionNum = tonumber(maxsubversion) or 0
  else
    logerror("[AnnounceLogic][GetIsAnnounceUsable] Get maxsubversion fail")
  end
  local maxResVersionNum = 0
  local maxresversion = extraData:Get("maxresversion")
  if maxresversion then
    maxResVersionNum = tonumber(maxresversion) or 0
  else
    logerror("[AnnounceLogic][GetIsAnnounceUsable] Get maxresversion fail")
  end
  local minAppVersionNum = 0
  local minsubversion = extraData:Get("minsubversion")
  if minsubversion then
    minAppVersionNum = tonumber(minsubversion) or 0
  else
    logerror("[AnnounceLogic][GetIsAnnounceUsable] Get minsubversion fail")
  end
  local minResVersionNum = 0
  local minresversion = extraData:Get("minresversion")
  if minresversion then
    minResVersionNum = tonumber(minresversion) or 0
  else
    logerror("[AnnounceLogic][GetIsAnnounceUsable] Get minresversion fail")
  end
  logerror(StringUtil.SequentialFormat("[AnnounceLogic][GetIsAnnounceUsable] maxAppVersionNum:{0} maxResVersionNum:{1} minAppVersionNum:{2} minResVersionNum:{3}", maxAppVersionNum, maxResVersionNum, minAppVersionNum, minResVersionNum))
  if currentAppVersionNum < minAppVersionNum then
    return false
  end
  if currentAppVersionNum > maxAppVersionNum then
    return false
  end
  if currentAppVersionNum == minAppVersionNum and currentResVersionNum < minResVersionNum then
    return false
  end
  if currentAppVersionNum == maxAppVersionNum and currentResVersionNum > maxResVersionNum then
    return false
  end
  return true
end

-- Original source @AnnounceLogic.lua, lines 310-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:OnLoadNoticeData_Internal_CN]
AnnounceLogic.OnLoadNoticeData_Internal_CN = function(noticeRet)
  log("OnLoadNoticeData_Internal_CN")
  local contentNum = noticeRet.NoticeInfos:Num() or 0
  log("AnnounceLogic.OnLoadNoticeData", contentNum)
  local emerContentList = {}
  local forceUpdateContentList = {}
  local shouldUpdateContentList = {}

  local function insertToList(dataList, noticeData)
    table.insert(dataList, noticeData)
  end

  if Module.GCloudSDK:IsAnnouncementEnable() then
    local noticeInfos = noticeRet.NoticeInfos
    for _, content in pairs(noticeInfos) do
      local noticeInfo = ULuautils.CopyStruct(content)
      local contentType = noticeInfo.ContentType
      if AnnounceLogic.GetIsAnnounceUsable(noticeInfo.ExtraData) then
        if noticeInfo.NoticeType == EAnnounceContentType.Emergency then
          insertToList(emerContentList, noticeInfo)
        elseif noticeInfo.NoticeType == EAnnounceContentType.ForceUpdate then
          insertToList(forceUpdateContentList, noticeInfo)
        elseif noticeInfo.NoticeType == EAnnounceContentType.ShouldUpdate then
          insertToList(shouldUpdateContentList, noticeInfo)
        elseif noticeInfo.NoticeType == EAnnounceContentType.LoadingTips then
          if noticeInfo.TextInfo then
            local noticeContent = noticeInfo.TextInfo.noticeContent or ""
            Module.GCloudSDK.Field:SetAnnounceUpdateTips(noticeContent)
          end
        else
          logerror("AnnounceType:", noticeInfo.NoticeType)
        end
      else
        logwarning("Announce Unusable!", noticeInfo.NoticeType, noticeInfo.NoticeID)
      end
    end
  end

  local function sortFunc(a, b)
    if a.Order == b.Order then
      return a.NoticeID < b.NoticeID
    else
      return a.Order < b.Order
    end
  end

  table.sort(emerContentList, sortFunc)
  table.sort(forceUpdateContentList, sortFunc)
  table.sort(shouldUpdateContentList, sortFunc)
  local announceData = {
    [EAnnounceContentType.Emergency] = emerContentList,
    [EAnnounceContentType.ForceUpdate] = forceUpdateContentList,
    [EAnnounceContentType.ShouldUpdate] = shouldUpdateContentList
  }
  Module.GCloudSDK.Field:SetAnnounceData(announceData)
  Module.GCloudSDK.Config.Events.evtOnLoadAnnounceData:Invoke()
end

-- Original source @AnnounceLogic.lua, lines 378-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:OnLoadNoticeData_Internal_INTL]
AnnounceLogic.OnLoadNoticeData_Internal_INTL__L378_488 = function(noticeRet)
  log("OnLoadNoticeData_Internal_INTL", noticeRet.ReqId)
  local usableNotice = {}
  local filterParams = AnnounceLogic._BuildFilterParam()
  local noticeInfos = noticeRet.NoticeInfos
  for _, content in pairs(noticeInfos) do
    local noticeInfo = ULuautils.CopyStruct(content)
    local extraData = noticeInfo.ExtraData
    if AnnounceLogic.NoticeUsableFilter(extraData, filterParams) then
      table.insert(usableNotice, noticeInfo)
    end
  end
  local emerContentList = {}
  local forceUpdateContentList = {}
  local shouldUpdateContentList = {}

  local function insertToList(dataList, noticeData)
    table.insert(dataList, noticeData)
  end

  for _, noticeData in ipairs(usableNotice) do
    loginfo("[AnnounceLogic] Usable notice id = ", tostring(noticeData.NoticeID))
    local extraData = noticeData.ExtraData
    local orderStr = extraData:Get("order")
    local order = 0
    if not string.isempty(orderStr) then
      order = tonumber(orderStr) or 0
    end
    noticeData.Order = order
    local noticeType = extraData:Get("noticetype")
    noticeType = tonumber(noticeType) or -1
    if noticeType ~= -1 then
      noticeData.NoticeType = noticeType
      local noticeTextInfoList = noticeData.TextInfoList
      if 0 < noticeTextInfoList:Num() then
        local curTextInfo = noticeTextInfoList:Get(0)
        local contentType = EAnnounceContentDataType.EText
        if 0 < curTextInfo.ContentPictureList:Num() then
          noticeData.PicUrlList = curTextInfo.ContentPictureList
          contentType = EAnnounceContentDataType.EImage
        else
          noticeData.TextInfo = noticeTextInfoList:Get(0)
          contentType = EAnnounceContentDataType.EText
        end
        noticeData.ContentType = contentType
      end
      if AnnounceLogic.GetIsAnnounceUsable(extraData) then
        if noticeData.NoticeType == EAnnounceContentType.Emergency then
          logwarning("add emergency announce!", noticeData.ContentType, noticeData.textInfo.NoticeTitle)
          insertToList(emerContentList, noticeData)
        elseif noticeData.NoticeType == EAnnounceContentType.ForceUpdate then
          logwarning("add forceupdate announce!", noticeData.ContentType)
          insertToList(forceUpdateContentList, noticeData)
        elseif noticeData.NoticeType == EAnnounceContentType.ShouldUpdate then
          logwarning("add shouldupdate announce!", noticeData.ContentType)
          insertToList(shouldUpdateContentList, noticeData)
        elseif noticeData.NoticeType == EAnnounceContentType.LoadingTips then
          if noticeData.TextInfo then
            local noticeContent = noticeData.TextInfo.noticeContent or ""
            Module.GCloudSDK.Field:SetAnnounceUpdateTips(noticeContent)
          end
        else
          logerror("AnnounceType:", noticeData.NoticeType)
        end
      else
        logwarning("Announce Unusable!", noticeData.NoticeType, noticeData.NoticeID)
      end
    else
      logerror("[AnnounceLogic]", "Get Invalid Announce Data!", extraData.noticetype)
    end
  end

  local function sortFunc(a, b)
    if a.Order == b.Order then
      return a.NoticeID < b.NoticeID
    else
      return a.Order < b.Order
    end
  end

  table.sort(emerContentList, sortFunc)
  table.sort(forceUpdateContentList, sortFunc)
  table.sort(shouldUpdateContentList, sortFunc)
  local announceData = {
    [EAnnounceContentType.Emergency] = emerContentList,
    [EAnnounceContentType.ForceUpdate] = forceUpdateContentList,
    [EAnnounceContentType.ShouldUpdate] = shouldUpdateContentList
  }
  Module.GCloudSDK.Field:SetAnnounceData(announceData)
  Module.GCloudSDK.Config.Events.evtOnLoadAnnounceData:Invoke()
end

-- Original source @AnnounceLogic.lua, lines 491-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:_DepositNoticeData]
AnnounceLogic.DepositNoticeData = function(announceData, noticeType, noticeData)
  if AnnounceLogic.GetIsAnnounceUsable(noticeData.ExtraData) == false then
    logwarning("[AnnounceLogic][_DepositNoticeData]Announce Unusable!", noticeData.NoticeType, noticeData.noticeID)
    return
  end
  local dataList = announceData[noticeType]
  if dataList and type(dataList) == "table" then
    if noticeData.ContentType == EAnnounceContentDataType.EText then
      if 0 < #dataList and dataList[1].ContentType == EAnnounceContentDataType.EText then
        if dataList[1].NoticeID < noticeData.NoticeID then
          dataList[1] = noticeData
        end
      else
        table.insert(dataList, 1, noticeData)
      end
    else
      table.insert(dataList, noticeData)
    end
  end
end

-- Original source @AnnounceLogic.lua, lines 517-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:_BuildFilterParam]
AnnounceLogic.BuildFilterParam = function()
  local filterParams = {}
  local ret, mainVersion = AnnounceLogic.GetAppMainVersion()
  filterParams.mainversion = mainVersion
  local serverType = "1"
  if VersionUtil.IsPreRelease() then
    serverType = "2"
  end
  filterParams.servertype = serverType
  local platform = "Android"
  if _WITH_EDITOR == 1 then
    platform = "PC"
  elseif PLATFORM_IOS then
    platform = "iOS"
  elseif PLATFORM_WINDOWS then
    platform = "PC"
  end
  filterParams.platform = platform
  return filterParams
end

-- Original source @AnnounceLogic.lua, lines 550-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:NoticeUsableFilter]
AnnounceLogic.NoticeUsableFilter = function(extraData, filterParams)
  for k, v in pairs(filterParams) do
    local tempval = extraData:Get(k)
    if k == "platform" then
      if not string.find(tempval, v) then
        return false
      end
    elseif tempval ~= v then
      loginfo("[AnnounceLogic]", k, tempval, v)
      return false
    end
  end
  return true
end

-- Original source @AnnounceLogic.lua, lines 567-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.AnnounceLogic][string:OpenAnnouncePanel]
AnnounceLogic.OpenAnnouncePanel = function(contentList, type, isLoginState, newVersion, bIsAppUpdate, versionStr, downloadSizeStr)
  Facade.UIManager:AsyncShowUI(UIName2ID.AnnounceMain, nil, nil, contentList, type, isLoginState, newVersion, bIsAppUpdate, versionStr, downloadSizeStr)
end

return AnnounceLogic
