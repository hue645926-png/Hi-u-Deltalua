-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>
-- Debug sources: @SystemSettingHDCloudSettingSlot.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDCloudSett_truncated = {}

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 13-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:Ctor]
SystemSettingHDCloudSett_truncated.Ctor = function(self)
  self._inputMonitor = Facade.UIManager:GetInputMonitor()
  self._wtName = self:Wnd("DFTextBlock_50", UITextBlock)
  self._wtDateTime = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtInUse = self:Wnd("DFImage_InUse", UIWidgetBase)
  self._wtInUse2 = self:Wnd("WBP_SlotCompUsing", UIWidgetBase)
  self._wtHoverDetecter = self:Wnd("DFButton_160", UIButton)
  self._wtEditBtn = self:Wnd("DFButton_53", UIButton)
  self._wtDeleteKey = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
  self._wtDeleteBtn = self:Wnd("WBP_CommonIconButton", DFCommonButtonOnly)
  self._wtSaveBtn = self:Wnd("WBP_CommonButtonV2S2_37", DFCommonButtonOnly)
  self._wtApplyBtn = self:Wnd("WBP_CommonButtonV2S1", DFCommonButtonOnly)
  self._wtEditBtn:Event("OnClicked", self.OnEditButtonClicked, self)
  self._wtDeleteBtn:Event("OnClicked", self.OnDeleteButtonClicked, self)
  self._wtSaveBtn:Event("OnClicked", self.OnSaveButtonClicked, self)
  self._wtApplyBtn:Event("OnClicked", self._OnApplyButtonClicked, self)
  self._wtHoverDetecter:Event("OnHovered", self._OnHoverSlot, self)
  self._wtHoverDetecter:Event("OnUnhovered", self._OnUnhoverSlot, self)
  self._wtSlotBtn = self:Wnd("DFButton_160", UIButton)
  self._wtSlotBtn:Event("OnClicked", self._OnGamepadApplyButtonClicked, self)
  self._wtApplyBtn:SetDisplayInputAction("ApplySettingSlot_Gamepad", true, nil, true)
  self._wtSaveBtn:SetDisplayInputAction("SaveToSettingSlot_Gamepad", true, nil, true)
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 43-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:OnShow]
SystemSettingHDCloudSett_truncated.OnShow = function(self)
  self._wtSaveBtn:SetKeyIconVisibility(false)
  self._wtApplyBtn:SetKeyIconVisibility(false)
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 48-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:_OnHoverSlot]
SystemSettingHDCloudSett_truncated.OnHoverSlot = function(self)
  self._wtDeleteKey:SelfHitTestInvisible()
  self._fHoverCallback(self, true)
  self._handleApply = not self._applied
  if not self._autoSave then
    self._wtSaveBtn:SetKeyIconVisibility(true)
  end
  if not self._applied then
    self._wtApplyBtn:SetKeyIconVisibility(true)
  end
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 62-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:_OnUnhoverSlot]
SystemSettingHDCloudSett_truncated.OnUnhoverSlot = function(self)
  self._wtDeleteKey:Collapsed()
  self._fHoverCallback(self, false)
  self._handleApply = false
  self._wtSaveBtn:SetKeyIconVisibility(false)
  self._wtApplyBtn:SetKeyIconVisibility(false)
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 71-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:OnEditButtonClicked]
SystemSettingHDCloudSett_truncated.OnEditButtonClicked = function(self)
  local cloudName = ""
  local commonSetting = Module.SystemSetting.Field:GetCloudCommonSetting() or {}
  local settingData = commonSetting[CloudSettingLogicHD._GetKeyForCommonSetting(self.index)]
  if settingData then
    cloudName = settingData.name
  end

  local function fOnNameConfirmed(newName)
    loginfo("[SystemSettingHDCloudSettingSlot.OnEditButtonClicked] newName", newName)
    if newName then
      self._wtName:SetText(CloudSettingLogicHD.GetDisplayNameFromCloudName(newName))
      CloudSettingLogicHD.SetName(self.index, newName)
    end
    self._fRequestRefocus()
  end

  CloudSettingLogicHD.CreateNameWindow(fOnNameConfirmed, nil, cloudName)
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 89-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:OnDeleteButtonClicked]
SystemSettingHDCloudSett_truncated.OnDeleteButtonClicked = function(self)
  local function OnConfirm()
    CloudSettingLogicHD.DeleteIndex(self.index)
    
    self._fRequestRefocus()
  end

  local function OnCancel()
    self._fRequestRefocus()
  end

  local str = string.format(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.ConfirmDelete, CloudSettingLogicHD.GetDisplayNameFromIndex(self.index))
  Module.CommonTips:ShowConfirmWindow(str, OnConfirm, OnCancel)
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 102-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:OnSaveButtonClicked]
SystemSettingHDCloudSett_truncated.OnSaveButtonClicked = function(self)
  if self._autoSave then
    return
  end

  local function OnConfirm()
    CloudSettingLogicHD.OverWrite(self.index)
    local str = string.format(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.SaveSuccess, CloudSettingLogicHD.GetDisplayNameFromIndex(self.index))
    Module.CommonTips:ShowSimpleTip(str)
    self._fRequestClose()
  end

  local function OnCancel()
    self._fRequestRefocus()
  end

  local str = string.format(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.ConfirmSave, CloudSettingLogicHD.GetDisplayNameFromIndex(self.index))
  Module.CommonTips:ShowConfirmWindow(str, OnConfirm, OnCancel)
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 119-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:_OnGamepadApplyButtonClicked]
SystemSettingHDCloudSett_truncated.OnGamepadApplyButtonClicked = function(self)
  if self._handleApply and WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad then
    self:_OnApplyButtonClicked()
  end
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 125-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:_OnApplyButtonClicked]
SystemSettingHDCloudSett_truncated.OnApplyButtonClicked = function(self)
  CloudSettingLogicHD.CheckAndSendSetting({
    CloudIds = Module.SystemSetting.Config.SimpleCloudSettingIDs,
    CrosshairIds = {}
  }, true, true, true, true)
  CloudSettingLogicHD.ApplyIndex(self.index)
  local str = string.format(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.ApplySuccess, CloudSettingLogicHD.GetDisplayNameFromIndex(self.index))
  Module.CommonTips:ShowSimpleTip(str)
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:_SetName]
SystemSettingHDCloudSett_truncated.SetName = function(self, Name)
  self._wtName:SetText(Name)
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 137-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:_SetDate]
SystemSettingHDCloudSett_truncated.SetDate = function(self, date)
  local dateString = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(date)
  dateString = string.gsub(dateString, "-", "/")
  self._wtDateTime:SetText(dateString)
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 143-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:_SetIsApplied]
SystemSettingHDCloudSett_truncated.SetIsApplied = function(self, bApplied)
  self._applied = bApplied
  self._wtApplyBtn:SetIsEnabled(not bApplied)
  local applyBtnText = bApplied and Module.SystemSetting.Config.Loc.HDSetting.ApplyingTxt or Module.SystemSetting.Config.Loc.HDSetting.ApplyTxt
  self._wtApplyBtn:SetMainTitle(applyBtnText)
  if bApplied then
    self._wtInUse:SelfHitTestInvisible()
    self._wtInUse2:SelfHitTestInvisible()
    self._wtApplyBtn:SetKeyIconVisibility(false)
  else
    self._wtInUse:Collapsed()
    self._wtInUse2:Collapsed()
  end
  self._autoSave = bApplied and (CloudSettingLogicHD.IsLocal(self.index) or CloudSettingLogicHD.GetAutoUploadState())
  self._wtSaveBtn:SetIsEnabled(not self._autoSave)
  local saveBtnText = self._autoSave and Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.CloudSettingAutoSaving or Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.CloudSettingSave
  self._wtSaveBtn:SetMainTitle(saveBtnText)
  if self._applied then
    self._handleApply = false
  end
  if self._autoSave then
    self._wtSaveBtn:SetKeyIconVisibility(false)
  end
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 171-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:SetIndex]
SystemSettingHDCloudSett_truncated.SetIndex = function(self, index)
  if not index then
    self:Collapsed()
    self.index = nil
    return
  end
  local commonSetting = Module.SystemSetting.Field:GetCloudCommonSetting()

  local function UpdateSlotDisplay(timestamp)
    local bApplied = CloudSettingLogicHD.GetAppliedCloudSettingIndex() == index
    self.index = index
    local settingData = commonSetting[CloudSettingLogicHD._GetKeyForCommonSetting(index)]
    if settingData then
      self:_SetName(CloudSettingLogicHD.GetDisplayNameFromCloudName(settingData.name))
    end
    self:SelfHitTestInvisible()
    self:_SetDate(timestamp)
    self:_SetIsApplied(bApplied)
  end

  if CloudSettingLogicHD.IsLocal(index) then
    UpdateSlotDisplay(CloudSettingLogicHD.GetLocalSlotTimeStamp())
  else
    local meta = Module.SystemSetting.Field:GetCloudSettingMeta()
    if meta and meta.Slots and commonSetting then
      for _, v in ipairs(meta.Slots) do
        if v.index == index then
          UpdateSlotDisplay(v.timestamp)
          break
        end
      end
    end
  end
end

-- Original source @SystemSettingHDCloudSettingSlot.lua, lines 206-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDCloudSett<truncated>][string:SetCallback]
SystemSettingHDCloudSett_truncated.SetCallback = function(self, fHoverCallback, fRequestRefocus, fRequestClose)
  self._fHoverCallback = fHoverCallback
  self._fRequestRefocus = fRequestRefocus
  self._fRequestClose = fRequestClose
end

return SystemSettingHDCloudSett_truncated
