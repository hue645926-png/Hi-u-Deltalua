-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideLoadLogic
-- Debug sources: @GuideLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideLoadLogic = {}

-- Original source @GuideLoadLogic.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLoadLogic][string:OnLoadingGame2FrontendProcess]
GuideLoadLogic.OnLoadingGame2FrontendProcess = function()
  GuideLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @GuideLoadLogic.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLoadLogic][string:OnLoadingFrontend2GameProcess]
GuideLoadLogic.OnLoadingFrontend2GameProcess = function()
  GuideLoadLogic.OnLoadingToGameProcess()
end

-- Original source @GuideLoadLogic.lua, lines 25-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLoadLogic][string:OnLoadingToFrontEndProcess]
GuideLoadLogic.OnLoadingToFrontEndProcess = function()
  if DFHD_LUA == 1 then
    local loadingHDUIIdList = {
      UIName2ID.GuideHDPopWindowUI,
      UIName2ID.GuideHDPopTipsUI,
      UIName2ID.GuideHDPopButtonUI,
      UIName2ID.GuideHDCommonDescUI,
      UIName2ID.GuideHDClickUI,
      UIName2ID.GuideHDWeakClickUI,
      UIName2ID.GuideMainUI
    }
    Facade.UIManager:PreloadLoadingUIAssetList(loadingHDUIIdList)
  else
    local loadingUIIdList = {
      UIName2ID.GuidePopWindowUI,
      UIName2ID.GuideClickUI,
      UIName2ID.GuideWeakClickBigUI,
      UIName2ID.GuideMainUI
    }
    Facade.UIManager:PreloadLoadingUIAssetList(loadingUIIdList)
  end
end

-- Original source @GuideLoadLogic.lua, lines 48-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLoadLogic][string:OnLoadingToGameMpProcess]
GuideLoadLogic.OnLoadingToGameMpProcess = function()
  if DFHD_LUA == 1 then
    local loadingHDUIIdList = {
      UIName2ID.GuideHDPopTipsUI,
      UIName2ID.GuideHDCommonDescUI,
      UIName2ID.GuideHDClickUI,
      UIName2ID.GuideHDWeakClickUI,
      UIName2ID.GuideMainUI
    }
    Facade.UIManager:PreloadLoadingUIAssetList(loadingHDUIIdList)
  else
    local loadingUIIdList = {
      UIName2ID.GuideClickUI,
      UIName2ID.GuideWeakClickBigUI,
      UIName2ID.GuideMainUI
    }
    Facade.UIManager:PreloadLoadingUIAssetList(loadingUIIdList)
  end
end

-- Original source @GuideLoadLogic.lua, lines 68-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLoadLogic][string:OnLoadingToGameProcess]
GuideLoadLogic.OnLoadingToGameProcess = function()
  if not Server.GuideServer.FlagEnableGuide then
    return
  end
  local bOnlyLoadNeedUI = true
  if not bOnlyLoadNeedUI then
    GuideLoadLogic.OnLoadingToFrontEndProcess()
    return
  end
  local matchModeConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
  local matchMode = Server.MatchServer:GetMatchModeInfo()
  local matchId = matchMode and matchMode.match_mode_id or 0
  local matchModeRow = matchModeConfig[matchId]
  loginfo("OnLoadingToGameProcess MatchModeId:", matchId, matchMode, matchModeRow and matchModeRow.GameMode)
  if matchModeRow and matchModeRow.GameMode == 2 then
    loginfo("OnLoadingToGameProcess is mp")
    GuideLoadLogic.OnLoadingToGameMpProcess()
    return
  end
  local bNeedPopWindow = false
  local bNeedPopTips = false
  local bNeedPopFunction = false
  local bNeedClick = false
  local bNeedAll = false
  local bFinishFirstMatch = Server.GuideServer:IsNewPlayerMatchFinished()
  local curMatchCount = Server.GuideServer:GetMatchCount(MatchGameRule.SOLGameRule)
  local allUI = {}
  if DFHD_LUA == 1 then
    allUI = {
      UIName2ID.GuideHDPopWindowUI,
      UIName2ID.GuideHDPopTipsUI,
      UIName2ID.GuideHDPopButtonUI,
      UIName2ID.GuideHDCommonDescUI,
      UIName2ID.GuideHDClickUI,
      UIName2ID.GuideHDWeakClickUI,
      UIName2ID.GuideMainUI
    }
    local loadingHDUIIdList = {}
    if bFinishFirstMatch and 3 < curMatchCount then
      local curFinishCount = 0
      curFinishCount = GuideLogic.GetGuideStageFinishCount(EGuideStage.playerStateArmor)
      if curFinishCount < 1 then
        bNeedPopTips = true
      end
      curFinishCount = GuideLogic.GetGuideStageFinishCount(EGuideStage.solScriptMatchPlayerStateHealthHD)
      if curFinishCount < 1 then
        bNeedPopTips = true
      end
      curFinishCount = GuideLogic.GetGuideStageFinishCount(EGuideStage.solScriptMatchPlayerStateBuffHD)
      if curFinishCount < 1 then
        bNeedPopTips = true
      end
      curFinishCount = GuideLogic.GetGuideStageFinishCount(EGuideStage.solRepairEquipment)
      if curFinishCount < 1 then
        bNeedPopWindow = true
      end
      curFinishCount = GuideLogic.GetGuideStageFinishCount(EGuideStage.solFirstDying)
      if curFinishCount < 1 then
        bNeedPopTips = true
      end
      if bNeedAll then
        loadingHDUIIdList = allUI
      else
        if bNeedPopWindow then
          table.insert(loadingHDUIIdList, UIName2ID.GuideHDPopWindowUI)
        end
        if bNeedPopTips then
          table.insert(loadingHDUIIdList, UIName2ID.GuideHDPopTipsUI)
        end
        if bNeedPopFunction then
          table.insert(loadingHDUIIdList, UIName2ID.GuideHDCommonDescUI)
        end
        if bNeedClick then
          table.insert(loadingHDUIIdList, UIName2ID.GuideHDClickUI)
        end
        if 0 < #loadingHDUIIdList then
          table.insert(loadingHDUIIdList, UIName2ID.GuideMainUI)
        end
      end
    else
      loadingHDUIIdList = allUI
    end
    loginfo("OnLoadingToGameProcessHD", #loadingHDUIIdList)
    Facade.UIManager:PreloadLoadingUIAssetList(loadingHDUIIdList)
  else
    allUI = {
      UIName2ID.GuidePopWindowUI,
      UIName2ID.GuideClickUI,
      UIName2ID.GuideWeakClickBigUI,
      UIName2ID.GuideMainUI
    }
    local loadingUIIdList = {}
    if bFinishFirstMatch and 3 < curMatchCount then
      local curFinishCount = 0
      curFinishCount = GuideLogic.GetGuideStageFinishCount(EGuideStage.playerStateArmor)
      if curFinishCount < 1 then
        bNeedClick = true
      end
      curFinishCount = GuideLogic.GetGuideStageFinishCount(EGuideStage.playerStateHealth)
      if curFinishCount < 3 then
        bNeedClick = true
      end
      curFinishCount = GuideLogic.GetGuideStageFinishCount(EGuideStage.solRepairEquipment)
      if curFinishCount < 1 then
        bNeedPopWindow = true
      end
      curFinishCount = GuideLogic.GetGuideStageFinishCount(EGuideStage.solFirstDying)
      if curFinishCount < 1 then
        bNeedPopWindow = true
      end
      if bNeedAll then
        loadingUIIdList = allUI
      else
        if bNeedPopWindow then
          table.insert(loadingUIIdList, UIName2ID.GuidePopWindowUI)
        end
        if bNeedClick then
          table.insert(loadingUIIdList, UIName2ID.GuideClickUI)
          table.insert(loadingUIIdList, UIName2ID.GuideWeakClickBigUI)
        end
        if 0 < #loadingUIIdList then
          table.insert(loadingUIIdList, UIName2ID.GuideMainUI)
        end
      end
    else
      loadingUIIdList = allUI
    end
    loginfo("OnLoadingToGameProcessMobile", #loadingUIIdList)
    Facade.UIManager:PreloadLoadingUIAssetList(loadingUIIdList)
  end
  loginfo("OnLoadingToGameProcess", "bNeedPopWindow:", bNeedPopWindow, "bNeedPopTips:", bNeedPopTips, "bNeedPopFunction:", bNeedPopFunction, "bNeedClick:", bNeedClick, "bNeedAll:", bNeedAll, "bFinishFirstMatch:", bFinishFirstMatch, "curMatchCount:", curMatchCount)
end

return GuideLoadLogic
