-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LiveRadioModule.LiveRadioField
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LiveRadioField = {}

-- Original source =?, lines 52-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:Ctor]
LiveRadioField.Ctor = function(A0_1)
  local L1_1
  L1_1 = {}
  A0_1.liveRadioTitleData = L1_1
  A0_1.bShowEntrance = false
  A0_1.bShowEntranceBefore = false
  A0_1.bShowEntranceRedDot = false
  L1_1 = {}
  A0_1.liveRadioTipsData = L1_1
  A0_1._liveTypeConfig = nil
  A0_1._savedH5VolumeMusic = nil
  A0_1._savedH5VolumeSFX = nil
  A0_1.bH5LiveRadioShowRedDot = false
  A0_1.bH5ShowEntrance = false
  A0_1._h5RedDotClickedThisSession = false
  A0_1._h5LiveRadioUrl = nil
  A0_1._h5LiveRadioSource = nil
  A0_1._isH5LiveRadioOpened = false
end

-- Original source =?, lines 123-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:GetLiveRadioConfig]
LiveRadioField.GetLiveRadioConfig = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1._liveTypeConfig
  if L2_1 == nil then
    L2_1 = Facade
    L2_1 = L2_1.TableManager
    L3_1 = L2_1
    L2_1 = L2_1.GetTable
    L4_1 = "LivestationRadioType"
    L2_1 = L2_1(L3_1, L4_1)
    A0_1._liveTypeConfig = L2_1
  end
  L2_1 = A0_1._liveTypeConfig
  if L2_1 then
    L2_1 = A0_1._liveTypeConfig
    L2_1 = L2_1[A1_1]
    return L2_1
  end
  L2_1 = nil
  return L2_1
end

-- Original source =?, lines 136-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:GetLiveRadioConfigName]
LiveRadioField.GetLiveRadioConfigName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.GetLiveRadioConfig
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L3_1 = L2_1.Name
    return L3_1
  end
  L3_1 = ""
  return L3_1
end

-- Original source =?, lines 147-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:GetLiveRadioConfigIcon]
LiveRadioField.GetLiveRadioConfigIcon = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.GetLiveRadioConfig
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L3_1 = L2_1.Icon
    return L3_1
  end
  L3_1 = ""
  return L3_1
end

-- Original source =?, lines 157-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:GetIsShowEntrance]
LiveRadioField.GetIsShowEntrance = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = A0_1.bShowEntrance
  if L1_1 then
    L1_1 = Module
    L1_1 = L1_1.ModuleSwitcher
    L2_1 = L1_1
    L1_1 = L1_1.CheckModuleSwitcher
    L3_1 = SwitchSystemID
    L3_1 = L3_1.SwitchSystemLiveRadio
    L1_1 = L1_1(L2_1, L3_1)
    L2_1 = EFirstLockResult
    L2_1 = L2_1.Open
    if L1_1 == L2_1 then
      L1_1 = ipairs
      L2_1 = A0_1.liveRadioTitleData
      L1_1, L2_1, L3_1 = L1_1(L2_1)
      for L4_1, L5_1 in L1_1, L2_1, L3_1 do
        L6_1 = ipairs
        L7_1 = L5_1.liveRadioItemData
        L6_1, L7_1, L8_1 = L6_1(L7_1)
        for L9_1, L10_1 in L6_1, L7_1, L8_1 do
          L11_1 = _UPVALUE1_
          L12_1 = "GetIsShowEntrance return true"
          L11_1(L12_1)
          L11_1 = true
          return L11_1
        end
      end
    end
  end
  L1_1 = _UPVALUE1_
  L2_1 = "GetIsShowEntrance return false"
  L1_1(L2_1)
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 172-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:SetLiveRadioData]
LiveRadioField.SetLiveRadioData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  if A1_1 then
    L2_1 = A1_1.button_state
    L3_1 = LiveButtonState
    L3_1 = L3_1.LiveButtonValid
    L2_1 = L2_1 == L3_1
    A0_1.bShowEntrance = L2_1
    L2_1 = A0_1.bShowEntrance
    if not L2_1 then
      L2_1 = A0_1.bShowEntranceBefore
      if L2_1 then
        A0_1.bShowEntranceBefore = false
        A0_1.bShowEntranceRedDot = false
    end
    else
      L2_1 = A0_1.bShowEntrance
      if L2_1 then
        L2_1 = A0_1.bShowEntranceBefore
        if not L2_1 then
          A0_1.bShowEntranceBefore = true
          A0_1.bShowEntranceRedDot = true
        end
      end
    end
    L2_1 = A1_1.group_config
    if L2_1 then
      L2_1 = A1_1.group_config
      L2_1 = L2_1.group_list
      if L2_1 then
        L2_1 = {}
        A0_1.liveRadioTitleData = L2_1
        L2_1 = ipairs
        L3_1 = A1_1.group_config
        L3_1 = L3_1.group_list
        L2_1, L3_1, L4_1 = L2_1(L3_1)
        for L5_1, L6_1 in L2_1, L3_1, L4_1 do
          L7_1 = {}
          L9_1 = A0_1
          L8_1 = A0_1.GetLiveRadioConfigName
          L10_1 = L6_1.radio_type_id
          L8_1 = L8_1(L9_1, L10_1)
          if not L8_1 then
            L8_1 = L6_1.name
          end
          L7_1.liveRadioTypeName = L8_1
          L9_1 = A0_1
          L8_1 = A0_1.GetLiveRadioConfigIcon
          L10_1 = L6_1.radio_type_id
          L8_1 = L8_1(L9_1, L10_1)
          if not L8_1 then
            L8_1 = L6_1.group_icon
          end
          L7_1.liveRadioImgPath = L8_1
          L8_1 = L6_1.radio_type_id
          L7_1.liveRadioTypeID = L8_1
          L8_1 = {}
          L7_1.liveRadioItemData = L8_1
          L8_1 = ipairs
          L9_1 = L6_1.radio_config
          L8_1, L9_1, L10_1 = L8_1(L9_1)
          for L11_1, L12_1 in L8_1, L9_1, L10_1 do
            L13_1 = L7_1.liveRadioItemData
            L14_1 = L7_1.liveRadioItemData
            L14_1 = #L14_1
            L14_1 = L14_1 + 1
            L15_1 = {}
            L16_1 = L12_1.thumbnail
            L15_1.liveRadioCover = L16_1
            L16_1 = L12_1.title
            L15_1.liveRadioTitle = L16_1
            L16_1 = L12_1.live_url
            L15_1.liveRadioUrl = L16_1
            L16_1 = L12_1.stream_id
            L15_1.liveRadioStreamID = L16_1
            L16_1 = L12_1.live_platform
            L15_1.liveRadioPlatform = L16_1
            L16_1 = L12_1.ban_jump
            L15_1.liveRadioBanJump = L16_1
            L16_1 = L12_1.id
            L15_1.liveRadioId = L16_1
            L13_1[L14_1] = L15_1
          end
          L8_1 = A0_1.liveRadioTitleData
          L9_1 = A0_1.liveRadioTitleData
          L9_1 = #L9_1
          L9_1 = L9_1 + 1
          L8_1[L9_1] = L7_1
        end
      end
    end
    L2_1 = A1_1.radio_menu_notice
    if L2_1 then
      L2_1 = A1_1.radio_menu_notice
      L2_1 = L2_1.notice_list
      if L2_1 then
        L2_1 = {}
        A0_1.liveRadioTipsData = L2_1
        L2_1 = ipairs
        L3_1 = A1_1.radio_menu_notice
        L3_1 = L3_1.notice_list
        L2_1, L3_1, L4_1 = L2_1(L3_1)
        for L5_1, L6_1 in L2_1, L3_1, L4_1 do
          L7_1 = A0_1.liveRadioTipsData
          L8_1 = A0_1.liveRadioTipsData
          L8_1 = #L8_1
          L8_1 = L8_1 + 1
          L9_1 = {}
          L10_1 = L6_1.display_content
          L9_1.tipsText = L10_1
          L10_1 = L6_1.url
          L9_1.tipsURL = L10_1
          L10_1 = L6_1.notice_id
          L9_1.tipsID = L10_1
          L7_1[L8_1] = L9_1
        end
      end
    end
    L2_1 = Module
    L2_1 = L2_1.LiveRadio
    L2_1 = L2_1.Config
    L2_1 = L2_1.evtLiveRadioRefresh
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L2_1(L3_1)
  end
end

-- Original source =?, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:CreateTwitchLiveRadioUrl]
LiveRadioField.CreateTwitchLiveRadioUrl = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = string
  L2_1 = L2_1.format
  L3_1 = "https://player.twitch.tv/?channel=%s&parent=www.twitch.com"
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 229-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:DealWithLiveRadioServer]
LiveRadioField.DealWithLiveRadioServer = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Server
  L1_1 = L1_1.LiveRadioServer
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.LiveRadioServer
    L1_1 = L1_1.evtOnLiveRadioConfigChange
    if L1_1 then
      L1_1 = Server
      L1_1 = L1_1.LiveRadioServer
      L1_1 = L1_1.evtOnLiveRadioConfigChange
      L2_1 = L1_1
      L1_1 = L1_1.AddListener
      L3_1 = A0_1.SetLiveRadioData
      L4_1 = A0_1
      L1_1(L2_1, L3_1, L4_1)
    end
  end
  L1_1 = REGION_OVERSEAS
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.LiveRadioServer
    if L1_1 then
      L1_1 = Server
      L1_1 = L1_1.LiveRadioServer
      L1_1 = L1_1.evtOnH5LiveGetContestInfo
      if L1_1 then
        L1_1 = Server
        L1_1 = L1_1.LiveRadioServer
        L1_1 = L1_1.evtOnH5LiveGetContestInfo
        L2_1 = L1_1
        L1_1 = L1_1.AddListener
        L3_1 = A0_1.SetH5LiveRadioData
        L4_1 = A0_1
        L1_1(L2_1, L3_1, L4_1)
      end
      L1_1 = Server
      L1_1 = L1_1.LiveRadioServer
      L1_1 = L1_1.evtOnH5UpdateRedDot
      if L1_1 then
        L1_1 = Server
        L1_1 = L1_1.LiveRadioServer
        L1_1 = L1_1.evtOnH5UpdateRedDot
        L2_1 = L1_1
        L1_1 = L1_1.AddListener
        L3_1 = A0_1.SetH5LiveRedDotData
        L4_1 = A0_1
        L1_1(L2_1, L3_1, L4_1)
      end
    end
  end
end

-- Original source =?, lines 246-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:SetMainPanel]
LiveRadioField.SetMainPanel = function(A0_1, A1_1)
  A0_1._mainPanel = A1_1
  A0_1.bShowEntranceRedDot = false
end

-- Original source =?, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:GetMainPanel]
LiveRadioField.GetMainPanel = function(A0_1)
  local L1_1
  L1_1 = A0_1._mainPanel
  return L1_1
end

-- Original source =?, lines 255-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:RefreshLiveRadioData]
LiveRadioField.RefreshLiveRadioData = function(A0_1)
  local L1_1, L2_1
  L1_1 = Server
  L1_1 = L1_1.LiveRadioServer
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.LiveRadioServer
    L1_1 = L1_1.ReqLiveRadioConfig
    if L1_1 then
      L1_1 = _UPVALUE1_
      L2_1 = "LiveRadioField:RefreshLiveRadioData"
      L1_1(L2_1)
      L1_1 = Server
      L1_1 = L1_1.LiveRadioServer
      L2_1 = L1_1
      L1_1 = L1_1.ReqLiveRadioConfig
      L1_1(L2_1)
    end
  end
end

-- Original source =?, lines 265-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:OnDeclareField]
LiveRadioField.OnDeclareField = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.RefreshLiveRadioData
  L1_1(L2_1)
  L1_1 = Facade
  L1_1 = L1_1.ProtoManager
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtOnTmpRelayConnected
  L2_1 = L1_1
  L1_1 = L1_1.AddListener
  L3_1 = A0_1.RefreshLiveRadioData
  L4_1 = A0_1
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = LuaGlobalEvents
  L1_1 = L1_1.evtManagerShowConfirm_Network
  L2_1 = L1_1
  L1_1 = L1_1.AddListener
  L3_1 = Module
  L3_1 = L3_1.LiveRadio
  L3_1 = L3_1.CloseMainPanel
  L4_1 = Module
  L4_1 = L4_1.LiveRadio
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = Module
  L1_1 = L1_1.Login
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtOnGatewayKickPlayer
  L2_1 = L1_1
  L1_1 = L1_1.AddListener
  L3_1 = Module
  L3_1 = L3_1.LiveRadio
  L3_1 = L3_1.CloseMainPanel
  L4_1 = Module
  L4_1 = L4_1.LiveRadio
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = REGION_OVERSEAS
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RefreshH5LiveRadioData
    L1_1(L2_1)
    L1_1 = Facade
    L1_1 = L1_1.ProtoManager
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtOnTmpRelayConnected
    L2_1 = L1_1
    L1_1 = L1_1.AddListener
    L3_1 = A0_1.RefreshH5LiveRadioData
    L4_1 = A0_1
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = Module
    L1_1 = L1_1.GCloudSDK
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtOnGCloudSDKWebBrowserCallback
    L2_1 = L1_1
    L1_1 = L1_1.AddListener
    L3_1 = Module
    L3_1 = L3_1.LiveRadio
    L3_1 = L3_1.CloseLiveRadioFullScreen
    L4_1 = Module
    L4_1 = L4_1.LiveRadio
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = Module
    L1_1 = L1_1.GCloudSDK
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtOnSDKWebBrowserCallback
    L2_1 = L1_1
    L1_1 = L1_1.AddListener
    L3_1 = Module
    L3_1 = L3_1.LiveRadio
    L3_1 = L3_1.CloseLiveRadioFullScreen
    L4_1 = Module
    L4_1 = L4_1.LiveRadio
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = Module
    L1_1 = L1_1.GCloudSDK
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtOnSDKWebBrowserClose
    L2_1 = L1_1
    L1_1 = L1_1.AddListener
    L3_1 = Module
    L3_1 = L3_1.LiveRadio
    L3_1 = L3_1.CloseLiveRadioFullScreen
    L4_1 = Module
    L4_1 = L4_1.LiveRadio
    L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 284-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:OnClearField]
LiveRadioField.OnClearField = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  A0_1._mainPanel = nil
  L1_1 = Facade
  L1_1 = L1_1.ProtoManager
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtOnTmpRelayConnected
  L2_1 = L1_1
  L1_1 = L1_1.RemoveListener
  L3_1 = Server
  L3_1 = L3_1.LiveRadioServer
  L3_1 = L3_1.ReqLiveRadioConfig
  L4_1 = Server
  L4_1 = L4_1.LiveRadioServer
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = LuaGlobalEvents
  L1_1 = L1_1.evtManagerShowConfirm_Network
  L2_1 = L1_1
  L1_1 = L1_1.RemoveListener
  L3_1 = Module
  L3_1 = L3_1.LiveRadio
  L3_1 = L3_1.CloseMainPanel
  L4_1 = Module
  L4_1 = L4_1.LiveRadio
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = Module
  L1_1 = L1_1.Login
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtOnGatewayKickPlayer
  L2_1 = L1_1
  L1_1 = L1_1.RemoveListener
  L3_1 = Module
  L3_1 = L3_1.LiveRadio
  L3_1 = L3_1.CloseMainPanel
  L4_1 = Module
  L4_1 = L4_1.LiveRadio
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = REGION_OVERSEAS
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.ProtoManager
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtOnTmpRelayConnected
    L2_1 = L1_1
    L1_1 = L1_1.RemoveListener
    L3_1 = A0_1.RefreshH5LiveRadioData
    L4_1 = A0_1
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = Module
    L1_1 = L1_1.GCloudSDK
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtOnGCloudSDKWebBrowserCallback
    L2_1 = L1_1
    L1_1 = L1_1.RemoveListener
    L3_1 = Module
    L3_1 = L3_1.LiveRadio
    L3_1 = L3_1.CloseLiveRadioFullScreen
    L4_1 = Module
    L4_1 = L4_1.LiveRadio
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = Module
    L1_1 = L1_1.GCloudSDK
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtOnSDKWebBrowserCallback
    L2_1 = L1_1
    L1_1 = L1_1.RemoveListener
    L3_1 = Module
    L3_1 = L3_1.LiveRadio
    L3_1 = L3_1.CloseLiveRadioFullScreen
    L4_1 = Module
    L4_1 = L4_1.LiveRadio
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = Module
    L1_1 = L1_1.GCloudSDK
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtOnSDKWebBrowserClose
    L2_1 = L1_1
    L1_1 = L1_1.RemoveListener
    L3_1 = Module
    L3_1 = L3_1.LiveRadio
    L3_1 = L3_1.CloseLiveRadioFullScreen
    L4_1 = Module
    L4_1 = L4_1.LiveRadio
    L1_1(L2_1, L3_1, L4_1)
    L2_1 = A0_1
    L1_1 = A0_1._StopH5RedDotLocalTimer
    L1_1(L2_1)
  end
end

-- Original source =?, lines 303-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:OnDestroyField]
LiveRadioField.OnDestroyField = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  A0_1._mainPanel = nil
  L1_1 = REGION_OVERSEAS
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.LiveRadioServer
    if L1_1 then
      L1_1 = Server
      L1_1 = L1_1.LiveRadioServer
      L1_1 = L1_1.evtOnH5LiveGetContestInfo
      if L1_1 then
        L1_1 = Server
        L1_1 = L1_1.LiveRadioServer
        L1_1 = L1_1.evtOnH5LiveGetContestInfo
        L2_1 = L1_1
        L1_1 = L1_1.RemoveListener
        L3_1 = A0_1.SetH5LiveRadioData
        L4_1 = A0_1
        L1_1(L2_1, L3_1, L4_1)
      end
      L1_1 = Server
      L1_1 = L1_1.LiveRadioServer
      L1_1 = L1_1.evtOnH5UpdateRedDot
      if L1_1 then
        L1_1 = Server
        L1_1 = L1_1.LiveRadioServer
        L1_1 = L1_1.evtOnH5UpdateRedDot
        L2_1 = L1_1
        L1_1 = L1_1.RemoveListener
        L3_1 = A0_1.SetH5LiveRedDotData
        L4_1 = A0_1
        L1_1(L2_1, L3_1, L4_1)
      end
    end
  end
  L2_1 = A0_1
  L1_1 = A0_1._StopH5RedDotLocalTimer
  L1_1(L2_1)
end

-- Original source =?, lines 321-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:GetIsH5ShowEntrance]
LiveRadioField.GetIsH5ShowEntrance = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "LiveRadioField:GetIsH5ShowEntrance"
  L3_1 = A0_1.bH5ShowEntrance
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.bH5ShowEntrance
  return L1_1
end

-- Original source =?, lines 326-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:RefreshH5LiveRadioData]
LiveRadioField.RefreshH5LiveRadioData = function(A0_1)
  local L1_1, L2_1
  L1_1 = Server
  L1_1 = L1_1.LiveRadioServer
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.LiveRadioServer
    L1_1 = L1_1.ReqH5LiveGetContestInfo
    if L1_1 then
      L1_1 = _UPVALUE1_
      L2_1 = "LiveRadioField:RefreshH5LiveRadioData"
      L1_1(L2_1)
      L1_1 = Server
      L1_1 = L1_1.LiveRadioServer
      L2_1 = L1_1
      L1_1 = L1_1.ReqH5LiveGetContestInfo
      L1_1(L2_1)
    end
  end
end

-- Original source =?, lines 333-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:SetH5LiveRadioData]
LiveRadioField.SetH5LiveRadioData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  if A1_1 then
    L2_1 = A1_1.result
    if L2_1 == 0 then
      goto lbl_10
    end
  end
  L2_1 = _ENV
  L3_1 = "LiveRadioField:SetH5LiveRadioData failed"
  L2_1(L3_1)
  do return end
  ::lbl_10::
  L2_1 = A0_1.bH5ShowEntrance
  L3_1 = A1_1.plat_switch
  if not L3_1 then
    L3_1 = false
  end
  A0_1.bH5ShowEntrance = L3_1
  L3_1 = A1_1.url
  A0_1._h5LiveRadioUrl = L3_1
  L3_1 = A1_1.source
  if not L3_1 then
    L3_1 = "100"
  end
  A0_1._h5LiveRadioSource = L3_1
  L3_1 = A0_1._h5LiveRadioUrl
  if L3_1 then
    L3_1 = A0_1._h5LiveRadioUrl
    if L3_1 ~= "" then
      goto lbl_30
    end
  end
  A0_1.bH5ShowEntrance = false
  ::lbl_30::
  if L2_1 then
    L3_1 = A0_1.bH5ShowEntrance
    if not L3_1 then
      A0_1._h5RedDotClickedThisSession = false
    end
  end
  L3_1 = A0_1.bH5ShowEntrance
  if L3_1 then
    L3_1 = _UPVALUE1_.Server
    L3_1 = L3_1.LiveRadioServer
    L4_1 = L3_1
    L3_1 = L3_1.ReqH5LiveGetClickTime
    L3_1(L4_1)
  end
  L3_1 = _UPVALUE2_
  L4_1 = "LiveRadioField:SetH5LiveRadioData"
  L5_1 = A0_1.bH5ShowEntrance
  L6_1 = A0_1._h5LiveRadioUrl
  L7_1 = A0_1._h5LiveRadioSource
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = _UPVALUE2_
  L4_1 = "[H5RedDotDebug] SetH5LiveRadioData: prevShowEntrance="
  L5_1 = L2_1
  L6_1 = ", newShowEntrance="
  L7_1 = A0_1.bH5ShowEntrance
  L8_1 = ", curRedDot="
  L9_1 = A0_1.bH5LiveRadioShowRedDot
  L10_1 = ", clickedThisSession="
  L11_1 = A0_1._h5RedDotClickedThisSession
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L3_1 = A0_1.bH5ShowEntrance
  if L2_1 ~= L3_1 then
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.LiveRadio
    L3_1 = L3_1.Config
    L3_1 = L3_1.evtH5LiveRadioRefresh
    L4_1 = L3_1
    L3_1 = L3_1.Invoke
    L3_1(L4_1)
  end
end

-- Original source =?, lines 364-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:ClearH5RedDot]
LiveRadioField.ClearH5RedDot = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "[H5RedDotDebug] LiveRadioField:ClearH5RedDot called, prev bH5LiveRadioShowRedDot="
  L3_1 = A0_1.bH5LiveRadioShowRedDot
  L1_1(L2_1, L3_1)
  A0_1.bH5LiveRadioShowRedDot = false
  A0_1._h5RedDotClickedThisSession = true
  L2_1 = A0_1
  L1_1 = A0_1._StopH5RedDotLocalTimer
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.LiveRadio
  L1_1 = L1_1.Config
  L1_1 = L1_1.evtH5LiveRedDotRefresh
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
end

-- Original source =?, lines 372-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:SetH5LiveRedDotData]
LiveRadioField.SetH5LiveRedDotData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L2_1 = A0_1.bH5LiveRadioShowRedDot
  A0_1.bH5LiveRadioShowRedDot = false
  L4_1 = A0_1
  L3_1 = A0_1._StopH5RedDotLocalTimer
  L3_1(L4_1)
  L3_1 = A0_1._h5RedDotClickedThisSession
  if L3_1 then
    L3_1 = _ENV
    L4_1 = "[H5RedDotDebug] SetH5LiveRedDotData: skip due to clickedThisSession=true, prevShow="
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
    if L2_1 then
      L3_1 = _UPVALUE1_.Module
      L3_1 = L3_1.LiveRadio
      L3_1 = L3_1.Config
      L3_1 = L3_1.evtH5LiveRedDotRefresh
      L4_1 = L3_1
      L3_1 = L3_1.Invoke
      L3_1(L4_1)
    end
    return
  end
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ClockManager
  L4_1 = L3_1
  L3_1 = L3_1.GetLocalTimestamp
  L3_1 = L3_1(L4_1)
  L4_1 = nil
  L5_1 = A0_1.bH5ShowEntrance
  if L5_1 and A1_1 then
    L4_1 = L3_1 - A1_1
    L5_1 = _UPVALUE2_
    if L4_1 > L5_1 then
      A0_1.bH5LiveRadioShowRedDot = true
    else
      L6_1 = A0_1
      L5_1 = A0_1._StartH5RedDotLocalTimer
      L7_1 = _UPVALUE2_
      L7_1 = L7_1 - L4_1
      L5_1(L6_1, L7_1)
    end
  end
  L5_1 = _ENV
  L6_1 = "[H5RedDotDebug] SetH5LiveRedDotData: bH5ShowEntrance="
  L7_1 = A0_1.bH5ShowEntrance
  L8_1 = ", click_time="
  L9_1 = A1_1
  L10_1 = ", curTime="
  L11_1 = L3_1
  L12_1 = ", elapsed="
  L13_1 = L4_1
  L14_1 = ", INTERVAL="
  L15_1 = _UPVALUE2_
  L16_1 = ", prevShow="
  L17_1 = L2_1
  L18_1 = ", newShow="
  L19_1 = A0_1.bH5LiveRadioShowRedDot
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
  L5_1 = A0_1.bH5LiveRadioShowRedDot
  if L2_1 ~= L5_1 then
    L5_1 = _UPVALUE1_.Module
    L5_1 = L5_1.LiveRadio
    L5_1 = L5_1.Config
    L5_1 = L5_1.evtH5LiveRedDotRefresh
    L6_1 = L5_1
    L5_1 = L5_1.Invoke
    L5_1(L6_1)
  end
end

-- Original source =?, lines 403-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:_StartH5RedDotLocalTimer]
LiveRadioField.StartH5RedDotLocalTimer = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1._StopH5RedDotLocalTimer
  L2_1(L3_1)
  if A1_1 <= 0 then
    return
  end
  L2_1 = Timer
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = A1_1
  L5_1 = 1
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  A0_1._h5RedDotLocalTimer = L2_1
  L2_1 = A0_1._h5RedDotLocalTimer
  L3_1 = L2_1
  L2_1 = L2_1.AddListener
  L4_1 = A0_1._OnH5RedDotLocalTimerTick
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = A0_1._h5RedDotLocalTimer
  L3_1 = L2_1
  L2_1 = L2_1.Start
  L2_1(L3_1)
end

-- Original source =?, lines 414-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:_StopH5RedDotLocalTimer]
LiveRadioField.StopH5RedDotLocalTimer = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._h5RedDotLocalTimer
  if L1_1 then
    L1_1 = A0_1._h5RedDotLocalTimer
    L2_1 = L1_1
    L1_1 = L1_1.Release
    L1_1(L2_1)
    A0_1._h5RedDotLocalTimer = nil
  end
end

-- Original source =?, lines 423-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:_OnH5RedDotLocalTimerTick]
LiveRadioField.OnH5RedDotLocalTimerTick = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "[H5RedDotDebug] _OnH5RedDotLocalTimerTick fired, bH5ShowEntrance="
  L3_1 = A0_1.bH5ShowEntrance
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1._StopH5RedDotLocalTimer
  L1_1(L2_1)
  L1_1 = A0_1.bH5ShowEntrance
  if L1_1 then
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.LiveRadioServer
    L2_1 = L1_1
    L1_1 = L1_1.ReqH5LiveGetContestInfo
    L1_1(L2_1)
  end
end

-- Original source =?, lines 431-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:SetH5SavedVolume]
LiveRadioField.SetH5SavedVolume = function(A0_1)
  local L1_1, L2_1
  L1_1 = Module
  L1_1 = L1_1.SystemSetting
  L2_1 = L1_1
  L1_1 = L1_1.GetVolumeMusic
  L1_1 = L1_1(L2_1)
  A0_1._savedH5VolumeMusic = L1_1
  L1_1 = Module
  L1_1 = L1_1.SystemSetting
  L2_1 = L1_1
  L1_1 = L1_1.GetVolumeSFX
  L1_1 = L1_1(L2_1)
  A0_1._savedH5VolumeSFX = L1_1
end

-- Original source =?, lines 436-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioField][string:GetH5SavedVolume]
LiveRadioField.GetH5SavedVolume = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._savedH5VolumeMusic
  L2_1 = A0_1._savedH5VolumeSFX
  return L1_1, L2_1
end

return LiveRadioField
