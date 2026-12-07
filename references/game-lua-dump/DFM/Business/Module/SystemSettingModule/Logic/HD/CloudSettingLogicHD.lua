-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD
-- Debug sources: @CloudSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CloudSettingLogicHD = {}

-- Original source @CloudSettingLogicHD.lua, lines 51-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:GetAutoUploadState]
CloudSettingLogicHD.GetAutoUploadState = function()
  return CloudSettingCoreLogic.GetAutoUploadState(MainSetting)
end

-- Original source @CloudSettingLogicHD.lua, lines 63-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:SetAutoUploadState]
CloudSettingLogicHD.SetAutoUploadState = function(bIsChecked)
  CloudSettingCoreLogic.SetAutoUploadState(MainSetting, bIsChecked)
end

-- Original source @CloudSettingLogicHD.lua, lines 82-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:SetAppliedCloudSettingIndex]
CloudSettingLogicHD.SetAppliedCloudSettingIndex = function(index)
  CloudSettingCoreLogic.SetAppliedCloudSettingIndex(MainSetting, index)
end

-- Original source @CloudSettingLogicHD.lua, lines 154-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:ReqUploadedSetting]
CloudSettingLogicHD.ReqUploadedSetting = function(bDueError)
  CloudSettingCoreLogic.ReqUploadedSetting(bDueError, {
    CommonSettingDefineHD,
    KeySettingDefineHD,
    GamepadKeySettingDefineHD
  })
end

-- Original source @CloudSettingLogicHD.lua, lines 258-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:ReqAllUploadedSettingData]
CloudSettingLogicHD.ReqAllUploadedSettingData = function()
  CloudSettingCoreLogic.ReqUploadedSetting(false, {
    CommonSettingDefineHD,
    KeySettingDefineHD,
    GamepadKeySettingDefineHD
  })
end

-- Original source @CloudSettingLogicHD.lua, lines 262-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:_SendCommonSetting]
CloudSettingLogicHD.SendCommonSetting = function(index)
  CloudSettingCoreLogic.SendSetting(CommonSettingDefineHD, index)
end

-- Original source @CloudSettingLogicHD.lua, lines 313-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:_SendKeySetting]
CloudSettingLogicHD.SendKeySetting = function(index)
  CloudSettingCoreLogic.SendSetting(KeySettingDefineHD, index)
end

-- Original source @CloudSettingLogicHD.lua, lines 341-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:_SendGamepadKeySetting]
CloudSettingLogicHD.SendGamepadKeySetting = function(index)
  CloudSettingCoreLogic.SendSetting(GamepadKeySettingDefineHD, index)
end

-- Original source @CloudSettingLogicHD.lua, lines 368-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:_SendMeta]
CloudSettingLogicHD.SendMeta = function()
  CloudSettingCoreLogic.SendMeta(MainSetting)
end

-- Original source @CloudSettingLogicHD.lua, lines 408-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:_SendStats]
CloudSettingLogicHD.SendStats = function()
  CloudSettingCoreLogic._SendStats(MainSetting)
end

-- Original source @CloudSettingLogicHD.lua, lines 440-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:_GetKeyForCommonSetting]
CloudSettingLogicHD.GetKeyForCommonSetting = function(index)
  return CloudSettingCoreLogic._GetKeyByIndex(CommonSettingDefineHD, index)
end

-- Original source @CloudSettingLogicHD.lua, lines 474-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:IsLocal]
CloudSettingLogicHD.IsLocal = function(index)
  return CloudSettingCoreLogic.IsLocal(MainSetting, index)
end

-- Original source @CloudSettingLogicHD.lua, lines 480-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:GetAppliedCloudSettingIndex]
CloudSettingLogicHD.GetAppliedCloudSettingIndex = function()
  return CloudSettingCoreLogic.GetAppliedCloudSettingIndex(MainSetting)
end

-- Original source @CloudSettingLogicHD.lua, lines 513-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:GenerateNewSlotName]
CloudSettingLogicHD.GenerateNewSlotName = function(bLocal)
  return CloudSettingCoreLogic.GenerateNewSlotName(MainSetting, bLocal)
end

-- Original source @CloudSettingLogicHD.lua, lines 560-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:GetFreeIndex]
CloudSettingLogicHD.GetFreeIndex = function()
  return CloudSettingCoreLogic.GetFreeIndex(MainSetting)
end

-- Original source @CloudSettingLogicHD.lua, lines 582-628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:SetName]
CloudSettingLogicHD.SetName = function(index, name, bCreating)
  CloudSettingCoreLogic.SetName(CommonSettingDefineHD, index, name, bCreating)
  CloudSettingCoreLogic.SetName(KeySettingDefineHD, index, name, bCreating)
  CloudSettingCoreLogic.SetName(GamepadKeySettingDefineHD, index, name, bCreating)
  CloudSettingCoreLogic.UpdateSaveTime(MainSetting, index)
  MainSetting.OnSlotChanged()
  CloudSettingLogicHD.UpdateSaveTime(index)
  Module.SystemSetting.Config.Event.evtCloudSettingSlotStateChanged:Invoke()
end

-- Original source @CloudSettingLogicHD.lua, lines 630-689.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:DeleteIndex]
CloudSettingLogicHD.DeleteIndex = function(index)
  CloudSettingCoreLogic.DeleteIndex({
    CommonSettingDefineHD,
    KeySettingDefineHD,
    GamepadKeySettingDefineHD
  }, index)
end

-- Original source @CloudSettingLogicHD.lua, lines 691-704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:ApplyIndex]
CloudSettingLogicHD.ApplyIndex = function(index)
  CloudSettingCoreLogic.ApplyIndex({
    CommonSettingDefineHD,
    KeySettingDefineHD,
    GamepadKeySettingDefineHD
  }, index)
end

-- Original source @CloudSettingLogicHD.lua, lines 706-712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:CreateNameWindow]
CloudSettingLogicHD.CreateNameWindow = function(fOnNameConfirmed, bLocal, oldName)
  CloudSettingCoreLogic.CreateNameWindow(MainSetting, fOnNameConfirmed, bLocal, oldName, UIName2ID.SystemSettingHDCloudSettingChangeName)
end

-- Original source @CloudSettingLogicHD.lua, lines 715-863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:_ProccessConsistency]
CloudSettingLogicHD.ProccessConsistency = function(bDueError)
end

-- Original source @CloudSettingLogicHD.lua, lines 865-895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:Request]
CloudSettingLogicHD.Request = function(data)
  CloudSettingCoreLogic.Request(data)
end

-- Original source @CloudSettingLogicHD.lua, lines 981-1006.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:GetDisplayNameFromCloudName]
CloudSettingLogicHD.GetDisplayNameFromCloudName = function(cloudName)
  return CloudSettingCoreLogic.GetDisplayNameFromCloudName(MainSetting, cloudName)
end

-- Original source @CloudSettingLogicHD.lua, lines 1008-1020.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:GetDisplayNameFromIndex]
CloudSettingLogicHD.GetDisplayNameFromIndex = function(index)
  return CloudSettingCoreLogic.GetDisplayNameFromIndex(MainSetting, index)
end

-- Original source @CloudSettingLogicHD.lua, lines 1022-1050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:OverWrite]
CloudSettingLogicHD.OverWrite = function(index)
  CloudSettingCoreLogic.OverWrite(CommonSettingDefineHD, index)
  CloudSettingCoreLogic.OverWrite(KeySettingDefineHD, index)
  CloudSettingCoreLogic.OverWrite(GamepadKeySettingDefineHD, index)
  CloudSettingLogicHD.UpdateSaveTime(index)
  Module.SystemSetting.Config.Event.evtCloudSettingSlotStateChanged:Invoke()
end

-- Original source @CloudSettingLogicHD.lua, lines 1058-1225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:CheckAndSendSetting]
CloudSettingLogicHD.CheckAndSendSetting = function(commonSetingIdChanged, bHasKeySettingChanged, bHasGamepadKeySettingChanged, ADSChanged, MDVChanged, rouletteChanged)
  commonSetingIdChanged = commonSetingIdChanged or {
    CloudIds = {},
    CrosshairIds = {}
  }
  local appliedIndex = CloudSettingLogicHD.GetAppliedCloudSettingIndex() or 0
  if not (0 < appliedIndex) or not (appliedIndex <= MainSetting.MaxSlotCount) then
    loginfo("[CloudSettingLogicHD] CheckAndSendSetting bad appliedIndex", appliedIndex)
    return false
  end
  if not CloudSettingLogicHD.GetAutoUploadState() and not CloudSettingLogicHD.IsLocal(appliedIndex) then
    loginfo("[CloudSettingLogicHD] CheckAndSendSetting not autoupload")
    return false
  end
  loginfo("[CloudSettingLogicHD] CheckAndSendSetting for index", appliedIndex)
  loginfo("[CloudSettingLogicHD] CheckAndSendSetting check change", table.dump(commonSetingIdChanged), bHasKeySettingChanged, bHasGamepadKeySettingChanged, ADSChanged, MDVChanged, rouletteChanged)
  local bChanged = #commonSetingIdChanged.CloudIds > 0 or ADSChanged or MDVChanged or rouletteChanged
  if bChanged then
    CloudSettingCoreLogic.CheckCurrentSlotModifiedAndSend(CommonSettingDefineHD, {
      Ids = commonSetingIdChanged.CloudIds,
      ADSChanged = ADSChanged,
      MDVChanged = MDVChanged,
      RouletteChanged = rouletteChanged
    })
  end
  if #commonSetingIdChanged.CrosshairIds > 0 then
    CloudSettingCoreLogic.CheckCurrentSlotModifiedAndSend(CrosshairSettingDefine, commonSetingIdChanged.CrosshairIds)
  end
  if bHasKeySettingChanged then
    CloudSettingCoreLogic.CheckCurrentSlotModifiedAndSend(KeySettingDefineHD)
  end
  if bHasGamepadKeySettingChanged then
    CloudSettingCoreLogic.CheckCurrentSlotModifiedAndSend(GamepadKeySettingDefineHD)
  end
end

-- Original source @CloudSettingLogicHD.lua, lines 1227-1326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:CheckUnsave]
CloudSettingLogicHD.CheckUnsave = function(fOnconfirm, fOnCancel)
  fOnconfirm = fOnconfirm or function()
    Facade.UIManager:PopStackUI()
  end

  local function fOnChanged()
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.UnsavedWhenExit, fOnconfirm, function()
      Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDCloudSettingWindow)
    end)
  end

  CloudSettingCoreLogic.CheckUnsave({
    MainSetting,
    KeySettingDefineHD,
    GamepadKeySettingDefineHD,
    CrosshairSettingDefine
  }, fOnconfirm, fOnCancel, fOnChanged)
end

-- Original source @CloudSettingLogicHD.lua, lines 1328-1370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:UpdateSaveTime]
CloudSettingLogicHD.UpdateSaveTime = function(index)
  CloudSettingCoreLogic.UpdateSaveTime(MainSetting, index)
end

-- Original source @CloudSettingLogicHD.lua, lines 1372-1381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:GetLocalSlotTimeStamp]
CloudSettingLogicHD.GetLocalSlotTimeStamp = function()
  return CloudSettingCoreLogic.GetLocalSlotTimeStamp(MainSetting)
end

-- Original source @CloudSettingLogicHD.lua, lines 1383-1389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:SetLocalSlotTimeStamp]
CloudSettingLogicHD.SetLocalSlotTimeStamp = function(timestamp)
  CloudSettingCoreLogic.SetLocalSlotTimeStamp(MainSetting, timestamp)
end

-- Original source @CloudSettingLogicHD.lua, lines 1416-1427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD][string:OnNewSlotCreated]
CloudSettingLogicHD.OnNewSlotCreated = function()
  CloudSettingCoreLogic.OnNewSlotCreated(MainSetting)
end

return CloudSettingLogicHD
