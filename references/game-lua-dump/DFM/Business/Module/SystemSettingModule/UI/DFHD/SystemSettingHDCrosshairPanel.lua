-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDCrosshairPanel
-- Debug sources: @SystemSettingHDCrosshairPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDCrosshairPanel = {}

-- Original source @SystemSettingHDCrosshairPanel.lua, lines 20-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDCrosshairPanel][string:Ctor]
SystemSettingHDCrosshairPanel.Ctor = function(self)
  self:BindEventPreset()
  self._wtCrosshairColor = self:Wnd("WBP_SetUpComponent_MultipleChoiceColor", SystemSettingHDDropDownItem)
  self._wtCrosshairColor:SetColorTableName("ColorCrosshair")
  self._wtUseCrosshair = self:Wnd("WBP_SetUpComponent_MultipleChoice", UIWidgetBase)
  self:AddLuaEvent(self._wtUseCrosshair.evtOnOptionChanged, self._OnUseCrosshair, self)
  self._wtDetail = self:Wnd("wtDetail", UIWidgetBase)
  self._wtOuterLength = self:Wnd("WBP_SetUpComponent_SplitBtn", UIWidgetBase)
  self._wtOuterThickness = self:Wnd("WBP_SetUpComponent_SplitBtn_1", UIWidgetBase)
  self._wtOuterSpace = self:Wnd("WBP_SetUpComponent_SplitBtn_2", UIWidgetBase)
  self._wtOuterOpacity = self:Wnd("WBP_SetUpComponent_SplitBtn_3", UIWidgetBase)
end

-- Original source @SystemSettingHDCrosshairPanel.lua, lines 36-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDCrosshairPanel][string:OnShowBegin]
SystemSettingHDCrosshairPanel.OnShowBegin = function(self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtCloudCrossHairSettingSlotStateChanged, self._UpdateDisplay, self)
  self:_UpdateDisplay()
  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.GamePlaySetting and not IsConsole() then
    local list = {
      {
        actionName = "Setting_Confirm_Gamepad",
        func = nil,
        caller = nil,
        bUIOnly = true
      },
      {
        actionName = "Reset",
        func = self._OnReset,
        caller = self
      }
    }
    local globolList = Module.SystemSetting.Field:GetGlobalSummaryList()
    for _, item in ipairs(globolList) do
      if not string.starts_with(item.actionName, "SettingManage") then
        table.insert(list, item)
      end
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList(list, false)
  end
  if IsConsole() and IsConsole() and self._wtSetUpComponent_ListTitle_Crossplay and self._wtSetUpComponent_Crossplay_Type then
    self:_UpdateCrossplayItemEnabled()
  end
end

-- Original source @SystemSettingHDCrosshairPanel.lua, lines 75-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDCrosshairPanel][string:_OnReset]
SystemSettingHDCrosshairPanel.OnReset = function(self)
  local function fReset()
    SettingLogicHD.ResetCurrentSettings()
    
    self:_OnUseCrosshair(_crosshairSetting.bUseCustomCrossHair and 1 or 0)
  end

  local resetInputTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetCrosshairTxt
  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt
  Module.CommonTips:ShowConfirmWindow(resetInputTxt, CreateCallBack(fReset, self), nil, cancelTxt, confirmTxt)
end

-- Original source @SystemSettingHDCrosshairPanel.lua, lines 87-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDCrosshairPanel][string:OnHideBegin]
SystemSettingHDCrosshairPanel.OnHideBegin = function(self)
  self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtCloudCrossHairSettingSlotStateChanged, self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

-- Original source @SystemSettingHDCrosshairPanel.lua, lines 94-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDCrosshairPanel][string:BindEventPreset]
SystemSettingHDCrosshairPanel.BindEventPreset = function(self)
  local preset = self:Wnd("WBP_SetUpComponent_CrosshairPreset_183", UIWidgetBase)
  SystemSettingCrosshairPreset:BindWidgets(preset)
  self:_OnAutoSaveChanged(CloudSettingCoreLogic.GetAutoUploadState(CrosshairSettingDefine))
  SystemSettingCrosshairPreset.wtCrosshairPresetAutoSave:Event("OnCheckStateChanged", self._OnAutoSaveChanged, self)
  SystemSettingCrosshairPreset.wtCrosshairPresetChangeNameBtn:Event("OnClicked", self._OnChangeNameBtnClicked, self)
  SystemSettingCrosshairPreset.wtCrosshairPresetManageBtn:Event("OnClicked", self._OnManageBtnClicked, self)
  SystemSettingCrosshairPreset.wtCrosshairPresetSaveBtn:Event("OnClicked", self._OnSaveBtnClicked, self)
end

-- Original source @SystemSettingHDCrosshairPanel.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDCrosshairPanel][string:_OnAutoSaveChanged]
SystemSettingHDCrosshairPanel.OnAutoSaveChanged = function(self, bChecked)
  SystemSettingCrosshairPreset:OnAutoSaveChanged(bChecked)
end

-- Original source @SystemSettingHDCrosshairPanel.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDCrosshairPanel][string:_OnChangeNameBtnClicked]
SystemSettingHDCrosshairPanel.OnChangeNameBtnClicked = function(self)
  SystemSettingCrosshairPreset:OnChangeNameBtnClicked()
end

-- Original source @SystemSettingHDCrosshairPanel.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDCrosshairPanel][string:_OnManageBtnClicked]
SystemSettingHDCrosshairPanel.OnManageBtnClicked = function(self)
  SystemSettingCrosshairPreset:OnManageBtnClicked()
end

-- Original source @SystemSettingHDCrosshairPanel.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDCrosshairPanel][string:_OnSaveBtnClicked]
SystemSettingHDCrosshairPanel.OnSaveBtnClicked = function(self)
  SystemSettingCrosshairPreset:OnSaveBtnClicked()
end

-- Original source @SystemSettingHDCrosshairPanel.lua, lines 121-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDCrosshairPanel][string:_OnUseCrosshair]
SystemSettingHDCrosshairPanel.OnUseCrosshair = function(self, index)
  local bUseCrosshair = index ~= 0
  if bUseCrosshair then
    self._wtDetail:SelfHitTestInvisible()
  else
    self._wtDetail:Collapsed()
  end
end

-- Original source @SystemSettingHDCrosshairPanel.lua, lines 130-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDCrosshairPanel][string:_UpdateDisplay]
SystemSettingHDCrosshairPanel.UpdateDisplay = function(self)
  SystemSettingCrosshairPreset:UpdateDisplay()
  self:_OnUseCrosshair(GameSettingLogicHD.GetUseCustomCrossHair())
  local crosshairShape = _crosshairSetting.CustomCrossHairCategory
  if crosshairShape == ECrosshairShape.Point then
    self._wtOuterLength:Collapsed()
    self._wtOuterThickness:Collapsed()
    self._wtOuterSpace:Collapsed()
    self._wtOuterOpacity:Collapsed()
  elseif crosshairShape == ECrosshairShape.Cycle then
    self._wtOuterLength:SelfHitTestInvisible()
    self._wtOuterThickness:SelfHitTestInvisible()
    self._wtOuterSpace:Collapsed()
    self._wtOuterOpacity:SelfHitTestInvisible()
  else
    self._wtOuterLength:SelfHitTestInvisible()
    self._wtOuterThickness:SelfHitTestInvisible()
    self._wtOuterSpace:SelfHitTestInvisible()
    self._wtOuterOpacity:SelfHitTestInvisible()
  end
end

return SystemSettingHDCrosshairPanel
