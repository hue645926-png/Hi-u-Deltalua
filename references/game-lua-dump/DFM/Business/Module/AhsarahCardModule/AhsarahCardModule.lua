-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.AhsarahCardModule.AhsarahCardModule
-- Debug source: @AhsarahCardModule.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/AhsarahCardModule/AhsarahCardModule.lua
-- Native chunk: module_bytecode/000169_AhsarahCardModule.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMAhsarahCard)
local AhsarahCardModule = class("AhsarahCardModule", require("DFM.YxFramework.Managers.Module.ModuleBase"))
local AhsarahCardLogic = require("DFM.Business.Module.AhsarahCardModule.Logic.AhsarahCardLogic")
local Config = require("DFM.Business.Module.AhsarahCardModule.AhsarahCardConfig")

function AhsarahCardModule:Ctor()
end

function AhsarahCardModule:OnInitModule()
  loginfo("[AhsarahCard Module] OnInitModule")
  AhsarahCardLogic.InitListeners()
end

function AhsarahCardModule:OnLoadModule()
end

function AhsarahCardModule:OnUnloadModule()
end

function AhsarahCardModule:OnDestroyModule()
  loginfo("[AhsarahCard Module] OnDestroyModule")
  AhsarahCardLogic.RemoveListeners()
  self:RemoveAllLuaEvent()
end

function AhsarahCardModule:OnGameFlowChangeLeave(gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    AhsarahCardLogic.RemoveListeners()
  end
end

function AhsarahCardModule:OnGameFlowChangeEnter(gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    AhsarahCardLogic.InitListeners()
  end
end

function AhsarahCardModule:OpenPanel(boxItemGid)
  loginfo("[AhsarahCard Module] OpenPanel, boxItemGid:", boxItemGid)
  if self.Field ~= nil and boxItemGid ~= nil then
    self.Field:SetPokerBoxGid(boxItemGid)
  end
  AhsarahCardLogic.OpenPanelProcess()
end

function AhsarahCardModule:ClosePanel()
  loginfo("[AhsarahCard Module] ClosePanel")
  AhsarahCardLogic.ClosePanelProcess()
end

function AhsarahCardModule:IsFullDeck()
  if self.Field ~= nil then
    return self.Field:IsFullDeck()
  end
  return false
end

function AhsarahCardModule:GetPokerCount()
  if self.Field ~= nil then
    return self.Field:GetPokerCount(), Config.BOX_MAX_COUNT
  end
  return 0, Config.BOX_MAX_COUNT
end

function AhsarahCardModule:ShowNeedFullDeckToast()
  AhsarahCardLogic.ShowNeedFullDeckToast()
end

function AhsarahCardModule:DebugPrintPokerItems()
  AhsarahCardLogic.DebugPrintPokerItems()
end

function AhsarahCardModule:ToggleMgmtMode(isOn)
  loginfo("[AhsarahCard Module] ToggleMgmtMode, isOn:", isOn)
  AhsarahCardLogic.SetMgmtMode(isOn)
end

function AhsarahCardModule:OnSlotRemove(pokerIdx)
  loginfo("[AhsarahCard Module] OnSlotRemove, pokerIdx:", pokerIdx)
  AhsarahCardLogic.OnSlotRemoveProcess(pokerIdx)
end

function AhsarahCardModule:TurnPage(delta)
  AhsarahCardLogic.OnPageTurnProcess(delta)
end

function AhsarahCardModule:GetPageIndex()
  if self.Field ~= nil then
    return self.Field:GetPageIndex()
  end
  return 1
end

function AhsarahCardModule:GetTotalPages()
  if self.Field ~= nil then
    return self.Field:GetTotalPages()
  end
  return Config.TOTAL_PAGES
end

function AhsarahCardModule:GetCurrentPageSlots()
  if self.Field ~= nil then
    return self.Field:GetSortedPokerSlots()
  end
  return {}
end

function AhsarahCardModule:CheckDragValid(dragItemId)
  if dragItemId == nil then
    return false
  end
  if not Config.IsPokerCard(dragItemId) then
    return false
  end
  local curCount, maxCount = self:GetPokerCount()
  return curCount < maxCount
end

function AhsarahCardModule:OnPokerDraggedToBox(pokerItem)
  if pokerItem == nil then
    logerror("[AhsarahCard DragPut] OnPokerDraggedToBox pokerItem 为 nil")
    return
  end
  loginfo("[AhsarahCard DragPut] OnPokerDraggedToBox, pokerId:", pokerItem.id, "pokerGid:", pokerItem.gid)
  if not self:CheckDragValid(pokerItem.id) then
    logwarning("[AhsarahCard DragPut] CheckDragValid 不通过, pokerId:", pokerItem.id)
    return
  end
  local boxGid
  if self.Field ~= nil then
    boxGid = self.Field:GetPokerBoxGid()
  end
  if boxGid == nil then
    logerror("[AhsarahCard DragPut] pokerBoxGid 为 nil, 无法发起放入请求")
    return
  end
  AhsarahCardLogic.ApplyOptimisticPut()
  Server.InventoryServer:ReqPutPokerToBox(pokerItem.gid, boxGid)
end

return AhsarahCardModule
