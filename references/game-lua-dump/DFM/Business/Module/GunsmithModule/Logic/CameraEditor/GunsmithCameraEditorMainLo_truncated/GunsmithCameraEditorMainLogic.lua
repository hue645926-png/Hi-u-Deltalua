-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.CameraEditor.GunsmithCameraEditorMainLo<truncated>
-- Debug sources: @GunsmithCameraEditorMainLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithCameraEditorMainLo_truncated = {}

-- Original source @GunsmithCameraEditorMainLogic.lua, lines 14-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.CameraEditor.GunsmithCameraEditorMainLo<truncated>][string:OpenMainUI]
GunsmithCameraEditorMainLo_truncated.OpenMainUI = function()
  local uiContext = GunsmithUIContextLogic.GetUIContext()
  if uiContext == nil then
    return
  end
  local uiParam = uiContext:GetUIParam()
  if uiParam == nil then
    return
  end
  Module.Gunsmith:OpenStackUIWithParam(UIName2ID.GunsmithCameraEditorMainUI, uiParam)
end

-- Original source @GunsmithCameraEditorMainLogic.lua, lines 27-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.CameraEditor.GunsmithCameraEditorMainLo<truncated>][string:ProcessMainUIData]
GunsmithCameraEditorMainLo_truncated.ProcessMainUIData = function(itemUIDataContainer, cameraParam)
  itemUIDataContainer:Reset()
  for key, value in pairs(EGunsmithCameraEditorMainUIConfig) do
    GunsmithCameraEditorMainLogic.ProcessMainItemUIData(itemUIDataContainer, value, cameraParam)
  end
  itemUIDataContainer:SortFromSortID()
end

-- Original source @GunsmithCameraEditorMainLogic.lua, lines 35-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.CameraEditor.GunsmithCameraEditorMainLo<truncated>][string:ProcessMainItemUIData]
GunsmithCameraEditorMainLo_truncated.ProcessMainItemUIData = function(itemUIDataContainer, key, cameraParam)
  local itemUIData = itemUIDataContainer:Add()
  local value = GunsmithCameraEditorMainLogic.GetValue(cameraParam, key)
  itemUIData:SetKey(key)
  itemUIData:SetValue(value)
  itemUIData:SetGUID(key)
end

-- Original source @GunsmithCameraEditorMainLogic.lua, lines 43-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.CameraEditor.GunsmithCameraEditorMainLo<truncated>][string:GetValueTypeByKey]
GunsmithCameraEditorMainLo_truncated.GetValueTypeByKey = function(key)
  local valueType = EGunsmithCameraEditorMainItemUIDataType.NumberType
  if key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_bOpen or key == EGunsmithCameraEditorMainUIConfig.bAutoSize then
    valueType = EGunsmithCameraEditorMainItemUIDataType.BooleanType
  end
  return valueType
end

-- Original source @GunsmithCameraEditorMainLogic.lua, lines 52-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.CameraEditor.GunsmithCameraEditorMainLo<truncated>][string:SetValue]
GunsmithCameraEditorMainLo_truncated.SetValue = function(cameraParam, key, text)
  local value = text
  local valueType = GunsmithCameraEditorMainLogic.GetValueTypeByKey(key)
  if valueType == EGunsmithCameraEditorMainItemUIDataType.NumberType then
    value = UWeaponAssemblyBPLibrary.TextToFloat(text)
  end
  local mobileDOFInfo = cameraParam.MobileDOFInfo
  if key == EGunsmithCameraEditorMainUIConfig.Rotation_Pitch then
    local rotation = cameraParam.Rotation
    rotation.Pitch = value
    cameraParam.Rotation = rotation
  elseif key == EGunsmithCameraEditorMainUIConfig.Rotation_Yaw then
    local rotation = cameraParam.Rotation
    rotation.Yaw = value
    cameraParam.Rotation = rotation
  elseif key == EGunsmithCameraEditorMainUIConfig.Rotation_Roll then
    local rotation = cameraParam.Rotation
    rotation.Roll = value
    cameraParam.Rotation = rotation
  elseif key == EGunsmithCameraEditorMainUIConfig.Offset_X then
    local offset = cameraParam.Offset
    offset.X = value
    cameraParam.Offset = offset
  elseif key == EGunsmithCameraEditorMainUIConfig.Offset_Y then
    local offset = cameraParam.Offset
    offset.Y = value
    cameraParam.Offset = offset
  elseif key == EGunsmithCameraEditorMainUIConfig.Offset_Z then
    local offset = cameraParam.Offset
    offset.Z = value
    cameraParam.Offset = offset
  elseif key == EGunsmithCameraEditorMainUIConfig.CameraDistance then
    cameraParam.CameraDistance = value
  elseif key == EGunsmithCameraEditorMainUIConfig.FOV then
    cameraParam.FOV = value
  elseif key == EGunsmithCameraEditorMainUIConfig.LerpSpeed then
    cameraParam.LerpSpeed = value
  elseif key == EGunsmithCameraEditorMainUIConfig.FocusCenterOffset_X then
    local offset = cameraParam.FocusCenterOffset
    offset.X = value
    cameraParam.FocusCenterOffset = offset
  elseif key == EGunsmithCameraEditorMainUIConfig.FocusCenterOffset_Y then
    local offset = cameraParam.FocusCenterOffset
    offset.Y = value
    cameraParam.FocusCenterOffset = offset
  elseif key == EGunsmithCameraEditorMainUIConfig.FocusCenterOffset_Z then
    local offset = cameraParam.FocusCenterOffset
    offset.Z = value
    cameraParam.FocusCenterOffset = offset
  elseif key == EGunsmithCameraEditorMainUIConfig.FocusCenterDistanceRatio then
    cameraParam.FocusCenterDistanceRatio = value
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_bOpen then
    mobileDOFInfo.bOpen = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_DOFFocalRegion then
    mobileDOFInfo.DOFFocalRegion = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_DOFNearRegion then
    mobileDOFInfo.DOFNearRegion = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_DOFFarRegion then
    mobileDOFInfo.DOFFarRegion = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_DOFScale then
    mobileDOFInfo.DOFScale = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_DOFNearBlurSize then
    mobileDOFInfo.DOFNearBlurSize = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_DOFFarBlurSize then
    mobileDOFInfo.DOFFarBlurSize = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.DepthOfFieldSensorWidth then
    mobileDOFInfo.DepthOfFieldSensorWidth = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.DepthOfFieldSqueezeFactor then
    mobileDOFInfo.DepthOfFieldSqueezeFactor = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.DepthOfFieldFocalDistance then
    mobileDOFInfo.DepthOfFieldFocalDistance = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.DepthOfFieldDepthBlurAmount then
    mobileDOFInfo.DepthOfFieldDepthBlurAmount = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.DepthOfFieldDepthBlurRadius then
    mobileDOFInfo.DepthOfFieldDepthBlurRadius = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.DepthOfFieldFstop then
    mobileDOFInfo.DepthOfFieldFstop = value
    cameraParam.MobileDOFInfo = mobileDOFInfo
  elseif key == EGunsmithCameraEditorMainUIConfig.bAutoSize then
    cameraParam.bAutoSize = value
  end
end

-- Original source @GunsmithCameraEditorMainLogic.lua, lines 174-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.CameraEditor.GunsmithCameraEditorMainLo<truncated>][string:GetValue]
GunsmithCameraEditorMainLo_truncated.GetValue = function(cameraParam, key)
  if key == EGunsmithCameraEditorMainUIConfig.Rotation_Pitch then
    local rotation = cameraParam.Rotation
    return rotation.Pitch
  elseif key == EGunsmithCameraEditorMainUIConfig.Rotation_Yaw then
    local rotation = cameraParam.Rotation
    return rotation.Yaw
  elseif key == EGunsmithCameraEditorMainUIConfig.Rotation_Roll then
    local rotation = cameraParam.Rotation
    return rotation.Roll
  elseif key == EGunsmithCameraEditorMainUIConfig.Offset_X then
    local offset = cameraParam.Offset
    return offset.X
  elseif key == EGunsmithCameraEditorMainUIConfig.Offset_Y then
    local offset = cameraParam.Offset
    return offset.Y
  elseif key == EGunsmithCameraEditorMainUIConfig.Offset_Z then
    local offset = cameraParam.Offset
    return offset.Z
  elseif key == EGunsmithCameraEditorMainUIConfig.CameraDistance then
    return cameraParam.CameraDistance
  elseif key == EGunsmithCameraEditorMainUIConfig.FOV then
    return cameraParam.FOV
  elseif key == EGunsmithCameraEditorMainUIConfig.LerpSpeed then
    return cameraParam.LerpSpeed
  elseif key == EGunsmithCameraEditorMainUIConfig.FocusCenterOffset_X then
    local offset = cameraParam.FocusCenterOffset
    return offset.X
  elseif key == EGunsmithCameraEditorMainUIConfig.FocusCenterOffset_Y then
    local offset = cameraParam.FocusCenterOffset
    return offset.Y
  elseif key == EGunsmithCameraEditorMainUIConfig.FocusCenterOffset_Z then
    local offset = cameraParam.FocusCenterOffset
    return offset.Z
  elseif key == EGunsmithCameraEditorMainUIConfig.FocusCenterDistanceRatio then
    return cameraParam.FocusCenterDistanceRatio
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_bOpen then
    return cameraParam.MobileDOFInfo.bOpen
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_DOFFocalRegion then
    return cameraParam.MobileDOFInfo.DOFFocalRegion
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_DOFNearRegion then
    return cameraParam.MobileDOFInfo.DOFNearRegion
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_DOFFarRegion then
    return cameraParam.MobileDOFInfo.DOFFarRegion
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_DOFScale then
    return cameraParam.MobileDOFInfo.DOFScale
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_DOFNearBlurSize then
    return cameraParam.MobileDOFInfo.DOFNearBlurSize
  elseif key == EGunsmithCameraEditorMainUIConfig.MobileDOFInfo_DOFFarBlurSize then
    return cameraParam.MobileDOFInfo.DOFFarBlurSize
  elseif key == EGunsmithCameraEditorMainUIConfig.DepthOfFieldSensorWidth then
    return cameraParam.MobileDOFInfo.DepthOfFieldSensorWidth
  elseif key == EGunsmithCameraEditorMainUIConfig.DepthOfFieldSqueezeFactor then
    return cameraParam.MobileDOFInfo.DepthOfFieldSqueezeFactor
  elseif key == EGunsmithCameraEditorMainUIConfig.DepthOfFieldFocalDistance then
    return cameraParam.MobileDOFInfo.DepthOfFieldFocalDistance
  elseif key == EGunsmithCameraEditorMainUIConfig.DepthOfFieldDepthBlurAmount then
    return cameraParam.MobileDOFInfo.DepthOfFieldDepthBlurAmount
  elseif key == EGunsmithCameraEditorMainUIConfig.DepthOfFieldDepthBlurRadius then
    return cameraParam.MobileDOFInfo.DepthOfFieldDepthBlurRadius
  elseif key == EGunsmithCameraEditorMainUIConfig.DepthOfFieldFstop then
    return cameraParam.MobileDOFInfo.DepthOfFieldFstop
  elseif key == EGunsmithCameraEditorMainUIConfig.bAutoSize then
    return cameraParam.bAutoSize
  end
end

return GunsmithCameraEditorMainLo_truncated
