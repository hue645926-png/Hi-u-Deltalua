-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic
-- Debug sources: @HDLobbySOLChallengeUINavLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HDLobbySOLChallengeUINavLogic = {}

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:contents][number:20][string:openFunc]
HDLobbySOLChallengeUINavLogic.Init_contents_openFunc = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.IrisWorldEntryMainPanel)
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:contents][number:2500][string:openFunc]
HDLobbySOLChallengeUINavLogic.Init_contents_openFunc__L24_26 = function()
  Module.SandBoxMap:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow, nil, nil)
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:contents][number:66][string:openFunc]
HDLobbySOLChallengeUINavLogic.Init_contents_openFunc__L29_31 = function()
  Module.ArmedForce:ShowMainPanel(Module.ArmedForce.Config.EEnterFrom.PrepareFlow)
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 34-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:idFunc]
HDLobbySOLChallengeUINavLogic.Init_idFunc = function()
  if Module.ArmedForce:WasOutfitting() then
    return UIName2ID.AssemblyHDMainPanel
  else
    return UIName2ID.IrisWorldEntryMainPanel
  end
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:logBtnClick]
HDLobbySOLChallengeUINavLogic.Init_logBtnClick = function()
  LogAnalysisTool.SignButtonClicked(10030001)
  logerror("[TopBar]  sol click start")
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:2][string:contents][number:79][string:openFunc]
HDLobbySOLChallengeUINavLogic.Init_contents_openFunc__L51_53 = function()
  Module.Inventory:ShowMainPanel(false)
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 57-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:2][string:logBtnClick]
HDLobbySOLChallengeUINavLogic.Init_logBtnClick__L57_60 = function()
  LogAnalysisTool.SignButtonClicked(10030002)
  logerror("[TopBar] click warehouse")
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 66-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:3][string:contents][number:51][string:openFunc]
HDLobbySOLChallengeUINavLogic.Init_contents_openFunc__L66_72 = function()
  Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSystemHeroLobby, UIName2ID.HeroMainPanel)
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 99-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:3][string:logBtnClick]
HDLobbySOLChallengeUINavLogic.Init_logBtnClick__L99_102 = function()
  LogAnalysisTool.SignButtonClicked(10030003)
  logerror("[TopBar] click hero")
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:4][string:contents][number:64][string:openFunc]
HDLobbySOLChallengeUINavLogic.Init_contents_openFunc__L108_110 = function()
  Module.Shop:ShowChooseMerchantPanel()
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:4][string:lockData][string:fCustomLockChecker]
HDLobbySOLChallengeUINavLogic.Init_lockData_fCustomLockChecker = function()
  return Server.LobbySOLChallengeServer:CheckIsInAdvanceSettleState() or Server.LobbySOLChallengeServer:CheckCurRoundIsFinished()
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 128-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:4][string:logBtnClick]
HDLobbySOLChallengeUINavLogic.Init_logBtnClick__L128_131 = function()
  logerror("[TopBar] click Shop")
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 137-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:5][string:contents][number:82][string:openFunc]
HDLobbySOLChallengeUINavLogic.Init_contents_openFunc__L137_140 = function()
  Module.BlackSite:JumpToMainPanelByUIIdx(Module.IrisSafeHouse.Field.nextJumpToBlackSiteUIIdx, true)
  Module.IrisSafeHouse:SetNextJumpToBlackSiteUIIdx(nil)
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 157-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:5][string:logBtnClick]
HDLobbySOLChallengeUINavLogic.Init_logBtnClick__L157_160 = function()
  LogAnalysisTool.SignButtonClicked(10030006)
  logerror("[TopBar] click safehouse")
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 166-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:6][string:contents][number:78][string:openFunc]
HDLobbySOLChallengeUINavLogic.Init_contents_openFunc__L166_170 = function()
  local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
  local uiParam = GunsmithUIParam.DefaultChallenge()
  Module.Gunsmith:OpenInspectorMainUI(uiParam)
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 180-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init].<upvalue:_primaryTabGroupInfos>[number:6][string:logBtnClick]
HDLobbySOLChallengeUINavLogic.Init_logBtnClick__L180_183 = function()
  LogAnalysisTool.SignButtonClicked(10030007)
  logerror("[TopBar] click gunsmith")
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 190-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:PreloadUIAssets]
HDLobbySOLChallengeUINavLogic.PreloadUIAssets = function()
  local uiList = {}
  for _, tab in ipairs(_primaryTabGroupInfos) do
    for navID, _ in pairs(tab.contents) do
      if HDLobbySOLChallengeUINavLogic._NeedPreloadUIAsset(navID) then
        table.insert(uiList, navID)
      end
    end
  end
  Facade.UIManager:PreloadLoadingUIAssetList(uiList)
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 202-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:_NeedPreloadUIAsset]
HDLobbySOLChallengeUINavLogic.NeedPreloadUIAsset = function(id)
  if id == UIName2ID.SandBoxMapView then
    return false
  end
  return true
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 209-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:OnStackViewChange]
HDLobbySOLChallengeUINavLogic.OnStackViewChange = function(operaViewId, operaAction)
  if not Module.CommonBar:IsChangingPrimaryTab() then
    local count = Facade.UIManager:GetStackUICount()
    if count == 0 then
      _bMainTabViewOpened = false
      HDLobbySOLChallengeUINavLogic.UnlockInput()
      Module.CommonBar:SetUseStarAppState(false, false)
      Module.IrisSafeHouse.Field.starLinkClosedTime = TimeUtil.GetCurrentTime()
    end
  end
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 221-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Init]
HDLobbySOLChallengeUINavLogic.Init = function()
  _bMainTabViewOpened = false
  Module.CommonBar:SetTopbarGameMode(2)
  Module.CommonBar:SetPrimaryTabInfoHD(_primaryTabGroupInfos)
  Module.CommonBar:SetPrimaryTabNavActionsHD({})
  _hOnStackViewChange = Facade.UIManager.Events.evtStackUIChanged:AddListener(HDLobbySOLChallengeUINavLogic.OnStackViewChange)
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 231-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:Uninit]
HDLobbySOLChallengeUINavLogic.Uninit = function()
  Module.IrisSafeHouse.Config.evtTopBarSafehouseBeforeUnInit:Invoke()
  _bMainTabViewOpened = false
  HDLobbySOLChallengeUINavLogic.UnlockInput()
  Module.CommonBar:SetPrimaryTabInfoHD(nil)
  Module.CommonBar:SetPersistentNavActionsHD({})
  Module.CommonBar:SetPrimaryTabNavActionsHD({})
  Module.CommonBar:SetTopbarGameMode(0)
  if _hOnStackViewChange then
    Facade.UIManager.Events.evtStackUIChanged:RemoveListenerByHandle(_hOnStackViewChange)
    _hOnStackViewChange = nil
  end
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 258-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:PreOpenMainTabView]
HDLobbySOLChallengeUINavLogic.PreOpenMainTabView = function()
  if _bMainTabViewOpened then
    return
  end
  HDLobbySOLChallengeUINavLogic.LockInput()
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 265-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:OpenMainTabView]
HDLobbySOLChallengeUINavLogic.OpenMainTabView = function(openIdx)
  if _bMainTabViewOpened then
    return
  end
  _bMainTabViewOpened = true
  openIdx = setdefault(openIdx, 1)
  Module.CommonBar:ShowPrimaryTabGroup(openIdx)
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 274-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:LockInput]
HDLobbySOLChallengeUINavLogic.LockInput = function()
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Stack, true)
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 279-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:UnlockInput]
HDLobbySOLChallengeUINavLogic.UnlockInput = function()
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Stack, false)
end

-- Original source @HDLobbySOLChallengeUINavLogic.lua, lines 284-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDLobbySOLChallengeUINavLogic][string:JumpToMainPanel]
HDLobbySOLChallengeUINavLogic.JumpToMainPanel = function()
  if Facade.UIManager:GetStackUICount() > 0 then
    local bottomUI = Facade.UIManager:GetStackUIInsByIndex(1)
    if bottomUI and bottomUI.UINavID == UIName2ID.IrisWorldEntryMainPanel then
      Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.BackActionToLobby)
      return
    end
  end
  Facade.UIManager:PopAllUI(true, false, MapPopAllUIReason2Str.ReOpenLobbyMainPanel)
  Facade.UIManager:AsyncShowUI(UIName2ID.IrisWorldEntryMainPanel)
end

return HDLobbySOLChallengeUINavLogic
