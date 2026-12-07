-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Preset.PresetSingleConfigView
-- Debug source: @PresetSingleConfigView.lua
-- Virtual source path: (not flushed by interrupted capture)
-- Native chunk: module_bytecode/000249_PresetSingleConfigView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local PresetSingleConfigView = ui("PresetSingleConfigView")
local EquipmentSlotItemView = require("DFM.Business.Module.ArmedForceModule.UI.Container.EquipmentSlotItemView")
PresetSingleConfigView.evtPresetConfigChosen = LuaEvent:NewIns("PresetSingleConfigView.evtPresetConfigChosen")
PresetSingleConfigView.PreviewGroup = {}
local PresetSvr = Server.PresetServer
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local MAX_PRESET_NAME_BASE_LENGTH = 12
local TempPresetGroupID = 0
local getTimes = 0

function PresetSingleConfigView.GetTempGroupId()
  local count = 0
  for _, v in pairs(ESlotGroup) do
    count = count + 1
  end
  getTimes = getTimes + 1
  TempPresetGroupID = count + getTimes
  PresetSingleConfigView.PreviewGroup[TempPresetGroupID] = {}
  print(TempPresetGroupID, "[PresetSingleConfigView]----------TempPresetGroupID")
  return TempPresetGroupID
end

function PresetSingleConfigView:Ctor()
  self.presetID = nil
  self:SetCppValue("bHandleClick", true)
  self.bSelected = false
  self._wtSelectedFlag = self:Wnd("G_Common_SelectedBox_First", UIWidgetBase)
  self._wtSwitcherName = self:Wnd("WidgetSwitcher_0", UIWidgetSwitcher)
  self._wtTbPresetName = self:Wnd("CommonInputBox", UIWidgetBase):Wnd("PresetName", UITextBlock)
  self._wtTbPresetName:Event("OnTextChanged", self.OnPresetNameTextChanged, self)
  self._wtSaveName = self:Wnd("TextBlock_savedName", UITextBlock)
  self._wtSwitcherPreset = self:Wnd("WidgetSwitcher_2", UIWidgetSwitcher)
  self._wtCanvasRoot = self:Wnd("CanvasPanel_Root", UIWidgetBase)
  self._mapPresetSlotType2View = {}
  for _, slotItemView in ipairs(self._wtCanvasRoot:MultiWnd("WBP_EquipmentSlotItemView", EquipmentSlotItemView)) do
    self._mapPresetSlotType2View[slotItemView.Bp_SlotType] = slotItemView
    slotItemView:InitSlot(slotItemView.Bp_SlotType, ESlotGroup.Preset)
  end
  self._wtSwitcherBg = self:Wnd("WidgetSwitcher_1", UIWidgetSwitcher)
  self._wtBtnClick = self:Wnd("Button_Click", UIButton)
  self._wtBtnClick:Event("OnClicked", self.OnChooseBtnClicked, self)
end

function PresetSingleConfigView:OnPresetNameTextChanged(textInput)
  local newPresetName = tostring(textInput)
  if string.len(newPresetName) > MAX_PRESET_NAME_BASE_LENGTH then
    Module.CommonTips:ShowSimpleTip(string.format(Module.CommonWidget.Config.Loc.InputName2Long, MAX_PRESET_NAME_BASE_LENGTH))
  elseif self.presetID then
    local preset = PresetSvr:GetPresetById(self.presetID)
    if preset.presetName ~= newPresetName then
      PresetSvr:SaveCurrentToPresetById(self.presetID, newPresetName)
    end
  end
end

function PresetSingleConfigView:OnInitExtraData(presetID)
  self.presetID = presetID
  local preset = PresetSvr:GetPresetById(presetID)
  self._wtTbPresetName:SetText(preset.presetName)
  self._wtSaveName:SetText(preset.presetName)
  self:InitPresetShow()
end

function PresetSingleConfigView:OnOpen()
end

function PresetSingleConfigView:OnClose()
  for groupId, mapType2Slot in pairs(PresetSingleConfigView.PreviewGroup) do
    Server.InventoryServer:ClearSlotGroup(groupId)
  end
  TempPresetGroupID = 0
  getTimes = 0
end

function PresetSingleConfigView:InitPresetShow()
  local preset = PresetSvr:GetPresetById(self.presetID)
  if preset:GetIsEmptyPreset() then
    self._wtSwitcherPreset:SetActiveWidgetIndex(1)
  else
    self._wtSwitcherPreset:SetActiveWidgetIndex(0)
  end
  local slot
  self._newGroupId = PresetSingleConfigView.GetTempGroupId()
  for _, slotType in pairs(EActualSlotType) do
    if ItemHelperTool.IsPresetSlotType(slotType) then
      slot = Server.InventoryServer:GetSlot(slotType, self._newGroupId)
      PresetSingleConfigView.PreviewGroup[self._newGroupId][slotType] = slot
    end
  end
  for slotType, propInfoList in pairs(preset._mapType2EquipmentBindList) do
    for _, propInfo in ipairs(propInfoList) do
      local targetSlot = PresetSingleConfigView.PreviewGroup[self._newGroupId][slotType]
      if targetSlot then
        local newItem = Server.InventoryServer:CreateNewItem(propInfo, targetSlot)
        newItem.num = 1
      end
    end
  end
  for _, slotType in pairs(EActualSlotType) do
    if ItemHelperTool.IsPresetSlotType(slotType) then
      local slotView = self._mapPresetSlotType2View[slotType]
      if slotView then
        local targetSlot = PresetSingleConfigView.PreviewGroup[self._newGroupId][slotType]
        slotView:SetSlotGroup(self._newGroupId)
        slotView:SetPreviewSetting()
      end
    end
  end
end

function PresetSingleConfigView:GetPresetId()
  return self.presetID
end

function PresetSingleConfigView:OnClicked()
  PresetSingleConfigView.evtPresetConfigChosen:Invoke(self.presetID)
end

function PresetSingleConfigView:OnChooseBtnClicked()
  PresetSingleConfigView.evtPresetConfigChosen:Invoke(self.presetID)
end

function PresetSingleConfigView:SetSelected(bSelected)
  self.bSelected = bSelected
  if self.bSelected then
    self._wtSwitcherName:SetActiveWidgetIndex(0)
    self._wtSwitcherBg:SetActiveWidgetIndex(0)
    self._wtSelectedFlag:SelfHitTestInvisible()
  else
    self._wtSwitcherName:SetActiveWidgetIndex(1)
    self._wtSwitcherBg:SetActiveWidgetIndex(1)
    self._wtSelectedFlag:Collapsed()
  end
end

return PresetSingleConfigView
