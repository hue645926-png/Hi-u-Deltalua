-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>
-- Debug sources: @SystemSettingHDCloudSettingWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDCloudSettingW_truncated = {}

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 14-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:Ctor]
SystemSettingHDCloudSettingW_truncated.Ctor = function(self)
  self._bAutoUpload = CloudSettingLogicHD.GetAutoUploadState()
  self._inputMonitor = Facade.UIManager:GetInputMonitor()
  self._wtCommonPopWin = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local OnClose = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWin:BindCloseCallBack(OnClose)
  self._wtCommonPopWin:AddSummaries({
    "Common_ToggleTip"
  })
  self._wtCloudSettingSlots = {}
  table.insert(self._wtCloudSettingSlots, self:Wnd("WBP_SetUp_PopWindow_ProgramItem_2", UIWidgetBase))
  table.insert(self._wtCloudSettingSlots, self:Wnd("WBP_SetUp_PopWindow_ProgramItem_3", UIWidgetBase))
  table.insert(self._wtCloudSettingSlots, self:Wnd("WBP_SetUp_PopWindow_ProgramItem_4", UIWidgetBase))
  table.insert(self._wtCloudSettingSlots, self:Wnd("WBP_SetUp_PopWindow_ProgramItem_5", UIWidgetBase))
  table.insert(self._wtCloudSettingSlots, self:Wnd("WBP_SetUp_PopWindow_ProgramItem_6", UIWidgetBase))
  self._wtLocalSaveSlot = self:Wnd("WBP_SetUp_PopWindow_ProgramItem_1", UIWidgetBase)
  table.insert(self._wtCloudSettingSlots, self._wtLocalSaveSlot)
  for _, v in pairs(self._wtCloudSettingSlots) do
    v:Collapsed()
    v:SetCallback(CreateCallBack(self._OnHoverSlot, self), CreateCallBack(self._OnRequestRefocus, self), OnClose)
  end
  self._wtCloudSettingSlotCount = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtAutoUpload = self:Wnd("wtDFCommonCheckBoxWithText", UICheckBox)
  self._wtAutoUpload:SetIsChecked(self._bAutoUpload)
  self._wtAutoUpload:Event("OnCheckStateChanged", self._OnAutoUploadChecked, self)
  self._wtTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_286", self._OnShowTips, self._OnHideTips, nil)
  self._wtSaveToCloud = self:Wnd("WBP_SetUp_PopWindow_ProgramAdd", UIWidgetBase)
  self._wtSaveToCloudBtn = self._wtSaveToCloud:Wnd("DFButton_0", UIWidgetBase)
  self._wtSaveToCloudBtn:Event("OnClicked", self._OnSaveToCloudButtonClicked, self)
  self._wtSaveToCloudBtn:Event("OnHovered", self._OnSaveToXButtonHovered, self)
  self._wtSaveToCloudBtn:Event("OnUnhovered", self._OnSaveToXButtonUnhovered, self)
  self._wtSaveToLocal = self:Wnd("WBP_SetUp_PopWindow_ProgramAdd_1", UIWidgetBase)
  self._wtSaveToLocalBtn = self._wtSaveToLocal:Wnd("DFButton_0", UIWidgetBase)
  self._wtSaveToLocalBtn:Event("OnClicked", self._OnSaveToLocalButtonClicked, self)
  self._wtSaveToLocalBtn:Event("OnHovered", self._OnSaveToXButtonHovered, self)
  self._wtSaveToLocalBtn:Event("OnUnhovered", self._OnSaveToXButtonUnhovered, self)
  self._currentHoveredSlot = nil
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 61-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:OnShow]
SystemSettingHDCloudSettingW_truncated.OnShow = function(self)
  self:_UpdateSlotsDisplay()
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtCloudSettingSlotStateChanged, self._OnCloudSettingSlotStateChanged, self)
  self._handleToggleTips = self:AddHoldInputActionBinding("Common_ToggleTip", self._ToggleShowTips, self, EDisplayInputActionPriority.UI_Pop)
  self:_RegisterNavGroup()
  self._handleChangeName = self:AddInputActionBinding("ChangeSlotName_Gamepad", EInputEvent.IE_Pressed, self._OnSlotEditButtonClicked, self, EDisplayInputActionPriority.UI_Pop)
  self._handleDelete = self:AddHoldInputActionBinding("DeleteReadMail_Gamepad", self._OnSlotDeleteButtonClicked, self, EDisplayInputActionPriority.UI_Pop)
  self._handleSave = self:AddInputActionBinding("SaveToSettingSlot_Gamepad", EInputEvent.IE_Pressed, self._OnSlotSaveButtonClicked, self, EDisplayInputActionPriority.UI_Pop)
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 78-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:OnHide]
SystemSettingHDCloudSettingW_truncated.OnHide = function(self)
  self:_OnHideTips()
  self:_RemoveNavGroup()
  self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtCloudSettingSlotStateChanged, self)

  local function RemoveBinding(handle)
    if handle then
      self:RemoveInputActionBinding(handle)
    end
    return nil
  end

  self._handleToggleTips = RemoveBinding(self._handleToggleTips)
  self._handleChangeName = RemoveBinding(self._handleChangeName)
  self._handleDelete = RemoveBinding(self._handleDelete)
  self._handleSave = RemoveBinding(self._handleSave)
  Module.SystemSetting.Config.Event.evtCloudSettingPanelClosed:Invoke()
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 96-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnSlotEditButtonClicked]
SystemSettingHDCloudSettingW_truncated.OnSlotEditButtonClicked = function(self)
  if not self._currentHoveredSlot then
    return
  end
  self._currentHoveredSlot:OnEditButtonClicked()
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 103-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnSlotDeleteButtonClicked]
SystemSettingHDCloudSettingW_truncated.OnSlotDeleteButtonClicked = function(self)
  if not self._currentHoveredSlot then
    return
  end
  self._currentHoveredSlot:OnDeleteButtonClicked()
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 110-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnSlotSaveButtonClicked]
SystemSettingHDCloudSettingW_truncated.OnSlotSaveButtonClicked = function(self)
  if not self._currentHoveredSlot then
    return
  end
  self._currentHoveredSlot:OnSaveButtonClicked()
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 117-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnHoverSlot]
SystemSettingHDCloudSettingW_truncated.OnHoverSlot = function(self, Slot, bHoverIn)
  local _bHoverIn = bHoverIn and WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad
  if bHoverIn then
    self._currentHoveredSlot = Slot
  elseif self._currentHoveredSlot == Slot then
    self._currentHoveredSlot = nil
  else
    logerror("SystemSettingHDCloudSettingWindow:_OnHoverSlot: self._currentHoveredSlot is not me when unhovering")
  end
  self._wtCommonPopWin:SetConfirmSummaryState(_bHoverIn, "ChangeSlotName_Gamepad")
  self:_OnHideTips()
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 130-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnRequestRefocus]
SystemSettingHDCloudSettingW_truncated.OnRequestRefocus = function(self)
  Timer.DelayCall(0.1, function()
    if self._NavGroup and WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad and not WidgetUtil.TryFocusLastGroupByOwner(self) then
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
    end
  end)
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnCloseBtnClicked]
SystemSettingHDCloudSettingW_truncated.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnCloudSettingSlotStateChanged]
SystemSettingHDCloudSettingW_truncated.OnCloudSettingSlotStateChanged = function(self)
  self:_UpdateSlotsDisplay()
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 148-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnAutoUploadChecked]
SystemSettingHDCloudSettingW_truncated.OnAutoUploadChecked = function(self, bIsChecked)
  Module.SystemSetting.Field:SetCloudSettingAutoUploadJustClosed(not bIsChecked)
  CloudSettingLogicHD.SetAutoUploadState(bIsChecked)
  self:_UpdateSlotsDisplay()
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 154-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_ToggleShowTips]
SystemSettingHDCloudSettingW_truncated.ToggleShowTips = function(self)
  if self._tipsHandle then
    self:_OnHideTips()
  else
    self:_OnShowTips()
  end
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnShowTips]
SystemSettingHDCloudSettingW_truncated.OnShowTips = function(self)
  self._tipsHandle = Module.CommonTips:ShowCommonMessageWithAnchor(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.AutoUploadTip, self._wtTipsAnchor)
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 166-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnHideTips]
SystemSettingHDCloudSettingW_truncated.OnHideTips = function(self)
  if self._tipsHandle and self._tipsHandle.GetUIIns then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipsHandle, self._wtTipsAnchor)
    self._tipsHandle = nil
  end
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 173-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnNameConfirmed]
SystemSettingHDCloudSettingW_truncated.OnNameConfirmed = function(self, newName)
  loginfo("[SystemSettingHDCloudSettingWindow._OnNameConfirmed] newName", newName)
  if newName then
    local index = self._creatingLocalSlot and CloudSettingLogicHD.localIndex or CloudSettingLogicHD.GetFreeIndex()
    CloudSettingLogicHD.SetName(index, newName, true)
  end
  self:_OnRequestRefocus()
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 182-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnSaveToXButtonHovered]
SystemSettingHDCloudSettingW_truncated.OnSaveToXButtonHovered = function(self)
  local bHoverIn = WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad
  self._wtCommonPopWin:SetConfirmSummaryState(bHoverIn, "Select_Gamepad")
  self:_OnHideTips()
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 188-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnSaveToXButtonUnhovered]
SystemSettingHDCloudSettingW_truncated.OnSaveToXButtonUnhovered = function(self)
  self._wtCommonPopWin:SetConfirmSummaryState(false)
  self:_OnHideTips()
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 193-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnSaveToCloudButtonClicked]
SystemSettingHDCloudSettingW_truncated.OnSaveToCloudButtonClicked = function(self)
  self._creatingLocalSlot = false
  local fOnNameConfirmed = CreateCallBack(self._OnNameConfirmed, self)
  CloudSettingLogicHD.CreateNameWindow(fOnNameConfirmed, false)
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 199-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnSaveToLocalButtonClicked]
SystemSettingHDCloudSettingW_truncated.OnSaveToLocalButtonClicked = function(self)
  self._creatingLocalSlot = true
  local fOnNameConfirmed = CreateCallBack(self._OnNameConfirmed, self)
  CloudSettingLogicHD.CreateNameWindow(fOnNameConfirmed, true)
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 205-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_UpdateSlotsDisplay]
SystemSettingHDCloudSettingW_truncated.UpdateSlotsDisplay = function(self)
  local meta = Module.SystemSetting.Field:GetCloudSettingMeta()
  if meta == nil then
    logwarning("meta is nil")
  end
  local cloudSettingCount = 0
  for i, slotWidget in ipairs(self._wtCloudSettingSlots) do
    local index = meta and meta.Slots and meta.Slots[i] and meta.Slots[i].index or nil
    slotWidget:SetIndex(index)
    if index then
      cloudSettingCount = cloudSettingCount + 1
    end
  end
  if cloudSettingCount >= CloudSettingLogicHD.cloudSlotCount then
    self._wtSaveToCloud:Collapsed()
  else
    self._wtSaveToCloud:SelfHitTestInvisible()
  end
  self._wtCloudSettingSlotCount:SetText("(" .. tostring(cloudSettingCount) .. "/" .. tostring(CloudSettingLogicHD.cloudSlotCount) .. ")")
  self._wtAutoUpload:SetIsEnabled(CloudSettingLogicHD.GetAppliedCloudSettingIndex() ~= CloudSettingLogicHD.localIndex)
  local commonSetting = Module.SystemSetting.Field:GetCloudCommonSetting()
  local commonKey = CloudSettingLogicHD._GetKeyForCommonSetting(CloudSettingLogicHD.localIndex)
  local index = commonSetting[commonKey] and commonSetting[commonKey].name and CloudSettingLogicHD.localIndex or nil
  self._wtLocalSaveSlot:SetIndex(index)
  if index then
    self._wtSaveToLocal:Collapsed()
  else
    self._wtSaveToLocal:SelfHitTestInvisible()
  end
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 241-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_RegisterNavGroup]
SystemSettingHDCloudSettingW_truncated.RegisterNavGroup = function(self)
  local wtRoot = self:Wnd("DFCanvasPanel_41", UIWidgetBase)
  local wtDFScrollBox = self:Wnd("DFScrollBox_89", UIWidgetBase)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(wtRoot, self, "Hittest")
  end
  if not self._NavGroupList then
    self._NavGroupList = WidgetUtil.RegisterNavigationGroup(wtDFScrollBox, self, "Grid1D")
  end
  if self._NavGroupList then
    for _, v in ipairs(self._wtCloudSettingSlots) do
      self._NavGroup:AddNavWidgetToArray(v)
    end
    self._NavGroup:SetScrollRecipient(wtDFScrollBox)
  end
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(self._wtAutoUpload)
    self._NavGroup:AddNavWidgetToArray(self._wtSaveToCloud)
    self._NavGroup:AddNavWidgetToArray(self._wtSaveToLocal)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @SystemSettingHDCloudSettingWindow.lua, lines 267-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_RemoveNavGroup]
SystemSettingHDCloudSettingW_truncated.RemoveNavGroup = function(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  if self._NavGroupList then
    self._NavGroupList = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

return SystemSettingHDCloudSettingW_truncated
