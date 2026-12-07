-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.AhsarahCardModule.Logic.AhsarahCardLogic
-- Debug source: @AhsarahCardLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/AhsarahCardModule/Logic/AhsarahCardLogic.lua
-- Native chunk: module_bytecode/000170_AhsarahCardLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMAhsarahCard)
local Config = require("DFM.Business.Module.AhsarahCardModule.AhsarahCardConfig")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local AhsarahCardLogic = {}
AhsarahCardLogic._pendingToasts = {}

function AhsarahCardLogic.InitListeners()
  loginfo("[AhsarahCard Logic] InitListeners")
  if Server.InventoryServer ~= nil and Server.InventoryServer.Events ~= nil then
    Server.InventoryServer.Events.evtPokerListChanged:AddListener(AhsarahCardLogic._OnPokerListChanged)
  end
end

function AhsarahCardLogic.RemoveListeners()
  loginfo("[AhsarahCard Logic] RemoveListeners")
  if Server.InventoryServer ~= nil and Server.InventoryServer.Events ~= nil then
    Server.InventoryServer.Events.evtPokerListChanged:RemoveListener(AhsarahCardLogic._OnPokerListChanged)
  end
end

function AhsarahCardLogic._GetPokerListFromBoxGid()
  if Module.AhsarahCard == nil or Module.AhsarahCard.Field == nil then
    return nil
  end
  local boxGid = Module.AhsarahCard.Field:GetPokerBoxGid()
  if boxGid == nil then
    logwarning("[AhsarahCard Logic] _GetPokerListFromBoxGid: boxGid 为 nil")
    return nil
  end
  local bHasCollectionRoomLinkSubStageUI = false
  local uiNavIdList = Module.CollectionRoom and Module.CollectionRoom:GetLinkSubStageCollectionRoomUIName2IDs() or nil
  if uiNavIdList then
    for _, uiNavId in ipairs(uiNavIdList) do
      local weakStackUI = Facade.UIManager:GetStackUIByUINavId(uiNavId, false)
      if weakStackUI and getfromweak(weakStackUI) ~= nil then
        bHasCollectionRoomLinkSubStageUI = true
        break
      end
    end
  end
  local boxItem, propInfo
  if bHasCollectionRoomLinkSubStageUI then
    propInfo = Server.CollectionRoomServer:GetCabinetItemByGrid(1, 1, 111)
  else
    boxItem = Server.InventoryServer:GetItemByGid(boxGid)
    if boxItem == nil then
      logwarning("[AhsarahCard Logic] _GetPokerListFromBoxGid: GetItemByGid 返回 nil, boxGid:", boxGid)
      return nil
    end
    propInfo = boxItem:GetRawPropInfo()
  end
  if propInfo == nil then
    logwarning("[AhsarahCard Logic] _GetPokerListFromBoxGid: GetRawPropInfo 返回 nil")
    return nil
  end
  return propInfo.poker_list
end

function AhsarahCardLogic._OnPokerListChanged()
  loginfo("[AhsarahCard Logic] _OnPokerListChanged 触发")
  if Module.AhsarahCard == nil then
    return
  end
  local field = Module.AhsarahCard.Field
  if field == nil then
    return
  end
  local newList = AhsarahCardLogic._GetPokerListFromBoxGid()
  local removedIdxList = field:DiffSnapshot(newList)
  field:SetPokerInfoList(newList)
  field:UpdateSnapshot(newList)
  Config.evtPokerListRefreshed:Invoke()
  if 0 < #removedIdxList then
    for _, pokerIdx in ipairs(removedIdxList) do
      Config.evtPokerRemovedFromBox:Invoke(pokerIdx)
    end
    AhsarahCardLogic._ConsumePendingToasts(#removedIdxList)
  end
end

function AhsarahCardLogic.OpenPanelProcess()
  loginfo("[AhsarahCard Logic] OpenPanelProcess")
  AhsarahCardLogic.RefreshPokerListProcess()
  if Module.AhsarahCard ~= nil and Module.AhsarahCard.Field ~= nil then
    Module.AhsarahCard.Field:SetMgmtMode(false)
    Module.AhsarahCard.Field:SetPageIndex(1)
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.AhsarahCardMainPanel)
end

function AhsarahCardLogic.ClosePanelProcess()
  loginfo("[AhsarahCard Logic] ClosePanelProcess")
  if Module.AhsarahCard ~= nil and Module.AhsarahCard.Field ~= nil then
    Module.AhsarahCard.Field:SetMgmtMode(false)
  end
  Facade.UIManager:CloseUI(UIName2ID.AhsarahCardMainPanel)
end

function AhsarahCardLogic.RefreshPokerListProcess()
  loginfo("[AhsarahCard Logic] RefreshPokerListProcess")
  if Module.AhsarahCard == nil or Module.AhsarahCard.Field == nil then
    logerror("[AhsarahCard Logic] RefreshPokerListProcess Field 为 nil, 提前返回")
    return
  end
  local field = Module.AhsarahCard.Field
  local pokerList = AhsarahCardLogic._GetPokerListFromBoxGid()
  loginfo("[AhsarahCard Logic] RefreshPokerListProcess: poker_list is nil?", pokerList == nil, "len=", pokerList and #pokerList or 0)
  field:SetPokerInfoList(pokerList)
  field:UpdateSnapshot(pokerList)
  Config.evtPokerListRefreshed:Invoke()
end

function AhsarahCardLogic.DetectTargetContainer()
  local spaceInfo = Server.InventoryServer:GetAllContainerSpaceSize_Poker()
  local safeboxExpired = false
  for _, ctype in ipairs(Config.ContainerPriorityOrder) do
    local slotType = Config.ContainerSlotTypeMap[ctype]
    local container = spaceInfo ~= nil and spaceInfo[slotType] or nil
    if ctype == Config.EContainerType.SafeBox then
      if container == nil or container.expired ~= nil and container.expired == true then
        safeboxExpired = true
      elseif container.freeSpace ~= nil and container.freeSpace > 0 then
        return {
          containerType = ctype,
          destPosId = container.firstFreePosId,
          location = container.location,
          safeboxExpired = safeboxExpired
        }
      end
    elseif container ~= nil and container.freeSpace ~= nil and container.freeSpace > 0 then
      return {
        containerType = ctype,
        destPosId = container.firstFreePosId,
        location = container.location,
        safeboxExpired = safeboxExpired
      }
    end
  end
  return nil
end

function AhsarahCardLogic.OnSlotRemoveProcess(pokerIdx)
  loginfo("[AhsarahCard Logic] OnSlotRemoveProcess, pokerIdx:", pokerIdx)
  if Module.AhsarahCard == nil or Module.AhsarahCard.Field == nil then
    return
  end
  local field = Module.AhsarahCard.Field
  if field:IsRemovePending() then
    logwarning("[AhsarahCard Logic] OnSlotRemoveProcess: 请求进行中, 忽略本次点击")
    return
  end
  local destInfo = AhsarahCardLogic.DetectTargetContainer()
  if destInfo == nil then
    logwarning("[AhsarahCard Logic] 5 容器全满, 不发起移出请求")
    AhsarahCardLogic.ShowSpaceNotEnoughToast(false)
    return
  end
  local pokerInfoList = field:GetPokerInfoList()
  if pokerInfoList == nil then
    logerror("[AhsarahCard Logic] pokerInfoList 为 nil, 无法发起移出请求")
    return
  end
  local targetPokerInfo
  for _, item in ipairs(pokerInfoList) do
    if item ~= nil and item.id ~= nil then
      local idx = item.id - Config.POKER_ID_MIN + 1
      if idx == pokerIdx then
        targetPokerInfo = item
        break
      end
    end
  end
  if targetPokerInfo == nil then
    logerror("[AhsarahCard Logic] 未找到 pokerIdx:", pokerIdx, "对应的 pokerInfo")
    return
  end
  local pokerListRaw = AhsarahCardLogic._GetPokerListFromBoxGid()
  if pokerListRaw == nil then
    logerror("[AhsarahCard Logic] _GetPokerListFromBoxGid 返回 nil, 无法确定数组索引")
    return
  end
  local arrayIdx
  for i, rawItem in ipairs(pokerListRaw) do
    if rawItem ~= nil and rawItem.id ~= nil and rawItem.id == targetPokerInfo.id then
      arrayIdx = i
      break
    end
  end
  if arrayIdx == nil then
    logerror("[AhsarahCard Logic] 未在 poker_list 中找到 id:", targetPokerInfo.id, "的数组索引")
    return
  end
  field:SetRemovePending(true)
  loginfo("[AhsarahCard Logic] OnSlotRemoveProcess: 设置 pending=true, arrayIdx:", arrayIdx)
  local timeoutHandle = Timer.DelayCall(Config.REMOVE_TIMEOUT_SEC, function()
    AhsarahCardLogic._OnRemoveTimeout(pokerIdx)
  end)
  field:SetRemoveTimeoutHandle(timeoutHandle)
  local pokerName = field:GetPokerNameById(targetPokerInfo.id)
  local pokerBoxGid = field:GetPokerBoxGid()
  Server.InventoryServer:ReqGetPokerFromBox(pokerBoxGid, arrayIdx, destInfo.destPosId, destInfo.location, function(isSuccess, resultCode, depositChange)
    AhsarahCardLogic._OnRemoveResponse(isSuccess, resultCode, pokerIdx, pokerName, depositChange)
  end)
end

function AhsarahCardLogic._OnRemoveResponse(isSuccess, resultCode, pokerIdx, pokerName, depositChange)
  if Module.AhsarahCard == nil or Module.AhsarahCard.Field == nil then
    return
  end
  local field = Module.AhsarahCard.Field
  field:CancelRemoveTimeout()
  field:SetRemovePending(false)
  loginfo("[AhsarahCard Logic] _OnRemoveResponse, isSuccess:", isSuccess, "pokerIdx:", pokerIdx)
  if isSuccess then
    local containerName = AhsarahCardLogic._ParseDestContainerName(depositChange)
    AhsarahCardLogic.ShowMovedToast(pokerName, containerName)
  else
    logwarning("[AhsarahCard Logic] 移出失败, resultCode:", resultCode, "pokerIdx:", pokerIdx)
    LuaGlobalEvents.evtServerShowTip:Invoke(Config.Tips.RemoveFailed)
  end
end

function AhsarahCardLogic._OnRemoveTimeout(pokerIdx)
  if Module.AhsarahCard == nil or Module.AhsarahCard.Field == nil then
    return
  end
  local field = Module.AhsarahCard.Field
  field:SetRemovePending(false)
  field:SetRemoveTimeoutHandle(nil)
  logwarning("[AhsarahCard Logic] 移出请求超时, pokerIdx:", pokerIdx)
  LuaGlobalEvents.evtServerShowTip:Invoke(Config.Tips.RemoveFailed)
end

function AhsarahCardLogic.OnSortChangedProcess(sortMode)
  loginfo("[AhsarahCard Logic] OnSortChangedProcess, sortMode:", sortMode)
  if Module.AhsarahCard == nil or Module.AhsarahCard.Field == nil then
    return
  end
  Module.AhsarahCard.Field:SetSortMode(sortMode)
  Module.AhsarahCard.Field:SetPageIndex(1)
  Config.evtSortModeChanged:Invoke()
  Config.evtPageIndexChanged:Invoke()
end

function AhsarahCardLogic.OnPageTurnProcess(direction)
  if Module.AhsarahCard == nil or Module.AhsarahCard.Field == nil then
    return
  end
  local idx = Module.AhsarahCard.Field:GetPageIndex()
  local newIdx = (idx - 1 + direction) % Config.TOTAL_PAGES + 1
  loginfo("[AhsarahCard Logic] OnPageTurnProcess, direction:", direction, "newIdx:", newIdx)
  Module.AhsarahCard.Field:SetPageIndex(newIdx)
  Config.evtPageIndexChanged:Invoke()
end

function AhsarahCardLogic.ToggleMgmtModeProcess()
  if Module.AhsarahCard == nil or Module.AhsarahCard.Field == nil then
    return
  end
  local field = Module.AhsarahCard.Field
  local newMode = not field:GetMgmtMode()
  loginfo("[AhsarahCard Logic] ToggleMgmtModeProcess, newMode:", newMode)
  field:SetMgmtMode(newMode)
  Config.evtMgmtModeChanged:Invoke(newMode)
end

function AhsarahCardLogic.SetMgmtMode(isOn)
  if Module.AhsarahCard == nil or Module.AhsarahCard.Field == nil then
    return
  end
  local field = Module.AhsarahCard.Field
  local curMode = field:GetMgmtMode()
  if curMode == isOn then
    return
  end
  loginfo("[AhsarahCard Logic] SetMgmtMode, isOn:", isOn)
  field:SetMgmtMode(isOn)
  Config.evtMgmtModeChanged:Invoke(isOn)
end

function AhsarahCardLogic.ShowMovedToast(pokerName, containerName)
  local tipText = StringUtil.Key2StrFormat(Config.Loc.MovedToFormat, {
    pokerName = pokerName or "",
    containerName = containerName or ""
  })
  LuaGlobalEvents.evtServerShowTip:Invoke(tipText)
end

function AhsarahCardLogic._ParseDestContainerName(depositChange)
  if depositChange == nil or depositChange.prop_changes == nil then
    return ""
  end
  for _, propChange in ipairs(depositChange.prop_changes) do
    if propChange.change_type == PropChangeType.Add then
      local dest = propChange.dest
      if dest ~= nil and dest.pos ~= nil then
        local slotType = dest.pos
        local slot = Server.InventoryServer:GetSlot(slotType)
        if slot ~= nil then
          return slot:GetSlotName()
        end
        logwarning("[AhsarahCard Logic] _ParseDestContainerName: GetSlot 返回 nil, slotType:", slotType)
      end
      break
    end
  end
  return ""
end

function AhsarahCardLogic.ShowSpaceNotEnoughToast(bWithSafeboxExpired)
  loginfo("[AhsarahCard Logic] ShowSpaceNotEnoughToast, bWithSafeboxExpired:", bWithSafeboxExpired)
  if bWithSafeboxExpired then
    LuaGlobalEvents.evtServerShowTip:Invoke(Config.Tips.SafeboxExpired)
    Timer.DelayCall(Config.SAFEBOX_EXPIRED_TIPS_GAP_SEC, function()
      LuaGlobalEvents.evtServerShowTip:Invoke(Config.Tips.SpaceNotEnough)
    end)
  else
    LuaGlobalEvents.evtServerShowTip:Invoke(Config.Tips.SpaceNotEnough)
  end
end

function AhsarahCardLogic.ShowNeedFullDeckToast()
  loginfo("[AhsarahCard Logic] ShowNeedFullDeckToast")
  LuaGlobalEvents.evtServerShowTip:Invoke(Config.Tips.NeedFullDeck)
end

function AhsarahCardLogic.ApplyOptimisticPut()
  loginfo("[AhsarahCard DragPut] ApplyOptimisticPut 前台预表现")
  if Module.AhsarahCard == nil or Module.AhsarahCard.Field == nil then
    return
  end
  Module.AhsarahCard.Field:IncrPokerCount(1)
  Config.evtPokerCountChanged:Invoke()
end

function AhsarahCardLogic.OnPutPokerSuccess()
  loginfo("[AhsarahCard DragPut] OnPutPokerSuccess 放入成功")
  Config.evtPokerPutSuccess:Invoke()
end

function AhsarahCardLogic.RollbackPut()
  loginfo("[AhsarahCard DragPut] RollbackPut 回滚容量")
  if Module.AhsarahCard == nil or Module.AhsarahCard.Field == nil then
    return
  end
  Module.AhsarahCard.Field:IncrPokerCount(-1)
  Config.evtPokerCountChanged:Invoke()
  Config.evtPokerPutFailed:Invoke()
end

function AhsarahCardLogic._OnPokerPutSuccessTip()
end

function AhsarahCardLogic._OnPokerPutFailedTip()
end

function AhsarahCardLogic.DebugPrintPokerItems()
  local function condFunc(propInfo)
    if propInfo == nil or propInfo.id == nil then
      return false
    end
    local id = propInfo.id
    return id >= Config.POKER_ID_MIN and id <= Config.POKER_ID_MAX or id == Config.POKER_BOX_ID
  end
  
  local matchedItems = Server.InventoryServer:GetItemsByCondition(condFunc)
  loginfo("===== [AhsarahCard]DebugPrintPokerItems START =====")
  loginfo(string.format("  查询范围: id in [%d, %d] OR id == %d", Config.POKER_ID_MIN, Config.POKER_ID_MAX, Config.POKER_BOX_ID))
  if matchedItems == nil or #matchedItems == 0 then
    loginfo("  [AhsarahCard]结果: 未找到任何匹配道具")
    loginfo("===== DebugPrintPokerItems END =====")
    return
  end
  loginfo(string.format("  [AhsarahCard]共找到 %d 个匹配道具:", #matchedItems))
  for i, propInfo in ipairs(matchedItems) do
    local tag = ""
    if propInfo.id == Config.POKER_BOX_ID then
      tag = "[牌盒]"
    else
      tag = string.format("[扑克#%02d]", propInfo.id - Config.POKER_ID_MIN + 1)
    end
    loginfo(string.format("    [AhsarahCard][%d] id=%d | gid=%s  %s", i, propInfo.id, tostring(propInfo.gid), tag))
  end
  loginfo("===== DebugPrintPokerItems END =====")
end

function AhsarahCardLogic._ConsumePendingToasts(count)
  if AhsarahCardLogic._pendingToasts == nil or #AhsarahCardLogic._pendingToasts == 0 then
    return
  end
  local consumed = 0
  local interval = Config.MULTI_TOAST_INTERVAL_SEC
  while count > consumed and #AhsarahCardLogic._pendingToasts > 0 do
    local toast = table.remove(AhsarahCardLogic._pendingToasts, 1)
    consumed = consumed + 1
    local delay = (consumed - 1) * interval
    if 0 < delay then
      Timer.DelayCall(delay, function()
        AhsarahCardLogic.ShowMovedToast(toast.pokerName, toast.container)
      end)
    else
      AhsarahCardLogic.ShowMovedToast(toast.pokerName, toast.container)
    end
  end
end

return AhsarahCardLogic
