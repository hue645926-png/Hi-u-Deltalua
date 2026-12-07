-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic
-- Debug sources: @GunsmithFinetuneLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithFinetuneLogic = {}

-- Original source @GunsmithFinetuneLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:OpenMainUI]
GunsmithFinetuneLogic.OpenMainUI = function(uiParam)
  Module.Gunsmith:OpenStackUIWithParam(UIName2ID.GunsmithFinetuneMainUI, uiParam)
end

-- Original source @GunsmithFinetuneLogic.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:OpenPartUI]
GunsmithFinetuneLogic.OpenPartUI = function(uiParam)
  Module.Gunsmith:OpenStackUIWithParam(UIName2ID.GunsmithFinetunePartUI, uiParam)
end

-- Original source @GunsmithFinetuneLogic.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:GetMainUIData]
GunsmithFinetuneLogic.GetMainUIData = function()
  local tuneMainUIData = Module.Gunsmith.Field:GetTuneMainUIData()
  return tuneMainUIData
end

-- Original source @GunsmithFinetuneLogic.lua, lines 29-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:GetIsProcessContext]
GunsmithFinetuneLogic.GetIsProcessContext = function(sceneUI)
  if sceneUI == nil then
    return false
  end
  local bPopFromTunePartUI = GunsmithUIContextLogic.GetIsFromPopTunePartUI()
  if not bPopFromTunePartUI then
    return true
  end
  local bProcessedUIOnSceneLoaded = sceneUI:GetProcessedUIOnSceneLoaded()
  if bProcessedUIOnSceneLoaded then
    return true
  end
  return false
end

-- Original source @GunsmithFinetuneLogic.lua, lines 53-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:GetMainUIDataItemUIContainer]
GunsmithFinetuneLogic.GetMainUIDataItemUIContainer = function()
  local tuneMainUIData = GunsmithFinetuneLogic.GetMainUIData()
  if tuneMainUIData == nil then
    return nil
  end
  return tuneMainUIData:GetItemUIDataContainer()
end

-- Original source @GunsmithFinetuneLogic.lua, lines 61-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:Build3DPointItemUIData]
GunsmithFinetuneLogic.Build3DPointItemUIData = function(itemUIDataContainer, socketSnapshot, weaponDescription, weaponActor)
  if itemUIDataContainer == nil then
    return
  end
  itemUIDataContainer:Reset()
  if socketSnapshot == nil then
    return
  end
  local socketsDataContainer = socketSnapshot:GetSockets()
  local count = socketsDataContainer:GetCount()
  for i = 1, count do
    local socketData = socketsDataContainer:Get(i)
    GunsmithFinetuneLogic._InternalBuild3DPointItemUIData(itemUIDataContainer, socketData, weaponDescription, weaponActor)
  end
end

-- Original source @GunsmithFinetuneLogic.lua, lines 80-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:Build3DPointItemUIDataPosition]
GunsmithFinetuneLogic.Build3DPointItemUIDataPosition = function(itemUIDataContainer, weaponActor, canvasWidget)
  if itemUIDataContainer == nil then
    return
  end
  local viewportGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(canvasWidget)
  local canvansWidgetGeometry = canvasWidget:GetCachedGeometry()
  local count = itemUIDataContainer:GetCount()
  for i = 1, count do
    local itemUIData = itemUIDataContainer:Get(i)
    GunsmithFinetuneLogic._InternalBuild3DPointItemUIDataPosition(itemUIData, weaponActor, viewportGeometry, canvansWidgetGeometry)
  end
end

-- Original source @GunsmithFinetuneLogic.lua, lines 95-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:BuildPartOpreationItemUIDatas]
GunsmithFinetuneLogic.BuildPartOpreationItemUIDatas = function(itemUIDataContainer, socketData, weaponDescription)
  if itemUIDataContainer == nil then
    return
  end
  itemUIDataContainer:Reset()
  if isinvalid(socketData) or isinvalid(weaponDescription) then
    return
  end
  local itemID = socketData:GetItemID()
  local ids = GunsmithFinetuneLogic.GetTuneIDsFromPartID(itemID)
  if isinvalid(ids) then
    return
  end
  local socketGUID = socketData:GetSocketGUID()
  for key, value in pairs(ids) do
    local tuneNodePositionCount = weaponDescription:GetTuneNodeSocketNamesCount(itemID, socketGUID, value)
    GunsmithFinetuneLogic._InternalBuildPartOpreationItemUIData(itemUIDataContainer, value, socketData, tuneNodePositionCount, weaponDescription)
  end
end

-- Original source @GunsmithFinetuneLogic.lua, lines 118-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:GetTuneIDsFromPartID]
GunsmithFinetuneLogic.GetTuneIDsFromPartID = function(partID)
  local row = WeaponHelperTool.GetWeaponPartsDataTableRow(partID)
  if isinvalid(row) then
    return nil
  end
  return row.TuneIds
end

-- Original source @GunsmithFinetuneLogic.lua, lines 126-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:GetEnableTuneFromID]
GunsmithFinetuneLogic.GetEnableTuneFromID = function(itemID, socketGUID, weaponDescription)
  local socketID = GPModularWeaponDescLogic.DecodeSocketIDFromSocketGUID(socketGUID)
  local bEnableFromSocketID = GunsmithFineCavasPointConfig.GetSocketEnable(socketID)
  if not bEnableFromSocketID then
    return
  end
  local tuneIDs = GunsmithFinetuneLogic.GetTuneIDsFromPartID(itemID)
  if isinvalid(tuneIDs) then
    return false
  end
  local keyCount = table.getkeynum(tuneIDs)
  if keyCount < 1 then
    return false
  end
  if isinvalid(weaponDescription) then
    return false
  end
  local bContainedContinue = GunsmithFinetuneLogic._GetContainedContinueFromTuneIDs(tuneIDs)
  if bContainedContinue then
    return true
  end
  for key, value in pairs(tuneIDs) do
    local tuneNodeSocketCount = weaponDescription:GetTuneNodeSocketNamesCount(itemID, socketGUID, value)
    if 1 < tuneNodeSocketCount and tuneNodeSocketCount % 2 > 0 then
      return true
    end
  end
  return false
end

-- Original source @GunsmithFinetuneLogic.lua, lines 172-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:_InternalBuild3DPointItemUIData]
GunsmithFinetuneLogic.InternalBuild3DPointItemUIData = function(itemUIDataContainer, socketData, weaponDescription, weaponActor)
  local itemID = socketData:GetItemID()
  local socketID = socketData:GetSocketID()
  local socketGUID = socketData:GetSocketGUID()
  local bEnable = GunsmithFinetuneLogic.GetEnableTuneFromID(itemID, socketGUID, weaponDescription)
  if not bEnable then
    return
  end
  local itemUIData = itemUIDataContainer:Add()
  itemUIData:SetSocketData(socketData)
  local node = GPModularWeaponDescLogic.GetWeaponPartNodeFromSocketGUID(weaponDescription, socketGUID)
  itemUIData:SetTunePropertryData(node)
  local position = GunsmithFineCavasPointConfig.GetSocketPosition(socketID)
  itemUIData:SetCanvasPosition(position)
end

-- Original source @GunsmithFinetuneLogic.lua, lines 191-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:_InternalBuild3DPointItemUIDataPosition]
GunsmithFinetuneLogic.InternalBuild3DPointItemUIDataPosition = function(itemUIData, weaponActor, viewportGeometry, canvansWidgetGeometry)
  local viewportPosition = itemUIData:GetViewportPosition(weaponActor)
  viewportPosition = viewportGeometry:LocalToAbsolute(viewportPosition)
  local canvasPosition = canvansWidgetGeometry:AbsoluteToLocal(viewportPosition)
  itemUIData:SetDesiredPosition(canvasPosition)
end

-- Original source @GunsmithFinetuneLogic.lua, lines 198-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:_InternalBuildPartOpreationItemUIData]
GunsmithFinetuneLogic.InternalBuildPartOpreationItemUIData = function(itemUIDataContainer, tuneID, socketData, tuneNodePositionCount, weaponDescription)
  local config = WeaponHelperTool.GetTunePartFunctionTableRow(tuneID)
  if isinvalid(config) then
    return
  end
  local itemUIData = itemUIDataContainer:Add()
  itemUIData:SetID(tuneID)
  itemUIData:SetGUID(tuneID)
  itemUIData:SetSliderType(config.SliderType)
  local defaultValue = config.DefaultValue
  local minValue = config.MinValue
  local maxValue = config.MaxValue
  itemUIData:SetValue(defaultValue)
  itemUIData:SetDefaultValue(config.DefaultValue)
  itemUIData:SetMinValue(minValue)
  itemUIData:SetMaxValue(maxValue)
  itemUIData:SetStepValue(config.StepValue)
  itemUIData:SetMeshType(config.TuneMeshType)
  itemUIData:SetEnable(true)
  local mainLocation = WeaponHelperTool.GetTunePartFunctionLocIDTableRowLocation(config.MainLocID)
  local subLocGreaterLocation = WeaponHelperTool.GetTunePartFunctionLocIDTableRowLocation(config.SubLocGreaterID)
  local subLocLessLocation = WeaponHelperTool.GetTunePartFunctionLocIDTableRowLocation(config.SubLocLessID)
  local subLocUnitLocation = WeaponHelperTool.GetTunePartFunctionLocIDTableRowLocation(config.SubLocUnitID)
  itemUIData:SetMainLocation(mainLocation)
  itemUIData:SetSubLocGreaterLocation(subLocGreaterLocation)
  itemUIData:SetSubLocLessLocation(subLocLessLocation)
  itemUIData:SetSubLocUnitLocation(subLocUnitLocation)
  local socketGUID = socketData:GetSocketGUID()
  local tuneValue = 0
  local bWriteValue, tuneValue = weaponDescription:GetTuneNodeValue(socketGUID, tuneID, tuneValue)
  if bWriteValue then
    itemUIData:SetValue(tuneValue)
  end
  local bSliderTypeDiscrete = itemUIData:GetSliderTypeDiscrete()
  if not bSliderTypeDiscrete then
    return
  end
  if tuneNodePositionCount <= 1 then
    itemUIData:SetEnable(false)
    return
  end
  local stepCount = tuneNodePositionCount - 1
  local step = math.floor(maxValue / stepCount)
  local half = math.floor(stepCount / 2)
  local rmin = defaultValue - step * half
  local rmax = defaultValue + step * half
  itemUIData:SetMinValue(rmin)
  itemUIData:SetMaxValue(rmax)
  itemUIData:SetStepValue(step)
end

-- Original source @GunsmithFinetuneLogic.lua, lines 258-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:_GetContainedContinueFromTuneIDs]
GunsmithFinetuneLogic.GetContainedContinueFromTuneIDs = function(tuneIDs)
  for key, value in pairs(tuneIDs) do
    local row = WeaponHelperTool.GetTunePartFunctionTableRow(value)
    if isvalid(row) and row.sliderType == ETuneSliderType.Continue then
      return true
    end
  end
  return false
end

-- Original source @GunsmithFinetuneLogic.lua, lines 269-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:GetAllFinetuneData].<upvalue:GetBuffIconCount>
GunsmithFinetuneLogic.GetAllFinetuneData = function(tuneId, tuneValue)
  if not tuneValue then
    logerror("tuneValue is nil! tuneId:%d", tuneId)
    return 0
  end
  local data = WeaponHelperTool.GetTunePartFunctionTableRow(tuneId)
  if data then
    if tuneValue == data.DefaultValue then
      return 0
    end
    local leftLen = data.DefaultValue - data.MinValue
    local RightLen = data.MaxValue - data.DefaultValue
    local delta = math.abs(data.DefaultValue - tuneValue)
    local leftQuarter = math.floor(leftLen * 0.25)
    local leftHalf = math.floor(leftLen * 0.5)
    local leftThreeQuarters = math.floor(leftLen * 0.75)
    local rightQuarter = math.floor(RightLen * 0.25)
    local rightHalf = math.floor(RightLen * 0.5)
    local rightThreeQuarters = math.floor(RightLen * 0.75)
    if tuneValue > data.DefaultValue then
      if delta > rightThreeQuarters then
        return 4
      elseif delta > rightHalf then
        return 3
      elseif delta > rightQuarter then
        return 2
      else
        return 1
      end
    elseif delta > leftThreeQuarters then
      return 4
    elseif delta > leftHalf then
      return 3
    elseif delta > leftQuarter then
      return 2
    else
      return 1
    end
  end
  logerror("tuneValue error! tuneValue:%d MinValue:%d MaxValue:%d tuneId:%d", tuneValue, data.MinValue, data.MaxValue, tuneId)
  return 0
end

-- Original source @GunsmithFinetuneLogic.lua, lines 318-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:GetFinetuneData]
GunsmithFinetuneLogic.GetFinetuneData = function(weaponDesc, socketGUID, callback, failCallback, questID)
  if weaponDesc == nil or socketGUID == nil then
    logerror("GunsmithFinetuneLogic.GetFinetuneData WeaponDesc == nil or socketGUID == nil!")
    return
  end
  local weaponPart = GPModularWeaponDescLogic.GetWeaponPartNodeFromSocketGUID(weaponDesc, socketGUID)
  if weaponPart == nil then
    logerror("GunsmithFinetuneLogic.GetFinetuneData weaponPart == nil!")
    return
  end

  local function defaultFailCallback()
  end

  failCallback = failCallback or defaultFailCallback
  local bHasFinetuneData = false
  local TuneIds = {}
  local TuneValues = {}
  for index = 0, weaponPart.TuneIds:Num() - 1 do
    table.insert(TuneIds, weaponPart.TuneIds:Get(index))
  end
  for index = 0, weaponPart.TuneValues:Num() - 1 do
    table.insert(TuneValues, weaponPart.TuneValues:Get(index))
  end
  local FinetuneData = {}
  local questNum = 0
  for index = 1, #TuneIds do
    local config = WeaponHelperTool.GetTunePartFunctionTableRow(TuneIds[index])
    if isinvalid(config) then
      logerror("GunsmithFinetuneLogic.GetFinetuneData TuneId not in TunePartFunctionTable! TuneId:", TuneIds[index])
      return
    end
    local DisplayTuneAttributeFunctions = config.DisplayTuneAttributeFunctions
    for index2 = 0, DisplayTuneAttributeFunctions:Num() - 1 do
      local data = DisplayTuneAttributeFunctions:Get(index2)
      local FloatCurvePath = FLuaHelper.SoftObjectPtrToString(data.FloatCurve)
      if not FloatCurvePath or FloatCurvePath == "" then
        logerror("GunsmithFinetuneLogic.GetFinetuneData FloatCurvePath have no configuration! TuneId:", TuneIds[index])
        return
      end
      questNum = questNum + 1
    end
  end
  for index = 1, #TuneIds do
    local config = WeaponHelperTool.GetTunePartFunctionTableRow(TuneIds[index])
    if isinvalid(config) then
      loginfo("GunsmithFinetuneLogic.GetFinetuneData TuneId not in TunePartFunctionTable! TuneId:", TuneIds[index])
      return
    end
    local DisplayTuneAttributeFunctions = config.DisplayTuneAttributeFunctions
    for index2 = 0, DisplayTuneAttributeFunctions:Num() - 1 do
      local data = DisplayTuneAttributeFunctions:Get(index2)
      local FloatCurvePath = FLuaHelper.SoftObjectPtrToString(data.FloatCurve)
      local OnFloatCurveLoadFinished = SafeCallBack(function(configDebuff, attributeName, mapPath2ResIns)
        if mapPath2ResIns and mapPath2ResIns[FloatCurvePath] and TuneValues[index] then
          local realValue = mapPath2ResIns[FloatCurvePath]:GetFloatValue(TuneValues[index])
          local StrVaule = string.format("%.2f", realValue)
          StrVaule = string.gsub(StrVaule, "%.0+$", "")
          if tonumber(StrVaule) ~= 0 then
            local IsDebuff = false
            if configDebuff then
              IsDebuff = 0 < realValue and true or false
            else
              IsDebuff = realValue < 0 and true or false
            end
            table.insert(FinetuneData, {
              AttributeName = attributeName,
              IsDebuff = IsDebuff,
              Vaule = realValue,
              num = GetBuffIconCount(TuneIds[index], TuneValues[index])
            })
          end
        end
        questNum = questNum - 1
        if questNum == 0 then
          callback(FinetuneData, questID)
        end
      end, nil, data.IsDebuff, data.AttributeName)
      if not FloatCurvePath or FloatCurvePath == "" then
        loginfo("GunsmithFinetuneLogic.GetFinetuneData FloatCurvePath have no configuration! TuneId:", TuneIds[index])
        return
      else
        Facade.ResourceManager:AsyncLoadResource(nil, FloatCurvePath, OnFloatCurveLoadFinished)
        bHasFinetuneData = true
      end
    end
  end
  if not bHasFinetuneData then
    failCallback()
  end
end

-- Original source @GunsmithFinetuneLogic.lua, lines 419-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Finetune.GunsmithFinetuneLogic][string:GetAllFinetuneData]
GunsmithFinetuneLogic.GetAllFinetuneData__L419_518 = function(weaponDesc, callback, failCallback)
  if weaponDesc == nil then
    logerror("GunsmithFinetuneLogic.GetAllFinetuneData weaponDesc == nil!")
    return
  end

  local function defaultFailCallback()
  end

  failCallback = failCallback or defaultFailCallback
  local bHasFinetuneData = false
  local weaponParts = weaponDesc.WeaponParts
  local FinetuneData = {}
  local TuneIds = {}
  local TuneValues = {}
  for index = 0, weaponParts:Num() - 1 do
    local weaponPart = weaponParts:Get(index)
    for index2 = 0, weaponPart.TuneIds:Num() - 1 do
      table.insert(TuneIds, weaponPart.TuneIds:Get(index2))
    end
    for index2 = 0, weaponPart.TuneValues:Num() - 1 do
      table.insert(TuneValues, weaponPart.TuneValues:Get(index2))
    end
  end
  local questNum = 0
  for index = 1, #TuneIds do
    local config = WeaponHelperTool.GetTunePartFunctionTableRow(TuneIds[index])
    if isinvalid(config) then
      logerror("GunsmithFinetuneLogic.GetAllFinetuneData TuneId not in TunePartFunctionTable! TuneId:", TuneIds[index])
      return
    end
    local DisplayTuneAttributeFunctions = config.DisplayTuneAttributeFunctions
    for index2 = 0, DisplayTuneAttributeFunctions:Num() - 1 do
      local data = DisplayTuneAttributeFunctions:Get(index2)
      local FloatCurvePath = FLuaHelper.SoftObjectPtrToString(data.FloatCurve)
      if not FloatCurvePath or FloatCurvePath == "" then
        logerror("GunsmithFinetuneLogic.GetAllFinetuneData FloatCurvePath have no configuration! TuneId:", TuneIds[index])
        return
      end
      questNum = questNum + 1
    end
  end
  for index = 1, #TuneIds do
    local config = WeaponHelperTool.GetTunePartFunctionTableRow(TuneIds[index])
    if isinvalid(config) then
      logerror("GunsmithFinetuneLogic.GetAllFinetuneData TuneId not in TunePartFunctionTable! TuneId:", TuneIds[index])
      return
    end
    local DisplayTuneAttributeFunctions = config.DisplayTuneAttributeFunctions
    for index2 = 0, DisplayTuneAttributeFunctions:Num() - 1 do
      local data = DisplayTuneAttributeFunctions:Get(index2)
      local FloatCurvePath = FLuaHelper.SoftObjectPtrToString(data.FloatCurve)
      local OnFloatCurveLoadFinished = SafeCallBack(function(configID, configDebuff, attributeName, mapPath2ResIns)
        if mapPath2ResIns and mapPath2ResIns[FloatCurvePath] and TuneValues[index] then
          local realValue = mapPath2ResIns[FloatCurvePath]:GetFloatValue(TuneValues[index])
          local StrVaule = string.format("%.2f", realValue)
          StrVaule = string.gsub(StrVaule, "%.0+$", "")
          if tonumber(StrVaule) ~= 0 then
            if FinetuneData[configID] then
              FinetuneData[configID].Vaule = FinetuneData[configID].Vaule + realValue
            else
              FinetuneData[configID] = {
                AttributeName = attributeName,
                Vaule = realValue,
                num = GetBuffIconCount(TuneIds[index], TuneValues[index])
              }
            end
            local IsDebuff = false
            if configDebuff then
              IsDebuff = 0 < FinetuneData[configID].Vaule and true or false
            else
              IsDebuff = 0 > FinetuneData[configID].Vaule and true or false
            end
            FinetuneData[configID].IsDebuff = IsDebuff
          end
        end
        questNum = questNum - 1
        if questNum == 0 then
          callback(FinetuneData)
        end
      end, nil, data.Id, data.IsDebuff, data.AttributeName)
      if not FloatCurvePath or FloatCurvePath == "" then
        logerror("GunsmithFinetuneLogic.GetAllFinetuneData FloatCurvePath have no configuration! TuneId:", TuneIds[index])
        return
      else
        Facade.ResourceManager:AsyncLoadResource(nil, FloatCurvePath, OnFloatCurveLoadFinished)
        bHasFinetuneData = true
      end
    end
  end
  if not bHasFinetuneData then
    failCallback()
  end
end

return GunsmithFinetuneLogic
