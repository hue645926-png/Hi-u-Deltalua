-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FeedBackModule.Logic.FeedBackLogic
-- Debug sources: @FeedBackLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FeedBackLogic = {}

-- Original source @FeedBackLogic.lua, lines 15-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.Logic.FeedBackLogic][string:OnInitModule]
FeedBackLogic.OnInitModule = function()
  FeedBackField = Module.FeedBack.Field
  FeedBackConfig = Module.FeedBack.Config
  trycall(Facade.ServerManager.InitServer, Facade.ServerManager, "FeedBack")
end

-- Original source @FeedBackLogic.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.Logic.FeedBackLogic][string:ShowMainPanelProcess]
FeedBackLogic.ShowMainPanelProcess = function(...)
  Facade.UIManager:AsyncShowUI(UIName2ID.FeedBackMainPanel, FeedBackLogic.OnMainPanelCreateFinished, nil, ...)
end

-- Original source @FeedBackLogic.lua, lines 28-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.Logic.FeedBackLogic][string:OnMainPanelCreateFinished]
FeedBackLogic.OnMainPanelCreateFinished = function(uiIns)
  if FeedBackField then
    FeedBackField:SetMainPanel(uiIns)
  end
end

-- Original source @FeedBackLogic.lua, lines 35-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.Logic.FeedBackLogic][string:CloseMainPanelProcess]
FeedBackLogic.CloseMainPanelProcess = function()
  local mainPanel = Module.FeedBack.Field:GetMainPanel()
  if mainPanel and FeedBackField then
    Facade.UIManager:CloseUI(mainPanel)
    FeedBackField:SetMainPanel(nil)
  end
end

-- Original source @FeedBackLogic.lua, lines 44-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.Logic.FeedBackLogic][string:GetCurrentMode]
FeedBackLogic.GetCurrentMode = function()
  if FeedBackConfig then
    if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL then
      return FeedBackConfig.EFeedBackType.EFeedBackType_SOL
    elseif Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
      return FeedBackConfig.EFeedBackType.EFeedBackType_MP
    end
  end
  return 0
end

-- Original source @FeedBackLogic.lua, lines 57-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.Logic.FeedBackLogic][string:CollectDeviceInfo]
FeedBackLogic.CollectDeviceInfo = function()
  local deviceInfo = {}
  local platformInfo = ULuaExtension.Ext_GetPlatformClientInfo({})
  if platformInfo then
    local function getStr(key)
      local val = platformInfo:Get(key)
      
      return val and val ~= "" and val or ""
    end
    
    deviceInfo.device_model = getStr("system_hardward")
    deviceInfo.os_version = getStr("system_sofrware")
    deviceInfo.cpu_model = getStr("cpu_brand")
    deviceInfo.gpu_model = getStr("gl_render")
    local cpuCoresStr = getStr("cpu_cores")
    deviceInfo.cpu_cores = tonumber(cpuCoresStr) or 0
    local memoryStr = getStr("memory")
    deviceInfo.ram_size_mb = math.ceil(tonumber(memoryStr) or 0)
    local network = getStr("network")
    if network ~= "" then
      local lowerNetwork = string.lower(network)
      if lowerNetwork == "wifi" then
        deviceInfo.network_type = "wifi"
      elseif lowerNetwork == "cell" then
        deviceInfo.network_type = "mobile"
      elseif lowerNetwork == "ethernet" then
        deviceInfo.network_type = "ethernet"
      elseif lowerNetwork == "none" then
        deviceInfo.network_type = "none"
      else
        deviceInfo.network_type = network
      end
    end
  end
  if PLATFORM_ANDROID then
    deviceInfo.os_type = "Android"
  elseif PLATFORM_IOS then
    deviceInfo.os_type = "iOS"
  elseif PLATFORM_WINDOWS then
    deviceInfo.os_type = "Windows"
  elseif PLATFORM_OPENHARMONY then
    deviceInfo.os_type = "OpenHarmony"
  else
    deviceInfo.os_type = "Unknown"
  end
  local LitePackageWrapper = import("LitePackageWrapper")
  if LitePackageWrapper then
    local litePackageMgr = LitePackageWrapper.GetInstance(GetGameInstance())
    if litePackageMgr then
      local totalSpace = litePackageMgr:GetDeviceTotalSpace()
      if totalSpace and 0 < totalSpace then
        deviceInfo.storage_size_mb = math.floor(totalSpace / 1048576)
      end
    end
  end
  if UWidgetLayoutLibrary then
    local viewportSize = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
    if viewportSize then
      deviceInfo.screen_resolution = string.format("%dx%d", math.floor(viewportSize.X), math.floor(viewportSize.Y))
    end
  end
  if Server.SDKInfoServer then
    local detailInfo = Server.SDKInfoServer:GetNetWorkDetailInfo()
    if detailInfo and detailInfo ~= "" then
      deviceInfo.network_band = detailInfo
    end
  end
  deviceInfo.app_version = VersionUtil.GetAppVersion() or ""
  deviceInfo.app_arch = "64"
  return deviceInfo
end

-- Original source @FeedBackLogic.lua, lines 152-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.Logic.FeedBackLogic][string:SubmitFeedbackWithLog]
FeedBackLogic.SubmitFeedbackWithLog = function(isUploadLog, params)
  local deviceInfo = FeedBackLogic.CollectDeviceInfo()
  for k, v in pairs(deviceInfo) do
    if params[k] == nil then
      params[k] = v
    end
  end
  Server.FeedBackServer:SubmitFeedbackWithLog(isUploadLog, params)
end

return FeedBackLogic
