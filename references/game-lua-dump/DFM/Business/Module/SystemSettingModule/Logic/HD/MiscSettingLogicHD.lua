-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.MiscSettingLogicHD
-- Debug sources: @MiscSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MiscSettingLogicHD = {}

-- Original source @MiscSettingLogicHD.lua, lines 17-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.MiscSettingLogicHD][string:Uninit].<upvalue:StopOverheatCheck>
MiscSettingLogicHD.Uninit = function()
  if _OverheatCheckTimer then
    _OverheatCheckTimer:Stop()
    _OverheatCheckTimer = nil
  end
end

-- Original source @MiscSettingLogicHD.lua, lines 24-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.MiscSettingLogicHD][string:Init].<upvalue:StartOverheatCheck>.<upvalue:DoOverheatCheck>.<upvalue:IsOverheated>
MiscSettingLogicHD.Init = function()
  local tempInfo = UVideoSettingHelper.GetDeviceTempInfo()
  return tempInfo.GPUTemp > tempInfo.MaxGPUTemp
end

-- Original source @MiscSettingLogicHD.lua, lines 31-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.MiscSettingLogicHD][string:Init].<upvalue:StartOverheatCheck>.<upvalue:DoOverheatCheck>.<upvalue:ShowOverhearWarning>
MiscSettingLogicHD.Init__L31_42 = function()
  Module.SystemSetting.Field:AddOverheatWarningCountHD()
  Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.HDSetting.OverheatWarningTxt, 4)
  Module.SystemSetting.Field:SetPendingOverheatWarningHD(false)
  local warningCount = Module.SystemSetting.Field:GetOverheatWarningCountHD()
  if warningCount >= _MaxOverheatWarningCount then
    StopOverheatCheck()
  end
end

-- Original source @MiscSettingLogicHD.lua, lines 44-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.MiscSettingLogicHD][string:Init].<upvalue:StartOverheatCheck>.<upvalue:DoOverheatCheck>
MiscSettingLogicHD.Init__L44_62 = function()
  local pendingOverheatWarning = Module.SystemSetting.Field:GetPendingOverheatWarningHD()
  if pendingOverheatWarning then
    local bInFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
    if bInFrontEnd then
      ShowOverhearWarning()
    end
  elseif IsOverheated() then
    local bInFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
    if bInFrontEnd then
      ShowOverhearWarning()
    else
      Module.SystemSetting.Field:SetPendingOverheatWarningHD(true)
    end
  end
end

-- Original source @MiscSettingLogicHD.lua, lines 64-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.MiscSettingLogicHD][string:Init].<upvalue:StartOverheatCheck>
MiscSettingLogicHD.Init__L64_74 = function()
  StopOverheatCheck()
  local Timer = Timer:NewIns(10, 0)
  Timer:AddListener(function()
    DoOverheatCheck()
  end)
  Timer:Start()
  _OverheatCheckTimer = Timer
end

-- Original source @MiscSettingLogicHD.lua, lines 76-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.MiscSettingLogicHD][string:Init].<upvalue:StartACLineCheck>.<upvalue:OnACLineCheck>
MiscSettingLogicHD.Init__L76_80 = function()
  if not UVideoSettingHelper.WithACLine() then
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.HDSetting.WithoutACLineWarningTxt, 4)
  end
end

-- Original source @MiscSettingLogicHD.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.MiscSettingLogicHD][string:Init].<upvalue:StartACLineCheck>
MiscSettingLogicHD.Init__L82_84 = function()
  Timer.DelayCall(5, OnACLineCheck)
end

-- Original source @MiscSettingLogicHD.lua, lines 86-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.MiscSettingLogicHD][string:CheckAndShowResizableBarWarningHD]
MiscSettingLogicHD.CheckAndShowResizableBarWarningHD = function(fOnFinished)
  if not _videoSetting.bOnceReBarWarning then
    local systemInfo = UVideoSettingHelper.GetSystemInfoHD()
    if systemInfo.GPUVendor == EGPUVendorHD.Intel then
      local reBarInfo = UVideoSettingHelper.GetResizableBarInfo()
      if reBarInfo.bSupported and not reBarInfo.bEnabled then
        local noticeText = Module.SystemSetting.Config.Loc.HDSetting.ResizableBarWarningTxt
        local confirmText = Module.SystemSetting.Config.Loc.HDSetting.ResizableBarConfirmTxt
        local title = Module.SystemSetting.Config.Loc.HDSetting.ResizableBarTileTxt
        local param = {
          title = title,
          content = noticeText,
          btnStyle = 1,
          hideCloseBtn = true,
          hideEscBtn = true,
          backgroudUnableClick = true,
          btnText = {confirmText},
          btnClick = {fOnFinished}
        }
        Facade.UIManager:AsyncShowUI(UIName2ID.CommonSetUpPopWindows, nil, nil, param)
        _videoSetting.bOnceReBarWarning = true
        _videoSetting:SaveToSaved()
        return
      end
    end
  end
  if fOnFinished then
    fOnFinished()
  end
end

-- Original source @MiscSettingLogicHD.lua, lines 125-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.MiscSettingLogicHD][string:Init]
MiscSettingLogicHD.Init__L125_131 = function()
  local systemInfo = UVideoSettingHelper.GetSystemInfoHD()
  if systemInfo.bWithBattery then
    StartOverheatCheck()
    StartACLineCheck()
  end
end

-- Original source @MiscSettingLogicHD.lua, lines 133-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.MiscSettingLogicHD][string:Uninit]
MiscSettingLogicHD.Uninit__L133_138 = function()
  local systemInfo = UVideoSettingHelper.GetSystemInfoHD()
  if systemInfo.bWithBattery then
    StopOverheatCheck()
  end
end

return MiscSettingLogicHD
