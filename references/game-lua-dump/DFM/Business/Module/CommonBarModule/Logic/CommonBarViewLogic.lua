-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic
-- Debug sources: @CommonBarViewLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarViewLogic = {}

-- Original source @CommonBarViewLogic.lua, lines 12-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ShowCommonBarBasisViewProcess]
CommonBarViewLogic.ShowCommonBarBasisViewProcess = function(loadCallback)
  local commonBarBasisView = Module.CommonBar.Field:GetCommonBarBasisView()
  if commonBarBasisView and not hasdestroy(commonBarBasisView) then
    loginfo("CommonBarViewLogic.ShowCommonBarBasisViewProcess 已经创建过")
  else
    Module.CommonBar.Field:SetCommonBarBasisView(nil)
    
    local function OnLoadFin(uiIns)
      Module.CommonBar.Field:SetCommonBarBasisView(uiIns)
      if loadCallback then
        trycall(loadCallback)
      end
      Module.CommonBar.Config.evtOnCommonBarBasisViewReady:Invoke(uiIns)
    end
    
    if DFHD_LUA == 1 then
      Facade.UIManager:AsyncShowUI(UIName2ID.CommonBarBasisView, OnLoadFin)
    else
      Facade.UIManager:AsyncShowUI(UIName2ID.CommonBarBasisView, OnLoadFin)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 34-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:CloseCommonBarBasisViewProcess]
CommonBarViewLogic.CloseCommonBarBasisViewProcess = function()
  local commonBarBasisView = Module.CommonBar.Field:GetCommonBarBasisView()
  if not hasdestroy(commonBarBasisView) then
    Facade.UIManager:CloseUI(commonBarBasisView)
  end
  Module.CommonBar.Field:SetCommonBarBasisView(nil)
end

-- Original source @CommonBarViewLogic.lua, lines 42-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ShowTopBarProcess]
CommonBarViewLogic.ShowTopBarProcess = function(loadCallback)
  CommonBarViewLogic.CloseTopBarProcess()

  local function OnLoadFin(uiIns)
    Module.CommonBar.Field:SetTopBar(uiIns)
    if DFHD_LUA == 1 then
    else
      local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
      if not bFrontEnd then
        Timer.DelayCall(0.01, function(uiIns)
          uiIns:Collapsed()
        end, uiIns)
      end
    end
    if loadCallback then
      trycall(loadCallback)
    end
  end

  if DFHD_LUA == 1 then
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
      Facade.UIManager:AsyncShowUICustomlized(UIName2ID.TopBarHD, {}, OnLoadFin)
    else
      Facade.UIManager:AsyncShowUICustomlized(UIName2ID.TopBarHD, {
        UIName2ID.CurrencyIconNumHD,
        UIName2ID.TopBarAvatarMainHD,
        UIName2ID.SideBarGamepad
      }, OnLoadFin)
    end
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.TopBar, OnLoadFin)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 81-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:CloseTopBarProcess]
CommonBarViewLogic.CloseTopBarProcess = function()
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) then
    Facade.UIManager:CloseUI(topBar)
  end
  Module.CommonBar.Field:SetTopBar(nil)
end

-- Original source @CommonBarViewLogic.lua, lines 89-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ShowBottomBarProcess]
CommonBarViewLogic.ShowBottomBarProcess = function(loadCallback)
  CommonBarViewLogic.CloseBottomBarProcess()

  local function OnLoadFin(uiIns)
    Module.CommonBar.Field:SetBottomBar(uiIns)
    if DFHD_LUA == 1 then
      uiIns:Hide(true, true)
    else
      uiIns:Collapsed()
    end
    if loadCallback then
      trycall(loadCallback)
    end
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.BottomBarHD, OnLoadFin)
end

-- Original source @CommonBarViewLogic.lua, lines 105-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:CloseBottomBarProcess]
CommonBarViewLogic.CloseBottomBarProcess = function()
  local bottomBar = Module.CommonBar.Field:GetBottomBar()
  if bottomBar then
    Facade.UIManager:CloseUI(bottomBar)
  end
  Module.CommonBar.Field:SetBottomBar(nil)
end

-- Original source @CommonBarViewLogic.lua, lines 116-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ShowBarSwitchModeProcess]
CommonBarViewLogic.ShowBarSwitchModeProcess = function(loadCallback)
  if DFHD_LUA == 1 and not CloseModuleType.bIsCloseModeSwitch then
    if Server.MatchServer:GetIsMatching() then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InMatching)
      return
    end
    local barSwitchMode = Module.CommonBar.Field:GetBarSwitchMode()
    if barSwitchMode and not hasdestroy(barSwitchMode) then
      loginfo("CommonBarViewLogic.ShowBarSwitchModeProcess 已经创建过")
    else
      logwarning("CommonBarViewLogic.ShowBarSwitchModeProcess")
      WidgetUtil.SetUserFocusToGameViewport()
      Module.CommonBar.Field:SetBarSwitchMode(nil)
      
      local function OnLoadFin(uiIns)
        Module.CommonBar.Field:SetBarSwitchMode(uiIns)
        if loadCallback then
          trycall(loadCallback)
        end
        loginfo("CommonBarViewLogic.ShowBarSwitchModeProcess 创建成功")
      end
      
      Facade.UIManager:AsyncShowUI(UIName2ID.BarSwitchModeTopPanel, OnLoadFin)
      loginfo("CommonBarViewLogic.ShowBarSwitchModeProcess 创建开始")
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 143-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ShowBHDBarSwitchModeProcess]
CommonBarViewLogic.ShowBHDBarSwitchModeProcess = function(loadCallback)
  if DFHD_LUA == 1 and not CloseModuleType.bIsCloseModeSwitch then
    local barSwitchMode = Module.CommonBar.Field:GetBarSwitchMode()
    if barSwitchMode and not hasdestroy(barSwitchMode) then
      loginfo("CommonBarViewLogic.ShowBarSwitchModeProcess 已经创建过")
    else
      logwarning("CommonBarViewLogic.ShowBarSwitchModeProcess")
      Module.CommonBar.Field:SetBarSwitchMode(nil)
      
      local function OnLoadFin(uiIns)
        Module.CommonBar.Field:SetBarSwitchMode(uiIns)
        if loadCallback then
          trycall(loadCallback)
        end
        loginfo("CommonBarViewLogic.ShowBarSwitchModeProcess 创建成功")
      end
      
      Facade.UIManager:AsyncShowUI(UIName2ID.BHDBarSwitchModeTopPanel, OnLoadFin)
      loginfo("CommonBarViewLogic.ShowBarSwitchModeProcess 创建开始")
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 165-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:HideBarSwitchModeProcess]
CommonBarViewLogic.HideBarSwitchModeProcess = function()
  if DFHD_LUA == 1 and not CloseModuleType.bIsCloseModeSwitch then
    local barSwitchMode = Module.CommonBar.Field:GetBarSwitchMode()
    if barSwitchMode and not hasdestroy(barSwitchMode) then
      barSwitchMode:Hide(true, true)
    else
      Module.CommonBar.Field:SetBarSwitchMode(nil)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 176-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:CloseBarSwitchModeProcess]
CommonBarViewLogic.CloseBarSwitchModeProcess = function()
  if DFHD_LUA == 1 and not CloseModuleType.bIsCloseModeSwitch then
    local barSwitchMode = Module.CommonBar.Field:GetBarSwitchMode()
    if barSwitchMode then
      Facade.UIManager:CloseUI(barSwitchMode)
    end
    Module.CommonBar.Field:SetBarSwitchMode(nil)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 187-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:DoBarSwitchModeProcess]
CommonBarViewLogic.DoBarSwitchModeProcess = function()
  if DFHD_LUA == 1 and not CloseModuleType.bIsCloseModeSwitch then
    local barSwitchMode = Module.CommonBar.Field:GetBarSwitchMode()
    if barSwitchMode then
      barSwitchMode:DoSwitchModePanel()
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 199-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:GetTopBarTabGroupWidgetProcess]
CommonBarViewLogic.GetTopBarTabGroupWidgetProcess = function(tabLevel)
  local topBar = Module.CommonBar.Field:GetTopBar()
  return topBar and topBar.GetTabGroupWidget and topBar:GetTabGroupWidget(tabLevel) or nil
end

-- Original source @CommonBarViewLogic.lua, lines 204-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ForceInvokeBackProcess]
CommonBarViewLogic.ForceInvokeBackProcess = function()
  Module.CommonBar.Config.evtBackBtnClicked:Invoke()
end

-- Original source @CommonBarViewLogic.lua, lines 212-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetTopBarVisibleProcess]
CommonBarViewLogic.SetTopBarVisibleProcess = function(bVisible)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) and topBar.SetTopBarVisible then
    topBar:SetTopBarVisible(bVisible)
  else
    logerror("CommonBarViewLogic.SetTopBarVisibleProcess topBar is nil", topBar, hasdestroy(topBar), isvalid(topBar))
  end
  CommonBarViewLogic.SetBottomBarVisibleProcess(bVisible)
end

-- Original source @CommonBarViewLogic.lua, lines 225-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:IsCurrencyTopBarVisibleProcess]
CommonBarViewLogic.IsCurrencyTopBarVisibleProcess = function()
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) and topBar.IsCurrencyTopBarVisible then
    return topBar:IsCurrencyTopBarVisible()
  end
  return false
end

-- Original source @CommonBarViewLogic.lua, lines 234-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetTopRenderOpacityProcess]
CommonBarViewLogic.SetTopRenderOpacityProcess = function(renderOpacity)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) then
    topBar:SetTopRenderOpacity(renderOpacity)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 242-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetBottomBarVisibleProcess]
CommonBarViewLogic.SetBottomBarVisibleProcess = function(bVisible)
  local bottomBar = Module.CommonBar.Field:GetBottomBar()
  if bottomBar then
    bottomBar:SetBottomBarVisible(bVisible)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 249-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetBarVisibleProcess]
CommonBarViewLogic.SetBarVisibleProcess = function(bVisible)
  CommonBarViewLogic.SetTopBarVisibleProcess(bVisible)
  CommonBarViewLogic.SetBottomBarVisibleProcess(bVisible)
end

-- Original source @CommonBarViewLogic.lua, lines 254-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetBarAndSecPanVisibleProcess]
CommonBarViewLogic.SetBarAndSecPanVisibleProcess = function(bVisible)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) then
    topBar:SetTopBarAndSecPanVisible(bVisible)
  end
  CommonBarViewLogic.SetBottomBarVisibleProcess(bVisible)
end

-- Original source @CommonBarViewLogic.lua, lines 269-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetBackBtnVisibleProcess]
CommonBarViewLogic.SetBackBtnVisibleProcess = function(bVisible)
  if DFHD_LUA == 0 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if not hasdestroy(topBar) then
      topBar:SetBackBtnVisible(bVisible)
    end
  end
  local commonBarBasisView = Module.CommonBar.Field:GetCommonBarBasisView()
  if not hasdestroy(commonBarBasisView) then
    commonBarBasisView:SetBackBtnVisible(bVisible)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 284-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ChangeBackBtnTextProcess]
CommonBarViewLogic.ChangeBackBtnTextProcess = function(text)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) then
    topBar:ChangeBackBtnText(text)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 298-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:BindBackHandlerProcess]
CommonBarViewLogic.BindBackHandlerProcess = function(callback, caller, ...)
  if DFHD_LUA == 0 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if not hasdestroy(topBar) and topBar.BindBackHandler then
      topBar:BindBackHandler(callback, caller, ...)
    end
  elseif DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if bottomBar and bottomBar.BindBackHandler then
      bottomBar:BindBackHandler(callback, caller, ...)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 318-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:BindPersistentBackHandlerProcess]
CommonBarViewLogic.BindPersistentBackHandlerProcess = function(callback, caller, ...)
  if DFHD_LUA == 0 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if not hasdestroy(topBar) and topBar.BindPersistentBackHandler then
      topBar:BindPersistentBackHandler(callback, caller, ...)
    end
  end
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if bottomBar then
      bottomBar:BindPersistentBackHandler(callback, caller, ...)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 341-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetInfoBtnVisibleProcess]
CommonBarViewLogic.SetInfoBtnVisibleProcess = function(bVisible)
  if DFHD_LUA == 0 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if not hasdestroy(topBar) then
      topBar:SetInfoBtnVisible(bVisible)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 356-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:BindInfoHandlerProcess]
CommonBarViewLogic.BindInfoHandlerProcess = function(callback, caller, ...)
  if DFHD_LUA == 0 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if not hasdestroy(topBar) then
      topBar:BindInfoHandler(callback, caller, ...)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 373-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetTopBarGroupTabVisibleProcess]
CommonBarViewLogic.SetTopBarGroupTabVisibleProcess = function(bVisible, tabLevel)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) then
    topBar:SetTopGroupTabVisible(bVisible, tabLevel)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 380-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:GetHDTopTabGroupModeProcess]
CommonBarViewLogic.GetHDTopTabGroupModeProcess = function()
  if DFHD_LUA == 1 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if not hasdestroy(topBar) then
      return topBar:GetHDTopTabGroupMode()
    end
  else
    return nil
  end
end

-- Original source @CommonBarViewLogic.lua, lines 391-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:GetIsLobbyTopBarShow]
CommonBarViewLogic.GetIsLobbyTopBarShow = function()
  return Module.CommonBar.Field:GetIsLobbyTopBarShow()
end

-- Original source @CommonBarViewLogic.lua, lines 395-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetIsLobbyTopBarShow]
CommonBarViewLogic.SetIsLobbyTopBarShow = function(isLobbyTopBarShowing)
  Module.CommonBar.Field:SetIsLobbyTopBarShow(isLobbyTopBarShowing)
end

-- Original source @CommonBarViewLogic.lua, lines 400-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:AddTopBarTertiaryTabGroupProcess]
CommonBarViewLogic.AddTopBarTertiaryTabGroupProcess = function(tabGroupRegInfo)
  if DFHD_LUA == 1 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if not hasdestroy(topBar) then
      return topBar:AddTertiaryTabGroup(tabGroupRegInfo)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 409-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:RemoveTopBarTertiaryTabGroupProcess]
CommonBarViewLogic.RemoveTopBarTertiaryTabGroupProcess = function()
  if DFHD_LUA == 1 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if not hasdestroy(topBar) then
      return topBar:RemoveTertiaryTabGroup()
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 419-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetCurrencyVisibleProcess]
CommonBarViewLogic.SetCurrencyVisibleProcess = function(bVisible)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) then
    topBar:SetCurrencyVisible(bVisible)
    Module.CommonBar.Config.evtTopBarCurrencyVisible:Invoke(bVisible)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 427-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ShowTopBarLevel]
CommonBarViewLogic.ShowTopBarLevel = function(level)
  if DFHD_LUA == 0 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if not hasdestroy(topBar) then
      topBar:ShowTopBarLevel(level)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 436-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ShowTopBarUpgradeBtn]
CommonBarViewLogic.ShowTopBarUpgradeBtn = function(deviceInfo)
  if DFHD_LUA == 0 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if not hasdestroy(topBar) then
      topBar:ShowTopBarUpgradeBtn(deviceInfo)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 446-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:RefreshCurrencyTypeList]
CommonBarViewLogic.RefreshCurrencyTypeList = function(currencyTypeList)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) then
    topBar:RefreshCurrencyTypeList(currencyTypeList)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 453-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetTopTabGroup]
CommonBarViewLogic.SetTopTabGroup = function(topTabGroupRegInfo, tabLevel, overrideIndex, bInvoke)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) then
    topBar:SetTopTabGroup(topTabGroupRegInfo, tabLevel, overrideIndex, bInvoke)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 462-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetBottomBarInputSummaryList]
CommonBarViewLogic.SetBottomBarInputSummaryList = function(summaryList, bNavigation)
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if not hasdestroy(bottomBar) then
      bottomBar:SetInputSummaryList(summaryList, bNavigation)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 471-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetBottomBarTempInputSummaryList]
CommonBarViewLogic.SetBottomBarTempInputSummaryList = function(summaryList, bReplace, bNavIncluded)
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if not hasdestroy(bottomBar) then
      bottomBar:SetTempInputSummaryList(summaryList, bReplace, bNavIncluded)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 481-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:AddDefaultStackBackSummary]
CommonBarViewLogic.AddDefaultStackBackSummary = function(func, caller, bHide)
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if not hasdestroy(bottomBar) then
      bottomBar:AddDefaultStackBackSummary(func, caller, bHide)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 491-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetBottomBarInputSummaryListV2]
CommonBarViewLogic.SetBottomBarInputSummaryListV2 = function(summaryListV2)
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if not hasdestroy(bottomBar) then
      bottomBar:SetInputSummaryListV2(summaryListV2)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 501-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ShowBottomBarOnly]
CommonBarViewLogic.ShowBottomBarOnly = function(bShow)
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if bottomBar then
      if bShow then
        bottomBar:Show()
      else
        bottomBar:Hide()
      end
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 515-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:IsBottomBarVisible]
CommonBarViewLogic.IsBottomBarVisible = function()
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if bottomBar then
      return bottomBar:IsVisible()
    end
  end
  return false
end

-- Original source @CommonBarViewLogic.lua, lines 526-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:RecoverBottomBarInputSummaryList]
CommonBarViewLogic.RecoverBottomBarInputSummaryList = function()
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if bottomBar then
      bottomBar:RecoverInputSummaryList()
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 536-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ClearBottomBarStackSummaryList]
CommonBarViewLogic.ClearBottomBarStackSummaryList = function()
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if bottomBar then
      bottomBar:ClearStackSummaryList()
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 545-552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ClearBottomBarOuterNavSummaryList]
CommonBarViewLogic.ClearBottomBarOuterNavSummaryList = function()
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if bottomBar then
      bottomBar:ClearOuterNavSummaryList()
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 554-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ClearBottomBarInputSummaryList]
CommonBarViewLogic.ClearBottomBarInputSummaryList = function()
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if bottomBar then
      bottomBar:ClearInputSummaryList()
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 564-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:TakeBottomBarTempInputSummarySnapshot]
CommonBarViewLogic.TakeBottomBarTempInputSummarySnapshot = function()
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if bottomBar then
      return bottomBar:TakeBottomBarTempInputSummarySnapshot()
    end
  end
  return nil
end

-- Original source @CommonBarViewLogic.lua, lines 574-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:ApplyBottomBarTempInputSummarySnapshot]
CommonBarViewLogic.ApplyBottomBarTempInputSummarySnapshot = function(inHandle, bReleaseSnapshot)
  if DFHD_LUA == 1 then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if bottomBar then
      bottomBar:ApplyBottomBarTempInputSummarySnapshot(inHandle, bReleaseSnapshot)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 584-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetSideBar]
CommonBarViewLogic.SetSideBar = function(MainTabInputSummaryV2)
  if DFHD_LUA == 1 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if topBar then
      topBar:SetSideBar(MainTabInputSummaryV2)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 593-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetIsSideBarVisible]
CommonBarViewLogic.SetIsSideBarVisible = function(bInVisible)
  if DFHD_LUA == 1 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if topBar then
      topBar:SetIsSideBarVisible(bInVisible)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 602-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:SetSideBarNavGroup]
CommonBarViewLogic.SetSideBarNavGroup = function(navMgr)
  if DFHD_LUA == 1 then
    local topBar = Module.CommonBar.Field:GetTopBar()
    if topBar then
      topBar:SetNavGroup(navMgr)
    end
  end
end

-- Original source @CommonBarViewLogic.lua, lines 611-622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:NavigationSetTopTabGroup]
CommonBarViewLogic.NavigationSetTopTabGroup = function(index, tabLevel, bOverrideInitIdx)
  bOverrideInitIdx = setdefault(bOverrideInitIdx, false)
  if bOverrideInitIdx then
    Module.CommonBar:RegTopTabGroupInitIdx(tabLevel, index)
  end
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) and topBar.NavigationSetTopTabGroup then
    topBar:NavigationSetTopTabGroup(index, tabLevel)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 624-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:CheckTopTabGroup]
CommonBarViewLogic.CheckTopTabGroup = function(index, bForceCallback, tabLevel, bOverrideInitIdx)
  bOverrideInitIdx = setdefault(bOverrideInitIdx, false)
  if bOverrideInitIdx then
    Module.CommonBar:RegTopTabGroupInitIdx(tabLevel, index)
  end
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) then
    topBar:CheckTopTabGroup(index, bForceCallback, tabLevel)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 635-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:CheckTopTabGroupTabLevel23]
CommonBarViewLogic.CheckTopTabGroupTabLevel23 = function(indexLv2, indexLv3, bForceCallback, bOverrideInitIdx)
  bOverrideInitIdx = setdefault(bOverrideInitIdx, false)
  if bOverrideInitIdx then
    Module.CommonBar:RegTopTabGroupInitIdx(2, indexLv2)
    Module.CommonBar:RegTopTabGroupInitIdx(3, indexLv3)
  end
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) then
    topBar:CheckTopTabGroup(indexLv2, bForceCallback, 2)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 647-652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:OverrideTopTabGroupInfoId]
CommonBarViewLogic.OverrideTopTabGroupInfoId = function(level, idx)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) then
    topBar:RegTopTabGroupInitIdx(level, idx)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 654-660.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:GetTopTabGroupIndex]
CommonBarViewLogic.GetTopTabGroupIndex = function(tabLevel)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) then
    return topBar:GetCurrentTopTabIndex(tabLevel)
  end
  return 0
end

-- Original source @CommonBarViewLogic.lua, lines 662-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:OnCloseAllPopUIAndStackUI]
CommonBarViewLogic.OnCloseAllPopUIAndStackUI = function(bIncludeBottom, bSilence)
  bIncludeBottom = setdefault(bIncludeBottom, false)
  bSilence = setdefault(bSilence, true)
  Facade.UIManager:PopAllUI(bIncludeBottom, bSilence, MapPopAllUIReason2Str.BackActionToLobby)
  Facade.UIManager:CloseAllPopUI()
end

-- Original source @CommonBarViewLogic.lua, lines 684-691.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:GetBottomBarItemByActionName]
CommonBarViewLogic.GetBottomBarItemByActionName = function(actionName)
  local bar = Module.CommonBar.Field:GetBottomBar()
  if not bar then
    return nil
  end
  if type(bar.GetItemByActionName) == "function" then
    return bar:GetItemByActionName(actionName)
  end
  return nil
end

-- Original source @CommonBarViewLogic.lua, lines 693-698.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:RegTopTabGroupInitIdxProcess]
CommonBarViewLogic.RegTopTabGroupInitIdxProcess = function(tabLevel, initIdx)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not hasdestroy(topBar) and topBar.RegTopTabGroupInitIdx then
    topBar:RegTopTabGroupInitIdx(tabLevel, initIdx)
  end
end

-- Original source @CommonBarViewLogic.lua, lines 700-706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarViewLogic][string:CheckAnyBlockUIProcess]
CommonBarViewLogic.CheckAnyBlockUIProcess = function()
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if inputMonitor.inputDisCount > 0 then
    return true
  end
  return false
end

return CommonBarViewLogic
