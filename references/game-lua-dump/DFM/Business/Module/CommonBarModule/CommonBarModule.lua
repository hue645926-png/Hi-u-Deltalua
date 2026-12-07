-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.CommonBarModule
-- Debug sources: @CommonBarModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarModule = {}

-- Original source @CommonBarModule.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:Ctor]
CommonBarModule.Ctor = function(self)
  self.commonUIDInfoViewHandle = nil
end

-- Original source @CommonBarModule.lua, lines 32-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:OnInitModule]
CommonBarModule.OnInitModule = function(self)
end

-- Original source @CommonBarModule.lua, lines 36-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:OnLoadModule]
CommonBarModule.OnLoadModule = function(self)
  Facade.UIManager:PreloadPermanentUIAsset(UIName2ID.InputSummaryItemHD)
  Facade.UIManager:PreloadPermanentUIAsset(UIName2ID.InputSummaryItemV2HD)
end

-- Original source @CommonBarModule.lua, lines 41-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:OnDestroyModule]
CommonBarModule.OnDestroyModule = function(self)
  self:CloseTopBar()
  if DFHD_LUA == 1 then
    self:CloseBottomBar()
    CommonBarHDTabGroupLogic.Reset()
  end
  self:CloseCommonBarBasisView()
end

-- Original source @CommonBarModule.lua, lines 51-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:OnGameFlowChangeLeave]
CommonBarModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  self:CloseTopBar()
  if DFHD_LUA == 1 then
    self:CloseBottomBar()
    CommonBarHDTabGroupLogic.Reset()
  end
  if self.commonUIDInfoViewHandle then
    Facade.UIManager:CloseUIByHandle(self.commonUIDInfoViewHandle)
    self.commonUIDInfoViewHandle = nil
  end
end

-- Original source @CommonBarModule.lua, lines 73-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:OnGameFlowChangeEnter]
CommonBarModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    CommonBarEventLogic.AddLobbyListeners()
    if not GF_CheckIsLoadingFlowType(gameFlowType) and not Facade.UIManager:IsFrameRootAvailable() then
      Facade.UIManager:InitUILayers()
    end
  end
  if self:IsToStableLobbyGameFlow(gameFlowType) then
    self.commonUIDInfoViewHandle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonSystemInfoView)
  end
end

-- Original source @CommonBarModule.lua, lines 103-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:IsToStableLobbyGameFlow]
CommonBarModule.IsToStableLobbyGameFlow = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) and (gameFlowType == EGameFlowStageType.ModeHall or gameFlowType == EGameFlowStageType.ModeHallToLobby or gameFlowType == EGameFlowStageType.ModeHallToSafeHouse or gameFlowType == EGameFlowStageType.ModeHallToLobbySOLChallenge or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.SafeHouseToBattleField or gameFlowType == EGameFlowStageType.Lobby or gameFlowType == EGameFlowStageType.BattleFieldToSafeHouse) then
    return true
  end
  return false
end

-- Original source @CommonBarModule.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:OnLoadingLogin2Frontend]
CommonBarModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  CommonBarLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @CommonBarModule.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:OnLoadingGame2Frontend]
CommonBarModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  CommonBarLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @CommonBarModule.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:OnLoadingFrontend2Game]
CommonBarModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  CommonBarLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @CommonBarModule.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ShowCommonBarBasisView]
CommonBarModule.ShowCommonBarBasisView = function(self, loadCallback)
  return CommonBarViewLogic.ShowCommonBarBasisViewProcess(loadCallback)
end

-- Original source @CommonBarModule.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:CloseCommonBarBasisView]
CommonBarModule.CloseCommonBarBasisView = function(self)
  return CommonBarViewLogic.CloseCommonBarBasisViewProcess()
end

-- Original source @CommonBarModule.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ShowTopBar]
CommonBarModule.ShowTopBar = function(self, loadCallback)
  return CommonBarViewLogic.ShowTopBarProcess(loadCallback)
end

-- Original source @CommonBarModule.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:CloseTopBar]
CommonBarModule.CloseTopBar = function(self)
  return CommonBarViewLogic.CloseTopBarProcess()
end

-- Original source @CommonBarModule.lua, lines 161-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ShowBottomBar]
CommonBarModule.ShowBottomBar = function(self, loadCallback)
  return CommonBarViewLogic.ShowBottomBarProcess(loadCallback)
end

-- Original source @CommonBarModule.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:CloseBottomBar]
CommonBarModule.CloseBottomBar = function(self)
  return CommonBarViewLogic.CloseBottomBarProcess()
end

-- Original source @CommonBarModule.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetTopBarTabGroupWidget]
CommonBarModule.GetTopBarTabGroupWidget = function(self, tabLevel)
  return CommonBarViewLogic.GetTopBarTabGroupWidgetProcess(tabLevel)
end

-- Original source @CommonBarModule.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ForceInvokeBack]
CommonBarModule.ForceInvokeBack = function(self)
  return CommonBarViewLogic.ForceInvokeBackProcess()
end

-- Original source @CommonBarModule.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:OnCloseAllPopUIAndStackUI]
CommonBarModule.OnCloseAllPopUIAndStackUI = function(self, ...)
  return CommonBarViewLogic.OnCloseAllPopUIAndStackUI(...)
end

-- Original source @CommonBarModule.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetBottomBarItemByActionName]
CommonBarModule.GetBottomBarItemByActionName = function(self, actionName)
  return CommonBarViewLogic.GetBottomBarItemByActionName(actionName)
end

-- Original source @CommonBarModule.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetTopBarVisible]
CommonBarModule.SetTopBarVisible = function(self, bVisible)
  return CommonBarViewLogic.SetTopBarVisibleProcess(bVisible)
end

-- Original source @CommonBarModule.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:IsCurrencyTopBarVisible]
CommonBarModule.IsCurrencyTopBarVisible = function(self)
  return CommonBarViewLogic.IsCurrencyTopBarVisibleProcess()
end

-- Original source @CommonBarModule.lua, lines 216-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetTopRenderOpacity]
CommonBarModule.SetTopRenderOpacity = function(self, renderOpacity)
  return CommonBarViewLogic.SetTopRenderOpacityProcess(renderOpacity)
end

-- Original source @CommonBarModule.lua, lines 220-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetTopAndBottomBarVisible]
CommonBarModule.SetTopAndBottomBarVisible = function(self, bVisible)
  return CommonBarViewLogic.SetBarVisibleProcess(bVisible)
end

-- Original source @CommonBarModule.lua, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetTopAndSecPanVisible]
CommonBarModule.SetTopAndSecPanVisible = function(self, bVisible)
  return CommonBarViewLogic.SetBarAndSecPanVisibleProcess(bVisible)
end

-- Original source @CommonBarModule.lua, lines 229-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetBackBtnVisible]
CommonBarModule.SetBackBtnVisible = function(self, bVisible)
  return CommonBarViewLogic.SetBackBtnVisibleProcess(bVisible)
end

-- Original source @CommonBarModule.lua, lines 233-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetTopBarGroupTabVisible]
CommonBarModule.SetTopBarGroupTabVisible = function(self, bVisible, tabLevel)
  return CommonBarViewLogic.SetTopBarGroupTabVisibleProcess(bVisible, tabLevel)
end

-- Original source @CommonBarModule.lua, lines 237-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetHDTopTabGroupMode]
CommonBarModule.GetHDTopTabGroupMode = function(self)
  return CommonBarViewLogic.GetHDTopTabGroupModeProcess()
end

-- Original source @CommonBarModule.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ChangeBackBtnText]
CommonBarModule.ChangeBackBtnText = function(self, text)
  return CommonBarViewLogic.ChangeBackBtnTextProcess(text)
end

-- Original source @CommonBarModule.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:BindBackHandler]
CommonBarModule.BindBackHandler = function(self, callback, caller, ...)
  return CommonBarViewLogic.BindBackHandlerProcess(callback, caller, ...)
end

-- Original source @CommonBarModule.lua, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:BindPersistentBackHandler]
CommonBarModule.BindPersistentBackHandler = function(self, callback, caller, ...)
  return CommonBarViewLogic.BindPersistentBackHandlerProcess(callback, caller, ...)
end

-- Original source @CommonBarModule.lua, lines 256-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetInfoBtnVisible]
CommonBarModule.SetInfoBtnVisible = function(self, bVisible)
  return CommonBarViewLogic.SetInfoBtnVisibleProcess(bVisible)
end

-- Original source @CommonBarModule.lua, lines 261-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:BindInfoHandler]
CommonBarModule.BindInfoHandler = function(self, callback, caller, ...)
  return CommonBarViewLogic.BindInfoHandlerProcess(callback, caller, ...)
end

-- Original source @CommonBarModule.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetCurrencyVisible]
CommonBarModule.SetCurrencyVisible = function(self, bVisible)
  return CommonBarViewLogic.SetCurrencyVisibleProcess(bVisible)
end

-- Original source @CommonBarModule.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ShowTopBarLevel]
CommonBarModule.ShowTopBarLevel = function(self, level)
  CommonBarViewLogic.ShowTopBarLevel(level)
end

-- Original source @CommonBarModule.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ShowTopBarUpgradeBtn]
CommonBarModule.ShowTopBarUpgradeBtn = function(self, deviceInfo)
  CommonBarViewLogic.ShowTopBarUpgradeBtn(deviceInfo)
end

-- Original source @CommonBarModule.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetTopTabGroup]
CommonBarModule.SetTopTabGroup = function(self, topTabGroupRegInfo, tabLevel, overrideIndex, bInvoke)
  CommonBarViewLogic.SetTopTabGroup(topTabGroupRegInfo, tabLevel, overrideIndex, bInvoke)
end

-- Original source @CommonBarModule.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetBottomBarInputSummaryList]
CommonBarModule.SetBottomBarInputSummaryList = function(self, summaryList, bNavigation)
  CommonBarViewLogic.SetBottomBarInputSummaryList(summaryList, bNavigation)
end

-- Original source @CommonBarModule.lua, lines 294-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetBottomBarTempInputSummaryList]
CommonBarModule.SetBottomBarTempInputSummaryList = function(self, summaryList, bReplace, bNavIncluded)
  CommonBarViewLogic.SetBottomBarTempInputSummaryList(summaryList, bReplace, bNavIncluded)
end

-- Original source @CommonBarModule.lua, lines 302-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:AddDefaultStackBackSummary]
CommonBarModule.AddDefaultStackBackSummary = function(self, func, caller, bHide)
  CommonBarViewLogic.AddDefaultStackBackSummary(func, caller, bHide)
end

-- Original source @CommonBarModule.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetBottomBarInputSummaryListV2]
CommonBarModule.SetBottomBarInputSummaryListV2 = function(self, summaryListV2)
  CommonBarViewLogic.SetBottomBarInputSummaryListV2(summaryListV2)
end

-- Original source @CommonBarModule.lua, lines 314-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ShowBottomBarOnly]
CommonBarModule.ShowBottomBarOnly = function(self, bShow)
  CommonBarViewLogic.ShowBottomBarOnly(bShow)
end

-- Original source @CommonBarModule.lua, lines 319-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:IsBottomBarVisible]
CommonBarModule.IsBottomBarVisible = function(self)
  return CommonBarViewLogic.IsBottomBarVisible()
end

-- Original source @CommonBarModule.lua, lines 325-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RecoverBottomBarInputSummaryList]
CommonBarModule.RecoverBottomBarInputSummaryList = function(self)
  CommonBarViewLogic.RecoverBottomBarInputSummaryList()
end

-- Original source @CommonBarModule.lua, lines 330-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ClearBottomBarStackSummaryList]
CommonBarModule.ClearBottomBarStackSummaryList = function(self)
  CommonBarViewLogic.ClearBottomBarStackSummaryList()
end

-- Original source @CommonBarModule.lua, lines 334-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ClearBottomBarOuterNavSummaryList]
CommonBarModule.ClearBottomBarOuterNavSummaryList = function(self)
  CommonBarViewLogic.ClearBottomBarOuterNavSummaryList()
end

-- Original source @CommonBarModule.lua, lines 338-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ClearBottomBarInputSummaryList]
CommonBarModule.ClearBottomBarInputSummaryList = function(self)
  CommonBarViewLogic.ClearBottomBarInputSummaryList()
end

-- Original source @CommonBarModule.lua, lines 345-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:TakeBottomBarTempInputSummarySnapshot]
CommonBarModule.TakeBottomBarTempInputSummarySnapshot = function(self)
  return CommonBarViewLogic.TakeBottomBarTempInputSummarySnapshot()
end

-- Original source @CommonBarModule.lua, lines 352-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ApplyBottomBarTempInputSummarySnapshot]
CommonBarModule.ApplyBottomBarTempInputSummarySnapshot = function(self, inHandle, bReleaseSnapshot)
  bReleaseSnapshot = setdefault(bReleaseSnapshot, true)
  CommonBarViewLogic.ApplyBottomBarTempInputSummarySnapshot(inHandle, bReleaseSnapshot)
end

-- Original source @CommonBarModule.lua, lines 357-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetSideBar]
CommonBarModule.SetSideBar = function(self, MainTabInputSummaryV2)
  CommonBarViewLogic.SetSideBar(MainTabInputSummaryV2)
end

-- Original source @CommonBarModule.lua, lines 361-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetIsSideBarVisible]
CommonBarModule.SetIsSideBarVisible = function(self, bInVisible)
  CommonBarViewLogic.SetIsSideBarVisible(bInVisible)
end

-- Original source @CommonBarModule.lua, lines 365-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetSideBarNavGroup]
CommonBarModule.SetSideBarNavGroup = function(self, navMgr)
  CommonBarViewLogic.SetSideBarNavGroup(navMgr)
end

-- Original source @CommonBarModule.lua, lines 369-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetAndroidInputEnable]
CommonBarModule.SetAndroidInputEnable = function(self, bEnable)
  CommonBarInputLogic.SetAndroidInputEnableProcess(bEnable)
end

-- Original source @CommonBarModule.lua, lines 373-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetUseStarAppState]
CommonBarModule.SetUseStarAppState = function(self, bUse, bNeedCloseAnim)
  CommonBarInputLogic.SetUseStarAppStateProcess(bUse, bNeedCloseAnim)
end

-- Original source @CommonBarModule.lua, lines 381-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:CheckTopTabGroup]
CommonBarModule.CheckTopTabGroup = function(self, index, bForceCallback, tabLevel, bOverrideInitIdx)
  CommonBarViewLogic.CheckTopTabGroup(index, bForceCallback, tabLevel, bOverrideInitIdx)
end

-- Original source @CommonBarModule.lua, lines 389-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:NavigationSetTopTabGroup]
CommonBarModule.NavigationSetTopTabGroup = function(self, index, tabLevel, bOverrideInitIdx)
  CommonBarViewLogic.NavigationSetTopTabGroup(index, tabLevel, bOverrideInitIdx)
end

-- Original source @CommonBarModule.lua, lines 397-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:CheckTopTabGroupTabLevel23]
CommonBarModule.CheckTopTabGroupTabLevel23 = function(self, indexLv2, indexLv3, bForceCallback, bOverrideInitIdx)
  CommonBarViewLogic.CheckTopTabGroupTabLevel23(indexLv2, indexLv3, bForceCallback, bOverrideInitIdx)
end

-- Original source @CommonBarModule.lua, lines 401-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetTopTabGroupIndex]
CommonBarModule.GetTopTabGroupIndex = function(self, tabLevel)
  return CommonBarViewLogic.GetTopTabGroupIndex(tabLevel)
end

-- Original source @CommonBarModule.lua, lines 405-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:OverrideTopTabGroupInfoId]
CommonBarModule.OverrideTopTabGroupInfoId = function(self, tabLevel, Idx)
  CommonBarViewLogic.OverrideTopTabGroupInfoId(tabLevel, Idx)
end

-- Original source @CommonBarModule.lua, lines 409-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:IsChangingStackUITab]
CommonBarModule.IsChangingStackUITab = function(self)
  return CommonBarHDTabGroupLogic.IsChangingStackUITab()
end

-- Original source @CommonBarModule.lua, lines 435-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ChangeStackUITab]
CommonBarModule.ChangeStackUITab = function(self, UINavIDOrList, pushFunc)
  return CommonBarHDTabGroupLogic.ChangeStackUITab(UINavIDOrList, pushFunc)
end

-- Original source @CommonBarModule.lua, lines 439-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ChangeStackUITabByNavID]
CommonBarModule.ChangeStackUITabByNavID = function(self, uiNavID)
  return CommonBarHDTabGroupLogic.ChangeStackUITabByNavID(uiNavID)
end

-- Original source @CommonBarModule.lua, lines 452-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ShowPrimaryTabGroup]
CommonBarModule.ShowPrimaryTabGroup = function(self, index)
  CommonBarHDTabGroupLogic.ShowPrimaryTabGroup(index)
end

-- Original source @CommonBarModule.lua, lines 456-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:IsChangingPrimaryTab]
CommonBarModule.IsChangingPrimaryTab = function(self)
  if CommonBarHDTabGroupLogic then
    return CommonBarHDTabGroupLogic.IsChangingPrimaryTab()
  end
end

-- Original source @CommonBarModule.lua, lines 462-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetPrimaryTabInfoHD]
CommonBarModule.SetPrimaryTabInfoHD = function(self, info)
  self.Field:SetPrimaryTabInfoHD(info)
end

-- Original source @CommonBarModule.lua, lines 466-468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetPrimaryTabInfoHD]
CommonBarModule.GetPrimaryTabInfoHD = function(self)
  return self.Field:GetPrimaryTabInfoHD()
end

-- Original source @CommonBarModule.lua, lines 470-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetUIIndexInPrimaryTabGroupHD]
CommonBarModule.GetUIIndexInPrimaryTabGroupHD = function(self, uiIns)
  return self.Field:GetUIIndexInPrimaryTabGroupHD(uiIns)
end

-- Original source @CommonBarModule.lua, lines 474-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetPrimaryTabNavActionsHD]
CommonBarModule.SetPrimaryTabNavActionsHD = function(self, actions)
  self.Field:SetPrimaryTabNavActionsHD(actions)
end

-- Original source @CommonBarModule.lua, lines 478-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetPersistentNavActionsHD]
CommonBarModule.SetPersistentNavActionsHD = function(self, actions)
  self.Field:SetPersistentNavActionsHD(actions)
end

-- Original source @CommonBarModule.lua, lines 482-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetPrimaryTabNavActionsHD]
CommonBarModule.GetPrimaryTabNavActionsHD = function(self)
  return self.Field:GetPrimaryTabNavActionsHD()
end

-- Original source @CommonBarModule.lua, lines 486-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:IsTwoRowTabUIHD]
CommonBarModule.IsTwoRowTabUIHD = function(self, uiIns)
  return CommonBarHDTabGroupLogic.IsPrimaryTabUI(uiIns) and next(CommonBarRegLogic.GetStackUITopBarTabGroupRegInfoProcess(uiIns))
end

-- Original source @CommonBarModule.lua, lines 491-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetCurrentTopTabIndex]
CommonBarModule.GetCurrentTopTabIndex = function(self, tabLevel)
  local topBar = self.Field:GetTopBar()
  if topBar then
    if IsHD() then
      return topBar:GetCurrentTopTabIndex(tabLevel)
    else
      return topBar:GetCurrentTopTabIndex(tabLevel)
    end
  end
  return -1
end

-- Original source @CommonBarModule.lua, lines 506-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUITopBarTitle]
CommonBarModule.RegStackUITopBarTitle = function(self, curUIInst, titleStr)
  return CommonBarRegLogic.RegStackUITopBarTitleProcess(curUIInst, titleStr)
end

-- Original source @CommonBarModule.lua, lines 510-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUITopBarStyle]
CommonBarModule.RegStackUITopBarStyle = function(self, curUIInst, style)
  return CommonBarRegLogic.RegStackUITopBarStyleProcess(curUIInst, style)
end

-- Original source @CommonBarModule.lua, lines 514-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUITopBarCurrencyTypeList]
CommonBarModule.RegStackUITopBarCurrencyTypeList = function(self, curUIInst, currencyTypeList)
  return CommonBarRegLogic.RegStackUITopBarCurrencyTypeListProcess(curUIInst, currencyTypeList)
end

-- Original source @CommonBarModule.lua, lines 518-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUITopBarNetSignal]
CommonBarModule.RegStackUITopBarNetSignal = function(self, curUIInst, bShow)
  return CommonBarRegLogic.RegStackUITopBarNetSignal(curUIInst, bShow)
end

-- Original source @CommonBarModule.lua, lines 522-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUITopBarCustomInfo]
CommonBarModule.RegStackUITopBarCustomInfo = function(self, curUIInst, customConfig)
  return CommonBarRegLogic.RegStackUITopBarCustomInfoProcess(curUIInst, customConfig)
end

-- Original source @CommonBarModule.lua, lines 527-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUITopBarTabGroupRegInfo]
CommonBarModule.RegStackUITopBarTabGroupRegInfo = function(self, curUIInst, tabGroupRegInfo)
  return CommonBarRegLogic.RegStackUITopBarTabGroupRegInfoProcess(curUIInst, tabGroupRegInfo)
end

-- Original source @CommonBarModule.lua, lines 532-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUIBottomBarTabGroupRegInfo]
CommonBarModule.RegStackUIBottomBarTabGroupRegInfo = function(self, curUIInst, tabGroupRegInfo)
  return CommonBarRegLogic.RegStackUIBottomBarTabGroupRegInfoProcess(curUIInst, tabGroupRegInfo)
end

-- Original source @CommonBarModule.lua, lines 537-539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:AddTopBarTertiaryTabGroup]
CommonBarModule.AddTopBarTertiaryTabGroup = function(self, tabGroupRegInfo)
  CommonBarViewLogic.AddTopBarTertiaryTabGroupProcess(tabGroupRegInfo)
end

-- Original source @CommonBarModule.lua, lines 541-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RemoveTopBarTertiaryTabGroup]
CommonBarModule.RemoveTopBarTertiaryTabGroup = function(self, tabGroupRegInfo)
  CommonBarViewLogic.RemoveTopBarTertiaryTabGroupProcess(tabGroupRegInfo)
end

-- Original source @CommonBarModule.lua, lines 546-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUIInputSummary]
CommonBarModule.RegStackUIInputSummary = function(self, curUIInst, summaryList)
  return CommonBarRegLogic.RegStackUIInputSummaryProcess(curUIInst, summaryList)
end

-- Original source @CommonBarModule.lua, lines 550-552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUINavInputSummary]
CommonBarModule.RegStackUINavInputSummary = function(self, curUIInst, summaryList)
  return CommonBarRegLogic.RegStackUINavInputSummaryProcess(curUIInst, summaryList)
end

-- Original source @CommonBarModule.lua, lines 554-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUIInputSummaryV2]
CommonBarModule.RegStackUIInputSummaryV2 = function(self, curUIInst, summaryList)
  return CommonBarRegLogic.RegStackUIInputSummaryV2Process(curUIInst, summaryList)
end

-- Original source @CommonBarModule.lua, lines 559-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUIDefaultEsc]
CommonBarModule.RegStackUIDefaultEsc = function(self, curUIInst, bEnable)
  return CommonBarRegLogic.RegStackUIDefaultEscProcess(curUIInst, bEnable)
end

-- Original source @CommonBarModule.lua, lines 564-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUIBeforeBackConfirm]
CommonBarModule.RegStackUIBeforeBackConfirm = function(self, curUIInst, checkConfirmTxt)
  return CommonBarRegLogic.RegStackUIBeforeBackConfirmProcess(curUIInst, checkConfirmTxt)
end

-- Original source @CommonBarModule.lua, lines 568-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegStackUIHideBar]
CommonBarModule.RegStackUIHideBar = function(self, curUIInst)
  CommonBarRegLogic.RegStackUIHideBarProcess(curUIInst)
end

-- Original source @CommonBarModule.lua, lines 572-574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetStackUIHideBar]
CommonBarModule.GetStackUIHideBar = function(self, curUIInst)
  return CommonBarRegLogic.GetStackUIHideBarProcess(curUIInst)
end

-- Original source @CommonBarModule.lua, lines 579-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:EnterPureMode]
CommonBarModule.EnterPureMode = function(self)
  return CommonBarPureLogic.EnterPureModeProcess()
end

-- Original source @CommonBarModule.lua, lines 583-585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ExitPureMode]
CommonBarModule.ExitPureMode = function(self)
  return CommonBarPureLogic.ExitPureModeProcess()
end

-- Original source @CommonBarModule.lua, lines 590-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RefreshCurrencyTypeList]
CommonBarModule.RefreshCurrencyTypeList = function(self, currencyTypeList, curUIInst)
  CommonBarRegLogic.RegStackUITopBarCurrencyTypeListProcess(curUIInst, currencyTypeList)
  CommonBarViewLogic.RefreshCurrencyTypeList(currencyTypeList)
end

-- Original source @CommonBarModule.lua, lines 597-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetNavigationRecipient]
CommonBarModule.GetNavigationRecipient = function(self, myGeometry, inNavigationEvent)
  return CommonBarUINavigationLogic.GetNavigationRecipient(myGeometry, inNavigationEvent)
end

-- Original source @CommonBarModule.lua, lines 602-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetTopbarGameMode]
CommonBarModule.SetTopbarGameMode = function(self, type)
  self.Field:SetTopbarGameMode(type)
end

-- Original source @CommonBarModule.lua, lines 606-608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetTopbarGameMode]
CommonBarModule.GetTopbarGameMode = function(self)
  return self.Field:GetTopbarGameMode()
end

-- Original source @CommonBarModule.lua, lines 610-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetIsLobbyTopBarShow]
CommonBarModule.GetIsLobbyTopBarShow = function(self)
  return CommonBarViewLogic.GetIsLobbyTopBarShow()
end

-- Original source @CommonBarModule.lua, lines 614-616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:SetIsLobbyTopBarShow]
CommonBarModule.SetIsLobbyTopBarShow = function(self, isLobbyTopBarShowing)
  CommonBarViewLogic.SetIsLobbyTopBarShow(isLobbyTopBarShowing)
end

-- Original source @CommonBarModule.lua, lines 618-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ShowBarSwitchMode]
CommonBarModule.ShowBarSwitchMode = function(self, loadCallback)
  return CommonBarViewLogic.ShowBarSwitchModeProcess(loadCallback)
end

-- Original source @CommonBarModule.lua, lines 623-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:ShowBHDBarSwitchMode]
CommonBarModule.ShowBHDBarSwitchMode = function(self, loadCallback)
  return CommonBarViewLogic.ShowBHDBarSwitchModeProcess(loadCallback)
end

-- Original source @CommonBarModule.lua, lines 627-629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:CloseBarSwitchMode]
CommonBarModule.CloseBarSwitchMode = function(self)
  return CommonBarViewLogic.CloseBarSwitchModeProcess()
end

-- Original source @CommonBarModule.lua, lines 631-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:DoBarSwitchMode]
CommonBarModule.DoBarSwitchMode = function(self)
  return CommonBarViewLogic.DoBarSwitchModeProcess()
end

-- Original source @CommonBarModule.lua, lines 638-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:FlowBackQuitGame]
CommonBarModule.FlowBackQuitGame = function(self, fCancelLeaveGameHandle, fConfirmLeaveGameHandle)
  local function fCancelLeaveGame()
    logframe("IrisSafeHouseModule:FlowBackQuitGame() Cancel")
    
    if fCancelLeaveGameHandle then
      fCancelLeaveGameHandle()
    end
  end

  local function fConfirmLeaveGame()
    logframe("IrisSafeHouseModule:FlowBackQuitGame() Confirm")
    Module.CommonBar.Config.evtConfirmLeaveGame:Invoke()
    UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
    if fConfirmLeaveGameHandle then
      fConfirmLeaveGameHandle()
    end
  end

  Module.CommonTips:ShowConfirmWindow(self.Config.Loc.QuitGame, fConfirmLeaveGame, fCancelLeaveGame)
end

-- Original source @CommonBarModule.lua, lines 659-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegClickedStateByLockID]
CommonBarModule.RegClickedStateByLockID = function(self, barBtnUIIns, fSuccessOperaCallbackIns, lockData)
  return CommonBarUnlockLogic.RegClickedStateByLockIDProcess(barBtnUIIns, fSuccessOperaCallbackIns, lockData)
end

-- Original source @CommonBarModule.lua, lines 663-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegClickedStateByCheckCallback]
CommonBarModule.RegClickedStateByCheckCallback = function(self, btnUIIns, fCheckBeforeClickCallbackIns, fSuccessOperaCallbackIns, fFailureOperaCallbackIns)
  return CommonBarUnlockLogic.RegClickedStateByCheckCallbackProcess(btnUIIns, fCheckBeforeClickCallbackIns, fSuccessOperaCallbackIns, fFailureOperaCallbackIns)
end

-- Original source @CommonBarModule.lua, lines 670-672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:RegTopTabGroupInitIdx]
CommonBarModule.RegTopTabGroupInitIdx = function(self, tabLevel, initIdx)
  return CommonBarViewLogic.RegTopTabGroupInitIdxProcess(tabLevel, initIdx)
end

-- Original source @CommonBarModule.lua, lines 676-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetTopBarUIInst]
CommonBarModule.GetTopBarUIInst = function(self, tabLevel, initIdx)
  local topBar = self.Field:GetTopBar()
  return topBar
end

-- Original source @CommonBarModule.lua, lines 681-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:CheckAnyBlockUI]
CommonBarModule.CheckAnyBlockUI = function(self)
  return CommonBarViewLogic.CheckAnyBlockUIProcess()
end

-- Original source @CommonBarModule.lua, lines 685-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:OnPrimaryTabChanged]
CommonBarModule.OnPrimaryTabChanged = function(self, curIndex, lastIndex)
  CommonBarHDTabGroupLogic.OnPrimaryTabChanged(curIndex, lastIndex)
end

-- Original source @CommonBarModule.lua, lines 689-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarModule][string:GetCurrencyID]
CommonBarModule.GetCurrencyID = function(self, currencyItemId)
  local tableConfig = Facade.TableManager:GetTable("CurrencyConfig")
  if not tableConfig then
    logerror("CommonBarModule:GetCurrencyID() tableConfig is nil")
    return 0
  end
  for k, v in pairs(tableConfig) do
    if v.ItemId == currencyItemId then
      return v.CurrencyId
    end
  end
  return 0
end

return CommonBarModule
