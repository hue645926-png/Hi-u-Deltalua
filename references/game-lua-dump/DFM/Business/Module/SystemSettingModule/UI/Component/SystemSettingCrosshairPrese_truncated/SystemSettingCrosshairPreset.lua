-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairPrese<truncated>
-- Debug sources: @SystemSettingCrosshairPreset.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingCrosshairPrese_truncated = {}

-- Original source @SystemSettingCrosshairPreset.lua, lines 11-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairPrese<truncated>][string:BindWidgets]
SystemSettingCrosshairPrese_truncated.BindWidgets = function(self, preset)
  table.merge(self, {
    wtCrosshairPreset = preset,
    wtCrosshairPresetName = preset:Wnd("DFTextBlock_218", UITextBlock),
    wtCrosshairPresetLocalMark = preset:Wnd("DFBorder", UIWidgetBase),
    wtCrosshairPresetChangeNameImage = preset:Wnd("DFImage_303", UIWidgetBase),
    wtCrosshairPresetAutoSave = preset:Wnd("wtDFCommonCheckBoxWithText", UICheckBox),
    wtCrosshairPresetChangeNameBtn = preset:Wnd("DFButton_68", UIButton),
    wtCrosshairPresetManageBtn = preset:Wnd("WBP_CommonButtonV2S2", UIButton),
    wtCrosshairPresetSaveBtn = preset:Wnd("WBP_CommonButtonV2S1_147", UIButton),
    wtCrosshairPresetAutoSaveRoot = preset:Wnd("DFHorizontalBox_0", UIWidgetBase)
  })
end

-- Original source @SystemSettingCrosshairPreset.lua, lines 26-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairPrese<truncated>][string:UpdateDisplay]
SystemSettingCrosshairPrese_truncated.UpdateDisplay = function(self)
  local appliedIndex = CloudSettingCoreLogic.GetAppliedCloudSettingIndex(CrosshairSettingDefine)
  self:ShowLocalMark(CloudSettingCoreLogic.IsLocal(CrosshairSettingDefine, appliedIndex))
  local bAllowChangeName = false
  local bAllowSave = false
  if appliedIndex and 0 < appliedIndex and appliedIndex <= CrosshairSettingDefine.MaxSlotCount then
    local setting = CloudSettingCoreLogic.GetSettingBySlotIndex(CrosshairSettingDefine, appliedIndex)
    if setting then
      self:SetName(CloudSettingCoreLogic.GetDisplayNameFromCloudName(CrosshairSettingDefine, setting.name))
      bAllowChangeName = true
      local bAutoUpload = CloudSettingCoreLogic.GetAutoUploadState(CrosshairSettingDefine)
      if not CloudSettingCoreLogic.IsLocal(CrosshairSettingDefine, appliedIndex) and not bAutoUpload then
        bAllowSave = true
      end
      local saveBtnText = bAutoUpload and Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.CloudSettingAutoSaving or Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.CloudSettingSave
      self.wtCrosshairPresetSaveBtn:SetMainTitle(saveBtnText)
    else
      assert(false)
    end
    self.wtCrosshairPresetAutoSaveRoot:SelfHitTestInvisible()
    self.wtCrosshairPreset:BP_SetTextStyle(1)
  else
    self:SetName(Module.SystemSetting.Config.Loc.CrossHair.UnAppliedName)
    self.wtCrosshairPresetSaveBtn:SetMainTitle(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.CloudSettingSave)
    self.wtCrosshairPresetAutoSaveRoot:Collapsed()
    self.wtCrosshairPreset:BP_SetTextStyle(0)
    bAllowSave = true
  end
  self:SetAllowChangeName(bAllowChangeName)
  self:SetAllowSave(bAllowSave)
end

-- Original source @SystemSettingCrosshairPreset.lua, lines 60-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairPrese<truncated>][string:ShowLocalMark]
SystemSettingCrosshairPrese_truncated.ShowLocalMark = function(self, bShow)
  if bShow then
    self.wtCrosshairPresetLocalMark:SelfHitTestInvisible()
  else
    self.wtCrosshairPresetLocalMark:Collapsed()
  end
  self.wtCrosshairPresetAutoSave:SetIsEnabled(not bShow)
  local bAutoUpload = CloudSettingCoreLogic.GetAutoUploadState(CrosshairSettingDefine)
  self.wtCrosshairPresetAutoSave:SetIsChecked(bAutoUpload)
end

-- Original source @SystemSettingCrosshairPreset.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairPrese<truncated>][string:SetName]
SystemSettingCrosshairPrese_truncated.SetName = function(self, name)
  self.wtCrosshairPresetName:SetText(name)
end

-- Original source @SystemSettingCrosshairPreset.lua, lines 75-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairPrese<truncated>][string:SetAllowChangeName]
SystemSettingCrosshairPrese_truncated.SetAllowChangeName = function(self, bAllow)
  if bAllow then
    self.wtCrosshairPresetChangeNameImage:SelfHitTestInvisible()
  else
    self.wtCrosshairPresetChangeNameImage:Collapsed()
  end
end

-- Original source @SystemSettingCrosshairPreset.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairPrese<truncated>][string:SetAllowSave]
SystemSettingCrosshairPrese_truncated.SetAllowSave = function(self, bAllow)
  self.wtCrosshairPresetSaveBtn:SetIsEnabled(bAllow)
end

-- Original source @SystemSettingCrosshairPreset.lua, lines 87-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairPrese<truncated>][string:OnAutoSaveChanged]
SystemSettingCrosshairPrese_truncated.OnAutoSaveChanged = function(self, isBool)
  CloudSettingCoreLogic.SetAutoUploadState(CrosshairSettingDefine, isBool)
  self:UpdateDisplay()
end

-- Original source @SystemSettingCrosshairPreset.lua, lines 92-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairPrese<truncated>][string:OnChangeNameBtnClicked]
SystemSettingCrosshairPrese_truncated.OnChangeNameBtnClicked = function(self)
  if not self.wtCrosshairPresetChangeNameImage:IsVisible() then
    return
  end
  local appliedIndex = CloudSettingCoreLogic.GetAppliedCloudSettingIndex(CrosshairSettingDefine)
  if appliedIndex and 0 < appliedIndex and appliedIndex <= CrosshairSettingDefine.MaxSlotCount then
    local cloudName = ""
    local settingData = CloudSettingCoreLogic.GetSettingBySlotIndex(CrosshairSettingDefine, appliedIndex)
    if settingData then
      cloudName = settingData.name
    end
    
    local function fOnNameConfirmed(newName)
      loginfo("[SystemSettingCrosshairPreset.OnChangeNameBtnClicked] newName", newName)
      if newName then
        self:SetName(CloudSettingCoreLogic.GetDisplayNameFromCloudName(CrosshairSettingDefine, cloudName))
        CloudSettingCoreLogic.SetName(CrosshairSettingDefine, appliedIndex, newName)
        CrosshairSettingDefine.OnSlotChanged()
      end
    end
    
    CloudSettingCoreLogic.CreateNameWindow(CrosshairSettingDefine, fOnNameConfirmed, nil, cloudName, UIName2ID.SystemSettingCrosshairChangeName)
  end
end

-- Original source @SystemSettingCrosshairPreset.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairPrese<truncated>][string:OnManageBtnClicked]
SystemSettingCrosshairPrese_truncated.OnManageBtnClicked = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingCrosshairManageWindow)
end

-- Original source @SystemSettingCrosshairPreset.lua, lines 120-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairPrese<truncated>][string:OnSaveBtnClicked]
SystemSettingCrosshairPrese_truncated.OnSaveBtnClicked = function(self)
  local appliedIndex = CloudSettingCoreLogic.GetAppliedCloudSettingIndex(CrosshairSettingDefine)
  if appliedIndex and 0 < appliedIndex and appliedIndex <= CrosshairSettingDefine.CloudSlotCount and CloudSettingCoreLogic.GetAutoUploadState(CrosshairSettingDefine) then
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingCrosshairSaveWindow)
end

-- Original source @SystemSettingCrosshairPreset.lua, lines 129-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairPrese<truncated>][string:OnSlotChanged]
SystemSettingCrosshairPrese_truncated.OnSlotChanged = function(self)
  local appliedIndex = CloudSettingCoreLogic.GetAppliedCloudSettingIndex(CrosshairSettingDefine)
  if appliedIndex and 0 < appliedIndex and appliedIndex <= CrosshairSettingDefine.CloudSlotCount and CloudSettingCoreLogic.GetAutoUploadState(CrosshairSettingDefine) then
    self.wtCrosshairPresetSaveBtn:Collapsed()
  else
    self.wtCrosshairPresetSaveBtn:SelfHitTestInvisible()
  end
end

return SystemSettingCrosshairPrese_truncated
