-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyTopBar = {}

-- Original source =?, lines 22-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:Ctor]
LobbyTopBar.Ctor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "wtPlayHead"
  L4_1 = _ENV
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtPlayHead = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "DFHorizontalBox_Left"
  L4_1 = _UPVALUE1_.UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtHbLeftTop = L1_1
  L1_1 = {}
  A0_1._reddotProxyTable = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "DFVerticalBox_0"
  L4_1 = _UPVALUE1_.UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtVbLeftTop = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "WBP_Hall_Announcement"
  L4_1 = _UPVALUE1_.Announcement
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtAnnouncementPanel = L1_1
  L1_1 = A0_1._wtAnnouncementPanel
  L2_1 = L1_1
  L1_1 = L1_1.Collapsed
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "wtDownloadBtn"
  L4_1 = _UPVALUE1_.UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtDownloadWidget = L1_1
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.ReddotTrie
  L2_1 = L1_1
  L1_1 = L1_1.CreateReddotIns
  L3_1 = A0_1._wtDownloadWidget
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._wtDownloadRedDotWidget = L1_1
  L1_1 = A0_1._wtDownloadWidget
  L2_1 = L1_1
  L1_1 = L1_1.Wnd
  L3_1 = "wtSetupBtn"
  L4_1 = _UPVALUE1_.UIButton
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtDownloadBtn = L1_1
  L1_1 = A0_1._wtDownloadBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnClicked"
  L4_1 = A0_1._OnDownloadBtnClick
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "DFImage_Invisibility"
  L4_1 = _UPVALUE1_.UIImage
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtImage_Invisibility = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "wtAllBtn"
  L4_1 = _UPVALUE2_
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtAllBtnDrawView = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "WBP_Common_LobbyDraw"
  L4_1 = _UPVALUE3_
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtLobbyDrawView = L1_1
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1._wtAllBtnDrawView
    L2_1 = L1_1
    L1_1 = L1_1.Collapsed
    L1_1(L2_1)
    L1_1 = A0_1._wtLobbyDrawView
    L2_1 = L1_1
    L1_1 = L1_1.Collapsed
    L1_1(L2_1)
    L1_1 = A0_1._wtPlayHead
    L2_1 = L1_1
    L1_1 = L1_1.Collapsed
    L1_1(L2_1)
    L1_1 = A0_1._wtDownloadBtn
    L2_1 = L1_1
    L1_1 = L1_1.Collapsed
    L1_1(L2_1)
    L1_1 = A0_1._wtDownloadWidget
    L2_1 = L1_1
    L1_1 = L1_1.Collapsed
    L1_1(L2_1)
  end
end

-- Original source =?, lines 66-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:OnShowBegin].<upvalue:_origOnShowBegin>
LobbyTopBar.OnShowBegin = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "LobbyTopBar:OnShowBegin"
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.InitStaticTopBarButtons
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.InitDynamicLeftTopBarButtons
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.InitRecoveryHallTip
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.InitReflowTip
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.InitDownloadReddotMobile
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.CommonBar
  L2_1 = L1_1
  L1_1 = L1_1.SetIsLobbyTopBarShow
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.CommonBar
  L1_1 = L1_1.Config
  L1_1 = L1_1.evtLobbyTopBarShow
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.CheckDownloadReddotMobile
  L1_1(L2_1)
end

-- Original source =?, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:OnShow]
LobbyTopBar.OnShow = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "LobbyTopBar:OnShow"
  L1_1(L2_1)
end

-- Original source =?, lines 82-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:InitReflowTip].<upvalue:_origInitReflowTip>
LobbyTopBar.InitReflowTip = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    return
  end
  L1_1 = Server
  L1_1 = L1_1.ArmedForceServer
  L2_1 = L1_1
  L1_1 = L1_1.GetCurArmedForceMode
  L1_1 = L1_1(L2_1)
  L2_1 = Module
  L2_1 = L2_1.PlayerReturn
  L3_1 = L2_1
  L2_1 = L2_1.IsActive
  L4_1 = L1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L4_1 = A0_1
    L3_1 = A0_1._AddReflowTipWidget
    L3_1(L4_1)
    return
  else
    L3_1 = Server
    L3_1 = L3_1.TipsRecordServer
    L4_1 = L3_1
    L3_1 = L3_1.SetBoolean
    L5_1 = Server
    L5_1 = L5_1.TipsRecordServer
    L5_1 = L5_1.keys
    L5_1 = L5_1.PlayerReturnClickEntrance
    L6_1 = false
    L3_1(L4_1, L5_1, L6_1)
    L4_1 = A0_1
    L3_1 = A0_1._RemoveReflowTipWidget
    L3_1(L4_1)
  end
end

-- Original source =?, lines 99-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:InitStaticTopBarButtons]
LobbyTopBar.InitStaticTopBarButtons = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = {}
  L2_1 = Server
  L2_1 = L2_1.AccountServer
  L3_1 = L2_1
  L2_1 = L2_1.GetPlayerId
  L2_1 = L2_1(L3_1)
  L1_1.player_id = L2_1
  L2_1 = Server
  L2_1 = L2_1.RoleInfoServer
  L2_1 = L2_1.nickName
  if not L2_1 then
    L2_1 = ""
  end
  L1_1.nick_name = L2_1
  L2_1 = Server
  L2_1 = L2_1.RoleInfoServer
  L2_1 = L2_1.picUrl
  L1_1.pic_url = L2_1
  L2_1 = Server
  L2_1 = L2_1.RoleInfoServer
  L2_1 = L2_1.accountLevel
  L1_1.level = L2_1
  L2_1 = Server
  L2_1 = L2_1.RoleInfoServer
  L2_1 = L2_1.seasonLevel
  L1_1.season_lvl = L2_1
  L2_1 = Server
  L2_1 = L2_1.RoleInfoServer
  L2_1 = L2_1.gender
  L1_1.gender = L2_1
  L1_1.safehouse_degree = 0
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentGameFlow
  L2_1 = L2_1(L3_1)
  L3_1 = Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.CheckMainFlowSOL
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L3_1 = Server
    L3_1 = L3_1.RoleInfoServer
    L3_1 = L3_1.seasonLevel
    L1_1.level = L3_1
  else
    L3_1 = Server
    L3_1 = L3_1.RoleInfoServer
    L3_1 = L3_1.accountLevel
    L1_1.level = L3_1
  end
  L3_1 = A0_1._wtPlayHead
  L4_1 = L3_1
  L3_1 = L3_1.InitPortrait
  L5_1 = L1_1
  L6_1 = HeadIconType
  L6_1 = L6_1.HeadPerInformat
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = Server
  L3_1 = L3_1.ArmedForceServer
  L4_1 = L3_1
  L3_1 = L3_1.GetCurArmedForceMode
  L3_1 = L3_1(L4_1)
  L4_1 = DFHD_LUA
  if L4_1 == 0 then
    L4_1 = EArmedForceMode
    L4_1 = L4_1.SOL
    if L3_1 == L4_1 then
      L4_1 = A0_1._wtPlayHead
      L5_1 = L4_1
      L4_1 = L4_1.SetLogClickId
      L6_1 = _UPVALUE1_.SOLLobbyRoleInfo
      L4_1(L5_1, L6_1)
    else
      L4_1 = A0_1._wtPlayHead
      L5_1 = L4_1
      L4_1 = L4_1.SetLogClickId
      L6_1 = _UPVALUE1_.MPLobbyRoleInfo
      L4_1(L5_1, L6_1)
    end
  else
  end
  L4_1 = Module
  L4_1 = L4_1.LiveRadio
  if L4_1 then
    L4_1 = Module
    L4_1 = L4_1.LiveRadio
    L4_1 = L4_1.Config
    if L4_1 then
      L4_1 = Module
      L4_1 = L4_1.LiveRadio
      L4_1 = L4_1.Config
      L4_1 = L4_1.evtLiveRadioRefresh
      if L4_1 then
        L4_1 = Module
        L4_1 = L4_1.LiveRadio
        L4_1 = L4_1.Config
        L4_1 = L4_1.evtLiveRadioRefresh
        L5_1 = L4_1
        L4_1 = L4_1.AddListener
        L6_1 = A0_1._RefreshLiveRadioBtn
        L7_1 = A0_1
        L4_1(L5_1, L6_1, L7_1)
      end
    end
  end
  L4_1 = REGION_OVERSEAS
  if L4_1 then
    L4_1 = Module
    L4_1 = L4_1.LiveRadio
    if L4_1 then
      L4_1 = Module
      L4_1 = L4_1.LiveRadio
      L4_1 = L4_1.Config
      if L4_1 then
        L4_1 = Module
        L4_1 = L4_1.LiveRadio
        L4_1 = L4_1.Config
        L4_1 = L4_1.evtH5LiveRadioRefresh
        if L4_1 then
          L4_1 = Module
          L4_1 = L4_1.LiveRadio
          L4_1 = L4_1.Config
          L4_1 = L4_1.evtH5LiveRadioRefresh
          L5_1 = L4_1
          L4_1 = L4_1.AddListener
          L6_1 = A0_1._RefreshH5LiveRadioBtn
          L7_1 = A0_1
          L4_1(L5_1, L6_1, L7_1)
        end
      end
    end
  end
  L4_1 = _UPVALUE2_
  L5_1 = L4_1
  L4_1 = L4_1.IsSupportLitePackage
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = A0_1.tickHandle
    if L4_1 then
      L4_1 = A0_1.tickHandle
      L5_1 = L4_1
      L4_1 = L4_1.Release
      L4_1(L5_1)
      A0_1.tickHandle = nil
    end
    L4_1 = _UPVALUE2_
    L5_1 = L4_1
    L4_1 = L4_1.IsAllQuestDownloaded
    L4_1 = L4_1(L5_1)
    if L4_1 == false then
      L5_1 = A0_1._wtDownloadWidget
      L6_1 = L5_1
      L5_1 = L5_1.Visible
      L5_1(L6_1)
      L5_1 = Timer
      L6_1 = L5_1
      L5_1 = L5_1.NewIns
      L7_1 = 1
      L8_1 = 0
      L5_1 = L5_1(L6_1, L7_1, L8_1)
      A0_1.tickHandle = L5_1
      L5_1 = A0_1.tickHandle
      L6_1 = L5_1
      L5_1 = L5_1.AddListener
      
      function L7_1()
        local L0_2, L1_2
        L0_2 = A0_1
        L1_2 = L0_2
        L0_2 = L0_2._OnDownloadEventUpdate
        L0_2(L1_2)
      end
      
      L8_1 = A0_1
      L5_1(L6_1, L7_1, L8_1)
      L5_1 = A0_1.tickHandle
      L6_1 = L5_1
      L5_1 = L5_1.Start
      L5_1(L6_1)
    else
      L5_1 = A0_1._wtDownloadWidget
      L6_1 = L5_1
      L5_1 = L5_1.Collapsed
      L5_1(L6_1)
    end
    L5_1 = _UPVALUE2_
    L6_1 = L5_1
    L5_1 = L5_1.IsQuestDownloading
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L6_1 = A0_1._wtDownloadWidget
      L7_1 = L6_1
      L6_1 = L6_1.PlayAnimation
      L8_1 = A0_1._wtDownloadWidget
      L8_1 = L8_1.WBP_Hall_TopLeft_loop
      L9_1 = 0
      L10_1 = 0
      L11_1 = EUMGSequencePlayMode
      L11_1 = L11_1.Forward
      L12_1 = 1
      L13_1 = true
      L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
    end
  end
  L4_1 = L1_1.player_id
  L5_1 = Server
  L5_1 = L5_1.AccountServer
  L6_1 = L5_1
  L5_1 = L5_1.GetPlayerId
  L5_1 = L5_1(L6_1)
  if L4_1 == L5_1 then
    L4_1 = Module
    L4_1 = L4_1.Friend
    L5_1 = L4_1
    L4_1 = L4_1.GetSelfLoginInvisible
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L4_1 = A0_1._wtImage_Invisibility
      L5_1 = L4_1
      L4_1 = L4_1.SetVisibility
      L6_1 = ESlateVisibility
      L6_1 = L6_1.SelfHitTestInvisible
      L4_1(L5_1, L6_1)
  end
  else
    L4_1 = A0_1._wtImage_Invisibility
    L5_1 = L4_1
    L4_1 = L4_1.Collapsed
    L4_1(L5_1)
  end
end

-- Original source =?, lines 185-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:InitDynamicLeftTopBarButtons]
LobbyTopBar.InitDynamicLeftTopBarButtons = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L1_1 = Module
  L1_1 = L1_1.CommonBar
  L1_1 = L1_1.Config
  L2_1 = nil
  L3_1 = 0
  L4_1 = 0
  L5_1 = Facade
  L5_1 = L5_1.UIManager
  L6_1 = L5_1
  L5_1 = L5_1.RemoveSubUIByParent
  L7_1 = A0_1
  L8_1 = A0_1._wtHbLeftTop
  L5_1(L6_1, L7_1, L8_1)
  L6_1 = A0_1
  L5_1 = A0_1.ReleaseReddotProxies
  L5_1(L6_1)
  L5_1 = L1_1.MobileTopLeftTabInfo
  if L5_1 then
    L5_1 = next
    L6_1 = L1_1.MobileTopLeftTabInfo
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L5_1 = ipairs
      L6_1 = L1_1.MobileTopLeftTabInfo
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L10_1 = Module
        L10_1 = L10_1.CommonBar
        L10_1 = L10_1.Field
        L11_1 = L10_1
        L10_1 = L10_1.CheckTabBtnShow
        L12_1 = L9_1
        L10_1 = L10_1(L11_1, L12_1)
        if L10_1 then
          L10_1 = nil
          L11_1 = L9_1.enName
          if L11_1 == "MicroOfficialWeb" then
            L11_1 = Facade
            L11_1 = L11_1.UIManager
            L12_1 = L11_1
            L11_1 = L11_1.AddSubUI
            L13_1 = A0_1
            L14_1 = UIName2ID
            L14_1 = L14_1.TopBarButtonLeftMicroOfficial
            L15_1 = A0_1._wtHbLeftTop
            L16_1 = L8_1
            L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1)
            L10_1 = L11_1
          else
            L11_1 = REGION_OVERSEAS
            if L11_1 then
              L11_1 = L9_1.enName
              if L11_1 == "H5LiveRadio" then
                L11_1 = Facade
                L11_1 = L11_1.UIManager
                L12_1 = L11_1
                L11_1 = L11_1.AddSubUI
                L13_1 = A0_1
                L14_1 = UIName2ID
                L14_1 = L14_1.TopBarButtonLeftH5LiveRadio_OS
                L15_1 = A0_1._wtHbLeftTop
                L16_1 = L8_1
                L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1)
                L10_1 = L11_1
            end
            else
              L11_1 = Facade
              L11_1 = L11_1.UIManager
              L12_1 = L11_1
              L11_1 = L11_1.AddSubUI
              L13_1 = A0_1
              L14_1 = UIName2ID
              L14_1 = L14_1.TopBarButtonLeft
              L15_1 = A0_1._wtHbLeftTop
              L16_1 = L8_1
              L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1)
              L10_1 = L11_1
            end
          end
          L11_1 = getfromweak
          L12_1 = L10_1
          L11_1 = L11_1(L12_1)
          if L11_1 then
            L12_1 = L9_1.iconID
            if L12_1 then
              L13_1 = L11_1
              L12_1 = L11_1.SetBtnIcon
              L14_1 = L9_1.iconID
              L12_1(L13_1, L14_1)
            end
            L12_1 = L9_1.firstLockID
            if not L12_1 then
              L12_1 = false
            end
            L13_1 = L9_1.secondLockID
            if not L13_1 then
              L13_1 = false
            end
            L14_1 = {}
            L14_1.firstLockID = L12_1
            L14_1.secondLockID = L13_1
            L15_1 = L9_1.openUIID
            L14_1.uiNavID = L15_1
            L15_1 = L9_1.openFaildFunc
            L14_1.fFailedCallback = L15_1
            L14_1.failedCallbackCaller = nil
            L15_1 = L9_1.customCheckFunc
            L14_1.fCustomLockChecker = L15_1
            L14_1.customLockCheckerCaller = nil
            L15_1 = _UPVALUE1_.InitBarBtnClickedState
            L16_1 = L11_1
            L17_1 = L9_1.openFunc
            L18_1 = L14_1
            L15_1(L16_1, L17_1, L18_1)
            L16_1 = L11_1
            L15_1 = L11_1.SetLastBtnShow
            L17_1 = false
            L15_1(L16_1, L17_1)
            L16_1 = L11_1
            L15_1 = L11_1.IsVisible
            L15_1 = L15_1(L16_1)
            if L15_1 and L2_1 == nil then
              L2_1 = L11_1
            end
            L16_1 = L11_1
            L15_1 = L11_1.IsVisible
            L15_1 = L15_1(L16_1)
            if L15_1 then
              L16_1 = L11_1
              L15_1 = L11_1.GetRenderOpacity
              L15_1 = L15_1(L16_1)
              if 0 < L15_1 then
                L3_1 = L3_1 + 1
              end
            end
            if 1 < L3_1 then
              L15_1 = L11_1.Slot
              L16_1 = L15_1
              L15_1 = L15_1.SetPadding
              L17_1 = FMargin
              L18_1 = 39
              L19_1 = 0
              L20_1 = 0
              L21_1 = 0
              L17_1, L18_1, L19_1, L20_1, L21_1 = L17_1(L18_1, L19_1, L20_1, L21_1)
              L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1)
            end
            
            function L15_1(A0_2)
              local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
              L1_2 = import
              L2_2 = "Anchors"
              L1_2 = L1_2(L2_2)
              L2_2 = L1_2
              L2_2 = L2_2()
              L3_2 = FVector2D
              L4_2 = 1
              L5_2 = 0
              L3_2 = L3_2(L4_2, L5_2)
              L2_2.Minimum = L3_2
              L3_2 = FVector2D
              L4_2 = 1
              L5_2 = 0
              L3_2 = L3_2(L4_2, L5_2)
              L2_2.Maximum = L3_2
              L3_2 = A0_2.Slot
              L5_2 = L3_2
              L4_2 = L3_2.SetAnchors
              L6_2 = L2_2
              L4_2(L5_2, L6_2)
              L5_2 = L3_2
              L4_2 = L3_2.SetPosition
              L6_2 = FVector2D
              L7_2 = 0
              L8_2 = 0
              L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
              L4_2(L5_2, L6_2, L7_2, L8_2)
              L5_2 = L3_2
              L4_2 = L3_2.SetAlignment
              L6_2 = FVector2D
              L7_2 = 1
              L8_2 = 0
              L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
              L4_2(L5_2, L6_2, L7_2, L8_2)
            end
            
            L16_1 = L9_1.reddotTrieTabRegItem
            if L16_1 then
              L17_1 = A0_1._reddotProxyTable
              L17_1 = L17_1[L8_1]
              if not L17_1 then
                L17_1 = next
                L18_1 = L16_1
                L17_1 = L17_1(L18_1)
                if L17_1 then
                  L17_1 = Module
                  L17_1 = L17_1.ReddotTrie
                  L18_1 = L17_1
                  L17_1 = L17_1.RegisterStaticReddotDotWithConfig
                  L20_1 = L11_1
                  L19_1 = L11_1.BP_GetReddotPanel
                  L19_1 = L19_1(L20_1)
                  L20_1 = L16_1.reddotDataConfigWithStyleList
                  L17_1 = L17_1(L18_1, L19_1, L20_1)
                  L19_1 = L17_1
                  L18_1 = L17_1.SetDotPlaceMode
                  L20_1 = EReddotPlaceMode
                  L20_1 = L20_1.Custom
                  L21_1 = L15_1
                  L18_1(L19_1, L20_1, L21_1)
                  L18_1 = A0_1._reddotProxyTable
                  L19_1 = {}
                  L20_1 = L16_1.uiNavId
                  L21_1 = L17_1
                  L19_1.bNewReddotTrie = true
                  L19_1[1] = L20_1
                  L19_1[2] = L21_1
                  L18_1[L8_1] = L19_1
                end
              end
            end
            L17_1 = Module
            L17_1 = L17_1.Guide
            L18_1 = L17_1
            L17_1 = L17_1.AddGuideWidgetProxy
            L19_1 = string
            L19_1 = L19_1.format
            L20_1 = Module
            L20_1 = L20_1.Guide
            L20_1 = L20_1.Config
            L20_1 = L20_1.EGuideProxyWidget
            L20_1 = L20_1.guideProxyLobbyTopBarLeftFormat
            L21_1 = L9_1.enName
            L19_1 = L19_1(L20_1, L21_1)
            L20_1 = L11_1
            L17_1(L18_1, L19_1, L20_1)
            L4_1 = L4_1 + 1
          end
        end
      end
      if L2_1 then
        L5_1 = L2_1.SetLastBtnShow
        if L5_1 then
          L6_1 = L2_1
          L5_1 = L2_1.SetLastBtnShow
          L7_1 = true
          L5_1(L6_1, L7_1)
        end
      end
    end
  end
  if 1 <= L3_1 then
    L5_1 = A0_1._wtHbLeftTop
    L6_1 = L5_1
    L5_1 = L5_1.SetVisibility
    L7_1 = ESlateVisibility
    L7_1 = L7_1.Visible
    L5_1(L6_1, L7_1)
  else
    L5_1 = A0_1._wtHbLeftTop
    L6_1 = L5_1
    L5_1 = L5_1.SetVisibility
    L7_1 = ESlateVisibility
    L7_1 = L7_1.Collapsed
    L5_1(L6_1, L7_1)
  end
end

-- Original source =?, lines 293-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:InitRecoveryHallTip]
LobbyTopBar.InitRecoveryHallTip = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = Server
  L1_1 = L1_1.ArmedForceServer
  L2_1 = L1_1
  L1_1 = L1_1.GetCurArmedForceMode
  L1_1 = L1_1(L2_1)
  L2_1 = Server
  L2_1 = L2_1.RecoveryServer
  L3_1 = L2_1
  L2_1 = L2_1.IsInRecoveryState
  L2_1 = L2_1(L3_1)
  if L1_1 and L2_1 then
    L3_1 = EArmedForceMode
    L3_1 = L3_1.SOL
    if L1_1 == L3_1 then
      L3_1 = A0_1._wtRecoveryTipID
      if L3_1 ~= nil then
        L4_1 = A0_1
        L3_1 = A0_1._RemoveRecoveryHallTip
        L3_1(L4_1)
      end
      L3_1 = Facade
      L3_1 = L3_1.UIManager
      L4_1 = L3_1
      L3_1 = L3_1.AddSubUIAtIndex
      L5_1 = A0_1
      L6_1 = UIName2ID
      L6_1 = L6_1.RecoveryHallTips
      L7_1 = 0
      L8_1 = A0_1._wtVbLeftTop
      L3_1, L4_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
      L5_1 = getfromweak
      L6_1 = L3_1
      L5_1 = L5_1(L6_1)
      A0_1._wtRecoveryTipButton = L5_1
      L5_1 = UWidgetLayoutLibrary
      L5_1 = L5_1.SlotAsVerticalBoxSlot
      L6_1 = A0_1._wtRecoveryTipButton
      L5_1 = L5_1(L6_1)
      if L5_1 then
        L7_1 = L5_1
        L6_1 = L5_1.SetHorizontalAlignment
        L8_1 = _UPVALUE1_.HAlign_Left
        L6_1(L7_1, L8_1)
      end
      A0_1._wtRecoveryTipID = L4_1
      L7_1 = A0_1
      L6_1 = A0_1.AddLuaEvent
      L8_1 = Server
      L8_1 = L8_1.RecoveryServer
      L8_1 = L8_1.Events
      L8_1 = L8_1.evtUpdateRecoveryAmount
      L9_1 = A0_1._OnUpdateRecoveryAmount
      L10_1 = A0_1
      L6_1(L7_1, L8_1, L9_1, L10_1)
      L7_1 = A0_1
      L6_1 = A0_1.AddLuaEvent
      L8_1 = Server
      L8_1 = L8_1.RecoveryServer
      L8_1 = L8_1.Events
      L8_1 = L8_1.evtSumbitedRecoverySuccess
      L9_1 = A0_1._OnUpdateRecoveryAmount
      L10_1 = A0_1
      L6_1(L7_1, L8_1, L9_1, L10_1)
    end
  end
end

-- Original source =?, lines 315-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_OnUpdateRecoveryAmount]
LobbyTopBar.OnUpdateRecoveryAmount = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1
  if A2_1 then
    L4_1 = A0_1
    L3_1 = A0_1._RemoveRecoveryHallTip
    L3_1(L4_1)
  end
end

-- Original source =?, lines 321-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_RemoveRecoveryHallTip]
LobbyTopBar.RemoveRecoveryHallTip = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveSubUI
  L3_1 = A0_1
  L4_1 = UIName2ID
  L4_1 = L4_1.RecoveryHallTips
  L5_1 = A0_1._wtRecoveryTipID
  L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._wtRecoveryTipID = nil
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Server
  L3_1 = L3_1.RecoveryServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtUpdateRecoveryAmount
  L4_1 = A0_1._OnUpdateRecoveryAmount
  L1_1(L2_1, L3_1, L4_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Server
  L3_1 = L3_1.RecoveryServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtSumbitedRecoverySuccess
  L4_1 = A0_1._OnUpdateRecoveryAmount
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 328-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:OnHideBegin]
LobbyTopBar.OnHideBegin = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "LobbyTopBar:OnHideBegin"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.CommonBar
  L2_1 = L1_1
  L1_1 = L1_1.SetIsLobbyTopBarShow
  L3_1 = false
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.CommonBar
  L1_1 = L1_1.Config
  L1_1 = L1_1.evtLobbyTopBarHide
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
end

-- Original source =?, lines 335-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:OnHide].<upvalue:_origOnHide>
LobbyTopBar.OnHide = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "LobbyTopBar:OnHide"
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.ReleaseReddotProxies
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = L1_1
  L1_1 = L1_1.IsSupportLitePackage
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = A0_1.tickHandle
    if L1_1 then
      L1_1 = A0_1.tickHandle
      L2_1 = L1_1
      L1_1 = L1_1.Release
      L1_1(L2_1)
      A0_1.tickHandle = nil
    end
  end
  L1_1 = _UPVALUE2_.Server
  L1_1 = L1_1.ArmedForceServer
  L2_1 = L1_1
  L1_1 = L1_1.GetCurArmedForceMode
  L1_1 = L1_1(L2_1)
  L2_1 = A0_1._wtRecoveryTipID
  if L2_1 and L1_1 then
    L2_1 = _UPVALUE2_.EArmedForceMode
    L2_1 = L2_1.SOL
    if L1_1 == L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1._RemoveRecoveryHallTip
      L2_1(L3_1)
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1._RemoveReflowTipWidget
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.RemoveDownloadReddotMobile
  L2_1(L3_1)
end

-- Original source =?, lines 364-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_AddReflowTipWidget]
LobbyTopBar.AddReflowTipWidget = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1
  L1_1 = A0_1._RemoveReflowTipWidget
  L1_1(L2_1)
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.AddSubUIAtIndex
  L3_1 = A0_1
  L4_1 = UIName2ID
  L4_1 = L4_1.PlayerReturnEntrance
  L5_1 = 1
  L6_1 = A0_1._wtVbLeftTop
  L1_1, L2_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  A0_1._wtReflowTipID = L2_1
end

-- Original source =?, lines 370-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_RemoveReflowTipWidget]
LobbyTopBar.RemoveReflowTipWidget = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = A0_1._wtReflowTipID
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.RemoveSubUI
    L3_1 = A0_1
    L4_1 = UIName2ID
    L4_1 = L4_1.PlayerReturnEntrance
    L5_1 = A0_1._wtReflowTipID
    L1_1(L2_1, L3_1, L4_1, L5_1)
    A0_1._wtReflowTipID = nil
  end
end

-- Original source =?, lines 383-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:OnClose].<upvalue:_origOnClose>
LobbyTopBar.OnClose = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "LobbyTopBar:OnClose"
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.ReleaseReddotProxies
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.LiveRadio
  if L1_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.LiveRadio
    L1_1 = L1_1.Config
    if L1_1 then
      L1_1 = _UPVALUE1_.Module
      L1_1 = L1_1.LiveRadio
      L1_1 = L1_1.Config
      L1_1 = L1_1.evtLiveRadioRefresh
      if L1_1 then
        L1_1 = _UPVALUE1_.Module
        L1_1 = L1_1.LiveRadio
        L1_1 = L1_1.Config
        L1_1 = L1_1.evtLiveRadioRefresh
        L2_1 = L1_1
        L1_1 = L1_1.RemoveListener
        L3_1 = A0_1._RefreshLiveRadioBtn
        L4_1 = A0_1
        L1_1(L2_1, L3_1, L4_1)
      end
    end
  end
  L1_1 = _UPVALUE1_.REGION_OVERSEAS
  if L1_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.LiveRadio
    if L1_1 then
      L1_1 = _UPVALUE1_.Module
      L1_1 = L1_1.LiveRadio
      L1_1 = L1_1.Config
      if L1_1 then
        L1_1 = _UPVALUE1_.Module
        L1_1 = L1_1.LiveRadio
        L1_1 = L1_1.Config
        L1_1 = L1_1.evtH5LiveRadioRefresh
        if L1_1 then
          L1_1 = _UPVALUE1_.Module
          L1_1 = L1_1.LiveRadio
          L1_1 = L1_1.Config
          L1_1 = L1_1.evtH5LiveRadioRefresh
          L2_1 = L1_1
          L1_1 = L1_1.RemoveListener
          L3_1 = A0_1._RefreshH5LiveRadioBtn
          L4_1 = A0_1
          L1_1(L2_1, L3_1, L4_1)
        end
      end
    end
  end
  L1_1 = _UPVALUE2_
  L2_1 = L1_1
  L1_1 = L1_1.IsSupportLitePackage
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = A0_1.tickHandle
    if L1_1 then
      L1_1 = A0_1.tickHandle
      L2_1 = L1_1
      L1_1 = L1_1.Release
      L1_1(L2_1)
      A0_1.tickHandle = nil
    end
  end
end

-- Original source =?, lines 408-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:ReleaseReddotProxies]
LobbyTopBar.ReleaseReddotProxies = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = pairs
  L2_1 = A0_1._reddotProxyTable
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = Module
    L6_1 = L6_1.ReddotTrie
    L7_1 = L6_1
    L6_1 = L6_1.UnRegisterStaticReddotDot
    L8_1 = L5_1[2]
    L6_1(L7_1, L8_1)
  end
  L1_1 = {}
  A0_1._reddotProxyTable = L1_1
end

-- Original source =?, lines 420-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_RefreshH5LiveRadioBtn]
LobbyTopBar.RefreshH5LiveRadioBtn = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.InitDynamicLeftTopBarButtons
  L1_1(L2_1)
end

-- Original source =?, lines 425-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_OnDownloadBtnClick]
LobbyTopBar.OnDownloadBtnClick = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Module
  L1_1 = L1_1.LitePackage
  L2_1 = L1_1
  L1_1 = L1_1.ShowMainPanel
  L3_1 = true
  L4_1 = nil
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = Server
  L1_1 = L1_1.ArmedForceServer
  L2_1 = L1_1
  L1_1 = L1_1.GetCurArmedForceMode
  L1_1 = L1_1(L2_1)
  L2_1 = DFHD_LUA
  if L2_1 == 0 then
    L2_1 = EArmedForceMode
    L2_1 = L2_1.SOL
    if L1_1 == L2_1 then
      L2_1 = _UPVALUE1_.SignButtonClicked
      L3_1 = _UPVALUE2_.SOLLobbyDownload
      L2_1(L3_1)
    else
      L2_1 = _UPVALUE1_.SignButtonClicked
      L3_1 = _UPVALUE2_.MPLobbyDownload
      L2_1(L3_1)
    end
  else
  end
end

-- Original source =?, lines 441-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_OnLiveStreamBtnClick]
LobbyTopBar.OnLiveStreamBtnClick = function(A0_1)
  local L1_1, L2_1
  L1_1 = Module
  L1_1 = L1_1.LiveRadio
  L2_1 = L1_1
  L1_1 = L1_1.ShowMainPanel
  L1_1(L2_1)
end

-- Original source =?, lines 451-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_OnDownloadProgress]
LobbyTopBar.OnDownloadProgress = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1
  L5_1 = A0_1
  L4_1 = A0_1._OnDownloadEventUpdate
  L4_1(L5_1)
end

-- Original source =?, lines 455-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_OnDownloadResult]
LobbyTopBar.OnDownloadResult = function(A0_1, A1_1)
  local L2_1, L3_1
  L3_1 = A0_1
  L2_1 = A0_1._OnDownloadEventUpdate
  L2_1(L3_1)
end

-- Original source =?, lines 459-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_OnDownloadEventUpdate]
LobbyTopBar.OnDownloadEventUpdate = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.IsAllQuestDownloaded
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = A0_1._wtDownloadWidget
    L3_1 = L2_1
    L2_1 = L2_1.Collapsed
    L2_1(L3_1)
    L2_1 = A0_1.tickHandle
    if L2_1 then
      L2_1 = A0_1.tickHandle
      L3_1 = L2_1
      L2_1 = L2_1.Release
      L2_1(L3_1)
      A0_1.tickHandle = nil
    end
    return
  else
    L2_1 = A0_1._wtDownloadWidget
    L3_1 = L2_1
    L2_1 = L2_1.Visible
    L2_1(L3_1)
  end
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.IsQuestDownloading
  L2_1 = L2_1(L3_1)
  L3_1 = A0_1._wtDownloadWidget
  L4_1 = L3_1
  L3_1 = L3_1.IsAnimationPlaying
  L5_1 = A0_1._wtDownloadWidget
  L5_1 = L5_1.WBP_Hall_TopLeft_loop
  L3_1 = L3_1(L4_1, L5_1)
  if L2_1 then
    if not L3_1 then
      L4_1 = A0_1._wtDownloadWidget
      L5_1 = L4_1
      L4_1 = L4_1.PlayAnimation
      L6_1 = A0_1._wtDownloadWidget
      L6_1 = L6_1.WBP_Hall_TopLeft_loop
      L7_1 = 0
      L8_1 = 0
      L9_1 = _UPVALUE1_.EUMGSequencePlayMode
      L9_1 = L9_1.Forward
      L10_1 = 1
      L11_1 = true
      L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    end
  elseif L3_1 then
    L4_1 = A0_1._wtDownloadWidget
    L5_1 = L4_1
    L4_1 = L4_1.StopAnimation
    L6_1 = A0_1._wtDownloadWidget
    L6_1 = L6_1.WBP_Hall_TopLeft_loop
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 488-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:ShowAnnouncement].<upvalue:_origShowAnnouncement>
LobbyTopBar.ShowAnnouncement = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = Server
  L1_1 = L1_1.FrontEndChatServer
  L2_1 = L1_1
  L1_1 = L1_1.CheckShowAnnouncement
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  if L1_1 then
    L4_1 = A0_1._wtAnnouncementPanel
    L5_1 = L4_1
    L4_1 = L4_1.SetData
    L6_1 = L2_1
    L7_1 = L3_1
    L4_1(L5_1, L6_1, L7_1)
    L4_1 = A0_1._wtAnnouncementPanel
    L5_1 = L4_1
    L4_1 = L4_1.SelfHitTestInvisible
    L4_1(L5_1)
    L4_1 = A0_1._wtAnnouncementPanel
    L5_1 = L4_1
    L4_1 = L4_1.PlayAnimIn
    L4_1(L5_1)
  else
    L4_1 = A0_1._wtAnnouncementPanel
    L5_1 = L4_1
    L4_1 = L4_1.PlayAnimOut
    L4_1(L5_1)
  end
  return L1_1
end

-- Original source =?, lines 501-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:HideAnnouncementManuel]
LobbyTopBar.HideAnnouncementManuel = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._wtAnnouncementPanel
  L2_1 = L1_1
  L1_1 = L1_1.PlayAnimOut
  L1_1(L2_1)
end

-- Original source =?, lines 505-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:InitDownloadReddotMobile]
LobbyTopBar.InitDownloadReddotMobile = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    return
  end
  L1_1 = Module
  L1_1 = L1_1.LitePackage
  L2_1 = L1_1
  L1_1 = L1_1.InitPackageReddot
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Module
  L3_1 = L3_1.LitePackage
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtReddotChanged
  L4_1 = A0_1.CheckDownloadReddotMobile
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 513-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:RemoveDownloadReddotMobile]
LobbyTopBar.RemoveDownloadReddotMobile = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Module
  L3_1 = L3_1.LitePackage
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtReddotChanged
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 520-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:CheckDownloadReddotMobile]
LobbyTopBar.CheckDownloadReddotMobile = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = Module
    L1_1 = L1_1.LitePackage
    L2_1 = L1_1
    L1_1 = L1_1.CheckHasPackageReddot
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = A0_1._wtDownloadRedDotWidget
      L2_1 = L1_1
      L1_1 = L1_1.SetReddotVisible
      L3_1 = true
      L4_1 = EReddotType
      L4_1 = L4_1.Normal
      L1_1(L2_1, L3_1, L4_1)
    else
      L1_1 = A0_1._wtDownloadRedDotWidget
      L2_1 = L1_1
      L1_1 = L1_1.SetReddotVisible
      L3_1 = false
      L4_1 = EReddotType
      L4_1 = L4_1.Normal
      L1_1(L2_1, L3_1, L4_1)
    end
  end
end

return LobbyTopBar
