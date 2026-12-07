-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.ArmedForceModule
-- Debug source: @ArmedForceModule.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/ArmedForceModule.lua
-- Native chunk: module_bytecode/000177_ArmedForceModule.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceModule = class("ArmedForceModule", require("DFM.YxFramework.Managers.Module.ModuleBase"))
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local QuickOperationLogic = require("DFM.Business.Module.ArmedForceModule.Logic.QuickOperation.QuickOperationLogic")
local RentalDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Rental.RentalDataLogic")
local OutfitDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.OutfitDataLogic")
local UGunPresetTableManager = import("GunPresetTableManager")
local UAssembleWeaponDataLibrary = import("AssembleWeaponDataLibrary")
local ArmedForceDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceDataLogic")
local ArmedForceViewLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceViewLogic")
local ArmedForceEventLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceEventLogic")
local ArmedForceRecommendationsLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsLogic")
local ArmedForceHeroLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceHeroLogic")
local ArmedForceDebugLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceDebugLogic")
local ArmedForceApplyLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceApplyLogic")
local ArmedForcePresetLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForcePresetLogic")
local ArmedForceLoadLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceLoadLogic")
local HandleEquipLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.HandleEquipLogic")
local EquipmentViewLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.EquipmentViewLogic")
local EquipmentEventLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.EquipmentEventLogic")
local CheckEquipLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.CheckEquipLogic")
local BattleFieldPresetLogic = require("DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldPresetLogic")
local FItemInfoContext = import("ItemInfoContext")

function ArmedForceModule:Ctor()
end

function ArmedForceModule:OnInitModule()
  ArmedForceDataLogic.InitArmedForceData()
  ArmedForceEventLogic.AddListeners()
  EquipmentEventLogic.AddEquipmentListeners()
end

function ArmedForceModule:OnLoadModule()
end

function ArmedForceModule:OnDestroyModule()
  ArmedForceEventLogic.RemoveListeners()
  self:CloseMainPanel()
  self:RemoveSelfTick()
end

function ArmedForceModule:OnGameFlowChangeLeave(gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    EquipmentEventLogic.RemoveEquipmentListeners()
  end
  if gameFlowType == EGameFlowStageType.Game then
    EquipmentEventLogic.RemoveEquipmentListenersForItem()
  elseif Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby then
    self.Field:ClearCellV2ItemViewUIInsPool()
    self.Field:CleanMapArmedForceGoods()
    self:RemoveSelfTick()
  end
end

local CancelRentalGameFlowType = {
  [EGameFlowStageType.Lobby] = true,
  [EGameFlowStageType.LobbyBHD] = true,
  [EGameFlowStageType.LobbySOLChallenge] = true
}

function ArmedForceModule:OnGameFlowChangeEnter(gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    Module.ArmedForce.Field:SetCurPropSlotSubType(0)
    EquipmentEventLogic.AddEquipmentListeners()
  end
  if CancelRentalGameFlowType[gameFlowType] and Server.ArmedForceServer:CheckIsRentalStatus() then
    logerror("ArmedForceModule:OnGameFlowChangeEnter 切换【大战场】或者【黑鹰坠落】或者【竞技场】 需要取消物资券")
    Module.ArmedForce:CancelRental()
  end
  local bNewHall = Module.BattlefieldEntry:GetEnableNewHallModule()
  if gameFlowType == EGameFlowStageType.Game then
    EquipmentEventLogic.AddEquipmentListenersForItem()
  elseif Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or not bNewHall and gameFlowType == EGameFlowStageType.Lobby then
    ArmedForceDataLogic.InitArmedForceGoodsId()
    self.Field:CleanMapArmedForceGoods()
    self:RegisterSelfTick()
    RentalDataLogic.CheckAndGenerateRentalData()
  end
  if gameFlowType == EGameFlowStageType.SafeHouse then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
  elseif gameFlowType == EGameFlowStageType.Lobby then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MPApply)
  elseif gameFlowType == EGameFlowStageType.LobbySOLChallenge then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
  end
end

function ArmedForceModule:OnLoadingLogin2Frontend(gameFlowType)
  ArmedForceLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

function ArmedForceModule:OnLoadingGame2Frontend(gameFlowType)
  ArmedForceLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

function ArmedForceModule:OnLoadingFrontend2Game(gameFlowType)
  ArmedForceLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

function ArmedForceModule:ShowMainMPPanel()
  if DFHD_LUA == 1 then
    return Facade.UIManager:AsyncShowUI(UIName2ID.BattleFieldPresetPanelHD)
  else
    return Facade.UIManager:AsyncShowUI(UIName2ID.BattleFieldPresetPanel)
  end
end

function ArmedForceModule:ShowSelectionMPPanel(slotViewType)
  return ArmedForceViewLogic.ShowSelectionMPPanelProcess(slotViewType)
end

function ArmedForceModule:ShowMainPanel(enterFromType, optCallback)
  return ArmedForceViewLogic.ShowMainPanelProcess(enterFromType, optCallback)
end

function ArmedForceModule:ShowSelectionPanel(enterFromType, slotViewType)
  return ArmedForceViewLogic.ShowSelectionPanelProcess(enterFromType, slotViewType)
end

function ArmedForceModule:CloseMainPanel()
  return ArmedForceViewLogic.CloseMainPanelProcess()
end

function ArmedForceModule:TryUnEquipInvaliedItemForArm()
  ArmedForcePresetLogic.TryUnEquipInvaliedItemForArmProcess()
end

function ArmedForceModule:TryUpdateOutfit()
  ArmedForcePresetLogic.TryUpdateOutfitProcess()
end

function ArmedForceModule:GetCurSlotType()
  return self.Field:GetCurSlotType()
end

function ArmedForceModule:GetHeroIdListByArmId(armId)
  return self.Field:GetHeroIdListByArmId(armId)
end

function ArmedForceModule:GetMPHeroGidListByArmId(armId)
  return self.Field:GetMPHeroGidListByArmId(armId)
end

function ArmedForceModule:GetFixedAbilityAndAbilityList(heroId, gamemode)
  return ArmedForceHeroLogic.GetFixedAbilityAndAbilityListProcess(heroId, gamemode)
end

function ArmedForceModule:GetStyleRecord()
  return Server.ArmedForceServer:GetStyleRecord()
end

function ArmedForceModule:SetStyleRecord(planLevel)
  return Server.ArmedForceServer:SetStyleRecord(planLevel)
end

function ArmedForceModule:TryGetFitSampleItem(armId, slotType, planLevel)
  return ArmedForceRecommendationsLogic.TryGetFitSampleItemProcess(armId, slotType, planLevel)
end

function ArmedForceModule:GetFitArmName(item)
  return ArmedForceRecommendationsLogic.GetFitArmNameProcess(item)
end

function ArmedForceModule:GetFitArmId(item)
  return ArmedForceRecommendationsLogic.GetFitArmIdProcess(item)
end

function ArmedForceModule:FreshEquipmentsByArmAndPlan(armId, planLevel)
  return ArmedForceApplyLogic.FreshEquipmentsByArmAndPlanProcess(armId, planLevel)
end

function ArmedForceModule:ApplyAndBuyItem(callbackIns)
  return ArmedForceApplyLogic.ApplyAndBuyItemProcess(callbackIns)
end

function ArmedForceModule:CheckWeaponItemIsFitCurrentArm(item)
  return ArmedForceApplyLogic.CheckWeaponFitCurArmProcess(item)
end

function ArmedForceModule:ShowBuyPresetItemPanel(curPreset)
  Facade.UIManager:AsyncShowUI(UIName2ID.PresetBuyItemWindow, nil, nil, curPreset)
end

function ArmedForceModule:ShowPresetRenamePanel(curPresetId)
  Facade.UIManager:AsyncShowUI(UIName2ID.PresetRenameWindow, nil, nil, curPresetId)
end

function ArmedForceModule:ShowSaveToPresetPanel(fOnLoadFinCallback)
  Facade.UIManager:AsyncShowUI(UIName2ID.PresetSaveToPresetWindow, fOnLoadFinCallback)
end

function ArmedForceModule:ShowScavItemDetail(item, itemWidget)
  Module.ItemDetail:OpenItemDetailPanel(item, itemWidget)
end

function ArmedForceModule:ShowPresetItemDetail(item, itemWidget)
  return EquipmentViewLogic.ShowPresetItemDetailProcess(item, itemWidget)
end

function ArmedForceModule:CheckSupplyEnoughBeforPrepare(fOnConfirmCallbackIns, fOnCancelCallbackIns)
  return EquipmentViewLogic.CheckSupplyEnoughBeforPrepareProcess(fOnConfirmCallbackIns, fOnCancelCallbackIns)
end

function ArmedForceModule:TryHandleItem(item, targetSlot)
  logwarning("ArmedForceModule:TryHandleItem", item.name)
  return HandleEquipLogic.TryHandleItemProcess(item, targetSlot)
end

function ArmedForceModule:CheckEquipmentBeforEnterGame()
  return CheckEquipLogic.CheckEquipmentBeforEnterGameProcess()
end

function ArmedForceModule:CheckIsOutFitting()
  return ArmedForcePresetLogic.CheckIsOutFittingProcess()
end

function ArmedForceModule:GetMPCurSelectedBagId()
  return BattleFieldPresetLogic.GetCurSelectBagIdProcess()
end

function ArmedForceModule:GetCurOperaAssemblySelectionDataIdx()
  return self.Field:GetCurOperaAssemblySelectionDataIdx()
end

function ArmedForceModule:GetAssemblySelectionDataByIdx(idx)
  return self.Field:GetAssemblySelectionDataByIdx(idx)
end

function ArmedForceModule:GetAssemblySelectionDataList()
  return self.Field:GetAssemblySelectionDataList()
end

function ArmedForceModule:GetAssemblySelectionDataIdx(mergeData)
  return self.Field:GetAssemblySelectionDataIdx(mergeData)
end

function ArmedForceModule:GetCurOperaMergeDataIdx()
  return self.Field:GetCurOperaMergeDataIdx()
end

function ArmedForceModule:GetMergeDataByIdx(idx)
  return self.Field:GetMergeDataByIdx(idx)
end

function ArmedForceModule:GetMergeDataList()
  return self.Field:GetMergeDataList()
end

function ArmedForceModule:GetMergeDataIdx(mergeData)
  return self.Field:GetMergeDataIdx(mergeData)
end

function ArmedForceModule:HasOutfitFlowFlag()
  return self.Field:HasOutfitFlowFlag()
end

function ArmedForceModule:WasOutfitting()
  return self.Field:WasOutfitting()
end

function ArmedForceModule:SetIsOutfitting(bOutfitting)
  self.Field:SetIsOutfitting(bOutfitting)
end

function ArmedForceModule:ClearOutfitFlowFlag(...)
  return self.Field:ClearOutfitFlowFlag(...)
end

function ArmedForceModule:MarkOutfitFlowFlag(...)
  return self.Field:MarkOutfitFlowFlag(...)
end

function ArmedForceModule:SetMainViewVisible(eSlateVisibility)
  local currentStackUI = Facade.UIManager:GetCurrentStackUI()
  if DFHD_LUA == 1 then
    if currentStackUI and currentStackUI.UINavID == UIName2ID.AssemblyHDMainPanel then
      Module.ArmedForce.Config.evtUIRootVisible:Invoke(eSlateVisibility)
    end
  elseif currentStackUI and currentStackUI.UINavID == UIName2ID.AssemblyMainPanel then
    Module.ArmedForce.Config.evtUIRootVisible:Invoke(eSlateVisibility)
  end
end

function ArmedForceModule:SetFromRoom(bFromRoom)
  self.Field:SetFromRoom(bFromRoom)
end

function ArmedForceModule:GetFromRoom()
  return self.Field:GetFromRoom()
end

function ArmedForceModule:Jump(slotType)
  local openUINavIdList = {}
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    self:ShowMainMPPanel()
    if DFHD_LUA == 1 then
      table.insert(openUINavIdList, UIName2ID.BattleFieldPresetPanelHD)
    else
      table.insert(openUINavIdList, UIName2ID.BattleFieldPresetPanel)
    end
    if slotType ~= nil then
      local handle = self:ShowSelectionMPPanel(slotType)
      if handle then
        table.insert(openUINavIdList, UIName2ID.AssemblySelectionMPMain)
      end
    end
  else
    local enterFromType = Module.ArmedForce.Config.EEnterFrom.Navigation
    self:ShowMainPanel(enterFromType)
    if DFHD_LUA == 1 then
      table.insert(openUINavIdList, UIName2ID.AssemblyHDMainPanel)
    else
      table.insert(openUINavIdList, UIName2ID.AssemblyMainPanel)
    end
    if slotType ~= nil then
      local handle = self:ShowSelectionPanel(enterFromType, slotType)
      if handle then
        table.insert(openUINavIdList, UIName2ID.AssemblySelectionMain)
      end
    end
  end
  return openUINavIdList
end

function ArmedForceModule:SendAnalysisData(analysisType, param)
  OutfitDataLogic.SendAnalysisData(analysisType, param)
end

function ArmedForceModule:DebugShowRecommendations()
  return ArmedForceDebugLogic.DebugShowRecommendationsProcess()
end

function ArmedForceModule:DebugShowSingleRecommendation(armId, planLevel)
  return ArmedForceDebugLogic.DebugShowSingleRecommendationProcess(armId, planLevel)
end

function ArmedForceModule:DebugWeaponSceneObject(id)
  local presetRow = UGunPresetTableManager.Get():GetGunByItemId(id)
  if not isvalid(presetRow) then
    return
  end
  Module.ArmedForce.Config.evtOnDebugWeaponSceneObject:Invoke()
  local desc = UAssembleWeaponDataLibrary.GetWeaponDescFromPreset(presetRow)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayWeapon", desc, true)
  if not VersionUtil.IsShipping() then
    Module.GM.OnCloseGM()
  end
end

function ArmedForceModule:GMGiveWeaponOutGame(inIds)
  local ids = {}
  if type(inIds) == "number" then
    ids = {inIds}
  elseif type(inIds) ~= "table" then
    Module.CommonTips:ShowSimpleTip("Invalid argument！！！")
  end
  for index, id in ipairs(inIds) do
    if ItemHelperTool.CheckIdIsValid(id) then
      table.insert(ids, id)
    else
      Module.CommonTips:ShowSimpleTip(string.format("id :%s is invalid", id))
    end
  end
  for _, id in ipairs(ids) do
    if ItemHelperTool.GetMainTypeById(id) == EItemType.Weapon then
      local presetRow = UGunPresetTableManager.Get():GetGunByItemId(id)
      if isvalid(presetRow) then
        local desc = UAssembleWeaponDataLibrary.GetWeaponDescFromPreset(presetRow)
        Module.LobbyDisplay:PlayerCharacterEquipWeapon(desc)
      end
    elseif ItemHelperTool.GetMainTypeById(id) == EItemType.Equipment then
      Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "Equip", tostring(id))
    end
  end
  if not VersionUtil.IsShipping() then
    Module.GM.OnCloseGM()
  end
end

function ArmedForceModule:GMModifyWPOutGame(inIds, inSocketGUIDs)
  local itemIDs = {}
  local socketGUIDs = {}
  if type(inIds) == "number" then
    itemIDs = {inIds}
  elseif type(inIds) ~= "table" then
    Module.CommonTips:ShowSimpleTip("Invalid argument！！！")
  end
  for index, id in ipairs(inIds) do
    if ItemHelperTool.CheckIdIsValid(id) and ItemHelperTool.GetMainTypeById(id) == EItemType.Adapter then
      local socketGUID = inSocketGUIDs[index] or 0
      if socketGUID then
        table.insert(socketGUIDs, socketGUID)
        table.insert(itemIDs, id)
      end
    else
      Module.CommonTips:ShowSimpleTip(string.format("id :%s is invalid", id))
    end
  end
  local desc = Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "GetEquippedWeaponDesc")
  
  local function fUpdateWeaponDescription()
    local bValidData = #itemIDs == #socketGUIDs
    if not bValidData then
      return
    end
    local itemInfoContext = FItemInfoContext()
    for index, value in ipairs(itemIDs) do
      local itemID = value
      local socketGUID = socketGUIDs[index]
      local result = UAssembleWeaponDataLibrary.AddNodeToDescFromSocketGUID(desc, itemID, 0, itemInfoContext, socketGUID, false)
    end
  end
  
  fUpdateWeaponDescription()
  Module.LobbyDisplay:PlayerCharacterEquipWeapon(desc)
  if not VersionUtil.IsShipping() then
    Module.GM.OnCloseGM()
  end
end

function ArmedForceModule:GetEquipWeaponCount(slotTypeList)
  local count = 0
  local weaponSlotTypeList
  if slotTypeList then
    weaponSlotTypeList = slotTypeList
  else
    weaponSlotTypeList = {
      ESlotType.MainWeaponLeft,
      ESlotType.MainWeaponRight
    }
  end
  for _, slotType in ipairs(weaponSlotTypeList) do
    if not CheckEquipLogic.CheckEquipSlotEmpty(slotType) then
      count = count + 1
    end
  end
  return count
end

function ArmedForceModule:GetComparePriceGun()
  return self.Field:GetComparePriceGun()
end

function ArmedForceModule:SetComparePriceGun(comparePriceGun)
  self.Field:SetComparePriceGun(comparePriceGun)
end

function ArmedForceModule:GetAllEquipmentValue()
  return CheckEquipLogic.GetAllEquipmentValue()
end

function ArmedForceModule:RegisterSelfTick()
  if not table.isempty(self.Field:GetAllMapArmedForceGoods()) then
    return
  end
  if not self._bRegistTick then
    LuaTickController:Get():RegisterTick(self)
    self._bRegistTick = true
    Timer.DelayCall(60, function()
      local armedForceGoodsIdList = Module.ArmedForce.Field:GetArmedForceGoodsIdList()
      local length = #armedForceGoodsIdList
      local curLength = Module.ArmedForce.Field:GetArmedForceGoodsCount()
      if length == curLength then
        logwarning("ArmedForceModule 生成goods 全部完成", length, curLength)
      else
        logerror("ArmedForceModule 生成goods 3秒内还未生成完所有", length, curLength)
      end
      self:RemoveSelfTick()
    end, self)
  end
end

function ArmedForceModule:RemoveSelfTick()
  if self._bRegistTick then
    LuaTickController:Get():RemoveTick(self)
    self._bRegistTick = false
  end
end

function ArmedForceModule:LateUpdate()
  ArmedForceDataLogic.ArmedForceGoodsLateUpDate()
end

function ArmedForceModule:TrySetBulletSelectNum(num, bMax)
  self.Config.evtSetBulletSelectNum:Invoke(num, bMax)
end

function ArmedForceModule:GenQuickOperationDataInfo(eSubViewType)
  QuickOperationLogic.GenQuickOperationDataInfo(eSubViewType)
end

function ArmedForceModule:GetQuickOperationDataInfo(id)
  return self.Field:GetQuickOperationDataInfo(id)
end

function ArmedForceModule:GetAllQuickOperationDataInfo()
  return self.Field:GetAllQuickOperationDataInfo()
end

function ArmedForceModule:ClearQuickOperationDataInfo()
  self.Field:ClearQuickOperationDataInfo()
end

function ArmedForceModule:ShowAssembledTips(contents, caller)
  self.Field:ShowAssembledTips(contents, caller)
end

function ArmedForceModule:RemoveAssembledTips(caller, bIsForce)
  self.Field:RemoveAssembledTips(caller, bIsForce)
end

function ArmedForceModule:GetCommonHoverTipsHD()
  return self.Field:GetCommonHoverTipsHD()
end

local UAmmoDataManager = import("AmmoDataManager")
local ammoMgr = UAmmoDataManager.Get()

function ArmedForceModule:GetPlayerMatchWeaponByBulletId(id)
  local weaponSlotType = {
    ESlotType.MainWeaponLeft,
    ESlotType.MainWeaponRight,
    ESlotType.Pistrol
  }
  
  local function fFindWeapon(slotType)
    local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
    local slot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
    if slot then
      local weapon = slot:GetEquipItem()
      if weapon and ammoMgr:IsMatchWeapon(weapon.id, id) then
        return weapon
      end
    end
    return nil
  end
  
  for _, slotType in ipairs(weaponSlotType) do
    local weapon = fFindWeapon(slotType)
    if weapon then
      return weapon
    end
  end
  return nil
end

function ArmedForceModule:SetNotShowHoverTipsFlag(bNotShow)
  self.Field.bNotShowHoverTips = bNotShow
end

function ArmedForceModule:OutfitID_To_Index(outfitID)
  local schemeIndex = self:OutfitID_To_SchemeIndex(outfitID)
  local index = schemeIndex - 1
  return math.clamp(index, 0, math.huge)
end

function ArmedForceModule:OutfitID_To_SchemeIndex(outfitID)
  local schemeIndex = -outfitID
  return math.clamp(schemeIndex, 1, math.huge)
end

function ArmedForceModule:Index_To_OutfitID(index)
  local schemeIndex = self:Index_To_SchemeIndex(index)
  local outfitID = -schemeIndex
  return outfitID
end

function ArmedForceModule:Index_To_SchemeIndex(index)
  local schemeIndex = index + 1
  return math.clamp(schemeIndex, 1, math.huge)
end

function ArmedForceModule:SchemeIndex_To_Index(schemeIndex)
  local index = schemeIndex - 1
  return math.clamp(index, 0, math.huge)
end

function ArmedForceModule:SchemeIndex_To_OutfitID(schemeIndex)
  local outfitID = -schemeIndex
  return outfitID
end

function ArmedForceModule:CancelRental(fCallback)
  RentalDataLogic.CancelRental(fCallback)
end

function ArmedForceModule:ReqRentalDatas(consumableId, bTimeIsUp, fCallback, weapon_bullet_id, equip_item_id)
  RentalDataLogic.ReqRentalDatas(consumableId, bTimeIsUp, fCallback, weapon_bullet_id, equip_item_id)
end

function ArmedForceModule:GetEquipValue()
  return self.Field:GetRecordedValue()
end

function ArmedForceModule:FindSOLEventRow(solEventId)
  return ArmedForceDataLogic.FindSOLEventRow(solEventId)
end

function ArmedForceModule:FindMediaResRow(mediaName)
  return ArmedForceDataLogic.FindMediaResRow(mediaName)
end

function ArmedForceModule:CheckRaidBulletEnough(matchModeID)
  return CheckEquipLogic.CheckRaidBulletEnough(matchModeID)
end

function ArmedForceModule:CheckNightVisionLimitByList(checkList)
  return CheckEquipLogic.CheckNightVisionLimitByList(checkList)
end

function ArmedForceModule:CheckThermalImagingLimitByList(checkList)
  return CheckEquipLogic.CheckThermalImagingLimitByList(checkList)
end

function ArmedForceModule:CheckPlayerBodyItemsByList(checkList)
  return CheckEquipLogic.CheckPlayerBodyItemsByList(checkList)
end

function ArmedForceModule:CheckPlayerBodyItemsEntryQuality(bLimitMax)
  return CheckEquipLogic.CheckPlayerBodyItemsEntryQuality(bLimitMax)
end

function ArmedForceModule:CheckHighestQualityBulletInMagazine()
  return CheckEquipLogic.CheckHighestQualityBulletInMagazine()
end

function ArmedForceModule:TryHandleCIDEquipMeleeItem(meleeSkinId, slotGroupId)
  return ArmedForceDataLogic.HandleCID2MeleeWeaponProcess(meleeSkinId, slotGroupId)
end

function ArmedForceModule:CheckCIDIsMeleeItemEquiped(meleeSkinId, slotGroupId)
  return ArmedForceDataLogic.CheckCID2MeleeWeaponIsEquipedProcess(meleeSkinId, slotGroupId)
end

function ArmedForceModule:TryGetHeroId4GunMP(itemId, slotType)
  return ArmedForceDataLogic.TryGetHeroId4GunMPProcess(itemId, slotType)
end

function ArmedForceModule:TryUseHeroIdAfterGunAssemblyMP(heroId)
  return ArmedForceDataLogic.TryUseHeroIdAfterGunAssemblyMPProcess(heroId)
end

function ArmedForceModule:CheckItemWithCompsDownloaded(item)
  return CheckEquipLogic._CheckItemWithCompsDownloaded(item)
end

function ArmedForceModule:GetNeedDownloadCategaryKey(item)
  return CheckEquipLogic.GetNeedDownloadCategaryKey(item)
end

function ArmedForceModule:CheckItemIdDownloaded(itemId)
  return CheckEquipLogic._CheckItemIdDownloaded(itemId)
end

function ArmedForceModule:CheckAllWeaponPartDownloaded()
  return CheckEquipLogic._CheckAllWeaponPartDownloaded()
end

function ArmedForceModule:ShowWeaponPartNotDownloadTips(moduleName, showTips, showTitle)
  ArmedForceLoadLogic.ShowWeaponPartNotDownloadTips(moduleName, showTips, showTitle)
end

function ArmedForceModule:ReflowSupport(consumableId, typeId)
  return RentalDataLogic.ReflowSupport(consumableId, typeId)
end

function ArmedForceModule:CheckConsumableIDCanBeApply(consumableId)
  return RentalDataLogic.CheckConsumableIDCanBeApply(consumableId)
end

function ArmedForceModule:GetIsShowHeroArmedTab()
  return ArmedForceHeroLogic.GetIsShowHeroArmedTab()
end

function ArmedForceModule:GetAssemblyCompletePropInfo()
  return self.Field:GetAssemblyCompletePropInfo()
end

function ArmedForceModule:SetAssemblyCompletePropInfo(propInfo)
  self.Field:SetAssemblyCompletePropInfo(propInfo)
end

function ArmedForceModule:DebugArmedForceLabelPos(x, y, totalY)
  Module.ArmedForce.Config.evtDebugArmedForceLabel:Invoke(x, y, totalY)
end

function ArmedForceModule:JumpToCustomRental(consumableId, bUsed, slotIdx, weapon_group_id, equip_group_id)
  local fCallbackIns = SafeCallBack(function()
    Timer.DelayCall(0.2, function()
      local curStackUIId = Facade.UIManager:GetCurrentStackUIId()
      local mainPanelId = IsHD() and UIName2ID.AssemblyHDMainPanel or UIName2ID.AssemblyMainPanel
      if curStackUIId and curStackUIId == mainPanelId then
        local mainPanel = Module.ArmedForce.Field:GetMainPanel()
        if mainPanel then
          mainPanel:ExecuteEquipmentRentalBtnClicked(5, consumableId, bUsed, slotIdx, weapon_group_id, equip_group_id)
        end
      end
    end)
  end)
  self:ShowMainPanel(nil, fCallbackIns)
end

function ArmedForceModule:GetCarryPropsValue(bExcludeWeaponAmmo)
  return CheckEquipLogic.GetCarryPropsValue(bExcludeWeaponAmmo)
end

return ArmedForceModule
