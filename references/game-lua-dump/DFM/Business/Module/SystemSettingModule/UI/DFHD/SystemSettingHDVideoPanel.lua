-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel
-- Debug sources: @SystemSettingHDVideoPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDVideoPanel = {}

-- Original source @SystemSettingHDVideoPanel.lua, lines 23-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:Ctor]
SystemSettingHDVideoPanel.Ctor = function(self)
  self:_BindWidget()
  self:_InitBtnDisplayAction()
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 43-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_BindWidget]
SystemSettingHDVideoPanel.BindWidget = function(self)
  self._wtBtnUndo = self:Wnd("wtCommonButtonV1S2", UIWidgetBase)
  self._InnerBtnUndo = self._wtBtnUndo:Wnd("DFCommonButton", UIWidgetBase)
  self._wtBtnApply = self:Wnd("wtCommonButtonV1S1", UIWidgetBase)
  self._wtInnerBtnApply = self._wtBtnApply:Wnd("DFCommonButton", UIWidgetBase)
  self._wtDescRootPanel = self:Wnd("DescRootPanel", UILightWidget)
  self._wtItemPanel = self:Wnd("wtItemPanel", UILightWidget)
  self._wtRayTracingPanel = self:Wnd("_wtRayTracingPanel", UILightWidget)
  self._wtItemLowMemoryMode = self:Wnd("_wtItemLowMemoryMode", UIWidgetBase)
  local _wtItemGraphicsPreset = self:Wnd("_wtItemGraphicsPreset", UIWidgetBase)
  local _innerDropdown = _wtItemGraphicsPreset:Wnd("WBP_DFTabGroupDroDownBox_Pc", UIWidgetBase)
  local _innerSizeBox = _innerDropdown:Wnd("DFSizeBox_1", UILightWidget)
  _innerSizeBox:SetMaxDesiredHeight(780)
  self._wtItemSuperResolutionMethod = self:Wnd("_wtItemSuperResolutionMethod", UIWidgetBase)
  self._wtItemGraphicsPreset = self:Wnd("_wtItemGraphicsPreset", UIWidgetBase)
  self._wtItemSuperResolutionQualityDLSS = self:Wnd("_wtItemSuperResolutionQualityDLSS", UIWidgetBase)
  self._wtItemSuperResolutionQualityTSR = self:Wnd("_wtItemSuperResolutionQualityTSR", UIWidgetBase)
  self._wtItemSuperResolutionQualityFSR2 = self:Wnd("_wtItemSuperResolutionQualityFSR2", UIWidgetBase)
  self._wtItemSuperResolutionQualityFSR3 = self:Wnd("_wtItemSuperResolutionQualityFSR3", UIWidgetBase)
  self._wtItemSuperResolutionQualityXESS = self:Wnd("_wtItemSuperResolutionQualityXESS", UIWidgetBase)
  self._wtItemRTXEnabled = self:Wnd("_wtItemRTXEnabled", UIWidgetBase)
  self._wtItemScopeUseRT = self:Wnd("_wtItemScopeUseRT", UIWidgetBase)
  self._wtItemDLSSReflexMode = self:Wnd("_wtItemDLSSReflexMode", UIWidgetBase)
  self._wtFastSync = self:Wnd("WBP_SetUpComponent_FastSync", UIWidgetBase)
  if not UHardwareParamHelper.HasNVIDIADevice() then
    self._wtItemDLSSReflexMode:Collapsed()
    self._wtFastSync:Collapsed()
  end
  self._wtVRamRoot = self:Wnd("_wtVRamRoot", UILightWidget)
  self._wtItemPerfMode_Console = self:Wnd("_wtItemPerfMode_Console", UIWidgetBase)
  if not IsConsole() and self._wtItemPerfMode_Console ~= nil then
    self._wtItemPerfMode_Console:Collapsed()
  end
  self._wtItemFSR3FrameGeneration = self:Wnd("_wtItemFSR3FrameGeneration", UIWidgetBase)
  self._wtItemFSR3FrameGeneration:Collapsed()
  self._wtItemDLSSFrameGeneration = self:Wnd("_wtItemDLSSFrameGeneration", UIWidgetBase)
  self._wtItemDLSSReflexMode = self:Wnd("_wtItemDLSSReflexMode", UIWidgetBase)
  self._wtItemXESSFrameGeneration = self:Wnd("_wtItemXESSFrameGeneration", UIWidgetBase)
  self._wtItemXELL = self:Wnd("_wtItemXELL", UIWidgetBase)
  if IsConsole() then
    local showSettingList = {}
    table.append(showSettingList, ConsoleShowSettingList)
    table.append(showSettingList, ConsoleShowTitleList)
    if self._wtItemPanel then
      for i, widget in ipairs(self._wtItemPanel:GetAllChildren()) do
        if widget then
          widget:Collapsed()
        end
      end
    end
    for i, widgetName in ipairs(showSettingList) do
      local showWidget = self:Wnd(widgetName, UIWidgetBase)
      if showWidget and showWidget.SetVisibility then
        showWidget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      end
      if showWidget.BpEnableNumInput ~= nil then
        showWidget:SetCppValue("BpEnableNumInput", false)
      end
    end
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 123-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_BindBtnEvent]
SystemSettingHDVideoPanel.BindBtnEvent = function(self)
  self._InnerBtnUndo:SetIsEnabledStyle(false)
  self._InnerBtnUndo:Event("OnClicked", self._OnUndo, self)
  self._wtInnerBtnApply:Event("OnClicked", self._OnApply, self)
  self._wtInnerBtnApply:SetIsEnabledStyle(false)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtPendingSettingChangedHD, self._OnPendingSettingChanged, self)
  self:AddLuaEvent(self._wtItemGraphicsPreset.evtOnApplyRecommand, self._InitSuperResolutionQualityItem, self)
  self:AddLuaEvent(self._wtItemRTXEnabled.evtOnStateChanged, self._OnRayTracingStateChanged, self)
  self:AddLuaEvent(self._wtItemScopeUseRT.evtOnStateChanged, self._OnScopeUseRTStateChanged, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSettingBrightnessHideHD, self._RegisterNavGroup, self)
  if not IsConsole() then
    self:AddLuaEvent(self._wtItemSuperResolutionMethod.evtOnMethodChanged, self._OnSuperResolutionMethodChanged, self)
    self:AddLuaEvent(self._wtItemFSR3FrameGeneration.evtOnStateChanged, self._OnFSR3FrameGenerationChanged, self)
    self:AddLuaEvent(self._wtItemDLSSFrameGeneration.evtOnStateChanged, self._OnDLSSFrameGenerationChanged, self)
    self:AddLuaEvent(self._wtItemDLSSReflexMode.evtOnOptionChanged, self._OnDLSSReflexModeChanged, self)
    self:AddLuaEvent(self._wtItemXESSFrameGeneration.evtOnStateChanged, self._OnXESSFrameGenerationChanged, self)
    self:AddLuaEvent(self._wtItemXELL.evtOnStateChanged, self._OnXELLChanged, self)
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 153-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnPendingSettingChanged]
SystemSettingHDVideoPanel.OnPendingSettingChanged = function(self)
  if CommonSettingLogicHD.AnyPendingSetting() then
    self._InnerBtnUndo:SetIsEnabledStyle(true)
    self._wtInnerBtnApply:SetIsEnabledStyle(true)
    self:_InitShortCuts()
  else
    self._InnerBtnUndo:SetIsEnabledStyle(false)
    self._wtInnerBtnApply:SetIsEnabledStyle(false)
    self:_RemoveShortCusts()
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 170-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnSuperResolutionMethodChanged]
SystemSettingHDVideoPanel.OnSuperResolutionMethodChanged = function(self, method, bInit)
  if IsConsole() then
    return
  end
  if not bInit then
    if method ~= DFHD_SUPERRES_VALUE.DLSS then
      CommonSettingLogicHD.SetDataByID("DLSSFrameGeneration", false)
      CommonSettingLogicHD.SetDataByID("NVIDIAReflexMode", 0)
      self._wtItemDLSSFrameGeneration:ReloadSetting()
      self._wtItemDLSSReflexMode:ReloadSetting()
    end
    if method ~= DFHD_SUPERRES_VALUE.FSR3 then
      CommonSettingLogicHD.SetDataByID("FSR3FrameGeneration", false)
      self._wtItemFSR3FrameGeneration:ReloadSetting()
    end
  end
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  for _, id in ipairs(VideoSettingLogicHD.AllDynamicSuperResItems) do
    local item = curItems[id]
    if item then
      item:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  local visibleIds = VideoSettingLogicHD.SuperResVisibleMap[method]
  if visibleIds then
    for _, id in ipairs(visibleIds) do
      local item = curItems[id]
      if item then
        item:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      end
    end
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 210-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_InitSuperResolutionQualityItem]
SystemSettingHDVideoPanel.InitSuperResolutionQualityItem = function(self)
  local method = CommonSettingLogicHD.GetDataByID(self._wtItemSuperResolutionMethod.ID)
  self:_OnSuperResolutionMethodChanged(method, true)
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 215-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnUndo]
SystemSettingHDVideoPanel.OnUndo = function(self)
  CommonSettingLogicHD.ClearPendingSettings()
  self:_InitSuperResolutionQualityItem()
  VRamSettingLogicHD.ResetVRamUsage()
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 221-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_InnerApply]
SystemSettingHDVideoPanel.InnerApply = function(self)
  CommonSettingLogicHD.ApplyPendingSettings()
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.Shadow.ScrollingCSMC.ForceGlobalRefresh")
  UClientVideoSettingHD.GCAfterSeveralFrames(GetGameInstance(), 2)
  VideoSettingLogicHD.RecordRealViewportResolution(true)
  VRamSettingLogicHD.InitVRamUsage()
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 233-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnApply]
SystemSettingHDVideoPanel.OnApply = function(self)
  VideoSettingLogicHD.StartConfirmDisplayModes()
  VideoSettingLogicHD.ApplyPendingSettings()
  VideoSettingLogicHD.EndConfirmDisplayModes()
  local PerfGearPipeline = import("PerfGearPipeline")
  if PerfGearPipeline then
    local perfGearPipeline = PerfGearPipeline.Get()
    if perfGearPipeline then
      perfGearPipeline:SetQualityLevel(perfGearPipeline:GetQualityLevel())
    end
  end
  if UDFMCrashSight then
    UDFMCrashSight.ReportFrameGen()
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 255-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:OnOpen]
SystemSettingHDVideoPanel.OnOpen = function(self)
  self:_InitSuperResolutionQualityItem()
  local systemInfo = UVideoSettingHelper.GetSystemInfoHD()
  if not systemInfo.bIntegratedGPU and not IsConsole() then
    self._vramPanel = Facade.UIManager:AddSubUI(self, UIName2ID.SystemSettingHDVRamPanel, self._wtVRamRoot, nil)
  end
  self:_BindBtnEvent()
  if UClientSettingHelperHD.IsEditor() then
    if not VideoSettingLogicHD.IsRayTracingSupported() then
      self._wtRayTracingPanel:Collapsed()
    end
  elseif not VideoSettingLogicHD.IsRayTracingSupported() or not VideoSettingLogicHD.IsInRayTracingWhitelist() then
    self._wtRayTracingPanel:Collapsed()
  end
  if not VideoSettingLogicHD.IsLowMemoryModeSupported() then
    self._wtItemLowMemoryMode:Collapsed()
  end
  local countToContinue = CommonSettingLogicHD.RefreshItemUIBackground(self._wtItemPanel)
  CommonSettingLogicHD.RefreshItemUIBackground(self._wtRayTracingPanel, countToContinue)
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 287-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:OnShow]
SystemSettingHDVideoPanel.OnShow = function(self)
  local CloudSettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD")

  local function OnCancel()
    CloudSettingLogicHD.CheckUnsave()
  end

  local function CheckVideoSettingBeforeBack()
    if CommonSettingLogicHD.AnyPendingSetting() then
      local function OnConfirm()
        CommonSettingLogicHD.ApplyPendingSettings()
        
        UClientVideoSettingHD.GCAfterSeveralFrames(GetGameInstance(), 2)
        CloudSettingLogicHD.CheckUnsave()
      end
      
      VideoSettingLogicHD.ConfirmVideoSettingsBeforeLeave(OnConfirm, OnCancel, self)
    else
      OnCancel()
    end
  end

  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.VideoSetting then
    Module.SystemSetting.Field:SetDescRootPanelHD(self._wtDescRootPanel)
    Module.SystemSetting.Field:SetCurrentSettingPanelHD(self)
  end
  Module.CommonBar:BindBackHandler(CheckVideoSettingBeforeBack, self)
  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.VideoSetting then
    if not IsConsole() then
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
        },
        {
          actionName = "RecompilePSO",
          func = self._OnRecompilePSO,
          caller = self
        }
      }
      local globalList = Module.SystemSetting.Field:GetGlobalSummaryList()
      for _, v in ipairs(globalList) do
        table.insert(list, v)
      end
      Module.CommonBar:SetBottomBarTempInputSummaryList(list, false)
    else
      Module.CommonBar:SetBottomBarTempInputSummaryList({
        {
          actionName = "Setting_Confirm_Gamepad",
          func = nil,
          caller = nil,
          bUIOnly = true
        }
      }, false)
    end
    self:_RegisterNavGroup()
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 353-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:OnHideBegin]
SystemSettingHDVideoPanel.OnHideBegin = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  self:_RemoveNavGroup()
  self:_RemoveShortCusts()
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 361-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:OnHide]
SystemSettingHDVideoPanel.OnHide = function(self)
  Module.CommonBar:BindBackHandler(nil, nil)
  CommonSettingLogicHD.RemoveDesc()
  Module.SystemSetting.Field:SetDescRootPanelHD(nil)
  Module.SystemSetting.Field:SetCurrentSettingPanelHD(nil)
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 368-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnReset]
SystemSettingHDVideoPanel.OnReset = function(self)
  local function fReset()
    SettingLogicHD.ResetCurrentSettings()
    
    SettingLogicHD.ApplyRecommandGraphicsQulitySetting(false)
    self:_InitSuperResolutionQualityItem()
  end

  local resetInputTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetVideoTxt
  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt
  Module.CommonTips:ShowConfirmWindow(resetInputTxt, CreateCallBack(fReset, self), nil, cancelTxt, confirmTxt)
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 380-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnRecompilePSO]
SystemSettingHDVideoPanel.OnRecompilePSO = function(self)
  local function _doRecompile()
    local ItemPSO = {
      section = "FirstLaunchSetting",
      
      key = "PSODone",
      ini = "UserSystemSettingHD"
    }
    local default_build_version = "0.0.0.0"
    UGPGConfigUtils.SetString(ItemPSO.section, ItemPSO.key, default_build_version, ItemPSO.ini)
  end

  local contentTxt = Module.SystemSetting.Config.Loc.HDSetting.RecompilePSOTxt
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.RecompilePSOConfirmTxt
  Module.CommonTips:ShowConfirmWindowWithSingleBtn(contentTxt, CreateCallBack(_doRecompile, self), confirmTxt)
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 399-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:OnClose]
SystemSettingHDVideoPanel.OnClose = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtVRamRoot)
  Facade.UIManager:ClearSubUIByParent(self, self._wtVRamRoot)
  self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtSettingBrightnessHideHD)
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 407-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnRayTracingStateChanged]
SystemSettingHDVideoPanel.OnRayTracingStateChanged = function(self, bEnable)
  if bEnable then
    local tipText = Module.SystemSetting.Config.Loc.HDSetting.RayTracingRebootTxt
    local confirmText = Module.SystemSetting.Config.Loc.HDSetting.RayTracingRebootConfirmTxt
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(tipText, nil, confirmText)
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 415-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnScopeUseRTStateChanged]
SystemSettingHDVideoPanel.OnScopeUseRTStateChanged = function(self, bEnable)
  if bEnable then
    local tipText = Module.SystemSetting.Config.Loc.HDSetting.ScopeUseRTTxt
    local confirmText = Module.SystemSetting.Config.Loc.HDSetting.ScopeUseRTConfirmTxt
    local cancelTex = Module.SystemSetting.Config.Loc.HDSetting.ScopeUseRTCancelTxt
    
    local function onCancel()
      CommonSettingLogicHD.SetDataByID("bScopeUseRT", false)
      local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
      local item = curItems.bScopeUseRT
      if not hasdestroy(item) then
        item:ReloadSetting()
      end
    end
    
    Module.CommonTips:ShowConfirmWindowWithNotice(tipText, nil, nil, onCancel, cancelTex, confirmText)
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 438-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_FrameGenAndLLCheck]
SystemSettingHDVideoPanel.FrameGenAndLLCheck = function(self, inType)
  if inType ~= EFrameGenAndLLType.Nvidia then
    CommonSettingLogicHD.SetDataByID("DLSSFrameGeneration", false)
    CommonSettingLogicHD.SetDataByID("NVIDIAReflexMode", 0)
    self._wtItemDLSSFrameGeneration:ReloadSetting()
    self._wtItemDLSSReflexMode:ReloadSetting()
  end
  if inType ~= EFrameGenAndLLType.Intel then
    CommonSettingLogicHD.SetDataByID("XESSFrameGeneration", false)
    CommonSettingLogicHD.SetDataByID("XELL", false)
    self._wtItemXESSFrameGeneration:ReloadSetting()
    self._wtItemXELL:ReloadSetting()
  end
  if inType ~= EFrameGenAndLLType.AMD then
    CommonSettingLogicHD.SetDataByID("FSR3FrameGeneration", false)
    self._wtItemFSR3FrameGeneration:ReloadSetting()
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 459-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnFrameGenerationChanged]
SystemSettingHDVideoPanel.OnFrameGenerationChanged = function(self, bEnalbe)
  local tipText = Module.SystemSetting.Config.Loc.HDSetting.GenericRebootTxt
  local confirmText = Module.SystemSetting.Config.Loc.HDSetting.GenericRebootConfirmTxt
  Module.CommonTips:ShowConfirmWindowWithSingleBtn(tipText, nil, confirmText)
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 467-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnFSR3FrameGenerationChanged]
SystemSettingHDVideoPanel.OnFSR3FrameGenerationChanged = function(self, bEnable)
  if bEnable then
    self:_OnFrameGenerationChanged(bEnalbe)
    self:_FrameGenAndLLCheck(EFrameGenAndLLType.AMD)
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 474-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnDLSSFrameGenerationChanged]
SystemSettingHDVideoPanel.OnDLSSFrameGenerationChanged = function(self, bEnable)
  if bEnable then
    self:_OnFrameGenerationChanged(bEnalbe)
    self:_FrameGenAndLLCheck(EFrameGenAndLLType.Nvidia)
    if CommonSettingLogicHD.GetDataByID("NVIDIAReflexMode") == 0 then
      CommonSettingLogicHD.SetDataByID("NVIDIAReflexMode", 1)
      self._wtItemDLSSReflexMode:ReloadSetting()
    end
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 486-490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnDLSSReflexModeChanged]
SystemSettingHDVideoPanel.OnDLSSReflexModeChanged = function(self, Index)
  if 0 < Index then
    self:_FrameGenAndLLCheck(EFrameGenAndLLType.Nvidia)
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 492-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnXESSFrameGenerationChanged]
SystemSettingHDVideoPanel.OnXESSFrameGenerationChanged = function(self, bEnable)
  if bEnable then
    CommonSettingLogicHD.SetDataByID("XELL", true)
    self._wtItemXELL:ReloadSetting()
    self:_OnFrameGenerationChanged(bEnalbe)
    self:_FrameGenAndLLCheck(EFrameGenAndLLType.Intel)
  elseif not VideoSettingLogicHD._IsXELLAdjustable() then
    CommonSettingLogicHD.SetDataByID("XELL", false)
    self._wtItemXELL:ReloadSetting()
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 506-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_OnXELLChanged]
SystemSettingHDVideoPanel.OnXELLChanged = function(self, bEnable)
  if bEnable then
    self:_FrameGenAndLLCheck(EFrameGenAndLLType.Intel)
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 513-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_RegisterNavGroup]
SystemSettingHDVideoPanel.RegisterNavGroup = function(self)
  local wtScrollBox = self:Wnd("ScrollBox_206", UIWidgetBase)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(wtScrollBox, self, "Grid1D")
  end
  if self._NavGroup then
    if not IsConsole() then
      self._NavGroup:AddNavWidgetToArray(wtScrollBox)
    else
      local NavWidgetTable = {}
      for i, v in ipairs(ConsoleShowSettingList) do
        self:_AddSelfWidgetToNavWidgetByName(v, NavWidgetTable)
      end
      for index, value in ipairs(NavWidgetTable) do
        self._NavGroup:AddNavWidgetToArray(NavWidgetTable[index])
      end
    end
    self._NavGroup:SetScrollRecipient(wtScrollBox)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 540-545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_RemoveNavGroup]
SystemSettingHDVideoPanel.RemoveNavGroup = function(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 547-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_InitBtnDisplayAction]
SystemSettingHDVideoPanel.InitBtnDisplayAction = function(self)
  if self._wtBtnApply then
    self._wtBtnApply:SetDisplayInputAction("Common_ButtonLeft", true, nil, true)
  end
  if self._wtBtnUndo then
    self._wtBtnUndo:SetDisplayInputAction("Common_ButtonTop", true, nil, true)
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 557-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_InitShortCuts]
SystemSettingHDVideoPanel.InitShortCuts = function(self)
  if not self._shortCut_Apply then
    self._shortCut_Apply = self:AddInputActionBinding("Common_ButtonLeft", EInputEvent.IE_Pressed, self._OnApply, self, EDisplayInputActionPriority.UI_Stack)
  end
  if not self._shortCut_Undo then
    self._shortCut_Undo = self:AddInputActionBinding("Common_ButtonTop", EInputEvent.IE_Pressed, self._OnUndo, self, EDisplayInputActionPriority.UI_Stack)
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 581-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_RemoveShortCusts]
SystemSettingHDVideoPanel.RemoveShortCusts = function(self)
  if self._shortCut_Apply then
    self:RemoveInputActionBinding(self._shortCut_Apply)
    self._shortCut_Apply = nil
  end
  if self._shortCut_Undo then
    self:RemoveInputActionBinding(self._shortCut_Undo)
    self._shortCut_Undo = nil
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 594-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_AddSelfWidgetToNavWidgetByName]
SystemSettingHDVideoPanel.AddSelfWidgetToNavWidgetByName = function(self, WidgetName, NavWidgetTable)
  if WidgetName then
    local targetWidget = self:Wnd(WidgetName, UIWidgetBase)
    if targetWidget then
      table.insert(NavWidgetTable, targetWidget)
    end
  end
end

-- Original source @SystemSettingHDVideoPanel.lua, lines 605-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVideoPanel][string:_AddSliderWidgetToNavWidgetByName]
SystemSettingHDVideoPanel.AddSliderWidgetToNavWidgetByName = function(self, WidgetName, NavWidgetTable)
  if WidgetName then
    local targetWidget = self:Wnd(WidgetName, UIWidgetBase)
    if targetWidget then
      local Slider = targetWidget:Wnd("Slider", UIWidgetBase)
      if Slider then
        local subSlider = Slider:Wnd("Slider_167", UIWidgetBase)
        if subSlider then
          table.insert(NavWidgetTable, subSlider)
        end
      end
    end
  end
end

return SystemSettingHDVideoPanel
