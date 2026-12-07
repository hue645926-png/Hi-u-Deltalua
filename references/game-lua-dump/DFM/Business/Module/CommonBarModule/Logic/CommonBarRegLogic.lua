-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic
-- Debug sources: @CommonBarRegLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarRegLogic = {}

-- Original source @CommonBarRegLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUITopBarTitleProcess]
CommonBarRegLogic.RegStackUITopBarTitleProcess = function(uiIns, titleStr)
  mapUIIns2TitleStr[uiIns] = titleStr
end

-- Original source @CommonBarRegLogic.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUITopBarStyleProcess]
CommonBarRegLogic.RegStackUITopBarStyleProcess = function(uiIns, style)
  mapUIIns2Style[uiIns] = style
end

-- Original source @CommonBarRegLogic.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUITopBarCurrencyTypeListProcess]
CommonBarRegLogic.RegStackUITopBarCurrencyTypeListProcess = function(uiIns, currencyTypeList)
  loginfo("CommonBarRegLogic.RegStackUITopBarCurrencyTypeListProcess", uiIns and uiIns._cname, currencyTypeList and #currencyTypeList)
  mapUIIns2CurrencyTypeList[uiIns] = currencyTypeList
end

-- Original source @CommonBarRegLogic.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUITopBarNetSignal]
CommonBarRegLogic.RegStackUITopBarNetSignal = function(uiIns, bShow)
  loginfo("CommonBarRegLogic.RegStackUITopBarCurrencyTypeListProcess", uiIns and uiIns._cname, bShow)
  mapUIIns2NetSignalList[uiIns] = bShow
end

-- Original source @CommonBarRegLogic.lua, lines 36-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUITopBarNetSignal]
CommonBarRegLogic.GetStackUITopBarNetSignal = function(uiIns)
  loginfo("CommonBarRegLogic.RegStackUITopBarCurrencyTypeListProcess", uiIns and uiIns._cname)
  return mapUIIns2NetSignalList[uiIns] or false
end

-- Original source @CommonBarRegLogic.lua, lines 60-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUITopBarCustomInfoProcess]
CommonBarRegLogic.RegStackUITopBarCustomInfoProcess = function(uiIns, topBarCustomInfo)
  topBarCustomInfo = setdefault(topBarCustomInfo, DEFAULT_CUSTOMINFO)
  topBarCustomInfo.bBackCoexist = setdefault(topBarCustomInfo.bBackCoexist, false)
  if topBarCustomInfo.BackUICacheInfo and topBarCustomInfo.BackUICacheInfo.UINavID then
    topBarCustomInfo.BackUINavID = topBarCustomInfo.BackUICacheInfo.UINavID
  end
  if topBarCustomInfo.InfoUICacheInfo and topBarCustomInfo.InfoUICacheInfo.UINavID then
    topBarCustomInfo.InfoUINavID = topBarCustomInfo.InfoUICacheInfo.UINavID
  end
  logwarning("CommonBarRegLogic [Custom Top Bar] RegStackUITopBarCustomInfoProcess BackUICacheInfo, InfoUINavID", topBarCustomInfo.BackUINavID, topBarCustomInfo.InfoUINavID)
  mapUIIns2CustomInfo[uiIns] = topBarCustomInfo
end

-- Original source @CommonBarRegLogic.lua, lines 121-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUITopBarTabGroupRegInfoProcess]
CommonBarRegLogic.RegStackUITopBarTabGroupRegInfoProcess = function(uiIns, tabGroupRegInfo)
  tabGroupRegInfo.uiNavId = uiIns.UINavID or 0
  tabGroupRegInfo.initIdx = tabGroupRegInfo.defalutIdx or 1
  if tabGroupRegInfo.tertiaryTabs then
    for _, tmpInfo in pairs(tabGroupRegInfo.tertiaryTabs) do
      tmpInfo.initIdx = tmpInfo.defalutIdx or 1
    end
  end
  mapUIIns2TabGroupRegInfo[uiIns] = tabGroupRegInfo
  if DFHD_LUA == 1 then
    CommonBarRegLogic.OnHDTwoRowTabChanged_Secondary(uiIns, tabGroupRegInfo)
  end
end

-- Original source @CommonBarRegLogic.lua, lines 138-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUIBottomBarTabGroupRegInfoProcess]
CommonBarRegLogic.RegStackUIBottomBarTabGroupRegInfoProcess = function(uiIns, tabGroupRegInfo)
  tabGroupRegInfo.uiNavId = uiIns.UINavID or 0
  mapUIIns2TabGroupRegInfo_bottom[uiIns] = tabGroupRegInfo
end

-- Original source @CommonBarRegLogic.lua, lines 144-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:OnHDTwoRowTabChanged_Primary]
CommonBarRegLogic.OnHDTwoRowTabChanged_Primary = function(primaryUIToIndexMap, bClean)
  if bClean then
    for uiNavId, bSuitEnable in pairs(uiIdTwoRowSuitMap) do
      Facade.UIManager:RemoveContentSuit(uiNavId)
      uiIdTwoRowSuitMap[bSuitEnable] = false
    end
  else
    for uiNavId, bSuitEnable in pairs(uiIdTwoRowSuitMap) do
      if primaryUIToIndexMap[uiNavId] == nil and bSuitEnable then
        Facade.UIManager:RemoveContentSuit(uiNavId)
        uiIdTwoRowSuitMap[bSuitEnable] = false
      end
    end
  end
end

-- Original source @CommonBarRegLogic.lua, lines 160-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:OnHDTwoRowTabChanged_Secondary]
CommonBarRegLogic.OnHDTwoRowTabChanged_Secondary = function(uiIns)
end

-- Original source @CommonBarRegLogic.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUIBeforeBackConfirmProcess]
CommonBarRegLogic.RegStackUIBeforeBackConfirmProcess = function(uiIns, checkConfirmTxt)
  mapUIIns2ConfirmTxt[uiIns] = checkConfirmTxt
end

-- Original source @CommonBarRegLogic.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUITopBarTitleProcess]
CommonBarRegLogic.GetStackUITopBarTitleProcess = function(uiIns)
  return mapUIIns2TitleStr[uiIns] or ""
end

-- Original source @CommonBarRegLogic.lua, lines 181-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUITopBarStyleProcess]
CommonBarRegLogic.GetStackUITopBarStyleProcess = function(uiIns)
  if rawget(Server, "ArmedForceServer") and Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
    return mapUIIns2Style[uiIns] or Module.CommonBar.Config.TopBarStyle.HideInfo
  else
    return mapUIIns2Style[uiIns] or Module.CommonBar.Config.TopBarStyle.Default
  end
end

-- Original source @CommonBarRegLogic.lua, lines 189-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUITopBarCurrencyTypeListProcess]
CommonBarRegLogic.GetStackUITopBarCurrencyTypeListProcess = function(uiIns)
  if DFHD_LUA == 1 and Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
    return {}
  end
  if rawget(Server, "ArmedForceServer") and Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
    return mapUIIns2CurrencyTypeList[uiIns] or {}
  elseif rawget(Module, "LobbySOLChallenge") and Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    return mapUIIns2CurrencyTypeList[uiIns] or {
      ECurrencyClientId.SOLChallengeCoin,
      ECurrencyClientId.Diamond
    }
  else
    return mapUIIns2CurrencyTypeList[uiIns] or {
      ECurrencyClientId.Tina,
      ECurrencyClientId.Diamond
    }
  end
end

-- Original source @CommonBarRegLogic.lua, lines 225-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUITopBarCustomInfoProcess]
CommonBarRegLogic.GetStackUITopBarCustomInfoProcess = function(uiIns)
  local customInfo = mapUIIns2CustomInfo[uiIns] or {}
  return customInfo
end

-- Original source @CommonBarRegLogic.lua, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUITopBarTabGroupRegInfoProcess]
CommonBarRegLogic.GetStackUITopBarTabGroupRegInfoProcess = function(uiIns)
  return mapUIIns2TabGroupRegInfo[uiIns] or {}
end

-- Original source @CommonBarRegLogic.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUIBottomBarTabGroupRegInfoProcess]
CommonBarRegLogic.GetStackUIBottomBarTabGroupRegInfoProcess = function(uiIns)
  return mapUIIns2TabGroupRegInfo_bottom[uiIns] or {}
end

-- Original source @CommonBarRegLogic.lua, lines 255-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUIInputSummaryProcess]
CommonBarRegLogic.RegStackUIInputSummaryProcess = function(uiIns, summaryList)
  mapUIIns2InputSummary[uiIns] = summaryList
end

-- Original source @CommonBarRegLogic.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUINavInputSummaryProcess]
CommonBarRegLogic.RegStackUINavInputSummaryProcess = function(uiIns, summaryList)
  mapUIIns2NavInputSummary[uiIns] = summaryList
end

-- Original source @CommonBarRegLogic.lua, lines 263-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUIInputSummaryV2Process]
CommonBarRegLogic.RegStackUIInputSummaryV2Process = function(uiIns, summaryList)
  mapUIIns2InputV2Summary[uiIns] = summaryList
end

-- Original source @CommonBarRegLogic.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUIInputSummaryProcess]
CommonBarRegLogic.GetStackUIInputSummaryProcess = function(uiIns)
  return mapUIIns2InputSummary[uiIns]
end

-- Original source @CommonBarRegLogic.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUINavInputSummaryProcess]
CommonBarRegLogic.GetStackUINavInputSummaryProcess = function(uiIns)
  return mapUIIns2NavInputSummary[uiIns]
end

-- Original source @CommonBarRegLogic.lua, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUIInputSummaryV2Process]
CommonBarRegLogic.GetStackUIInputSummaryV2Process = function(uiIns)
  return mapUIIns2InputV2Summary[uiIns]
end

-- Original source @CommonBarRegLogic.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUIDefaultEscProcess]
CommonBarRegLogic.RegStackUIDefaultEscProcess = function(uiIns, bEnable)
  mapUIIns2Esc[uiIns] = bEnable
end

-- Original source @CommonBarRegLogic.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUIDefaultEscProcess]
CommonBarRegLogic.GetStackUIDefaultEscProcess = function(uiIns)
  return mapUIIns2Esc[uiIns]
end

-- Original source @CommonBarRegLogic.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUIBeforeBackConfirmProcess]
CommonBarRegLogic.GetStackUIBeforeBackConfirmProcess = function(uiIns)
  return mapUIIns2ConfirmTxt[uiIns] or nil
end

-- Original source @CommonBarRegLogic.lua, lines 295-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUIHideBarProcess]
CommonBarRegLogic.RegStackUIHideBarProcess = function(uiIns)
  mapUIIns2Hide[uiIns] = true
end

-- Original source @CommonBarRegLogic.lua, lines 300-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:GetStackUIHideBarProcess]
CommonBarRegLogic.GetStackUIHideBarProcess = function(uiIns)
  return mapUIIns2Hide[uiIns]
end

-- Original source @CommonBarRegLogic.lua, lines 305-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:SortCurrencyIdInOrder]
CommonBarRegLogic.SortCurrencyIdInOrder = function(currencyIDForShowList)
  local priortyMap = Module.CommonBar.Config.MapCurrencyCID2OrderPriorty
  table.sort(currencyIDForShowList, function(a, b)
    local aOrder = priortyMap[a]
    local bOrder = priortyMap[b]
    if aOrder and bOrder then
      return aOrder < bOrder
    else
      return false
    end
  end)
  return currencyIDForShowList
end

return CommonBarRegLogic
