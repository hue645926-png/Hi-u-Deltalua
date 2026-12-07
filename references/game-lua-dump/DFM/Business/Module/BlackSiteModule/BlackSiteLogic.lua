-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BlackSiteModule.BlackSiteLogic
-- Debug sources: @BlackSiteLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BlackSiteLogic = {}

-- Original source @BlackSiteLogic.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:OutputLog]
BlackSiteLogic.OutputLog = function(log)
  logerror("azhengzheng:", log)
end

-- Original source @BlackSiteLogic.lua, lines 15-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:CheckIsRightReq]
BlackSiteLogic.CheckIsRightReq = function(callBack)
  if Server.BlackSiteServer:GetIsRightInfo() then
    callBack(true)
  else
    callBack()
    Module.CommonTips:ShowSimpleTip(Module.BlackSite.Config.Loc.BlackSiteRetrieving)
    if Server.BlackSiteServer:GetIsRightConfig() then
      Server.BlackSiteServer:BlackSiteGetInfoReq()
    else
      Server.BlackSiteServer:BlackSiteGetConfigReq(function()
        Server.BlackSiteServer:BlackSiteGetInfoReq()
      end)
    end
  end
end

-- Original source @BlackSiteLogic.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:OpenMainMenu]
BlackSiteLogic.OpenMainMenu = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.BlackSiteEntrance)
end

-- Original source @BlackSiteLogic.lua, lines 37-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:Jump]
BlackSiteLogic.Jump = function(id, construct, skipCheck, callBack)
  local BlackSiteConstructUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleSafehouseUpgrade)
  BlackSiteConstructUnlockInfo.bIsUnlocked = BlackSiteConstructUnlockInfo.bIsUnlocked or skipCheck
  local BlackSiteProduceUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleSafehouseProduce)
  BlackSiteProduceUnlockInfo.bIsUnlocked = BlackSiteProduceUnlockInfo.bIsUnlocked or skipCheck
  if id then
    if string.len(tostring(id)) == 4 then
      local deviceData = Server.BlackSiteServer:GetDeviceData(id)
      if deviceData then
        if construct then
          if BlackSiteConstructUnlockInfo.bIsUnlocked then
            if deviceData:GetLevel() ~= 0 or deviceData:IsPreconditionsEnough() then
              Facade.UIManager:AsyncShowUI(UIName2ID.WBP_BlackSite_Upgrade, nil, nil, deviceData)
            else
              local preconditions = deviceData:GetPreconditions()
              for _, value in pairs(preconditions) do
                if value.Type == BlackSiteDefine.EBlackSitePreconditionsType.SeasonLevel then
                  Module.CommonTips:ShowConfirmWindow(StringUtil.Key2StrFormat(Module.BlackSite.Config.Loc.BlackSiteLockedTipText, {
                    SeasonLevel = value.SeasonLevel,
                    DeviceName = deviceData:GetName()
                  }), function()
                    Facade.UIManager:AsyncShowUI(UIName2ID.WBP_BlackSite_Upgrade, nil, nil, deviceData)
                    if callBack then
                      callBack(true)
                    end
                  end, function()
                    if callBack then
                      callBack()
                    end
                  end, nil, Module.BlackSite.Config.Loc.BlackSiteGoToSee)
                  return
                end
              end
              Module.CommonTips:ShowSimpleTip(string.format(Module.BlackSite.Config.Loc.BlackSiteDeviceLock, deviceData:GetName()))
              if callBack then
                callBack()
              end
            end
          else
            Module.CommonTips:ShowSimpleTip(BlackSiteConstructUnlockInfo.unlocktips)
            if callBack then
              callBack()
            end
          end
        elseif BlackSiteProduceUnlockInfo.bIsUnlocked then
          if deviceData:GetLevel() == 0 then
            Module.CommonTips:ShowConfirmWindow(string.format(Module.BlackSite.Config.Loc.BlackSiteNotUnlockedYet, deviceData:GetName()), function()
              Facade.UIManager:AsyncShowUI(UIName2ID.WBP_BlackSite_Upgrade, nil, nil, deviceData)
              if callBack then
                callBack(true)
              end
            end, function()
              if callBack then
                callBack()
              end
            end, nil, Module.BlackSite.Config.Loc.BlackSiteGoToUpgrade)
          else
            Facade.UIManager:AsyncShowUI(UIName2ID.BlackSiteDeviceProduce, nil, nil, deviceData)
            if callBack then
              callBack(true)
            end
          end
        else
          Module.CommonTips:ShowSimpleTip(BlackSiteProduceUnlockInfo.unlocktips)
          if callBack then
            callBack()
          end
        end
      else
        Module.CommonTips:ShowSimpleTip(Module.BlackSite.Config.Loc.BlackSiteInputIdError)
        if callBack then
          callBack()
        end
      end
    else
      local deviceData = Server.BlackSiteServer:GetFormulaSourceDeviceData(id)
      if deviceData then
        Facade.UIManager:AsyncShowUI(UIName2ID.BlackSiteDeviceProduce, nil, nil, deviceData, id)
      else
        Module.CommonTips:ShowSimpleTip(Module.BlackSite.Config.Loc.BlackSiteInputIdError)
      end
    end
  elseif BlackSiteConstructUnlockInfo.bIsUnlocked or BlackSiteProduceUnlockInfo.bIsUnlocked then
    BlackSiteLogic.JumpToMainPanelByUIIdx(BlackSiteDefine.EBlackSiteMainPanelTabIDX.UpgradeAndProduce)
  else
    Module.CommonTips:ShowSimpleTip(BlackSiteConstructUnlockInfo.unlocktips)
  end
end

-- Original source @BlackSiteLogic.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:BlackSiteGetInfoReq]
BlackSiteLogic.BlackSiteGetInfoReq = function()
  Server.BlackSiteServer:BlackSiteGetInfoReq()
end

-- Original source @BlackSiteLogic.lua, lines 155-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:GetJumpInfoByItemId]
BlackSiteLogic.GetJumpInfoByItemId = function(itemId)
  Module.BlackSite.Field:ClearItemUsageAndSourceList()
  local itemUsageAndSourceList = Module.BlackSite.Field:GetItemUsageAndSourceList(itemId)
  return itemUsageAndSourceList.SourceList, itemUsageAndSourceList.UsageList, Server.BlackSiteServer:CheckItemCanBeBuild(itemId)
end

-- Original source @BlackSiteLogic.lua, lines 161-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:ReceiveAward]
BlackSiteLogic.ReceiveAward = function()
  if Server.BlackSiteServer:GetIsRightConfig() then
    Server.BlackSiteServer:BlackSiteGetInfoReq()
  else
    Server.BlackSiteServer:BlackSiteGetConfigReq(function()
      Server.BlackSiteServer:BlackSiteGetInfoReq()
    end)
  end
end

-- Original source @BlackSiteLogic.lua, lines 173-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:_GetSubUIBySelf]
BlackSiteLogic.GetSubUIBySelf = function(parent, UIID, instanceID)
  local weakUIIns = Facade.UIManager:GetSubUI(parent, UIID, instanceID)
  if weakUIIns then
    local uiIns = getfromweak(weakUIIns)
    return uiIns
  end
  return nil
end

-- Original source @BlackSiteLogic.lua, lines 184-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:_AddSubUIBySelf]
BlackSiteLogic.AddSubUIBySelf = function(parent, UIID, container)
  local weakUIIns, instanceId = Facade.UIManager:AddSubUI(parent, UIID, container)
  if weakUIIns then
    local uiIns = getfromweak(weakUIIns)
    return uiIns, instanceId
  end
  return nil, instanceId
end

-- Original source @BlackSiteLogic.lua, lines 196-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:JumpToMainPanelByUIIdx]
BlackSiteLogic.JumpToMainPanelByUIIdx = function(uiIdx, bForceJump)
  if uiIdx and bForceJump then
    Facade.UIManager:AsyncShowUI(UIName2ID.BlackSiteMainPanel, nil, nil, uiIdx)
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.BlackSiteMainPanel, nil, nil, BlackSiteDefine.EBlackSiteMainPanelTabIDX.UpgradeAndProduce)
end

-- Original source @BlackSiteLogic.lua, lines 205-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:SetCurTabIdx]
BlackSiteLogic.SetCurTabIdx = function(idx)
  Module.BlackSite.Field:SetCurTabIdx(idx)
end

-- Original source @BlackSiteLogic.lua, lines 209-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:GetCurTabIdx]
BlackSiteLogic.GetCurTabIdx = function()
  return Module.BlackSite.Field:GetCurTabIdx()
end

-- Original source @BlackSiteLogic.lua, lines 213-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:CollectFormulaByID]
BlackSiteLogic.CollectFormulaByID = function(formulaID, itemName)
  if not Module.BlackSite.Field:CheckFormulaCollectBtnCDFinish() then
    Module.CommonTips:ShowSimpleTip(Module.BlackSite.Config.Loc.BlackSiteClickCollectBtnFastTip)
    return
  end

  local function onFormulaFavorite(res)
    if res == 0 then
      if Server.BlackSiteServer:GetFormulaCollectStateByID(formulaID) then
        Module.CommonTips:ShowSimpleTip(string.format(Module.BlackSite.Config.Loc.BlackSiteFormulaHasBeenFavorite, itemName or "--"))
      end
    else
      Module.CommonTips:ShowSimpleTip(Module.BlackSite.Config.Loc.BlackSiteCollectFormulaFailTip)
    end
  end

  Server.BlackSiteServer:BlackSiteFormulaFavoriteReq(formulaID, onFormulaFavorite)
end

-- Original source @BlackSiteLogic.lua, lines 232-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:SetItemQualityImg]
BlackSiteLogic.SetItemQualityImg = function(img, quality)
  img:Collapsed()
  if not (img and quality) or quality == 0 then
    return
  end
  local qualityIcon = Module.Collection.Config.QualityIconMapping[quality]
  if not qualityIcon then
    return
  end
  img:AsyncSetImagePath(qualityIcon)
  local itemQualityLinearColor = ItemConfigTool.GetItemQualityLinearColor(quality)
  if not itemQualityLinearColor then
    return
  end
  img:SetColorAndOpacity(itemQualityLinearColor)
  img:Visible()
end

-- Original source @BlackSiteLogic.lua, lines 257-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:CheckDeviceIsOpenByID]
BlackSiteLogic.CheckDeviceIsOpenByID = function(deviceID, bShowTip)
  if Module.BlackSite.Field:GetDeviceOpenCacheByID(deviceID) then
    return true
  end
  if bShowTip then
    Module.CommonTips:ShowSimpleTip(Module.BattlefieldEntry.Config.Loc.NotOpenNow)
  end
  return false
end

-- Original source @BlackSiteLogic.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:CheckFormulaCollectBtnCDFinish]
BlackSiteLogic.CheckFormulaCollectBtnCDFinish = function()
  return Module.BlackSite.Field:CheckFormulaCollectBtnCDFinish()
end

-- Original source @BlackSiteLogic.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:CheckBtnCDFinishByType]
BlackSiteLogic.CheckBtnCDFinishByType = function(type, tip)
  return Module.BlackSite.Field:CheckBtnCDFinishByType(type, tip)
end

-- Original source @BlackSiteLogic.lua, lines 277-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:CheckIsBlackSiteOnlyProductByItemID]
BlackSiteLogic.CheckIsBlackSiteOnlyProductByItemID = function(itemID)
  return Module.BlackSite.Field:CheckIsBlackSiteOnlyProductByItemID(itemID)
end

-- Original source @BlackSiteLogic.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:GetBlackSiteOnlyProductIDList]
BlackSiteLogic.GetBlackSiteOnlyProductIDList = function()
  return Module.BlackSite.Field:GetBlackSiteOnlyProductIDList()
end

-- Original source @BlackSiteLogic.lua, lines 285-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:CheckItemUnlockByID]
BlackSiteLogic.CheckItemUnlockByID = function(itemID)
  local sourceList = BlackSiteLogic.GetJumpInfoByItemId(itemID)
  for _, source in pairs(sourceList) do
    for formulaID, sourceInfo in pairs(source) do
      if sourceInfo.bUnlock then
        return formulaID
      end
    end
  end
  return
end

-- Original source @BlackSiteLogic.lua, lines 300-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteLogic][string:CheckDeviceGainIsUnlockByDeviceIDAndGainID]
BlackSiteLogic.CheckDeviceGainIsUnlockByDeviceIDAndGainID = function(deviceID, gainID)
  if not BlackSiteLogic.CheckDeviceIsOpenByID(deviceID) then
    return false
  end
  local deviceData = Server.BlackSiteServer:GetDeviceData(deviceID)
  if not deviceData then
    return false
  end
  for level = 1, deviceData:GetLevel() do
    local deviceUpgradeDataRow = Server.BlackSiteServer:GetDeviceUpgradeDataRow(deviceID, level)
    if deviceUpgradeDataRow and not string.isempty(deviceUpgradeDataRow) then
      local unlockSystemList = string.split(deviceUpgradeDataRow.UnlockSystemList, ";")
      for _, unlockSystem in pairs(unlockSystemList) do
        if not string.isempty(unlockSystem) then
          local unlockSystemInfo = string.split(unlockSystem, ":")
          if unlockSystemInfo[1] == gainID then
            return true
          end
        end
      end
    end
  end
end

return BlackSiteLogic
