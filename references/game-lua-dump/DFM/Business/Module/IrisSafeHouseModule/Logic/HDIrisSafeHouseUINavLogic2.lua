-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2
-- Debug sources: @HDIrisSafeHouseUINavLogic2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HDIrisSafeHouseUINavLogic2 = {}

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:contents][number:20][string:openFunc]
HDIrisSafeHouseUINavLogic2.Init_contents_openFunc = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.IrisWorldEntryMainPanel)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:contents][number:2500][string:openFunc]
HDIrisSafeHouseUINavLogic2.Init_contents_openFunc__L24_26 = function()
  Module.SandBoxMap:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow, nil, nil)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:contents][number:66][string:openFunc]
HDIrisSafeHouseUINavLogic2.Init_contents_openFunc__L29_31 = function()
  Module.ArmedForce:ShowMainPanel(Module.ArmedForce.Config.EEnterFrom.PrepareFlow)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 34-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:idFunc]
HDIrisSafeHouseUINavLogic2.Init_idFunc = function()
  if Module.ArmedForce:WasOutfitting() then
    return UIName2ID.AssemblyHDMainPanel
  else
    return UIName2ID.IrisWorldEntryMainPanel
  end
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 68-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:logBtnClick]
HDIrisSafeHouseUINavLogic2.Init_logBtnClick = function()
  LogAnalysisTool.SignButtonClicked(10030001)
  logerror("[TopBar]  sol click start")
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:2][string:contents][number:79][string:openFunc]
HDIrisSafeHouseUINavLogic2.Init_contents_openFunc__L77_79 = function()
  Module.Inventory:ShowMainPanel(false)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 83-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:2][string:logBtnClick]
HDIrisSafeHouseUINavLogic2.Init_logBtnClick__L83_86 = function()
  LogAnalysisTool.SignButtonClicked(10030002)
  logerror("[TopBar] click warehouse")
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 92-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:3][string:contents][number:51][string:openFunc]
HDIrisSafeHouseUINavLogic2.Init_contents_openFunc__L92_98 = function()
  Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSystemHeroLobby, UIName2ID.HeroMainPanel)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 125-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:3][string:logBtnClick]
HDIrisSafeHouseUINavLogic2.Init_logBtnClick__L125_128 = function()
  LogAnalysisTool.SignButtonClicked(10030003)
  logerror("[TopBar] click hero")
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 183-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:4][string:contents][number:80][string:openFunc]
HDIrisSafeHouseUINavLogic2.Init_contents_openFunc__L183_185 = function()
  Module.Quest:OpenSOLQuestMainPanel(nil)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 188-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:4][string:contents][number:64][string:openFunc]
HDIrisSafeHouseUINavLogic2.Init_contents_openFunc__L188_190 = function()
  Module.Shop:ShowChooseMerchantPanel()
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:4][string:contents][number:81][string:openFunc]
HDIrisSafeHouseUINavLogic2.Init_contents_openFunc__L193_195 = function()
  Module.Quest:OpenSeasonMainPanel()
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 212-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:4][string:logBtnClick]
HDIrisSafeHouseUINavLogic2.Init_logBtnClick__L212_215 = function()
  LogAnalysisTool.SignButtonClicked(10030004)
  logerror("[TopBar] click Depos")
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 221-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:5][string:contents][number:26][string:openFunc]
HDIrisSafeHouseUINavLogic2.Init_contents_openFunc__L221_223 = function()
  Module.Auction:ShowMainPanel()
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 227-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:5][string:logBtnClick]
HDIrisSafeHouseUINavLogic2.Init_logBtnClick__L227_230 = function()
  LogAnalysisTool.SignButtonClicked(10030005)
  logerror("[TopBar] click Auction")
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 236-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:6][string:contents][number:82][string:openFunc]
HDIrisSafeHouseUINavLogic2.Init_contents_openFunc__L236_239 = function()
  Module.BlackSite:JumpToMainPanelByUIIdx(Module.IrisSafeHouse.Field.nextJumpToBlackSiteUIIdx, true)
  Module.IrisSafeHouse:SetNextJumpToBlackSiteUIIdx(nil)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 259-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:6][string:logBtnClick]
HDIrisSafeHouseUINavLogic2.Init_logBtnClick__L259_262 = function()
  LogAnalysisTool.SignButtonClicked(10030006)
  logerror("[TopBar] click safehouse")
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 268-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:7][string:contents][number:78][string:openFunc]
HDIrisSafeHouseUINavLogic2.Init_contents_openFunc__L268_272 = function()
  local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
  local uiParam = GunsmithUIParam.SOLDefault()
  Module.Gunsmith:OpenInspectorMainUI(uiParam)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 279-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:7][string:logBtnClick]
HDIrisSafeHouseUINavLogic2.Init_logBtnClick__L279_282 = function()
  LogAnalysisTool.SignButtonClicked(10030007)
  logerror("[TopBar] click gunsmith")
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 395-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:PreloadUIAssets]
HDIrisSafeHouseUINavLogic2.PreloadUIAssets = function()
  local uiList = {}
  for _, tab in ipairs(_primaryTabGroupInfos) do
    for navID, _ in pairs(tab.contents) do
      if HDIrisSafeHouseUINavLogic._NeedPreloadUIAsset(navID) then
        table.insert(uiList, navID)
      end
    end
  end
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(uiList)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 407-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:_NeedPreloadUIAsset]
HDIrisSafeHouseUINavLogic2.NeedPreloadUIAsset = function(id)
  if id == UIName2ID.SandBoxMapView then
    return false
  end
  return true
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 414-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:OnStackViewChange]
HDIrisSafeHouseUINavLogic2.OnStackViewChange = function(operaViewId, operaAction)
  if not Module.CommonBar:IsChangingPrimaryTab() then
    local count = Facade.UIManager:GetStackUICount()
    if count == 0 then
      _bMainTabViewOpened = false
      HDIrisSafeHouseUINavLogic.UnlockInput()
      Module.CommonBar:SetUseStarAppState(false, false)
      Module.IrisSafeHouse.Field.starLinkClosedTime = TimeUtil.GetCurrentTime()
    end
  end
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 426-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init]
HDIrisSafeHouseUINavLogic2.Init = function()
  _bMainTabViewOpened = false
  Module.CommonBar:SetTopbarGameMode(2)
  Module.CommonBar:SetPrimaryTabInfoHD(_primaryTabGroupInfos)
  Module.CommonBar:SetPrimaryTabNavActionsHD({
    {
      actionName = "Enter3DSafeHouse",
      func = function()
        loginfo("OnToggle3DSafeHouse Enter3DSafeHouse")
        LogAnalysisTool.SignButtonClicked(10030011)
        IrisSafeHouseSubStageLogic.Enter3DSafeHouse()
      end
    }
  })
  _hOnStackViewChange = Facade.UIManager.Events.evtStackUIChanged:AddListener(HDIrisSafeHouseUINavLogic.OnStackViewChange)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 469-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Uninit]
HDIrisSafeHouseUINavLogic2.Uninit = function()
  Module.IrisSafeHouse.Config.evtTopBarSafehouseBeforeUnInit:Invoke()
  _bMainTabViewOpened = false
  HDIrisSafeHouseUINavLogic.UnlockInput()
  Module.CommonBar:SetPrimaryTabInfoHD(nil)
  Module.CommonBar:SetPersistentNavActionsHD({})
  Module.CommonBar:SetPrimaryTabNavActionsHD({})
  Module.CommonBar:SetTopbarGameMode(0)
  if _hOnStackViewChange then
    Facade.UIManager.Events.evtStackUIChanged:RemoveListenerByHandle(_hOnStackViewChange)
    _hOnStackViewChange = nil
  end
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 496-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:PreOpenMainTabView]
HDIrisSafeHouseUINavLogic2.PreOpenMainTabView = function()
  if _bMainTabViewOpened then
    return
  end
  HDIrisSafeHouseUINavLogic.LockInput()
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 503-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:OpenMainTabView]
HDIrisSafeHouseUINavLogic2.OpenMainTabView = function(openIdx)
  if _bMainTabViewOpened then
    return
  end
  _bMainTabViewOpened = true
  openIdx = setdefault(openIdx, 1)
  Module.CommonBar:ShowPrimaryTabGroup(openIdx)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 512-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:LockInput]
HDIrisSafeHouseUINavLogic2.LockInput = function()
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Stack, true)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 517-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:UnlockInput]
HDIrisSafeHouseUINavLogic2.UnlockInput = function()
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Stack, false)
end

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 522-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:JumpToMainPanel]
HDIrisSafeHouseUINavLogic2.JumpToMainPanel = function()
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

return HDIrisSafeHouseUINavLogic2
