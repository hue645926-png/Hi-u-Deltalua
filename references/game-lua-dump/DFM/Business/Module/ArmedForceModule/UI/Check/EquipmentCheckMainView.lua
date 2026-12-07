-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Check.EquipmentCheckMainView
-- Debug source: @EquipmentCheckMainView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Check/EquipmentCheckMainView.lua
-- Native chunk: module_bytecode/000212_EquipmentCheckMainView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local EquipmentCheckBoxPanel = require("DFM.Business.Module.ArmedForceModule.UI.Check.EquipmentCheckBoxPanel")
local EquipmentCheckSliderPanel = require("DFM.Business.Module.ArmedForceModule.UI.Check.EquipmentCheckSliderPanel")
local EquipmentCheckSwitchPanel = require("DFM.Business.Module.ArmedForceModule.UI.Check.EquipmentCheckSwitchPanel")
local CommonPopWindows = require("DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows")
local EquipmentCheckMainView = ui("EquipmentCheckMainView")
local EquipmentCheckTypeCfg = Facade.TableManager:GetTable("EquipmentCheckTypeConfig")
local ArmedForceCfg = Module.ArmedForce.Config

local function log(...)
  loginfo("[EquipmentCheckMainView]", ...)
end

function EquipmentCheckMainView:Ctor()
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows):BindCloseCallBack(fCallbackIns)
  self._wtScrollBox = self:Wnd("ScrollBox_0", UIScrollBox)
  self._wtTitle = self:Wnd("TextBlock_77", UITextBlock)
  self._wtDesc = self:Wnd("TextBlock_1", UITextBlock)
  self._wtCheckPanel = {}
  self._wtCheckPanel[EEquipmentPanelType.RecommendSwitchPanel] = self:Wnd("WBP_EquipmentCheck_Switch", EquipmentCheckSwitchPanel)
  self._wtCheckPanel[EEquipmentPanelType.ReservedSpaceSwitchPanel] = self:Wnd("WBP_EquipmentCheck_Switch_1", EquipmentCheckSwitchPanel)
  self._wtCheckPanel[EEquipmentPanelType.MainCheckBoxPanel] = self:Wnd("WBP_EquipmentCheck_PartCheck", EquipmentCheckBoxPanel)
  self._wtCheckPanel[EEquipmentPanelType.DeBufCheckBoxPanel] = self:Wnd("WBP_EquipmentCheck_MedTip", EquipmentCheckBoxPanel)
  self._wtCheckPanel[EEquipmentPanelType.RemainItemsSWitchPanel] = self:Wnd("WBP_EquipmentCheck_ItemTransfer", EquipmentCheckSwitchPanel)
  local allSliderPanel = self:MultiWnd("WBP_EquipmentCheck_Slider", EquipmentCheckSliderPanel)
  for _, sliderPanel in ipairs(allSliderPanel) do
    self._wtCheckPanel[sliderPanel.BpPanelType] = sliderPanel
  end
end

function EquipmentCheckMainView:OnOpen()
  self:_AddListeners()
  
  local function playAnimation()
    if self._bJump then
      self._wtScrollBox:ScrollToOffset(190)
    end
  end
  
  playAnimation()
end

function EquipmentCheckMainView:OnClose()
  self:RemoveAllLuaEvent()
end

function EquipmentCheckMainView:OnShow()
  self:_InitView()
end

function EquipmentCheckMainView:OnHide()
end

function EquipmentCheckMainView:OnInitExtraData(bJump)
  self._outfitCheckItems = Server.ArmedForceServer:GetOutfitCheckItems()
  self._bJump = bJump
end

function EquipmentCheckMainView:_AddListeners()
  self:AddLuaEvent(Module.ArmedForce.Config.evtSelectEditTarget, self._OnSelectEditTarget, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtMainCheckBoxChanged, self._OnCheckMainCheckBox, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtDeBufCheckBoxChanged, self._OnCheckDeBufCheckBox, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtSliderValueChanged, self._SetSliderValue, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtSwitchValueChanged, self._SetSwitchValue, self)
end

function EquipmentCheckMainView:_InitView()
  self:_InitSliderPanel()
  self:_InitDeBufCheckBoxPanel()
  self:_InitSwitchPanel()
  self:_InitMainCheckBoxPanel()
end

function EquipmentCheckMainView:_InitMainCheckBoxPanel()
  local checkSlotList = {
    ESlotType.MainWeaponLeft,
    ESlotType.MeleeWeapon,
    ESlotType.BreastPlate,
    ESlotType.Helmet,
    ESlotType.Bag,
    ESlotType.Medicine
  }
  local mainCheckBoxPanel = self._wtCheckPanel[EEquipmentPanelType.MainCheckBoxPanel]
  local checkValues = Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.MainCheckBoxPanel)
  for _, slotType in ipairs(checkSlotList) do
    mainCheckBoxPanel:SetCheckBoxIsChecked(slotType, table.contains(checkValues, slotType), true)
  end
end

function EquipmentCheckMainView:_InitSliderPanel()
  self._wtCheckPanel[EEquipmentPanelType.HelmetSliderPanel]:SetInitSliderValue(Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.HelmetSliderPanel)[1])
  self._wtCheckPanel[EEquipmentPanelType.BreastPlateSliderPanel]:SetInitSliderValue(Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.BreastPlateSliderPanel)[1])
  self._wtCheckPanel[EEquipmentPanelType.BagSliderPanel]:SetInitSliderValue(Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.BagSliderPanel)[1])
  self._wtCheckPanel[EEquipmentPanelType.MedicineSliderPanel]:SetInitSliderValue(Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.MedicineSliderPanel)[1])
end

function EquipmentCheckMainView:_InitDeBufCheckBoxPanel()
  local checkValues = Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.DeBufCheckBoxPanel)
  if checkValues then
    local deBufCheckBoxPanel = self._wtCheckPanel[EEquipmentPanelType.DeBufCheckBoxPanel]
    for _, checkBox in pairs(deBufCheckBoxPanel:GetCheckBoxItemList()) do
      deBufCheckBoxPanel:SetCheckBoxIsChecked(checkBox.BpSlot, table.contains(checkValues, checkBox.BpSlot), true)
    end
  end
end

function EquipmentCheckMainView:_InitSwitchPanel()
  local SwitchPanelList = {
    EEquipmentPanelType.RecommendSwitchPanel,
    EEquipmentPanelType.ReservedSpaceSwitchPanel,
    EEquipmentPanelType.RemainItemsSWitchPanel
  }
  for _, equipmentPanelType in pairs(SwitchPanelList) do
    self._wtCheckPanel[equipmentPanelType]:SetInitSwitchValue(Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(equipmentPanelType)[1] == 1)
  end
end

function EquipmentCheckMainView:_OnCloseBtnClicked()
  if not self._needClose then
    self._needClose = true
    Server.ArmedForceServer:ArmedForceSetOutfitCheckItems()
    Timer.DelayCall(0.2, function()
      Facade.UIManager:CloseUI(self)
    end)
  end
end

function EquipmentCheckMainView:_OnSelectEditTarget(panelType)
  local cfg = EquipmentCheckTypeCfg[panelType]
  self._wtTitle:SetText(cfg.Title)
  self._wtDesc:SetText(cfg.Desc)
end

function EquipmentCheckMainView:_OnCheckMainCheckBox(slot, bIsChecked)
  self:_SetPanelIsEnabled(slot, bIsChecked)
  self:_SetOutfitCheckItembIsChecked(slot, bIsChecked)
end

function EquipmentCheckMainView:_SetPanelIsEnabled(slot, bIsChecked)
  for _, checkPanel in pairs(self._wtCheckPanel) do
    if checkPanel.BpAssociatedSlot == slot then
      checkPanel:SetIsEnabled(bIsChecked)
    end
  end
end

function EquipmentCheckMainView:_SetOutfitCheckItembIsChecked(slot, bIsChecked)
  local checkValues = Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.MainCheckBoxPanel)
  if bIsChecked then
    if not table.contains(checkValues, slot) then
      table.insert(checkValues, slot)
    end
  else
    table.removebyvalue(checkValues, slot)
  end
end

function EquipmentCheckMainView:_SetSliderValue(slot, value)
  if slot == ESlotType.Helmet then
    Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.HelmetSliderPanel)[1] = value
  elseif slot == ESlotType.BreastPlate then
    Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.BreastPlateSliderPanel)[1] = value
  elseif slot == ESlotType.Bag then
    Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.BagSliderPanel)[1] = value
  elseif slot == ESlotType.Medicine then
    Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.MedicineSliderPanel)[1] = value
  end
end

function EquipmentCheckMainView:_SetSwitchValue(panelType, bIsSwitched)
  if panelType == EEquipmentPanelType.RemainItemsSWitchPanel then
    Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.RemainItemsSWitchPanel)[1] = bIsSwitched and 1 or 0
  elseif panelType == EEquipmentPanelType.RecommendSwitchPanel then
    Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.RecommendSwitchPanel)[1] = bIsSwitched and 1 or 0
  elseif panelType == EEquipmentPanelType.ReservedSpaceSwitchPanel then
    Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.ReservedSpaceSwitchPanel)[1] = bIsSwitched and 1 or 0
  end
end

function EquipmentCheckMainView:_OnCheckDeBufCheckBox(slot, bIsChecked)
  local checkValues = Server.ArmedForceServer:GetOutfitCheckValuesByPanelType(EEquipmentPanelType.DeBufCheckBoxPanel)
  if bIsChecked then
    if not table.contains(checkValues, slot) then
      table.insert(checkValues, slot)
    end
  else
    table.removebyvalue(checkValues, slot)
  end
end

return EquipmentCheckMainView
