-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.GunsmithModule
-- Debug sources: @GunsmithModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithModule = {}

-- Original source @GunsmithModule.lua, lines 30-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:Ctor]
GunsmithModule.Ctor = function(self)
end

-- Original source @GunsmithModule.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OnInitModule]
GunsmithModule.OnInitModule = function(self)
  self.GunsmithCodeClipBoard_Console = nil
end

-- Original source @GunsmithModule.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OnDestroyModule]
GunsmithModule.OnDestroyModule = function(self)
  self:_UnRegisterEvent()
end

-- Original source @GunsmithModule.lua, lines 50-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OnSubStageChangeLeave]
GunsmithModule.OnSubStageChangeLeave = function(self, preSubStageType)
  if preSubStageType ~= ESubStage.WeaponAssemble then
    return
  end
  self:RemoveLuaEvent(Facade.UIManager.Events.evtPostProcessStackUIChanged, self)
  self:_OnProcessModuleLeave()
end

-- Original source @GunsmithModule.lua, lines 59-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OnSubStageChangeEnter]
GunsmithModule.OnSubStageChangeEnter = function(self, curSubStageType)
  if curSubStageType ~= ESubStage.WeaponAssemble then
    return
  end
  self:AddLuaEvent(Facade.UIManager.Events.evtPostProcessStackUIChanged, self._OnProcessModuleEnter, self)
  self:_OnProcessModuleEnter(nil, nil, nil, true)
end

-- Original source @GunsmithModule.lua, lines 67-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OnGameFlowChangeLeave]
GunsmithModule.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @GunsmithModule.lua, lines 73-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OnLoadingLogin2Frontend]
GunsmithModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  GunsmithPreloadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
  self:_RegisterEvent()
end

-- Original source @GunsmithModule.lua, lines 78-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OnLoadingGame2Frontend]
GunsmithModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  GunsmithPreloadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
  self:_RegisterEvent()
end

-- Original source @GunsmithModule.lua, lines 83-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OnLoadingFrontend2Game]
GunsmithModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  GunsmithPreloadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
  self:_UnRegisterEvent()
  WeaponHelperTool.ClearFunctionID2RulesIDCache()
end

-- Original source @GunsmithModule.lua, lines 92-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:Jump]
GunsmithModule.Jump = function(self)
  local openUINavIdList = {}
  local uiParam = GunsmithUIParam.SOLDefault()
  self:OpenInspectorMainUI(uiParam)
  table.insert(openUINavIdList, UIName2ID.GunsmithSOLInspectorMainUI)
  return openUINavIdList
end

-- Original source @GunsmithModule.lua, lines 100-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:DebugOpenMainUI]
GunsmithModule.DebugOpenMainUI = function(self)
  require("DFM.Business.Module.GunsmithModule.Logic.GunsmithSimulateLogic").DebugSaveSimulateConfimTime()
  local uiParam = GunsmithUIParam.SOLDefault()
  self:OpenInspectorMainUI(uiParam)
end

-- Original source @GunsmithModule.lua, lines 110-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenGamescomMainUI]
GunsmithModule.OpenGamescomMainUI = function(self)
  local gamescomProcessor = require("DFM.Business.Module.GunsmithModule.Logic.Gamescom.GunsmithCamescomProcessor")
  local data = gamescomProcessor:GetSOLData()
  if #data < 1 then
    return
  end
  local itemBase = data[1]
  local uiParam = GunsmithUIParam.SetFromItemBase(itemBase)
  self:OpenGunsmithMainUI(uiParam)
end

-- Original source @GunsmithModule.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenInspectorMainUI]
GunsmithModule.OpenInspectorMainUI = function(self, uiParam)
  GunsmithInspectorMainLogic.OpenInspectorMainUI(uiParam)
end

-- Original source @GunsmithModule.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenGunsmithMainUI]
GunsmithModule.OpenGunsmithMainUI = function(self, uiParam)
  GunsmithMainLogic.OpenGunsmithMainUI(uiParam)
end

-- Original source @GunsmithModule.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenPartMainUI]
GunsmithModule.OpenPartMainUI = function(self, uiParam)
  GunsmithPartMainLogic.OpenMainUI(uiParam)
end

-- Original source @GunsmithModule.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:SetWeaponDesPartNodeGUID]
GunsmithModule.SetWeaponDesPartNodeGUID = function(self, modularDesc, nodeIndex, ItemGUID)
  GPModularWeaponDescLogic.SetPartNodeGUID(modularDesc, nodeIndex, ItemGUID)
end

-- Original source @GunsmithModule.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetIsSimulateState]
GunsmithModule.GetIsSimulateState = function(self)
  return GunsmithUIContextLogic.GetIsSimulateState()
end

-- Original source @GunsmithModule.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:IsUnlockMPWeapon2Part]
GunsmithModule.IsUnlockMPWeapon2Part = function(self, weaponID, id, skinID)
  return GunsmithPartUnlockLogic._IsUnlockMPWeapon2Part(weaponID, id, skinID)
end

-- Original source @GunsmithModule.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:ProcessSavePropinfoFromRange]
GunsmithModule.ProcessSavePropinfoFromRange = function(self, propInfoEnterRange, handheldPropInfo, groupID)
  GunsmithUIContextLogic.ProcessSavePropinfoFromRange(propInfoEnterRange, handheldPropInfo, groupID)
end

-- Original source @GunsmithModule.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:ResetRangetoGunsmith]
GunsmithModule.ResetRangetoGunsmith = function(self)
  GunsmithUIContextLogic.ResetRangetoGunsmith()
end

-- Original source @GunsmithModule.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:SetIsSameWeaponWithEnterRange]
GunsmithModule.SetIsSameWeaponWithEnterRange = function(self, bIsSameWeaponWithEnterRange)
  Module.Gunsmith.Field:SetIsSameWeaponWithEnterRange(bIsSameWeaponWithEnterRange)
end

-- Original source @GunsmithModule.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetWeaponEquippedPartListAndUnequipPartList]
GunsmithModule.GetWeaponEquippedPartListAndUnequipPartList = function(self, missionRawItemIDList, weaponID, weaponGUID, groupID)
  return GunsmithMissionLogic.GetWeaponEquippedPartListAndUnequipPartList(missionRawItemIDList, weaponID, weaponGUID, groupID)
end

-- Original source @GunsmithModule.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:IsWeaponEquippedWithOneOfTargetComponents]
GunsmithModule.IsWeaponEquippedWithOneOfTargetComponents = function(self, PartItemIDs, weaponDescription)
  return GunsmithMissionLogic.IsWeaponEquippedWithOneOfTargetComponents(PartItemIDs, weaponDescription)
end

-- Original source @GunsmithModule.lua, lines 177-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenWeaponUpgradePanel]
GunsmithModule.OpenWeaponUpgradePanel = function(self, weaponItem, slotType)
  GunsmithPartUnlockLogic.OpenWeaponUpgradePanel(weaponItem, slotType)
end

-- Original source @GunsmithModule.lua, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GunsmithGetLockedIDsFromWeaponDescription]
GunsmithModule.GunsmithGetLockedIDsFromWeaponDescription = function(self, weaponDescription)
  return GunsmithUIContextLogic.GetLockedIDsFromWeaponDescription(weaponDescription)
end

-- Original source @GunsmithModule.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GunsmithGetSimulateIDsFromWeaponDescription]
GunsmithModule.GunsmithGetSimulateIDsFromWeaponDescription = function(self, weaponDescription)
  return GunsmithUIContextLogic.GetSimulateIDsFromWeaponDescription(weaponDescription)
end

-- Original source @GunsmithModule.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GunsmithProcessPartBuy]
GunsmithModule.GunsmithProcessPartBuy = function(self, dataList, socketGUIDMap, fCallback)
  GunsmithUIContextLogic.ProcessPartBuy(dataList, socketGUIDMap, fCallback)
end

-- Original source @GunsmithModule.lua, lines 197-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetIsFromUserPropInfo]
GunsmithModule.GetIsFromUserPropInfo = function(self)
  return GunsmithUIContextLogic.GetIsFromUserPropInfo()
end

-- Original source @GunsmithModule.lua, lines 201-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetItemID]
GunsmithModule.GetItemID = function(self)
  return GunsmithUIContextLogic.GetItemID()
end

-- Original source @GunsmithModule.lua, lines 205-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:SetWeaponItemGUIDFormUserByCSCheapBuyRes]
GunsmithModule.SetWeaponItemGUIDFormUserByCSCheapBuyRes = function(self, dataChange)
  GunsmithUIContextLogic.SetWeaponItemGUIDFormUserByCSCheapBuyRes(dataChange)
end

-- Original source @GunsmithModule.lua, lines 209-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetWeaponItemGUIDFormUser]
GunsmithModule.GetWeaponItemGUIDFormUser = function(self)
  return GunsmithUIContextLogic.GetWeaponItemGUIDFormUser()
end

-- Original source @GunsmithModule.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetUnSycnRangeSolution]
GunsmithModule.GetUnSycnRangeSolution = function(self)
  return GunsmithUIContextLogic.GetUnSycnRangeSolution()
end

-- Original source @GunsmithModule.lua, lines 220-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenSceneSocketMainUI]
GunsmithModule.OpenSceneSocketMainUI = function(self, uiParam)
  local bIsValid = isvalid(uiParam)
  if not bIsValid then
    logerror("GunsmithModule:OpenSceneSocketMainUI -- uiParam is not Valid!!!")
    return
  end
  local windowsUI = uiParam:GetWindowsUI()
  local socketSlot = uiParam:GetSocketSlot()
  local ui = windowsUI:ShowUIWindow(UIName2ID.GunsmithSceneSocketMainUI, socketSlot, uiParam)
  if ui == nil then
    return
  end
  ui:UpdateUIByWeaponDesc(uiParam)
end

-- Original source @GunsmithModule.lua, lines 243-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenSceneSocketMainUIFromCollection]
GunsmithModule.OpenSceneSocketMainUIFromCollection = function(self, windowsUI, socketSlot, weaponActor, weaponDesc, partIndexs, groupID)
  local uiParam = GunsmithSceneSocketMainUIParam.SetParam(windowsUI, socketSlot, weaponActor, weaponDesc, partIndexs, groupID)
  uiParam:SetSubUINavID(UIName2ID.GunsmithSceneSocketTextItemUI)
  uiParam:SetItemSizeX(Module.Gunsmith.Config.Const.GUNSMITH_SCENE_SOCKET_TEXT_ITEM_SIZE_X)
  uiParam:SetItemSizeY(Module.Gunsmith.Config.Const.GUNSMITH_SCENE_SOCKET_TEXT_ITEM_SIZE_Y)
  uiParam:SetTargetDistance(Module.Gunsmith.Config.Const.GUNSMITH_SCENE_SOCKET_TEXT_ITEM_SIZE_TARGETDISTANCE)
  self:OpenSceneSocketMainUI(uiParam)
end

-- Original source @GunsmithModule.lua, lines 257-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetIsShowSocketNode]
GunsmithModule.GetIsShowSocketNode = function(self, validPartItemList, groupID, weaponID)
  return GunsmithSceneSocketLogic.GetIsShowNode(validPartItemList, groupID, weaponID)
end

-- Original source @GunsmithModule.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenCameraEditor]
GunsmithModule.OpenCameraEditor = function(self)
  GunsmithCameraEditorMainLogic.OpenMainUI()
end

-- Original source @GunsmithModule.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OneBulletOperateCmdReq]
GunsmithModule.OneBulletOperateCmdReq = function(self, operateType, bulletID, bulletGID, bulletNum, weaponID, weaponGUID, groupID)
  return GunsmithAmmoLogic.OneBulletOperateCmdReq(operateType, bulletID, bulletGID, bulletNum, weaponID, weaponGUID, groupID)
end

-- Original source @GunsmithModule.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:AddBulletOperateCmd]
GunsmithModule.AddBulletOperateCmd = function(self, lastCommonds, operateType, bulletID, bulletGID, bulletNum, weaponID, weaponGUID, groupID)
  return GunsmithAmmoLogic.AddBulletOperateCmd(lastCommonds, operateType, bulletID, bulletGID, bulletNum, weaponID, weaponGUID, groupID)
end

-- Original source @GunsmithModule.lua, lines 278-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:SetContextDebug]
GunsmithModule.SetContextDebug = function(self, bDebug)
  GunsmithUIContextLogic.SetDebug(bDebug)
end

-- Original source @GunsmithModule.lua, lines 282-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenStackUIWithParam]
GunsmithModule.OpenStackUIWithParam = function(self, uiID, uiParam, fLoadFinCallback)
  local bIsCouldModifyGun = GunsmithUIContextLogic.IsCouldModifyGun(uiID, uiParam)
  if not bIsCouldModifyGun then
    return
  end
  Facade.UIManager:AsyncShowUI(uiID, fLoadFinCallback, nil, uiParam)
end

-- Original source @GunsmithModule.lua, lines 291-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:ProcessEnableUIs]
GunsmithModule.ProcessEnableUIs = function(self)
  UIUtil.EnableUIs()
end

-- Original source @GunsmithModule.lua, lines 295-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:ProcessDisableUIs]
GunsmithModule.ProcessDisableUIs = function(self)
  UIUtil.DisableUIs()
end

-- Original source @GunsmithModule.lua, lines 300-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenGrowthRoad]
GunsmithModule.OpenGrowthRoad = function(self, type)
  Facade.UIManager:AsyncShowUI(UIName2ID.GunUnlockGrowthRoadPanel, nil, nil, type)
end

-- Original source @GunsmithModule.lua, lines 313-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetLocksPartsFromPropInfos]
GunsmithModule.GetLocksPartsFromPropInfos = function(self, curPropInfos, targetPropInfos, groupID, bOverrideSkinInfo, bOverridePendantInfo)
  return GunsmithUIContextLogic.GetLocksPartsFromPropInfos(curPropInfos, targetPropInfos, groupID, bOverrideSkinInfo, bOverridePendantInfo)
end

-- Original source @GunsmithModule.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:LinkWeaponDescriptionNodeGUIDFormPropInfos]
GunsmithModule.LinkWeaponDescriptionNodeGUIDFormPropInfos = function(self, curPropInfos, targetPropInfos, groupID, bOverrideSkinInfo, bOverridePendantInfo)
  return GunsmithUIContextLogic.LinkWeaponDescriptionNodeGUIDFormPropInfos(curPropInfos, targetPropInfos, groupID, bOverrideSkinInfo, bOverridePendantInfo)
end

-- Original source @GunsmithModule.lua, lines 339-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OverrideDescSolutionAndLinkPartGUIDFromPropInfo]
GunsmithModule.OverrideDescSolutionAndLinkPartGUIDFromPropInfo = function(self, curPropInfo, targetPropInfo, groupID, bOverrideSkinInfo, bOverridePendantInfo, bLinkUnlockPartNodeGUID, bRemoveLockPartNode)
  return GunsmithUIContextLogic.OverrideDescSolutionAndLinkPartGUIDFromPropInfo(curPropInfo, targetPropInfo, groupID, bOverrideSkinInfo, bOverridePendantInfo, bLinkUnlockPartNodeGUID, bRemoveLockPartNode)
end

-- Original source @GunsmithModule.lua, lines 349-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OverrideDescSolutionFromPropInfo]
GunsmithModule.OverrideDescSolutionFromPropInfo = function(self, curPropInfo, targetPropInfo, bOverrideSkinInfo, bOverridePendantInfo)
  return GunsmithUIContextLogic.OverrideDescSolutionFromPropInfo(curPropInfo, targetPropInfo, bOverrideSkinInfo, bOverridePendantInfo)
end

-- Original source @GunsmithModule.lua, lines 356-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetAddSocketItemUIData]
GunsmithModule.GetAddSocketItemUIData = function(self, dataContainer)
  GunsmithSceneSocketLogic.GetAddSocketItemUIData(dataContainer)
end

-- Original source @GunsmithModule.lua, lines 361-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetRemoveSocketItemUIData]
GunsmithModule.GetRemoveSocketItemUIData = function(self, dataContainer)
  GunsmithSceneSocketLogic.GetRemoveSocketItemUIData(dataContainer)
end

-- Original source @GunsmithModule.lua, lines 368-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetNameByItemId]
GunsmithModule.GetNameByItemId = function(self, itemStruct)
  return GunsmithPartUnlockLogic.GetNameByItemId(itemStruct)
end

-- Original source @GunsmithModule.lua, lines 373-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OverseasResourceDownload]
GunsmithModule.OverseasResourceDownload = function(self, resourceName)
  return GunsmithPartUnlockLogic.OverseasResourceDownload(resourceName)
end

-- Original source @GunsmithModule.lua, lines 378-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:PreloadingImages]
GunsmithModule.PreloadingImages = function(self)
  GunsmithPartUnlockLogic.PreloadingImages()
end

-- Original source @GunsmithModule.lua, lines 383-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetIsVirtualNode]
GunsmithModule.GetIsVirtualNode = function(self, validPartItemList)
  return GunsmithSceneSocketLogic.GetIsVirtualNode(validPartItemList)
end

-- Original source @GunsmithModule.lua, lines 387-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetIsHiddenNode]
GunsmithModule.GetIsHiddenNode = function(self, validPartItemList, groupID, weaponID)
  return GunsmithUIContextLogic.GetIsHiddenNode(validPartItemList, weaponID, groupID)
end

-- Original source @GunsmithModule.lua, lines 392-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:ProcessDebugContextUI]
GunsmithModule.ProcessDebugContextUI = function(self)
  Module.Gunsmith.Config.Events.evtGunsmithDebugUIContextOpen:Invoke()
end

-- Original source @GunsmithModule.lua, lines 396-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:ProcessDebugPartListUI]
GunsmithModule.ProcessDebugPartListUI = function(self)
  Module.Gunsmith.Config.Events.evtGunsmithDebugUIPartListOpen:Invoke()
end

-- Original source @GunsmithModule.lua, lines 400-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:DebugContext4WeaponDesctiption]
GunsmithModule.DebugContext4WeaponDesctiption = function(self, message, description)
  GunsmithUIContextLogic.DebugContext4WeaponDesctiption(message, description)
end

-- Original source @GunsmithModule.lua, lines 404-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenDebugItemBaseUI]
GunsmithModule.OpenDebugItemBaseUI = function(self, itembase)
  Facade.UIManager:AsyncShowUI(UIName2ID.GunsmithDebugItemBaseUI, nil, nil, itembase)
end

-- Original source @GunsmithModule.lua, lines 410-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenSolutionShareUI]
GunsmithModule.OpenSolutionShareUI = function(self, shareUIParam)
  GunsmithSolutionMainLogic.OpenSolutionShareUI(shareUIParam)
end

-- Original source @GunsmithModule.lua, lines 414-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenMainUIByImprotPropinfo]
GunsmithModule.OpenMainUIByImprotPropinfo = function(self, propinfo, slotGroupID)
  GunsmithSolutionMainLogic.ProcessImportSolution(propinfo, false, 0, slotGroupID)
end

-- Original source @GunsmithModule.lua, lines 418-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:OpenMainUIByShareCode]
GunsmithModule.OpenMainUIByShareCode = function(self, shareCodeStr, slotGroupID)
  GunsmithSolutionMainLogic.OpenMainUIByShareCode(shareCodeStr, slotGroupID)
end

-- Original source @GunsmithModule.lua, lines 422-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:TryParseShareCodeByClipboard]
GunsmithModule.TryParseShareCodeByClipboard = function(self, slotGroupID)
  GunsmithSolutionMainLogic.TryParseShareCodeByClipboard(slotGroupID)
end

-- Original source @GunsmithModule.lua, lines 430-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:IsContainRawSolution]
GunsmithModule.IsContainRawSolution = function(self, rawPropInfo, targetPropInfo)
  return GunsmithUIContextLogic.IsContainRawSolution(rawPropInfo, targetPropInfo)
end

-- Original source @GunsmithModule.lua, lines 434-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetModelString]
GunsmithModule.GetModelString = function(self, groupID)
  return GunsmithUIContextLogic.GetModelString(groupID)
end

-- Original source @GunsmithModule.lua, lines 438-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GetSolutionWAssemblyTypeByGroupID]
GunsmithModule.GetSolutionWAssemblyTypeByGroupID = function(self, groupID)
  return GunsmithUIContextLogic.GetSolutionWAssemblyType(groupID)
end

-- Original source @GunsmithModule.lua, lines 443-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:ResetWeaponPart]
GunsmithModule.ResetWeaponPart = function(self, weaponID, weaponGUID, groupID, fCallBack)
  GunsmithUIContextLogic.ResetWeaponPart(weaponID, weaponGUID, groupID, fCallBack)
end

-- Original source @GunsmithModule.lua, lines 450-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:_RegisterEvent]
GunsmithModule.RegisterEvent = function(self)
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIBeforeChange, self._OnProcessSceneLoaded, self)
  self:AddLuaEvent(LuaGlobalEvents.evtSceneLoaded, self._OnSceneSubLevelLoaded, self)
end

-- Original source @GunsmithModule.lua, lines 455-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:_UnRegisterEvent]
GunsmithModule.UnRegisterEvent = function(self)
  self:RemoveLuaEvent(Facade.UIManager.Events.evtStackUIBeforeChange, self)
  self:RemoveLuaEvent(LuaGlobalEvents.evtSceneLoaded, self)
end

-- Original source @GunsmithModule.lua, lines 460-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:_OnProcessSceneLoaded]
GunsmithModule.OnProcessSceneLoaded = function(self, uiID)
  local uiSettings = UITable[uiID]
  local bIsGunsmithStackUI = uiSettings and uiSettings.LinkSubStage and uiSettings.LinkSubStage == ESubStage.WeaponAssemble
  if not bIsGunsmithStackUI then
    return
  end
  GunsmithEnvironmentLogic.Enable()
  GunsmithEnvironmentLogic.CheckCameraViewTarget()
end

-- Original source @GunsmithModule.lua, lines 471-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:_OnSceneSubLevelLoaded]
GunsmithModule.OnSceneSubLevelLoaded = function(self, curSubStageType)
  if curSubStageType ~= ESubStage.WeaponAssemble then
    return
  end
  GunsmithEnvironmentLogic.CheckCameraViewTarget()
end

-- Original source @GunsmithModule.lua, lines 478-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:_OnProcessModuleEnter]
GunsmithModule.OnProcessModuleEnter = function(self, uiID, eStackAction, lastUIID, bIsSubStageChangeEnter)
  bIsSubStageChangeEnter = setdefault(bIsSubStageChangeEnter, false)
  GunsmithUIContextLogic.SetUIID(uiID)
  GunsmithUIContextLogic.SetOpreationSource(eStackAction)
  GunsmithUIContextLogic.SetUILastID(lastUIID)
  GunsmithUIContextLogic.SetIsSubStageChangeEnter(bIsSubStageChangeEnter)
  GunsmithEnvironmentLogic.Enable()
  GunsmithEnvironmentLogic.CheckCameraViewTarget()
  GunsmithEnvironmentLogic.BroadcastSceneLoadedEvent()
end

-- Original source @GunsmithModule.lua, lines 491-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:_OnProcessModuleLeave]
GunsmithModule.OnProcessModuleLeave = function(self)
  GunsmithEnvironmentLogic.Disable()
  GunsmithUIContextLogic.ResetUIContext()
end

-- Original source @GunsmithModule.lua, lines 496-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:GMShowGunsmithItem]
GunsmithModule.GMShowGunsmithItem = function(self, itemId)
  self.Config.Events.evtGunsmithModuleCallShowTargetItem:Invoke(tonumber(itemId))
end

-- Original source @GunsmithModule.lua, lines 500-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:CallMysticalSkinUpdateMiniGameScore]
GunsmithModule.CallMysticalSkinUpdateMiniGameScore = function(self, skinid, newscore, gamemode)
  loginfo("GunsmithModule CallMysticalSkinUpdateMiniGameScore ", skinid, " ", newscore, " ", gamemode)
  Server.GunsmithServer:C2SCSCollectionUpdateMysticalMiniGameScoreReq(skinid, newscore, gamemode)
end

-- Original source @GunsmithModule.lua, lines 505-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithModule][string:DoSendMysticalMiniGameTriggerFlow]
GunsmithModule.DoSendMysticalMiniGameTriggerFlow = function(self, skinid, gamemode, playingTime)
  loginfo("GunsmithModule CallMysticalSkinUpdateMiniGameScore ", skinid, " ", gamemode, " ", playingTime)
  LogAnalysisTool.DoSendMysticalMiniGameTriggerFlow(skinid, gamemode, MathUtil.SafeToInteger(playingTime))
end

return GunsmithModule
