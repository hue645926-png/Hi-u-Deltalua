-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.MainV2.AssemblyWeightButton
-- Debug source: @AssemblyWeightButton.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/MainV2/AssemblyWeightButton.lua
-- Native chunk: module_bytecode/000237_AssemblyWeightButton.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local AssemblyWeightButton = ui("AssemblyWeightButton")

local function log(...)
  loginfo("[AssemblyWeightButton]", ...)
end

local DefaultColor = "C001"
if IsHD() then
  DefaultColor = "C002"
end

function AssemblyWeightButton:Ctor()
  self._wtWeightRatioText = self:Wnd("TextBlock_21", UITextBlock)
  self._curWeight = 0
end

function AssemblyWeightButton:OnOpen()
end

function AssemblyWeightButton:OnClose()
end

function AssemblyWeightButton:OnShowBegin()
  self:AddLuaEvent(Server.InventoryServer.Events.evtAllCarryItemsWeightChanged, self._OnWeightChanged, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtCurSlotGroupIdChanged, self._OnCurSlotGroupIdChanged, self)
  self:SetWeight()
end

function AssemblyWeightButton:OnHideBegin()
  self._curWeight = 0
  self:RemoveAllLuaEvent()
end

function AssemblyWeightButton:OnHide()
end

function AssemblyWeightButton:SetWeight()
  local littleWeight, overWeight = Server.HeroServer:GetRoleLoad()
  loginfo("AssemblyWeightButton Server.HeroServer:GetRoleLoad()", littleWeight, overWeight)
  local curWeight = curWeight or Server.InventoryServer:GetAllCarryItemsWeight(Server.ArmedForceServer:GetCurSlotGroupId())
  if littleWeight == 0 or overWeight == 0 then
    ensure(false, string.format("AssemblyWeightButton:GetStateInfo with [%s],[%s],[%s]===>注意，如果测试地图时记得勾上Run Dedicated Server", curWeight, littleWeight, overWeight))
  end
  self:SetStateInfo(curWeight, littleWeight, overWeight)
end

function AssemblyWeightButton:SetStateInfo(curWeight, littleWeight, overWeight)
  if self.SetType then
    local curShowWeight = math.ceil(curWeight * 10) / 10
    self._wtWeightRatioText:SetText(string.format(Module.CommonWidget.Config.Loc.AssemblyWeightRatioStr, curShowWeight, DefaultColor, overWeight))
    self:SetType(0)
    if overWeight <= curWeight then
      self:SetType(2)
    elseif littleWeight <= curWeight then
      self:SetType(1)
    end
  end
  self._curWeight = curWeight
end

local ListenWeightSlotGroupMap = {
  [ESlotGroup.Player] = true,
  [ESlotGroup.OutFit] = true,
  [ESlotGroup.MainRental] = true,
  [ESlotGroup.SOLChallenge] = true
}

function AssemblyWeightButton:_OnWeightChanged(groupId, curAllItemsWeight, curContainerItemsWeight)
  if ListenWeightSlotGroupMap[groupId] then
    self:SetWeight()
  end
end

function AssemblyWeightButton:_OnCurSlotGroupIdChanged(newSlotGroupId)
  if ListenWeightSlotGroupMap[newSlotGroupId] then
    self:SetWeight()
  end
end

return AssemblyWeightButton
