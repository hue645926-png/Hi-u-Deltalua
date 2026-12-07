-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceEventLogic
-- Debug source: @ArmedForceEventLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/ArmedForce/ArmedForceEventLogic.lua
-- Native chunk: module_bytecode/000187_ArmedForceEventLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceEventLogic = {}
local ArmedForceDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceDataLogic")
local ArmedForceViewLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceViewLogic")
local CheckEquipLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.CheckEquipLogic")
local ArmedForceConfig = require("DFM.Business.Module.ArmedForceModule.ArmedForceConfig")
local ArmedForcePresetLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForcePresetLogic")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local RentalDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Rental.RentalDataLogic")
local BattleFieldSelectionDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataLogic")

function ArmedForceEventLogic.AddListeners()
  Server.HeroServer.Events.evtHeroesUpdated:AddListener(ArmedForceEventLogic._OnHeroesUpdated)
  loginfo("[ ArmedForce ]-------------Data@@@ArmedForceEventLogic.AddListeners")
  Server.InventoryServer.Events.evtPostUpdateDeposData:AddListener(ArmedForceEventLogic._OnInventoryUpdated)
  Server.InventoryServer.Events.evtInventoryFetchFinished:AddListener(ArmedForceEventLogic._OnInventoryFetchFinished)
  Server.GameModeServer.Events.evtMatchModeUpdated:AddListener(ArmedForceEventLogic._OnMatchModeUpdated)
  ArmedForceConfig.evtSlotViewClicked:AddListener(ArmedForceEventLogic._OnSlotViewClicked)
  Server.HeroServer.Events.evtSOLUsedHeroIdChanged:AddListener(ArmedForceEventLogic._OnHeroUsed)
  Server.CollectionServer.Events.evtFetchCollectionData:AddListener(ArmedForceEventLogic._OnPostCollectionDataInit)
  Server.CollectionServer.Events.evtUpdateCollectionData:AddListener(ArmedForceEventLogic._OnPostCollectionDataChanged)
  Server.InventoryServer.Events.evtPostSOLMeleeDataChange:AddListener(ArmedForceEventLogic._OnPostSOLMeleeDataChanged)
  Server.InventoryServer.Events.evtPostMPDataInit:AddListener(ArmedForceEventLogic._OnPostMPDataInit)
  Server.InventoryServer.Events.evtPostMPDataChange:AddListener(ArmedForceEventLogic._OnPostMPDataChanged)
  Server.TeamServer.Events.evtJoinTeam:AddListener(ArmedForceEventLogic._OnJoinTeam)
  Server.InventoryServer.Events.evtArmedPropSkinUpdate:AddListener(ArmedForceEventLogic._OnArmedPropSkinUpdate)
  Server.MatchServer.Events.evtStartMatching:AddListener(ArmedForceEventLogic._OnStartMatching)
  Server.MatchServer.Events.evtShowSquadPickWidget:AddListener(ArmedForceEventLogic._OnShowSquadPickWidget)
  Server.MatchServer.Events.evtShowSOLEventVideoWidget:AddListener(ArmedForceEventLogic._OnShowSOLEventVideoWidget)
  Server.ShopServer.Events.evtDynamicGuidPriceFinishFetch:AddListener(ArmedForceEventLogic._OnDynamicGuidPriceFinishFetch)
  Server.GunsmithServer.Events.evtCSWAssemblyApplySkinRes:AddListener(ArmedForceEventLogic._OnCSWAssemblyApplySkinRes)
  Server.ArmedForceServer.Events.evtRentalApplyProcess:AddListener(ArmedForceEventLogic._OnRentalApplyProcess)
  ArmedForceConfig.evtAssemblySquadPickClose:AddListener(ArmedForceEventLogic._OnAssemblySquadPickClose)
end

function ArmedForceEventLogic.RemoveListeners()
  Server.HeroServer.Events.evtHeroesUpdated:RemoveListener(ArmedForceEventLogic._OnHeroesUpdated)
  Server.InventoryServer.Events.evtPostUpdateDeposData:RemoveListener(ArmedForceEventLogic._OnInventoryUpdated)
  Server.InventoryServer.Events.evtInventoryFetchFinished:RemoveListener(ArmedForceEventLogic._OnInventoryFetchFinished)
  Server.GameModeServer.Events.evtMatchModeUpdated:RemoveListener(ArmedForceEventLogic._OnMatchModeUpdated)
  ArmedForceConfig.evtSlotViewClicked:RemoveListener(ArmedForceEventLogic._OnSlotViewClicked)
  Server.HeroServer.Events.evtSOLUsedHeroIdChanged:RemoveListener(ArmedForceEventLogic._OnHeroUsed)
  Server.CollectionServer.Events.evtFetchCollectionData:RemoveListener(ArmedForceEventLogic._OnPostCollectionDataInit)
  Server.CollectionServer.Events.evtUpdateCollectionData:RemoveListener(ArmedForceEventLogic._OnPostCollectionDataChanged)
  Server.InventoryServer.Events.evtPostSOLMeleeDataChange:RemoveListener(ArmedForceEventLogic._OnPostSOLMeleeDataChanged)
  Server.InventoryServer.Events.evtPostMPDataInit:RemoveListener(ArmedForceEventLogic._OnPostMPDataInit)
  Server.InventoryServer.Events.evtPostMPDataChange:RemoveListener(ArmedForceEventLogic._OnPostMPDataChanged)
  Server.TeamServer.Events.evtJoinTeam:RemoveListener(ArmedForceEventLogic._OnJoinTeam)
  Server.InventoryServer.Events.evtArmedPropSkinUpdate:RemoveListener(ArmedForceEventLogic._OnArmedPropSkinUpdate)
  Server.MatchServer.Events.evtStartMatching:RemoveListener(ArmedForceEventLogic._OnStartMatching)
  Server.MatchServer.Events.evtShowSquadPickWidget:RemoveListener(ArmedForceEventLogic._OnShowSquadPickWidget)
  Server.MatchServer.Events.evtShowSOLEventVideoWidget:RemoveListener(ArmedForceEventLogic._OnShowSOLEventVideoWidget)
  Server.ShopServer.Events.evtDynamicGuidPriceFinishFetch:RemoveListener(ArmedForceEventLogic._OnDynamicGuidPriceFinishFetch)
  Server.GunsmithServer.Events.evtCSWAssemblyApplySkinRes:RemoveListener(ArmedForceEventLogic._OnCSWAssemblyApplySkinRes)
  Server.ArmedForceServer.Events.evtRentalApplyProcess:RemoveListener(ArmedForceEventLogic._OnRentalApplyProcess)
  ArmedForceConfig.evtAssemblySquadPickClose:RemoveListener(ArmedForceEventLogic._OnAssemblySquadPickClose)
end

function ArmedForceEventLogic._OnHeroesUpdated()
  ArmedForceDataLogic.GenSOLArmedForceHeroIdList()
end

function ArmedForceEventLogic._OnInventoryFetchFinished()
  loginfo("[ ArmedForce ]-------------Data@@@ArmedForceEventLogic._OnInventoryFetchFinished")
  ArmedForceEventLogic._OnInventoryUpdated()
end

function ArmedForceEventLogic._OnInventoryUpdated()
  loginfo("[ ArmedForce ]-------------Data@@@ArmedForceEventLogic._OnInventoryUpdated")
  ArmedForceDataLogic.GenSOLArmedForceHeroIdList()
  CheckEquipLogic.CheckEquipmentBeforEnterGameProcess()
  ArmedForceEventLogic._SendEquipmentChangeReport()
end

function ArmedForceEventLogic._OnMatchModeUpdated(matchModeInfo, oldMatchModeInfo, bShouldShowTip, bNeedCheckSwitchGameFlow)
  if Server.ArmedForceServer:CheckIsModeForbidEquipmentRental() and Server.ArmedForceServer:CheckIsRentalStatus() then
    loginfo("[ArmedForce] _OnMatchModeUpdated: 切换到禁用模式且当前为租赁状态，自动取消租赁")
    Server.ArmedForceServer:ReqArmedForceCancelEquipmentRental(nil, 0.5)
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
  end
  CheckEquipLogic.CheckEquipmentBeforEnterGameProcess()
end

function ArmedForceEventLogic._OnPostMPDataInit()
  logwarning("[ MeleeWeapon Debug ]-------------Data@@@ MP仓库初始化 干员背包页&&近战武器刷新成功")
  ArmedForceDataLogic.GenMPArmedForceHeroGidList()
  ArmedForceDataLogic.GenMeleeWeaponSkinInfoList()
end

function ArmedForceEventLogic._OnPostMPDataChanged()
  logwarning("[ MeleeWeapon Debug ]-------------Data@@@ MP数据变更Ntf 干员背包页&&近战武器刷新成功")
  ArmedForceDataLogic.GenMPArmedForceHeroGidList()
  ArmedForceDataLogic.GenMeleeWeaponSkinInfoList()
end

function ArmedForceEventLogic._OnPostSOLMeleeDataChanged()
  logwarning("[ MeleeWeapon Debug ]-------------Data@@@ SOLMelee数据变更Ntf 近战武器刷新成功")
  ArmedForceDataLogic.GenMeleeWeaponSkinInfoList()
end

function ArmedForceEventLogic._OnPostCollectionDataInit()
  logwarning("[ MeleeWeapon Debug ]-------------Data@@@ 藏品系统初始化 近战武器刷新成功")
  ArmedForceDataLogic.GenMeleeWeaponSkinInfoList()
end

function ArmedForceEventLogic._OnPostCollectionDataChanged()
  logwarning("[ MeleeWeapon Debug ]-------------Data@@@ 藏品数据变更Ntf 近战武器&&TDM兵种皮肤刷新成功")
  ArmedForceDataLogic.GenMeleeWeaponSkinInfoList()
  BattleFieldSelectionDataLogic.GenMPArmedPropSkinInfoList()
end

function ArmedForceEventLogic._OnArmedPropSkinUpdate()
  logwarning("[ ArmedPropSkin Debug ]-------------Data@@@ MP TDM兵种皮肤更新Ntf TDM兵种皮肤刷新成功")
  BattleFieldSelectionDataLogic.GenMPArmedPropSkinInfoList()
end

function ArmedForceEventLogic._OnSlotViewClicked(slotViewType, slotGroup)
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    if readyState == 1 then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InMatching)
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying)
    end
    return
  end
  if not Module.Range:IsRangeSlot(slotGroup) and Server.ArmedForceServer:CheckIsRentalStatus() then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.EquipmentInRentalStatusCannotBeModifiedTips)
    return
  end
  Module.Guide:SendMsg(EGuideMsgSig.ArmedForce_EarlySlotViewClicked, slotViewType, slotGroup)
  ArmedForceViewLogic.ShowSelectionSOLPanelOnly(slotViewType, slotGroup)
end

function ArmedForceEventLogic._OnPresetSlotViewClicked(slotViewType, slotGroup, item)
  ArmedForceViewLogic.ShowPresetSelectionEquipMainView(slotViewType, slotGroup, nil, nil, item)
end

function ArmedForceEventLogic._OnHeroUsed()
end

function ArmedForceEventLogic._OnJoinTeam()
  if Module.ArmedForce:HasOutfitFlowFlag() then
    Server.TeamServer:PinTeamStates(true, TeamMemberState.MemPrepareComplete)
  end
end

function ArmedForceEventLogic._OnStartMatching()
  ArmedForceDataLogic.AnalyzeStartMatchingArmedForceData()
end

function ArmedForceEventLogic._OnShowSquadPickWidget(callback, caller, dsRoomId, solRoomTeamRes, needWaitGameplayConfig)
  Facade.UIManager:AsyncShowUI(UIName2ID.AssemblySquadPick, callback, caller, dsRoomId, solRoomTeamRes, needWaitGameplayConfig)
end

function ArmedForceEventLogic._OnShowSOLEventVideoWidget(solEvents, fPlayEndCallback, fGetTotalTime)
  loginfo("ArmedForceEventLogic._OnShowSOLEventVideoWidget")
  if solEvents then
    logtable(solEvents, true)
  end
  local CutSceneMediaVideoName = ""
  local CurrentMediaPriority = -1
  for k, v in pairs(solEvents or {}) do
    if Module.ArmedForce:FindSOLEventRow(v) then
      local solEventRow = Module.ArmedForce:FindSOLEventRow(v)
      if CurrentMediaPriority < solEventRow.MediaPriority then
        CurrentMediaPriority = solEventRow.MediaPriority
        CutSceneMediaVideoName = solEventRow.MediaName
        loginfo("ArmedForceEventLogic._OnShowSOLEventVideoWidget origin", "EventId", v, "CutSceneMediaVideoName", CutSceneMediaVideoName, "Priority", CurrentMediaPriority)
        if solEventRow.EventIdReplaceMediaNameMap then
          for key, value in pairs(solEventRow.EventIdReplaceMediaNameMap or {}) do
            local EventId = tonumber(key)
            if table.contains(solEvents, EventId) then
              loginfo("ArmedForceEventLogic._OnShowSOLEventVideoWidget replace", "EventId", v, "ReplaceEventId", EventId, "ReplaceCutSceneMediaVideoName", value)
              CutSceneMediaVideoName = value
              break
            end
          end
        end
      end
    end
  end
  loginfo("ArmedForceEventLogic._OnShowSOLEventVideoWidget", "CutSceneMediaVideoName", CutSceneMediaVideoName)
  if Module.ArmedForce:FindMediaResRow(CutSceneMediaVideoName) then
    Module.CommonWidget:ShowFullScreenVideoView(CutSceneMediaVideoName, false, false, fPlayEndCallback, nil, 0, 0, true, fGetTotalTime)
    return
  end
  logerror("ArmedForceEventLogic._OnShowSOLEventVideoWidget, solEvent or mediaSorce not found!!!")
  fPlayEndCallback()
end

function ArmedForceEventLogic._OnDynamicGuidPriceFinishFetch(bIsUpdated)
  CheckEquipLogic.DynamicGuidPriceFinishFetch(bIsUpdated)
end

function ArmedForceEventLogic._SendEquipmentChangeReport()
  if Module.ArmedForce.Field:GetInAssembly() and not Module.ArmedForce.Field:GetSendEquipmentChange() then
    Module.ArmedForce.Field:SetSendEquipmentChange(true)
    Server.ArmedForceServer:SendArmedForceReportOutfitReq()
  end
end

function ArmedForceEventLogic._OnCSWAssemblyApplySkinRes(res)
  RentalDataLogic.OnCSWAssemblyApplySkinRes(res)
end

function ArmedForceEventLogic._OnRentalApplyProcess(rentalData)
  RentalDataLogic.RentalApplyProcess(rentalData)
end

function ArmedForceEventLogic._OnAssemblySquadPickClose()
  loginfo("ArmedForceEventLogic._OnAssemblySquadPickClose")
  Timer.DelayCall(2, function()
    loginfo("ArmedForceEventLogic._OnAssemblySquadPickClose, delayCall DeactivateLightGroup")
    local LightGroupName = IsHD() and "MatchDisplay_Main_HD" or "MatchDisplay_Main"
    LightUtil.DeactivateLightGroup(LightGroupName)
  end)
end

return ArmedForceEventLogic
