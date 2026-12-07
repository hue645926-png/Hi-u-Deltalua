-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD
-- Debug sources: @CommonSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonSettingLogicHD = {}

-- Original source @CommonSettingLogicHD.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:SetIsInitialApplying]
CommonSettingLogicHD.SetIsInitialApplying = function(bApplying)
  _bInitialApplying = bApplying
end

-- Original source @CommonSettingLogicHD.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetIsInitialApplying]
CommonSettingLogicHD.GetIsInitialApplying = function()
  return _bInitialApplying
end

-- Original source @CommonSettingLogicHD.lua, lines 43-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetDefaultDataByID]
CommonSettingLogicHD.GetDefaultDataByID = function(id)
  local regValue = SettingRegLogicHD.GetDefaultValue(id)
  if regValue then
    return regValue
  end
  local row = SettingDataTableLogicHD.GetDataTableRow(id)
  local tableKey = _inputTypeToTableKey[row.InputType]
  if tableKey then
    local tableValue = row[tableKey]
    if row.InputType == ESystemSettingInputTypeHD.Switcher then
      if tableValue == 0 then
        tableValue = false
      else
        tableValue = true
      end
    elseif row.InputType == ESystemSettingInputTypeHD.DropDown and row.Min ~= row.Max then
      tableValue = math.floor(math.clamp(tableValue, row.Min, row.Max - 1))
    end
    return tableValue
  end
  return nil
end

-- Original source @CommonSettingLogicHD.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetDataByIDNoPending].<upvalue:CallGetterByID>
CommonSettingLogicHD.GetDataByIDNoPending = function(id)
  return SettingRegLogicHD.CallGetterByID(id)
end

-- Original source @CommonSettingLogicHD.lua, lines 73-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:ApplyPendingSettings].<upvalue:CallSetterByID>
CommonSettingLogicHD.ApplyPendingSettings = function(id, value, bSkipApply)
  SettingRegLogicHD.CallSetterByID(id, value, bSkipApply)
end

-- Original source @CommonSettingLogicHD.lua, lines 88-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:ResetDataByIDImmediately].<upvalue:CallResetterByID>
CommonSettingLogicHD.ResetDataByIDImmediately = function(id, value)
  SettingRegLogicHD.CallResetterByID(id, value)
end

-- Original source @CommonSettingLogicHD.lua, lines 103-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetDataByID]
CommonSettingLogicHD.GetDataByID = function(id)
  if _pendingSettings[id] then
    return _pendingSettings[id][2]
  else
    return CallGetterByID(id)
  end
end

-- Original source @CommonSettingLogicHD.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetDataByIDNoPending]
CommonSettingLogicHD.GetDataByIDNoPending__L111_113 = function(id)
  return CallGetterByID(id)
end

-- Original source @CommonSettingLogicHD.lua, lines 115-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetSettingPfLevelMap]
CommonSettingLogicHD.GetSettingPfLevelMap = function(id)
  local Row = SettingDataTableLogicHD.GetDataTableRow(id)
  return Row.SettingPfLevelMap
end

-- Original source @CommonSettingLogicHD.lua, lines 120-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetPfLevel]
CommonSettingLogicHD.GetPfLevel = function(key, value)
  local PfLevelMap = CommonSettingLogicHD.GetSettingPfLevelMap(key)
  local level = value
  if PfLevelMap and PfLevelMap:Get(value) then
    level = PfLevelMap:Get(value)
  end
  return level
end

-- Original source @CommonSettingLogicHD.lua, lines 129-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:IsValueChanged]
CommonSettingLogicHD.IsValueChanged = function(id, value, bAgainstDefault)
  local rawValue
  if bAgainstDefault then
    rawValue = CommonSettingLogicHD.GetDefaultDataByID(id)
  else
    rawValue = CallGetterByID(id)
  end
  return rawValue ~= value
end

-- Original source @CommonSettingLogicHD.lua, lines 139-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:ApplyPendingSettings]
CommonSettingLogicHD.ApplyPendingSettings__L139_154 = function()
  local ids = table.getkeys(_pendingSettings)
  local ordered = SettingRegLogicHD.SortPrerequisiteIDs(ids)
  for _, id in ipairs(ordered) do
    local value = _pendingSettings[id]
    if value[1] then
      CallSetterByID(id, value[2])
    else
      CallResetterByID(id, value[2])
    end
  end
  _pendingSettings = {}
  Module.SystemSetting.Config.Event.evtPendingSettingChangedHD:Invoke()
  SettingRegLogicHD.FlushPendingSaveObjs()
end

-- Original source @CommonSettingLogicHD.lua, lines 156-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:ClearPendingSettings]
CommonSettingLogicHD.ClearPendingSettings = function()
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  local copyPendings = _pendingSettings
  _pendingSettings = {}
  for id, value in pairs(copyPendings) do
    local item = curItems[id]
    if not hasdestroy(item) then
      item:ReloadSetting()
    end
    CommonSettingLogicHD.RefreshPrerequisite(id)
  end
  Module.SystemSetting.Config.Event.evtPendingSettingChangedHD:Invoke()
end

-- Original source @CommonSettingLogicHD.lua, lines 170-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:AnyPendingSetting]
CommonSettingLogicHD.AnyPendingSetting = function()
  return next(_pendingSettings) ~= nil
end

-- Original source @CommonSettingLogicHD.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:HasPendingSettingByID]
CommonSettingLogicHD.HasPendingSettingByID = function(id)
  return _pendingSettings[id] ~= nil
end

-- Original source @CommonSettingLogicHD.lua, lines 178-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:RefreshPrerequisite]
CommonSettingLogicHD.RefreshPrerequisite = function(modifiedID)
  local prerequisites, prerequisite_r = SettingRegLogicHD.GetAllPrerequisites()
  local dependencies = prerequisite_r[modifiedID]
  if dependencies then
    local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
    for _, depID in ipairs(dependencies) do
      local depItem = curItems[depID]
      if not hasdestroy(depItem) then
        local rules = prerequisites[depID]
        local bDisable = false
        for _, rule in ipairs(rules) do
          local prerequisiteID = rule[1]
          local condition = rule[2]
          if condition then
            local prerequisiteValue = CommonSettingLogicHD.GetDataByID(prerequisiteID)
            if not condition(prerequisiteValue) then
              bDisable = true
              break
            end
          end
        end
        depItem:DisableItem(bDisable)
      end
    end
  end
end

-- Original source @CommonSettingLogicHD.lua, lines 206-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:CheckRrerequest]
CommonSettingLogicHD.CheckRrerequest = function(thisID)
  local prerequisites, _ = SettingRegLogicHD.GetAllPrerequisites()
  local rules = prerequisites[thisID]
  if rules then
    local bDisable = false
    for _, rule in ipairs(rules) do
      local prerequisiteID = rule[1]
      local condition = rule[2]
      if condition then
        local prerequisiteValue
        if prerequisiteID ~= "dummy" then
          prerequisiteValue = CommonSettingLogicHD.GetDataByID(prerequisiteID)
        end
        if not condition(prerequisiteValue) then
          bDisable = true
          break
        end
      end
    end
    local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
    local depItem = curItems[thisID]
    if not hasdestroy(depItem) then
      depItem:DisableItem(bDisable)
    end
  end
end

-- Original source @CommonSettingLogicHD.lua, lines 233-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:SetDataByID]
CommonSettingLogicHD.SetDataByID = function(id, value)
  Module.SystemSetting.Config.Event.evtPreSettingValueChangedHD:Invoke(id, value)
  local applyMode = SettingDataTableLogicHD.GetApplyMode(id)
  if applyMode == ESystemSettingApplyMode.Immediate then
    CallSetterByID(id, value)
  elseif CommonSettingLogicHD.IsValueChanged(id, value) then
    _pendingSettings[id] = {true, value}
  else
    _pendingSettings[id] = nil
  end
  CommonSettingLogicHD.RefreshPrerequisite(id)
  CommonSettingLogicHD.UpdateDescValue(id, value)
  Module.SystemSetting.Config.Event.evtPendingSettingChangedHD:Invoke()
end

-- Original source @CommonSettingLogicHD.lua, lines 250-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:SetDataByIDImmediately]
CommonSettingLogicHD.SetDataByIDImmediately = function(id, value, bSkipApply)
  _pendingSettings[id] = nil
  CallSetterByID(id, value, bSkipApply)
  CommonSettingLogicHD.RefreshPrerequisite(id)
  CommonSettingLogicHD.UpdateDescValue(id, value)
  Module.SystemSetting.Config.Event.evtPendingSettingChangedHD:Invoke()
end

-- Original source @CommonSettingLogicHD.lua, lines 259-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:ResetDataByID]
CommonSettingLogicHD.ResetDataByID = function(id)
  local resetMappings = SettingRegLogicHD.GetResetMapping()
  local resetMapping = resetMappings[id]
  local value = CommonSettingLogicHD.GetDefaultDataByID(id)
  local applyMode = SettingDataTableLogicHD.GetApplyMode(id)
  if resetMapping then
    if applyMode == ESystemSettingApplyMode.Immediate then
      CallResetterByID(id, value)
    elseif CommonSettingLogicHD.IsValueChanged(id, value) then
      _pendingSettings[id] = {false, value}
    else
      _pendingSettings[id] = nil
    end
  elseif applyMode == ESystemSettingApplyMode.Immediate then
    CallSetterByID(id, value)
  elseif CommonSettingLogicHD.IsValueChanged(id, value) then
    _pendingSettings[id] = {true, value}
  else
    _pendingSettings[id] = nil
  end
  CommonSettingLogicHD.RefreshPrerequisite(id)
  CommonSettingLogicHD.UpdateDescValue(id, value)
  Module.SystemSetting.Config.Event.evtPendingSettingChangedHD:Invoke()
end

-- Original source @CommonSettingLogicHD.lua, lines 290-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:ResetDataByIDImmediately]
CommonSettingLogicHD.ResetDataByIDImmediately__L290_297 = function(id)
  _pendingSettings[id] = nil
  local value = CommonSettingLogicHD.GetDefaultDataByID(id)
  CallResetterByID(id, value)
  CommonSettingLogicHD.RefreshPrerequisite(id)
  CommonSettingLogicHD.UpdateDescValue(id, value)
  Module.SystemSetting.Config.Event.evtPendingSettingChangedHD:Invoke()
end

-- Original source @CommonSettingLogicHD.lua, lines 299-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetSliderContrainByID]
CommonSettingLogicHD.GetSliderContrainByID = function(id)
  local rowData = SettingDataTableLogicHD.GetDataTableRow(id)
  local percision = rowData.DecimalPrecision
  local min = rowData.Min
  local max = rowData.Max
  local stepSize = rowData.StepSize
  local accelerationAmount = rowData.AccelerationAmount
  local maxStepSize = rowData.MaxStepSize
  if rowData.InputType == ESystemSettingInputTypeHD.IntValue then
    percision = 0
    min = math.floor(min)
    max = math.floor(max)
  elseif percision <= 0 then
    percision = 1
  end
  local data = {
    min = min,
    max = max,
    decimalPrecision = percision,
    stepSize = stepSize,
    accelerationAmount = accelerationAmount,
    maxStepSize = maxStepSize
  }
  return data
end

-- Original source @CommonSettingLogicHD.lua, lines 329-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetDropDownOptionsByID]
CommonSettingLogicHD.GetDropDownOptionsByID = function(id)
  local rowData = SettingDataTableLogicHD.GetDataTableRow(id)
  local data = {}
  if rowData.Min ~= rowData.Max then
    local options = rowData.Options
    for i = math.floor(rowData.Min), math.floor(rowData.Max - 1) do
      table.insert(data, options[i + 1])
    end
  else
    for _, v in pairs(rowData.Options) do
      table.insert(data, v)
    end
  end
  return data
end

-- Original source @CommonSettingLogicHD.lua, lines 345-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetDescDataByID]
CommonSettingLogicHD.GetDescDataByID = function(id)
  local rowData = SettingDataTableLogicHD.GetDataTableRow(id)
  local descData = CommonSettingLogicHD.GetDescDataByDesc(rowData.Desc, id)
  if descData.title == nil or descData.title == "" then
    descData.title = rowData.DisplayName
  end
  return descData
end

-- Original source @CommonSettingLogicHD.lua, lines 354-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetDescDataByDesc]
CommonSettingLogicHD.GetDescDataByDesc = function(desc, id)
  local descData = desc
  local template
  if descData.Template ~= ESystemSettingDescTemplateHD.Custom then
    template = _descTemplateToUI[descData.Template]
  elseif desc.UIName2ID ~= "" then
    template = UIName2ID[descData.UIName2ID]
  end
  local data = {
    id = id,
    template = template,
    title = descData.Title,
    descText = descData.DescText,
    descImage = descData.DescImage,
    descSubTextArr = descData.DescSubTextArr
  }
  return data
end

-- Original source @CommonSettingLogicHD.lua, lines 375-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetPrePostfixDataByID]
CommonSettingLogicHD.GetPrePostfixDataByID = function(id)
  local rowData = SettingDataTableLogicHD.GetDataTableRow(id)
  local data = {
    id = id,
    prefix = rowData.Prefix,
    postfix = rowData.Postfix
  }
  return data
end

-- Original source @CommonSettingLogicHD.lua, lines 385-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:ShowDescByID]
CommonSettingLogicHD.ShowDescByID = function(descData, id)
  if Module.SystemSetting.Field:GetIsDescriptionPanelLocked() then
    return
  end
  if descData.template then
    local descPanel = Module.SystemSetting.Field:GetDescRootPanelHD()
    local settingPanel = Module.SystemSetting.Field:GetCurrentSettingPanelHD()
    if settingPanel and descPanel then
      local weakUIIns, instanceID = Facade.UIManager:AddSubUI(settingPanel, descData.template, descPanel, nil)
      local uiInst = getfromweak(weakUIIns)
      if uiInst and uiInst.InitContent then
        uiInst:InitContent(descData)
      end
      if id ~= nil and uiInst and uiInst.UpdateValue then
        uiInst:UpdateValue(id, CommonSettingLogicHD.GetDataByID(id))
      end
      Module.SystemSetting.Field:SetCurrentDescHD(instanceID, descData)
    end
  end
end

-- Original source @CommonSettingLogicHD.lua, lines 408-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:RemoveDesc]
CommonSettingLogicHD.RemoveDesc = function()
  if Module.SystemSetting.Field:GetIsDescriptionPanelLocked() then
    return
  end
  local instanceID, descData = Module.SystemSetting.Field:GetCurrentDescHD()
  local descPanel = Module.SystemSetting.Field:GetDescRootPanelHD()
  local settingPanel = Module.SystemSetting.Field:GetCurrentSettingPanelHD()
  if settingPanel and descPanel and instanceID then
    local weakUIIns = Facade.UIManager:GetSubUI(settingPanel, descData.template, instanceID)
    if weakUIIns then
      local uiInst = getfromweak(weakUIIns)
      if uiInst and uiInst.ReleaseContent then
        uiInst:ReleaseContent()
      end
    end
    Facade.UIManager:RemoveSubUIByParent(settingPanel, descPanel)
  end
  Module.SystemSetting.Field:SetCurrentDescHD(nil)
end

-- Original source @CommonSettingLogicHD.lua, lines 428-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:UpdateDescValue]
CommonSettingLogicHD.UpdateDescValue = function(id, value)
  local desc = CommonSettingLogicHD.GetCurrentDesc()
  if desc then
    desc:UpdateValue(id, value)
  end
end

-- Original source @CommonSettingLogicHD.lua, lines 435-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetCurrentDesc]
CommonSettingLogicHD.GetCurrentDesc = function()
  local rootPanel = Module.SystemSetting.Field:GetDescRootPanelHD()
  if rootPanel then
    local uiInst = rootPanel:GetChildAt(0)
    return uiInst
  end
end

-- Original source @CommonSettingLogicHD.lua, lines 443-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:IsValidID]
CommonSettingLogicHD.IsValidID = function(id)
  return SettingRegLogicHD.IsValidID(id)
end

-- Original source @CommonSettingLogicHD.lua, lines 447-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:RefreshItemUIBackground]
CommonSettingLogicHD.RefreshItemUIBackground = function(rootPanel, startCount)
  local count = rootPanel:GetChildrenCount()
  local valiedCount = startCount or 0
  for i = 0, count - 1 do
    local child = rootPanel:GetChildAt(i)
    if child:IsVisible() then
      if child.SetType then
        child:SetType(valiedCount % 2)
        valiedCount = valiedCount + 1
      elseif child.GetVisibleChildren then
        local innerChildren = child:GetVisibleChildren()
        for _, innerchild in ipairs(innerChildren) do
          if innerchild:IsVisible() and innerchild.SetType then
            innerchild:SetType(valiedCount % 2)
            valiedCount = valiedCount + 1
          end
        end
      end
    end
  end
  return valiedCount
end

-- Original source @CommonSettingLogicHD.lua, lines 472-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GetInputTypeByID]
CommonSettingLogicHD.GetInputTypeByID = function(id)
  local rowData = SettingDataTableLogicHD.GetDataTableRow(id)
  return rowData.InputType
end

-- Original source @CommonSettingLogicHD.lua, lines 477-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:ISDropDownInputTypeByID]
CommonSettingLogicHD.ISDropDownInputTypeByID = function(id)
  local inputType = CommonSettingLogicHD.GetInputTypeByID(id)
  return inputType == ESystemSettingInputTypeHD.DropDown or inputType == ESystemSettingInputTypeHD.DynamicDropDown
end

-- Original source @CommonSettingLogicHD.lua, lines 485-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:GPMReportParam]
CommonSettingLogicHD.GPMReportParam = function(category, id, value)
  local function IsInteger(n)
    return math.floor(n) == n
  end

  local iDDisplayName = UClientSettingHelperHD.GetDisplayNameByID(id)
  local iDDisplayNameStr = id .. "|" .. iDDisplayName
  loginfo("CommonSettingLogicHD.GPMReportParam", category, type(value), iDDisplayNameStr, value)
  if type(value) == "string" then
    UDFMGameGPM.ReportStringParam(category, iDDisplayNameStr, value, 0)
  elseif type(value) == "boolean" then
    local ValueI = 0
    if value then
      ValueI = 1
    end
    UDFMGameGPM.ReportOneParamI(category, iDDisplayNameStr, ValueI, 0)
  elseif type(value) == "number" then
    if CommonSettingLogicHD.ISDropDownInputTypeByID(id) then
      local textTable = CommonSettingLogicHD.GetDropDownOptionsByID(id)
      local row = SettingDataTableLogicHD.GetDataTableRow(id)
      if row then
        local realIndex = value + 1 - math.floor(row.Min)
        if textTable[realIndex] ~= nil then
          local strvalue = value .. "|" .. tostring(textTable[realIndex])
          UDFMGameGPM.ReportStringParam(category, iDDisplayNameStr, strvalue, 0)
          loginfo(id, value, strvalue)
        end
      end
    elseif IsInteger(value) then
      UDFMGameGPM.ReportOneParamI(category, iDDisplayNameStr, value, 0)
    else
      UDFMGameGPM.ReportOneParam(category, iDDisplayNameStr, value, 0)
    end
  end
end

-- Original source @CommonSettingLogicHD.lua, lines 525-527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CommonSettingLogicHD][string:UpdateHoveringDropDownItem]
CommonSettingLogicHD.UpdateHoveringDropDownItem = function(id, index, bConfirm)
  Module.SystemSetting.Config.Event.evtHoveringDropDownChangedHD:Invoke(id, index, bConfirm)
end

return CommonSettingLogicHD
