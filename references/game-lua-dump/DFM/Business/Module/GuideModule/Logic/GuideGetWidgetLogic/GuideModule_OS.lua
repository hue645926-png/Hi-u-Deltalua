-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic
-- Debug sources: @GuideModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideGetWidgetLogic = {}

-- Original source @GuideModule_OS.lua, lines 23-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_mobile_hall_loadout_btn].<upvalue:_GetStackHallMainPanel>
GuideGetWidgetLogic.os_v2_mobile_hall_loadout_btn = function(uiNavId)
  local targetUI = Facade.UIManager:GetStackUIByUINavId(uiNavId)
  targetUI = targetUI and getfromweak(targetUI)
  if not targetUI or hasdestroy(targetUI) then
    return nil
  end
  return targetUI
end

-- Original source @GuideModule_OS.lua, lines 34-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_mobile_hall_loadout_btn].<upvalue:_GetPrepareRegionFromStackPanel>
GuideGetWidgetLogic.os_v2_mobile_hall_loadout_btn__L34_44 = function(uiNavId)
  local targetUI = _GetStackHallMainPanel(uiNavId)
  if not targetUI then
    return nil
  end
  local prepareRegion = targetUI._wtPrepareRegion
  if not prepareRegion or hasdestroy(prepareRegion) then
    return nil
  end
  return prepareRegion
end

-- Original source @GuideModule_OS.lua, lines 46-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_hd_mp_start_btn].<upvalue:_GetRawStartBtnFromStackPanel>
GuideGetWidgetLogic.os_v2_hd_mp_start_btn = function(uiNavId)
  local prepareRegion = _GetPrepareRegionFromStackPanel(uiNavId)
  if not prepareRegion then
    return nil
  end
  local startBtn = prepareRegion._wtStartBtn
  if not startBtn or hasdestroy(startBtn) then
    return nil
  end
  return startBtn
end

-- Original source @GuideModule_OS.lua, lines 58-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_mobile_hall_start_btn].<upvalue:_GetStartBtnFromStackPanel>
GuideGetWidgetLogic.os_v2_mobile_hall_start_btn = function(uiNavId)
  local startBtn = _GetRawStartBtnFromStackPanel(uiNavId)
  if not startBtn then
    return nil
  end
  local forGuide = startBtn:Wnd("wtForGuide", UIWidgetBase)
  if forGuide and not hasdestroy(forGuide) then
    return forGuide
  end
  return startBtn
end

-- Original source @GuideModule_OS.lua, lines 71-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_hd_mp_for_guide]
GuideGetWidgetLogic.os_v2_hd_mp_for_guide = function()
  local prepareRegion = _GetPrepareRegionFromStackPanel(UIName2ID.BattlefieldEntryMainPanel)
  if prepareRegion then
    local forGuide = prepareRegion._wtForGuide
    if (not forGuide or hasdestroy(forGuide)) and prepareRegion.Wnd then
      forGuide = prepareRegion:Wnd("wtForGuide", UIWidgetBase)
    end
    if forGuide and not hasdestroy(forGuide) then
      loginfo("[GuideModule_OS] hd mp forGuide ok (grab anchor)")
      return forGuide
    end
  end
  local startBtn = _GetRawStartBtnFromStackPanel(UIName2ID.BattlefieldEntryMainPanel)
  if startBtn then
    local forGuide = startBtn:Wnd("wtForGuide", UIWidgetBase)
    if forGuide and not hasdestroy(forGuide) then
      loginfo("[GuideModule_OS] hd mp forGuide ok (under wtStartBtn)")
      return forGuide
    end
  end
  logwarning("[GuideModule_OS] hd mp forGuide not ready on BattlefieldEntryMainPanel")
  return nil
end

-- Original source @GuideModule_OS.lua, lines 100-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_hd_mp_start_btn]
GuideGetWidgetLogic.os_v2_hd_mp_start_btn__L100_108 = function()
  local startBtn = _GetRawStartBtnFromStackPanel(UIName2ID.BattlefieldEntryMainPanel)
  if startBtn then
    loginfo("[GuideModule_OS] hd mp start btn ok, uiNavId=", UIName2ID.BattlefieldEntryMainPanel)
    return startBtn
  end
  logwarning("[GuideModule_OS] hd mp start btn not ready on BattlefieldEntryMainPanel")
  return nil
end

-- Original source @GuideModule_OS.lua, lines 110-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_hd_hall_rank_banner].<upvalue:_GetRankBannerFromPrepareRegion>
GuideGetWidgetLogic.os_v2_hd_hall_rank_banner = function(prepareRegion)
  if not prepareRegion or hasdestroy(prepareRegion) then
    return nil
  end
  local rankItem = prepareRegion._wtRankItemOS
  if rankItem and not hasdestroy(rankItem) then
    if rankItem._wtRootBtn and not hasdestroy(rankItem._wtRootBtn) then
      return rankItem._wtRootBtn
    end
    return rankItem
  end
  if prepareRegion._wtSeasonBtn and not hasdestroy(prepareRegion._wtSeasonBtn) then
    return prepareRegion._wtSeasonBtn
  end
  return nil
end

-- Original source @GuideModule_OS.lua, lines 128-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_ranking_main_reward_btn]
GuideGetWidgetLogic.os_v2_ranking_main_reward_btn = function()
  local baseWeak = Facade.UIManager:GetStackUIByUINavId(UIName2ID.RankingBasePanel)
  local basePanel = baseWeak and getfromweak(baseWeak) or nil
  if not basePanel or hasdestroy(basePanel) then
    logwarning("[GuideModule_OS] ranking reward btn: RankingBasePanel not on stack")
    return nil
  end
  for _, subNavId in ipairs({
    UIName2ID.RankingMainPanel,
    UIName2ID.PeakMainPanel
  }) do
    local subWeak = Facade.UIManager:GetSubUI(basePanel, subNavId)
    local subPanel = subWeak and getfromweak(subWeak) or nil
    if subPanel and not hasdestroy(subPanel) then
      local btn = subPanel._wtRankRewardBtn
      if btn and not hasdestroy(btn) then
        loginfo("[GuideModule_OS] ranking reward btn ok, subNavId=", subNavId)
        return btn
      end
    end
  end
  logerror("[GuideModule_OS] ranking reward btn not found under RankingBasePanel")
  return nil
end

-- Original source @GuideModule_OS.lua, lines 150-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_hd_hall_rank_banner]
GuideGetWidgetLogic.os_v2_hd_hall_rank_banner__L150_161 = function()
  for _, uiNavId in ipairs(kHallMainPanelNavIds) do
    local prepareRegion = _GetPrepareRegionFromStackPanel(uiNavId)
    local targetWidget = _GetRankBannerFromPrepareRegion(prepareRegion)
    if targetWidget then
      loginfo("[GuideModule_OS] hd rank banner ok, uiNavId=", uiNavId)
      return targetWidget
    end
  end
  logerror("[GuideModule_OS] hd rank banner not found on MP/SOL hall stack")
  return nil
end

-- Original source @GuideModule_OS.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_mobile_mp_for_guide]
GuideGetWidgetLogic.os_v2_mobile_mp_for_guide = function()
  return _GetWidgetFunc_os_v2_hd_mp_for_guide()
end

-- Original source @GuideModule_OS.lua, lines 169-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_mobile_hall_start_btn]
GuideGetWidgetLogic.os_v2_mobile_hall_start_btn__L169_184 = function()
  local mpStartBtn = _GetRawStartBtnFromStackPanel(UIName2ID.BattlefieldEntryMainPanel)
  if mpStartBtn then
    loginfo("[GuideModule_OS] mobile mp start btn ok (raw wtStartBtn)")
    return mpStartBtn
  end
  for _, uiNavId in ipairs(kHallMainPanelNavIds) do
    local startBtn = _GetStartBtnFromStackPanel(uiNavId)
    if startBtn then
      loginfo("[GuideModule_OS] start btn ok, uiNavId=", uiNavId)
      return startBtn
    end
  end
  logerror("[GuideModule_OS] start btn not found on MP/SOL hall stack")
  return nil
end

-- Original source @GuideModule_OS.lua, lines 187-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_mobile_hall_loadout_btn].<upvalue:_GetLoadoutGuideAnchorFromPrepareRegion>
GuideGetWidgetLogic.os_v2_mobile_hall_loadout_btn__L187_203 = function(prepareRegion)
  if not prepareRegion or hasdestroy(prepareRegion) then
    return nil
  end
  local btn = prepareRegion._wtLoadoutBtnOS
  if not btn or hasdestroy(btn) then
    btn = prepareRegion:Wnd("DFButton_98", UIButton)
  end
  if not btn or hasdestroy(btn) then
    return nil
  end
  local forGuide = btn:Wnd("wtForGuide", UIWidgetBase)
  if forGuide and not hasdestroy(forGuide) then
    return forGuide
  end
  return btn
end

-- Original source @GuideModule_OS.lua, lines 205-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_mobile_hall_loadout_btn]
GuideGetWidgetLogic.os_v2_mobile_hall_loadout_btn__L205_220 = function()
  if not GuideConfig_OS.IsMobileV2LoadoutGuideRemapActive() then
    return nil
  end
  if not _GetStackHallMainPanel(UIName2ID.BattlefieldEntryMainPanel) then
    return nil
  end
  local mpPrepare = _GetPrepareRegionFromStackPanel(UIName2ID.BattlefieldEntryMainPanel)
  local targetWidget = _GetLoadoutGuideAnchorFromPrepareRegion(mpPrepare)
  if targetWidget then
    loginfo("[GuideModule_OS] mobile mp loadout btn ok")
    return targetWidget
  end
  logwarning("[GuideModule_OS] mobile mp loadout btn (DFButton_98) not found on MP hall")
  return nil
end

-- Original source @GuideModule_OS.lua, lines 223-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_mobile_hall_click188]
GuideGetWidgetLogic.os_v2_mobile_hall_click188 = function()
  if not GuideConfig_OS.IsMobileV2LoadoutGuideRemapActive() then
    return nil
  end
  if _GetStackHallMainPanel(UIName2ID.BattlefieldEntryMainPanel) then
    local loadout = _GetWidgetFunc_os_v2_mobile_hall_loadout_btn()
    if loadout then
      loginfo("[GuideModule_OS] click188 on MP hall -> loadout btn")
      return loadout
    end
  end
  return _GetWidgetFunc_os_v2_hd_hall_rank_banner()
end

-- Original source @GuideModule_OS.lua, lines 275-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_mobile_hall_prepare_for_guide]
GuideGetWidgetLogic.os_v2_mobile_hall_prepare_for_guide = function()
  for _, uiNavId in ipairs(kHallMainPanelNavIds) do
    local prepareRegion = _GetPrepareRegionFromStackPanel(uiNavId)
    if prepareRegion and not hasdestroy(prepareRegion) then
      local forGuide = prepareRegion._wtForGuide
      if not forGuide or hasdestroy(forGuide) then
        forGuide = prepareRegion:Wnd("wtForGuide", UIWidgetBase)
      end
      if forGuide and not hasdestroy(forGuide) then
        loginfo("[GuideModule_OS] mobile prepare wtForGuide ok, uiNavId=", uiNavId)
        return forGuide
      end
    end
  end
  logwarning("[GuideModule_OS] mobile prepare wtForGuide missing, fallback start btn")
  return _GetWidgetFunc_os_v2_mobile_hall_start_btn()
end

-- Original source @GuideModule_OS.lua, lines 294-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:os_v2_mobile_sandbox_dam_target]
GuideGetWidgetLogic.os_v2_mobile_sandbox_dam_target = function()
  local panelWeak = Facade.UIManager:GetStackUIByUINavId(UIName2ID.SandBoxMapView)
  local view = panelWeak and getfromweak(panelWeak) or nil
  if not view or hasdestroy(view) then
    logwarning("[GuideModule_OS] sandbox dam: SandBoxMapView not on stack")
    return nil
  end
  local mainPanel = view._wtTargetMainPanel
  if not mainPanel or hasdestroy(mainPanel) then
    mainPanel = view:Wnd("WBP_StrategicSelection_Scenario", UIWidgetBase)
  end
  if not mainPanel or hasdestroy(mainPanel) then
    logwarning("[GuideModule_OS] sandbox dam: scenario panel nil")
    return nil
  end
  local item = mainPanel._wtTargetItem2
  if not item or hasdestroy(item) then
    item = mainPanel:Wnd("WBP_StrategicSelection_Scenario_Item", UIWidgetBase)
  end
  if not item or hasdestroy(item) then
    logwarning("[GuideModule_OS] sandbox dam: target item nil")
    return nil
  end
  local btn = item._wtClickBtn
  if btn and not hasdestroy(btn) then
    loginfo("[GuideModule_OS] sandbox dam click btn ok")
    return btn
  end
  loginfo("[GuideModule_OS] sandbox dam fallback to item widget")
  return item
end

return GuideGetWidgetLogic
