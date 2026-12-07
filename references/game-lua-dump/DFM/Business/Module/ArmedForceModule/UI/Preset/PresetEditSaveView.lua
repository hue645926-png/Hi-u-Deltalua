-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Preset.PresetEditSaveView
-- Debug source: @PresetEditSaveView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Preset/PresetEditSaveView.lua
-- Native chunk: module_bytecode/000246_PresetEditSaveView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local PresetEditSaveView = ui("PresetEditSaveView")
local PresetSvr = Server.PresetServer
local ArmedForceConfig = Module.ArmedForce.Config
local EquipmentSlotItemView = require("DFM.Business.Module.ArmedForceModule.UI.Container.EquipmentSlotItemView")
local EquipmentBagPreview = require("DFM.Business.Module.ArmedForceModule.UI.Preset.EquipmentBagPreview")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
require("DFM.Business.DataStruct.EquipmentStruct.PresetStruct")

function PresetEditSaveView:Ctor()
  self._wtNormalEquipmentRoot = self:Wnd("NormalEquipmentRoot", UIWidgetBase)
  self._mapSlotType2View = {}
  for _, slotView in ipairs(self._wtNormalEquipmentRoot:MultiWnd("F_EC_Element_UnEquipBtn", EquipmentSlotItemView)) do
    self._mapSlotType2View[slotView.Bp_SlotType] = slotView
    slotView:InitSlot(slotView.Bp_SlotType, ESlotGroup.Preset)
  end
  self._wtEquipBagPreview = self:Wnd("wtEquipBagPreview", EquipmentBagPreview)
  self._wtBtnApplyPreset = self:Wnd("ApplyPresetBtn", UIButton)
  self._wtBtnApplyPreset:Event("OnClicked", self.OnApplyPresetBtnClick, self)
end

function PresetEditSaveView:OnInitExtraData(presetId)
  self._curPresetId = presetId
end

function PresetEditSaveView:OnOpen()
  self:AddLuaEvent(Server.PresetServer.Events.evtPresetSyncUpdate, self.RefreshView, self)
  self:RefreshView()
end

function PresetEditSaveView:OnApplyPresetBtnClick()
  local preset = PresetSvr:GetPresetById(self._curPresetId)
  local lackItems = preset:GetLackItems()
  if lackItems and 0 < #lackItems then
    if not PresetSvr:GetIsQuickBuy() then
      Module.ArmedForce:ShowBuyPresetItemPanel(preset)
    else
      PresetSvr:ApplyPreset(preset, lackItems)
    end
  else
    PresetSvr:ApplyPreset(preset, {})
  end
end

function PresetEditSaveView:RefreshView()
  loginfo("PresetEditSaveView RefreshView")
  local preset = PresetSvr:LoadPresetById(self._curPresetId)
  if preset then
    local slot
    for _, slotType in pairs(EActualSlotType) do
      if ItemHelperTool.IsPresetSlotType(slotType) then
        slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
        local slotView = self._mapSlotType2View[slotType]
        if slotView then
          slotView:OnRefreshSlot(slot)
        end
      end
    end
    self._wtEquipBagPreview:InitMiniContainersPreview(ESlotGroup.Preset)
    local healTotal = 0
  else
    local healTotal = 0
  end
end

return PresetEditSaveView
