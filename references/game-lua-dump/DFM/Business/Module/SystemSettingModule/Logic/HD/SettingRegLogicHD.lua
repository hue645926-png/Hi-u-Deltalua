-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD
-- Debug sources: @SettingRegLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingRegLogicHD = {}

-- Original source @SettingRegLogicHD.lua, lines 44-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegSetMapping]
SettingRegLogicHD.RegSetMapping = function(id, settingObj, key, setter, setParams)
  _staticSetMapping[id] = {
    settingObj = settingObj,
    key = key,
    setter = setter,
    setParams = setParams or {}
  }
end

-- Original source @SettingRegLogicHD.lua, lines 58-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegGetMapping]
SettingRegLogicHD.RegGetMapping = function(id, settingObj, key, getter, getParams)
  _staticGetMapping[id] = {
    settingObj = settingObj,
    key = key,
    getter = getter,
    getParams = getParams or {}
  }
end

-- Original source @SettingRegLogicHD.lua, lines 72-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegResetMapping]
SettingRegLogicHD.RegResetMapping = function(id, settingObj, key, resetter, resetParams)
  _staticResetMapping[id] = {
    id = id,
    settingObj = settingObj,
    key = key,
    resetter = resetter,
    resetParams = resetParams or {}
  }
end

-- Original source @SettingRegLogicHD.lua, lines 87-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegApplyMapping]
SettingRegLogicHD.RegApplyMapping = function(id, settingObj, key, applyFunc, applyParams)
  _staticApplyMapping[id] = {
    id = id,
    settingObj = settingObj,
    key = key,
    applyFunc = applyFunc,
    applyParams = applyParams or {}
  }
end

-- Original source @SettingRegLogicHD.lua, lines 101-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegMobileMapping]
SettingRegLogicHD.RegMobileMapping = function(id, mobileSettingObj, mobileFunc, mobileParams)
  _staticMobileMapping[id] = {
    id = id,
    mobileSettingObj = mobileSettingObj,
    mobileFunc = mobileFunc,
    mobileParams = mobileParams or {}
  }
end

-- Original source @SettingRegLogicHD.lua, lines 111-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegMapping]
SettingRegLogicHD.RegMapping = function(id, settingObj, key, getter, setter, applyFunc, params)
  SettingRegLogicHD.RegGetMapping(id, settingObj, key, getter, params)
  SettingRegLogicHD.RegSetMapping(id, settingObj, key, setter, params)
  if applyFunc then
    SettingRegLogicHD.RegApplyMapping(id, settingObj, key, applyFunc, params)
  end
end

-- Original source @SettingRegLogicHD.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegDefaultValue]
SettingRegLogicHD.RegDefaultValue = function(id, value)
  _staticDefaultValueMapping[id] = value
end

-- Original source @SettingRegLogicHD.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetDefaultValue]
SettingRegLogicHD.GetDefaultValue = function(id)
  return _staticDefaultValueMapping[id]
end

-- Original source @SettingRegLogicHD.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPassThroughMapping].<upvalue:_PassThroughGetter>
SettingRegLogicHD.RegPassThroughMapping = function(settingObj, key)
  return settingObj[key]
end

-- Original source @SettingRegLogicHD.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPassThroughMapping].<upvalue:_PassThroughSetter>
SettingRegLogicHD.RegPassThroughMapping__L131_133 = function(settingObj, key, value)
  settingObj[key] = value
end

-- Original source @SettingRegLogicHD.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegEmptyMapping].<upvalue:_Empty>
SettingRegLogicHD.RegEmptyMapping = function()
end

-- Original source @SettingRegLogicHD.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegEmptyMapping]
SettingRegLogicHD.RegEmptyMapping__L147_149 = function(id)
  SettingRegLogicHD.RegMapping(id, _curBatchSettingObj, nil, _Empty, _Empty, nil, nil)
end

-- Original source @SettingRegLogicHD.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPassThroughMapping]
SettingRegLogicHD.RegPassThroughMapping__L151_153 = function(id, key)
  SettingRegLogicHD.RegMapping(id, _curBatchSettingObj, key, _PassThroughGetter, _PassThroughSetter, nil, nil)
end

-- Original source @SettingRegLogicHD.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPassThroughGetMapping]
SettingRegLogicHD.RegPassThroughGetMapping = function(id, key)
  SettingRegLogicHD.RegGetMapping(id, _curBatchSettingObj, key, _PassThroughGetter, nil)
end

-- Original source @SettingRegLogicHD.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPassThroughSetMapping]
SettingRegLogicHD.RegPassThroughSetMapping = function(id, key)
  SettingRegLogicHD.RegSetMapping(id, _curBatchSettingObj, key, _PassThroughSetter, nil)
end

-- Original source @SettingRegLogicHD.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPassThroughMappingWithFunc]
SettingRegLogicHD.RegPassThroughMappingWithFunc = function(id, key, applyFunc)
  SettingRegLogicHD.RegMapping(id, _curBatchSettingObj, key, _PassThroughGetter, _PassThroughSetter, applyFunc, nil)
end

-- Original source @SettingRegLogicHD.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:BeginRegSection]
SettingRegLogicHD.BeginRegSection = function(settingObj)
  _curBatchSettingObj = settingObj
end

-- Original source @SettingRegLogicHD.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:EndRegSection]
SettingRegLogicHD.EndRegSection = function()
  _curBatchSettingObj = nil
end

-- Original source @SettingRegLogicHD.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:IsValidID]
SettingRegLogicHD.IsValidID = function(id)
  return _staticSetMapping[id] ~= nil
end

-- Original source @SettingRegLogicHD.lua, lines 179-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:CallGetterByID]
SettingRegLogicHD.CallGetterByID = function(id)
  local mapping = _staticGetMapping[id]
  if mapping then
    local settingObj = mapping.settingObj
    return mapping.getter(settingObj, mapping.key, table.unpack(mapping.getParams))
  end
end

-- Original source @SettingRegLogicHD.lua, lines 187-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:CallResetterByID].<upvalue:_TryApply>
SettingRegLogicHD.CallResetterByID = function(id, value)
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game and SettingDataTableLogicHD.GetApplyMode(id) == ESystemSettingApplyMode.OutOfGame then
    UClientSettingHelperHD.AddOutOfGameApplySetting(id)
  else
    local applyMapping = _staticApplyMapping[id]
    if applyMapping then
      local settingObj = applyMapping.settingObj
      applyMapping.applyFunc(settingObj, applyMapping.key, value, table.unpack(applyMapping.applyParams))
    end
    UClientSettingHelperHD.RemoveOutOfGameApplySetting(id)
  end
  local mobileMapping = _staticMobileMapping[id]
  if mobileMapping then
    mobileMapping.mobileFunc(mobileMapping.mobileSettingObj, value, table.unpack(mobileMapping.mobileParams))
  end
  loginfo("Apply Setting:", id, value)
end

-- Original source @SettingRegLogicHD.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:AddPendingSaveObj]
SettingRegLogicHD.AddPendingSaveObj = function(inObj)
  _pendingSaveObjs[inObj] = true
end

-- Original source @SettingRegLogicHD.lua, lines 217-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:TryCallBirdgeSetterByID]
SettingRegLogicHD.TryCallBirdgeSetterByID = function(fromID, value, bSkipApply)
  local bridgetIDs = _staticValueBridge[fromID]
  if bridgetIDs then
    for _, id in ipairs(bridgetIDs) do
      local mapping = _staticSetMapping[id]
      if mapping then
        local settingObj = mapping.settingObj
        mapping.setter(settingObj, mapping.key, value, table.unpack(mapping.setParams))
        if not bSkipApply then
          _TryApply(id, value)
        end
        _AddPendingSaveObj(settingObj)
        SystemSettingConfig.Event.evtSettingValueChangedHD:Invoke(id, value)
      end
    end
  end
end

-- Original source @SettingRegLogicHD.lua, lines 238-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:CallSetterByID]
SettingRegLogicHD.CallSetterByID = function(id, value, bSkipApply)
  local mapping = _staticSetMapping[id]
  if mapping then
    local settingObj = mapping.settingObj
    mapping.setter(settingObj, mapping.key, value, table.unpack(mapping.setParams))
    if not bSkipApply then
      _TryApply(id, value)
    end
    if IsPS5Family() or IsXboxSeries() then
      settingObj:SaveToSaved()
    else
      _AddPendingSaveObj(settingObj)
    end
    SystemSettingConfig.Event.evtSettingValueChangedHD:Invoke(id, value)
    SettingRegLogicHD.TryCallBirdgeSetterByID(id, value, bSkipApply)
  end
end

-- Original source @SettingRegLogicHD.lua, lines 261-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:CallApplyFuncByID]
SettingRegLogicHD.CallApplyFuncByID = function(id, value)
  _TryApply(id, value)
end

-- Original source @SettingRegLogicHD.lua, lines 265-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:CallResetterByID]
SettingRegLogicHD.CallResetterByID__L265_283 = function(id, value)
  local mapping = _staticResetMapping[id]
  if mapping then
    local settingObj = mapping.settingObj
    mapping.resetter(settingObj, mapping.key, value, table.unpack(mapping.resetParams))
    _TryApply(id, value)
    if IsPS5Family() or IsXboxSeries() then
      settingObj:SaveToSaved()
    else
      _AddPendingSaveObj(settingObj)
    end
    SystemSettingConfig.Event.evtSettingValueChangedHD:Invoke(id, value)
  end
end

-- Original source @SettingRegLogicHD.lua, lines 285-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:FlushPendingSaveObjs]
SettingRegLogicHD.FlushPendingSaveObjs = function()
  for obj, _ in pairs(_pendingSaveObjs) do
    obj:SaveToSaved()
  end
  _pendingSaveObjs = {}
end

-- Original source @SettingRegLogicHD.lua, lines 292-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetResetMapping]
SettingRegLogicHD.GetResetMapping = function()
  return _staticResetMapping
end

-- Original source @SettingRegLogicHD.lua, lines 296-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetSetMapping]
SettingRegLogicHD.GetSetMapping = function()
  return _staticSetMapping
end

-- Original source @SettingRegLogicHD.lua, lines 300-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetApplyMapping]
SettingRegLogicHD.GetApplyMapping = function()
  return _staticApplyMapping
end

-- Original source @SettingRegLogicHD.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping]
SettingRegLogicHD.GetMobileMapping = function()
  return _staticMobileMapping
end

-- Original source @SettingRegLogicHD.lua, lines 311-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite]
SettingRegLogicHD.RegPrerequisite = function(selfID, prerequisiteID, condition)
  if prerequisiteID == nil then
    prerequisiteID = "dummy"
  end
  if not _staticPrerequisites[selfID] then
    _staticPrerequisites[selfID] = {}
  end
  table.insert(_staticPrerequisites[selfID], {prerequisiteID, condition})
  if not _staticPrerequisites_r[prerequisiteID] then
    _staticPrerequisites_r[prerequisiteID] = {}
  end
  table.insert(_staticPrerequisites_r[prerequisiteID], selfID)
end

-- Original source @SettingRegLogicHD.lua, lines 325-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetAllPrerequisites]
SettingRegLogicHD.GetAllPrerequisites = function()
  return _staticPrerequisites, _staticPrerequisites_r
end

-- Original source @SettingRegLogicHD.lua, lines 329-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:SortPrerequisiteIDs]
SettingRegLogicHD.SortPrerequisiteIDs = function(ids)
  local orderd = {}
  local graphTasks = {}
  local normalTasks = {}
  for _, id in pairs(ids) do
    if _staticPrerequisites[id] or _staticPrerequisites_r[id] then
      graphTasks[id] = true
    else
      table.insert(normalTasks, id)
    end
  end
  local visited = {}

  local function dfs(start)
    if visited[start] then
      return
    end
    visited[start] = true
    local prevList = _staticPrerequisites[start]
    if prevList then
      for _, prev in ipairs(prevList) do
        if graphTasks[prev] then
          dfs(prev[1])
        end
      end
    end
    table.insert(orderd, start)
  end

  for id, _ in pairs(graphTasks) do
    dfs(id)
  end
  table.append(orderd, normalTasks)
  return orderd
end

-- Original source @SettingRegLogicHD.lua, lines 372-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegJumpMapping]
SettingRegLogicHD.RegJumpMapping = function(id, jumpFunc)
  _staticJumpMappings[id] = jumpFunc
end

-- Original source @SettingRegLogicHD.lua, lines 376-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RunJump]
SettingRegLogicHD.RunJump = function(id)
  local jumpFunc = _staticJumpMappings[id]
  if jumpFunc then
    jumpFunc()
  end
end

-- Original source @SettingRegLogicHD.lua, lines 383-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:IsJumpMapping]
SettingRegLogicHD.IsJumpMapping = function(id)
  return _staticJumpMappings[id] ~= nil
end

-- Original source @SettingRegLogicHD.lua, lines 387-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegValueBridge].<upvalue:_InnerAddBridge>
SettingRegLogicHD.RegValueBridge = function(fromID, toID)
  if _staticValueBridge[fromID] == nil then
    _staticValueBridge[fromID] = {}
  end
  table.insert(_staticValueBridge[fromID], toID)
end

-- Original source @SettingRegLogicHD.lua, lines 394-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegValueBridge]
SettingRegLogicHD.RegValueBridge__L394_399 = function(fromID, toID, bTwoWay)
  _InnerAddBridge(fromID, toID)
  if bTwoWay then
    _InnerAddBridge(toID, fromID)
  end
end

return SettingRegLogicHD
