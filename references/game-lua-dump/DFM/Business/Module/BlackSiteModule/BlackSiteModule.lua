-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BlackSiteModule.BlackSiteModule
-- Debug sources: @BlackSiteModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BlackSiteModule = {}

-- Original source @BlackSiteModule.lua, lines 12-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:OnInitModule]
BlackSiteModule.OnInitModule = function(self)
  self:OutputLog("OnInitModule")
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self.SetRedDotStateDirty, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self.SetRedDotStateDirty, self)
  self:AddLuaEvent(Module.BlackSite.Config.Events.evtDeviceUpgradeSuccess, self.SetRedDotStateDirty, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtPrestigeLvUpgraded, self.SetRedDotStateDirty, self)
  self:AddLuaEvent(Server.CurrencyServer.Events.evtCurrencyNumChanged, self.SetRedDotStateDirty, self)
  self:AddLuaEvent(Server.QuestServer.Events.evtUpdateQuestState, self.SetRedDotStateDirty, self)
  self:AddLuaEvent(Server.BlackSiteServer.Events.evtBlackSiteSubmitUpgradePropSuccess, self.SetRedDotStateDirty, self)
  self._redDotStateDirty = 0
end

-- Original source @BlackSiteModule.lua, lines 26-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:SetRedDotStateDirty]
BlackSiteModule.SetRedDotStateDirty = function(self)
  if self._redDotStateDirty == 1 then
    return
  end
  self._redDotStateDirty = 1
  Timer.DelayCall(0, function()
    self._redDotStateDirty = 0
    Server.BlackSiteServer.Events.evtBlackSiteDeviceUnlockNotificationRedDotRefresh:Invoke()
  end, self)
end

-- Original source @BlackSiteModule.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:OnLoadingLogin2Frontend]
BlackSiteModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @BlackSiteModule.lua, lines 50-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:OnLoadingFrontend2Game]
BlackSiteModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  self.Field:ResetCache()
  Server.BlackSiteServer:ClearServerData()
end

-- Original source @BlackSiteModule.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:OutputLog]
BlackSiteModule.OutputLog = function(self, log)
  BlackSiteLogic.OutputLog(log)
end

-- Original source @BlackSiteModule.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:CheckIsRightReq]
BlackSiteModule.CheckIsRightReq = function(self, callBack)
  BlackSiteLogic.CheckIsRightReq(callBack)
end

-- Original source @BlackSiteModule.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:OpenMainMenu]
BlackSiteModule.OpenMainMenu = function(self)
  BlackSiteLogic.OpenMainMenu()
end

-- Original source @BlackSiteModule.lua, lines 77-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:Jump]
BlackSiteModule.Jump = function(self, id, construct, skipCheck, callBack)
  if id then
    self:CheckIsRightReq(function(res)
      if res then
        BlackSiteLogic.Jump(id, construct, skipCheck, callBack)
      elseif callBack then
        callBack()
      end
    end)
  else
    BlackSiteLogic.Jump(id, construct, skipCheck, callBack)
  end
  return {
    UIName2ID.BlackSiteMainPanel
  }
end

-- Original source @BlackSiteModule.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:BlackSiteGetInfoReq]
BlackSiteModule.BlackSiteGetInfoReq = function(self)
  BlackSiteLogic.BlackSiteGetInfoReq()
end

-- Original source @BlackSiteModule.lua, lines 101-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:GetJumpInfoByItemId]
BlackSiteModule.GetJumpInfoByItemId = function(self, itemId)
  if Server.BlackSiteServer:GetIsRightInfo() then
    return BlackSiteLogic.GetJumpInfoByItemId(tonumber(itemId))
  end
  self:ReceiveAward()
  return {}, {}
end

-- Original source @BlackSiteModule.lua, lines 109-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:GetDeviceUpgradeDataRow]
BlackSiteModule.GetDeviceUpgradeDataRow = function(self, deviceId, level)
  if Server.BlackSiteServer:GetIsRightInfo() then
    return Server.BlackSiteServer:GetDeviceUpgradeDataRow(deviceId, level)
  end
  self:ReceiveAward()
end

-- Original source @BlackSiteModule.lua, lines 116-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:GetDeviceData]
BlackSiteModule.GetDeviceData = function(self, deviceId)
  if Server.BlackSiteServer:GetIsRightInfo() then
    return Server.BlackSiteServer:GetDeviceData(deviceId)
  end
  self:ReceiveAward()
end

-- Original source @BlackSiteModule.lua, lines 123-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:GetAllDeviceData]
BlackSiteModule.GetAllDeviceData = function(self)
  if Server.BlackSiteServer:GetIsRightInfo() then
    return Server.BlackSiteServer:GetAllDeviceData()
  end
  self:ReceiveAward()
  return Server.BlackSiteServer:GetAllDeviceData()
end

-- Original source @BlackSiteModule.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:ReceiveAward]
BlackSiteModule.ReceiveAward = function(self)
  BlackSiteLogic.ReceiveAward()
end

-- Original source @BlackSiteModule.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:_GetSubUIBySelf]
BlackSiteModule.GetSubUIBySelf = function(self, parent, UIID, instanceID)
  return BlackSiteLogic._GetSubUIBySelf(parent, UIID, instanceID)
end

-- Original source @BlackSiteModule.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:_AddSubUIBySelf]
BlackSiteModule.AddSubUIBySelf = function(self, parent, UIID, container)
  return BlackSiteLogic._AddSubUIBySelf(parent, UIID, container)
end

-- Original source @BlackSiteModule.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:JumpToMainPanelByUIIdx]
BlackSiteModule.JumpToMainPanelByUIIdx = function(self, uiIdx, bForceJump)
  return BlackSiteLogic.JumpToMainPanelByUIIdx(uiIdx, bForceJump)
end

-- Original source @BlackSiteModule.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:SetMainPanelForceShowTabIdx]
BlackSiteModule.SetMainPanelForceShowTabIdx = function(self, tabIdx)
  self.Field._mainPanelForceShowTabIdx = tabIdx
end

-- Original source @BlackSiteModule.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:GetMainPanelForceShowTabIdx]
BlackSiteModule.GetMainPanelForceShowTabIdx = function(self)
  return self.Field._mainPanelForceShowTabIdx
end

-- Original source @BlackSiteModule.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:SetCurTabIdx]
BlackSiteModule.SetCurTabIdx = function(self, idx)
  BlackSiteLogic.SetCurTabIdx(idx)
end

-- Original source @BlackSiteModule.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:GetCurTabIdx]
BlackSiteModule.GetCurTabIdx = function(self)
  return BlackSiteLogic.GetCurTabIdx()
end

-- Original source @BlackSiteModule.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:CollectFormulaByID]
BlackSiteModule.CollectFormulaByID = function(self, formulaID, itemName)
  BlackSiteLogic.CollectFormulaByID(formulaID, itemName)
end

-- Original source @BlackSiteModule.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:SetItemQualityImg]
BlackSiteModule.SetItemQualityImg = function(self, img, quality)
  BlackSiteLogic.SetItemQualityImg(img, quality)
end

-- Original source @BlackSiteModule.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:CheckDeviceIsOpenByID]
BlackSiteModule.CheckDeviceIsOpenByID = function(self, deviceID, bShowTip)
  return BlackSiteLogic.CheckDeviceIsOpenByID(deviceID, bShowTip)
end

-- Original source @BlackSiteModule.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:CheckFormulaCollectBtnCDFinish]
BlackSiteModule.CheckFormulaCollectBtnCDFinish = function(self)
  return BlackSiteLogic.CheckFormulaCollectBtnCDFinish()
end

-- Original source @BlackSiteModule.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:CheckBtnCDFinishByType]
BlackSiteModule.CheckBtnCDFinishByType = function(self, type, tip)
  return BlackSiteLogic.CheckBtnCDFinishByType(type, tip)
end

-- Original source @BlackSiteModule.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:GetBlackSiteOnlyProductIDList]
BlackSiteModule.GetBlackSiteOnlyProductIDList = function(self)
  return BlackSiteLogic.GetBlackSiteOnlyProductIDList()
end

-- Original source @BlackSiteModule.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:CheckIsBlackSiteOnlyProductByItemID]
BlackSiteModule.CheckIsBlackSiteOnlyProductByItemID = function(self, itemID)
  return BlackSiteLogic.CheckIsBlackSiteOnlyProductByItemID(itemID)
end

-- Original source @BlackSiteModule.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:CheckItemUnlockByID]
BlackSiteModule.CheckItemUnlockByID = function(self, itemID)
  return BlackSiteLogic.CheckItemUnlockByID(tonumber(itemID))
end

-- Original source @BlackSiteModule.lua, lines 200-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteModule][string:CheckDeviceGainIsUnlockByDeviceIDAndGainID]
BlackSiteModule.CheckDeviceGainIsUnlockByDeviceIDAndGainID = function(self, deviceID, gainID)
  return BlackSiteLogic.CheckDeviceGainIsUnlockByDeviceIDAndGainID(deviceID, gainID)
end

return BlackSiteModule
