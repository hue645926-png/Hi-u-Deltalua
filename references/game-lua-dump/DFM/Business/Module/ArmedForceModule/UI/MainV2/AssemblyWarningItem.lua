-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.MainV2.AssemblyWarningItem
-- Debug source: @AssemblyWarningItem.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/MainV2/AssemblyWarningItem.lua
-- Native chunk: module_bytecode/000235_AssemblyWarningItem.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local AssemblyWarningItem = ui("AssemblyWarningItem")
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")

local function log(...)
  loginfo("[AssemblyWarningItem]", ...)
end

function AssemblyWarningItem:Ctor()
  self._wtDFButton = self:Wnd("DFButton_65", UIButton)
  self._wtDFButton:Event("OnClicked", self._OnJumpBtnClicked, self)
  self._wtDFButton:Event("OnHovered", self._OnHovered, self, index)
  self._wtDFButton:Event("OnUnhovered", self._OnUnhovered, self, index)
  self._abnormalData = nil
  self._fCallback = nil
end

function AssemblyWarningItem:OnOpen()
end

function AssemblyWarningItem:OnClose()
end

function AssemblyWarningItem:OnShowBegin()
end

function AssemblyWarningItem:OnHideBegin()
end

function AssemblyWarningItem:OnShow()
end

function AssemblyWarningItem:OnHide()
end

function AssemblyWarningItem:OnInitExtraData()
end

function AssemblyWarningItem:SetAbnormalData(abnormalData, fCallback, caller)
  self._abnormalData = abnormalData
  self._fCallback = CreateCallBack(fCallback, caller)
  self:SetCppValue("Title", self._abnormalData.loc)
  self:SetIconType()
  self:SetStyle()
end

function AssemblyWarningItem:SetIconType()
  local abnormalType = self._abnormalData.abnormalType
  local iconType = -1
  if abnormalType == Module.ArmedForce.Config.EAbnormalType.LackBullet then
    iconType = 0
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.InsufficientDurability then
    iconType = 1
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.HasUnnecessaryItems then
    iconType = 2
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.StorageSpaceIsTight then
    iconType = 3
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.LackMedicine then
    iconType = 4
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.EquipmentAllValueNotEnough or abnormalType == Module.ArmedForce.Config.EAbnormalType.EquipmentAllValueExceeds then
    iconType = 5
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.LackNight then
    iconType = 6
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.ExpiredStatus then
    local abnormalSubType = self._abnormalData.param.abnormalSubType
    if abnormalSubType == ESlotType.SafeBox then
      iconType = 4
      self:SetExpiredStyle()
    elseif abnormalSubType == ESlotType.KeyChain then
      iconType = 7
      self:SetExpiredStyle()
    end
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.RentalVoucherDoNotMeetEntryRequirements then
    iconType = 8
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.ExpiredProp then
    iconType = 2
  end
  if 0 <= iconType then
    self:SetCppValue("IconType", iconType)
  end
end

function AssemblyWarningItem:SetExpiredStyle()
  self:SetExpirationTips(true)
  Timer.DelayCall(0.2, function()
    self:PlayAnimation(self.Anim_sweep, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end)
  self:PlayAnimation(self.Anim_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
end

function AssemblyWarningItem:_OnJumpBtnClicked()
  if self._fCallback then
    self._fCallback(self._abnormalData)
  end
end

function AssemblyWarningItem:_OnHovered()
  if not self._acceptHandle then
    self._acceptHandle = self:AddInputActionBinding("Assembly_A_Gamepad", EInputEvent.IE_Pressed, self._OnJumpBtnClicked, self, EDisplayInputActionPriority.UI_Pop)
  end
end

function AssemblyWarningItem:_OnUnhovered()
  if self._acceptHandle then
    self:RemoveInputActionBinding(self._acceptHandle)
    self._acceptHandle = nil
  end
end

return AssemblyWarningItem
