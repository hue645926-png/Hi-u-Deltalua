-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD
-- Debug sources: @VRamSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VRamSettingLogicHD = {}

-- Original source @VRamSettingLogicHD.lua, lines 27-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:UpdateDropDownEstimatedVRamUsage]
VRamSettingLogicHD.UpdateDropDownEstimatedVRamUsage = function(id, index, bConfirm)
  if not id then
    return
  end
  local VRamPanel = Module.SystemSetting.Field:GetVramPanel()
  if not VRamPanel then
    return
  end
  if not _vramDataTable then
    _vramDataTable = Facade.TableManager:GetTable(_vramDataTablePath)
  end
  if _vramDataTable then
    local NewGameVRam = _pendingEstimatedGameVRam
    if id == "Resolution" then
      local curRes = VideoSettingLogicHD.GetRealResolutionByIndex(CommonSettingLogicHD.GetDataByID("Resolution"))
      local newRes = VideoSettingLogicHD.GetRealResolutionByIndex(index)
      NewGameVRam = _pendingEstimatedGameVRam - _videoSetting:GetMinVRamForCurrentResolution(curRes) + _videoSetting:GetMinVRamForCurrentResolution(newRes)
      VRamPanel:UpdateEstimatedVram(NewGameVRam)
      if bConfirm then
        _pendingEstimatedGameVRam = NewGameVRam
        if index ~= CommonSettingLogicHD.GetDataByID("Resolution") then
          VRamSettingLogicHD.InitQualityPresetVRamForCurrentResolution()
          VRamSettingLogicHD.CalcCurrentQualityTatalVRam(true)
        end
      end
    end
    if id == "SuperResolutionMethod" then
      local method = VideoSettingLogicHD.GetSuperResolutionMethodByIndex(index)
      local oldVRam = _currentQualityTatalVRam
      local scale = 100
      scale = VideoSettingLogicHD.GetResolutionFraction(method, nil) * 100
      local newVRam = VRamSettingLogicHD.CalcCurrentQualityTatalVRam(bConfirm, nil, scale)
      NewGameVRam = NewGameVRam - oldVRam + newVRam
      VRamPanel:UpdateEstimatedVram(NewGameVRam)
      if bConfirm and _pendingEstimatedGameVRam ~= NewGameVRam then
        VRamSettingLogicHD.InitQualityPresetVRamForCurrentResolution()
        _pendingEstimatedGameVRam = NewGameVRam
      end
    end
    if id == "SuperResolutionQualityTSR" then
      local oldVRam = _currentQualityTatalVRam
      local scale = 100
      scale = VideoSettingLogicHD.GetResolutionFraction(1, index + 1) * 100
      local newVRam = VRamSettingLogicHD.CalcCurrentQualityTatalVRam(bConfirm, nil, scale)
      NewGameVRam = NewGameVRam - oldVRam + newVRam
      VRamPanel:UpdateEstimatedVram(NewGameVRam)
      if bConfirm and _pendingEstimatedGameVRam ~= NewGameVRam then
        VRamSettingLogicHD.InitQualityPresetVRamForCurrentResolution()
        _pendingEstimatedGameVRam = NewGameVRam
      end
    end
    if id == "SuperResolutionQualityFSR2" then
      local oldVRam = _currentQualityTatalVRam
      local scale = 100
      scale = VideoSettingLogicHD.GetResolutionFraction(2, index + 1) * 100
      local newVRam = VRamSettingLogicHD.CalcCurrentQualityTatalVRam(bConfirm, nil, scale)
      NewGameVRam = NewGameVRam - oldVRam + newVRam
      VRamPanel:UpdateEstimatedVram(NewGameVRam)
      if bConfirm and _pendingEstimatedGameVRam ~= NewGameVRam then
        VRamSettingLogicHD.InitQualityPresetVRamForCurrentResolution()
        _pendingEstimatedGameVRam = NewGameVRam
      end
    end
    if id == "SuperResolutionQualityDLSS" then
      local oldVRam = _currentQualityTatalVRam
      local scale = 100
      scale = VideoSettingLogicHD.GetResolutionFraction(3, index) * 100
      local newVRam = VRamSettingLogicHD.CalcCurrentQualityTatalVRam(bConfirm, nil, scale)
      NewGameVRam = NewGameVRam - oldVRam + newVRam
      VRamPanel:UpdateEstimatedVram(NewGameVRam)
      if bConfirm and _pendingEstimatedGameVRam ~= NewGameVRam then
        VRamSettingLogicHD.InitQualityPresetVRamForCurrentResolution()
        _pendingEstimatedGameVRam = NewGameVRam
      end
    end
    if id == "SuperResolutionQualityXESS" then
      local oldVRam = _currentQualityTatalVRam
      local scale = 100
      scale = VideoSettingLogicHD.GetResolutionFraction(4, index + 1) * 100
      local newVRam = VRamSettingLogicHD.CalcCurrentQualityTatalVRam(bConfirm, nil, scale)
      NewGameVRam = NewGameVRam - oldVRam + newVRam
      VRamPanel:UpdateEstimatedVram(NewGameVRam)
      if bConfirm and _pendingEstimatedGameVRam ~= NewGameVRam then
        VRamSettingLogicHD.InitQualityPresetVRamForCurrentResolution()
        _pendingEstimatedGameVRam = NewGameVRam
      end
    end
    if id == "SuperResolutionQualityFSR3" then
    end
    if id == "GraphicsPreset" then
      if index == 0 or index == 7 then
        return
      end
      if CommonSettingLogicHD.GetDataByID("GraphicsPreset") == 0 then
        local oldVRam = _currentQualityTatalVRam
        local newVRam = _qualityPresetVRamMap[index]
        NewGameVRam = math.max(0, NewGameVRam - oldVRam + newVRam)
        VRamPanel:UpdateEstimatedVram(NewGameVRam)
      else
        local oldVRam = _qualityPresetVRamMap[CommonSettingLogicHD.GetDataByID("GraphicsPreset")]
        local newVRam = _qualityPresetVRamMap[index]
        NewGameVRam = math.max(0, NewGameVRam - oldVRam + newVRam)
        VRamPanel:UpdateEstimatedVram(NewGameVRam)
      end
      if bConfirm then
        _pendingEstimatedGameVRam = NewGameVRam
        _currentQualityTatalVRam = _qualityPresetVRamMap[index]
      end
      return
    end
    local foundData = _vramDataTable[id]
    if foundData then
      local rawCurVRam
      rawCurVRam = foundData.VRamUsageLevels[CommonSettingLogicHD.GetDataByID(id) + 1]
      local curVRam = VRamSettingLogicHD.CalcVRamAffectedByResAndRenderScale(rawCurVRam, foundData.bAffectedByResolution, nil, nil, foundData.ResolutionFactor, foundData.bAffectedByRenderScale, nil, nil, foundData.RenderScaleFactor)
      local rawVRam = foundData.VRamUsageLevels[index + 1]
      local VRam = VRamSettingLogicHD.CalcVRamAffectedByResAndRenderScale(rawVRam, foundData.bAffectedByResolution, nil, nil, foundData.ResolutionFactor, foundData.bAffectedByRenderScale, nil, nil, foundData.RenderScaleFactor)
      if curVRam and VRam then
        NewGameVRam = math.max(0, NewGameVRam - curVRam + VRam)
      end
      VRamPanel:UpdateEstimatedVram(NewGameVRam)
      if bConfirm then
        _pendingEstimatedGameVRam = NewGameVRam
        if _qualityTable then
          for _, row in pairs(_qualityTable) do
            if row.SettingID == id then
              _currentQualityTatalVRam = _currentQualityTatalVRam - curVRam + VRam
            end
          end
        end
      end
    end
  end
end

-- Original source @VRamSettingLogicHD.lua, lines 197-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:UpdateSwitcherEstimatedVRamUsage]
VRamSettingLogicHD.UpdateSwitcherEstimatedVRamUsage = function(id, bActive)
  local VRamPanel = Module.SystemSetting.Field:GetVramPanel()
  if not VRamPanel then
    return
  end
  if not _vramDataTable then
    _vramDataTable = Facade.TableManager:GetTable(_vramDataTablePath)
  end
  if _vramDataTable then
    local foundData = _vramDataTable[id]
    if foundData then
      local rawVRam = foundData.VramUsage
      local VRam = VRamSettingLogicHD.CalcVRamAffectedByResAndRenderScale(rawVRam, foundData.bAffectedByResolution, nil, nil, foundData.ResolutionFactor, foundData.bAffectedByRenderScale, nil, nil, foundData.RenderScaleFactor)
      if bActive then
        local NewGameVRam = math.max(0, _pendingEstimatedGameVRam + VRam)
        VRamPanel:UpdateEstimatedVram(NewGameVRam)
        _pendingEstimatedGameVRam = NewGameVRam
      else
        local NewGameVRam = math.max(0, _pendingEstimatedGameVRam - VRam)
        VRamPanel:UpdateEstimatedVram(NewGameVRam)
        _pendingEstimatedGameVRam = NewGameVRam
      end
    end
  end
end

-- Original source @VRamSettingLogicHD.lua, lines 225-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:UpdateSliderEstimatedVRamUsage]
VRamSettingLogicHD.UpdateSliderEstimatedVRamUsage = function(id, inValue)
  local VRamPanel = Module.SystemSetting.Field:GetVramPanel()
  if not VRamPanel then
    return
  end
  if not _vramDataTable then
    _vramDataTable = Facade.TableManager:GetTable(_vramDataTablePath)
  end
  if _vramDataTable then
    local NewGameVRam = _pendingEstimatedGameVRam
    if id == "RenderScale" then
      local oldVRam = _currentQualityTatalVRam
      VRamSettingLogicHD.CalcCurrentQualityTatalVRam(true)
      NewGameVRam = NewGameVRam - oldVRam + _currentQualityTatalVRam
      VRamPanel:UpdateEstimatedVram(NewGameVRam)
      _pendingEstimatedGameVRam = NewGameVRam
    end
    local foundData = _vramDataTable[id]
    local Row = SettingDataTableLogicHD.GetDataTableRow(id)
    if foundData and Row then
      local rawCurVRam = CommonSettingLogicHD.GetDataByID(id) / (Row.Max - Row.Min) * (foundData.MaxVRamUsage - foundData.MinVRamUsage) + foundData.MinVRamUsage
      local rawVRam = inValue / (Row.Max - Row.Min) * (foundData.MaxVRamUsage - foundData.MinVRamUsage) + foundData.MinVRamUsage
      NewGameVRam = math.max(0, NewGameVRam - VRamSettingLogicHD.CalcVRamAffectedByResAndRenderScale(rawCurVRam - rawVRam, foundData.bAffectedByResolution, nil, nil, foundData.ResolutionFactor, foundData.bAffectedByRenderScale, nil, nil, foundData.RenderScaleFactor))
      VRamPanel:UpdateEstimatedVram(NewGameVRam)
      _pendingEstimatedGameVRam = NewGameVRam
    end
  end
end

-- Original source @VRamSettingLogicHD.lua, lines 259-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:CalcVRamAffectedByResAndRenderScale]
VRamSettingLogicHD.CalcVRamAffectedByResAndRenderScale = function(inVRam, bAffectedByRes, oldRes, newRes, resFactor, bAffectedByRenderScale, oldScale, newScale, renderScaleFactor)
  local result = inVRam or 0
  if bAffectedByRes then
    local _newRes = newRes or VideoSettingLogicHD.GetRealResolutionByIndex(CommonSettingLogicHD.GetDataByID("Resolution"))
    local _oldRes = oldRes or {X = 1920, Y = 1080}
    if (_newRes.X ~= _oldRes.X or _newRes.Y ~= _oldRes.Y) and 0 < _videoSetting:GetMinVRamForCurrentResolution(_oldRes) then
      result = result * (_videoSetting:GetMinVRamForCurrentResolution(_newRes) / _videoSetting:GetMinVRamForCurrentResolution(_oldRes)) * resFactor
    end
  end
  if bAffectedByRenderScale then
    local _newScale = newScale or CommonSettingLogicHD.GetDataByID("RenderScale")
    local _oldScale = oldScale or 100
    if _newScale ~= _oldScale then
      result = result * _newScale / _oldScale * renderScaleFactor
    end
  end
  return result
end

-- Original source @VRamSettingLogicHD.lua, lines 288-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:InitQualityPresetVRamForCurrentResolution]
VRamSettingLogicHD.InitQualityPresetVRamForCurrentResolution = function()
  _qualityPresetVRamMap = {}
  if not _vramDataTable then
    _vramDataTable = Facade.TableManager:GetTable(_vramDataTablePath)
  end
  if _vramDataTable then
    if not _qualityTable then
      _qualityTable = Facade.TableManager:GetTable(_qualityTablePath)
    end
    if _qualityTable then
      for _, row in pairs(_qualityTable) do
        local itemRowData = _vramDataTable[row.SettingID]
        if itemRowData then
          do
            local function readByLevel(level, i)
              local itemRawVram = itemRowData.VRamUsageLevels[level]
              
              local itemVRam = VRamSettingLogicHD.CalcVRamAffectedByResAndRenderScale(itemRawVram, itemRowData.bAffectedByResolution, nil, nil, itemRowData.ResolutionFactor, itemRowData.bAffectedByRenderScale, nil, nil, itemRowData.RenderScaleFactor)
              if _qualityPresetVRamMap[i] then
                _qualityPresetVRamMap[i] = _qualityPresetVRamMap[i] + itemVRam
              else
                _qualityPresetVRamMap[i] = itemVRam
              end
            end
            
            for level = 1, 6 do
              readByLevel(level, level)
            end
            readByLevel(_videoSetting.BenchmarkLevel, 8)
          end
        end
      end
    end
  end
end

-- Original source @VRamSettingLogicHD.lua, lines 332-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:CalcCurrentQualityTatalVRam]
VRamSettingLogicHD.CalcCurrentQualityTatalVRam = function(bConfirm, newRes, newScale)
  local tempTatalVRam = 0
  if not _vramDataTable then
    _vramDataTable = Facade.TableManager:GetTable(_vramDataTablePath)
  end
  if _vramDataTable then
    if not _qualityTable then
      _qualityTable = Facade.TableManager:GetTable(_qualityTablePath)
    end
    if _qualityTable then
      for _, row in pairs(_qualityTable) do
        local itemRowData = _vramDataTable[row.SettingID]
        if itemRowData then
          local curitemVRam = VRamSettingLogicHD.CalcVRamAffectedByResAndRenderScale(itemRowData.VRamUsageLevels[CommonSettingLogicHD.GetDataByID(row.SettingID)], itemRowData.bAffectedByResolution, nil, newRes, itemRowData.ResolutionFactor, itemRowData.bAffectedByRenderScale, nil, newScale, itemRowData.RenderScaleFactor)
          tempTatalVRam = tempTatalVRam + curitemVRam
        end
      end
    end
  end
  if bConfirm then
    _currentQualityTatalVRam = tempTatalVRam
  end
  return tempTatalVRam
end

-- Original source @VRamSettingLogicHD.lua, lines 364-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:InitVRamUsage]
VRamSettingLogicHD.InitVRamUsage = function()
  local VRamPanel = Module.SystemSetting.Field:GetVramPanel()
  if VRamPanel then
    _curEstimatedGameVRam = VRamSettingLogicHD.GetGameVRam()
    _pendingEstimatedGameVRam = _curEstimatedGameVRam
    VRamPanel:ReloadVRam()
    VRamPanel:UpdateEstimatedVram(_curEstimatedGameVRam)
  end
end

-- Original source @VRamSettingLogicHD.lua, lines 374-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:ResetVRamUsage]
VRamSettingLogicHD.ResetVRamUsage = function()
  local VRamPanel = Module.SystemSetting.Field:GetVramPanel()
  if VRamPanel then
    VRamPanel:UpdateEstimatedVram(_curEstimatedGameVRam)
    _pendingEstimatedGameVRam = _curEstimatedGameVRam
  end
end

-- Original source @VRamSettingLogicHD.lua, lines 382-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:ApplyVRamUsage]
VRamSettingLogicHD.ApplyVRamUsage = function()
  _curEstimatedGameVRam = _pendingEstimatedGameVRam
end

-- Original source @VRamSettingLogicHD.lua, lines 386-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:GetTotalVRam]
VRamSettingLogicHD.GetTotalVRam = function()
  local systemInfoHD = UVideoSettingHelper.GetSystemInfoHD()
  return systemInfoHD.VRam
end

-- Original source @VRamSettingLogicHD.lua, lines 391-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:GetCurrentUsedVRam]
VRamSettingLogicHD.GetCurrentUsedVRam = function()
  return UHardwareParamHelper:GetCurrentUsedVideoMemory() / 1024
end

-- Original source @VRamSettingLogicHD.lua, lines 395-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:GetGameVRam]
VRamSettingLogicHD.GetGameVRam = function()
  return UHardwareParamHelper:GetGameUsedVideoMemory() / 1024
end

-- Original source @VRamSettingLogicHD.lua, lines 401-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:Init]
VRamSettingLogicHD.Init = function()
  VRamSettingLogicHD.InitQualityPresetVRamForCurrentResolution()
  VRamSettingLogicHD.CalcCurrentQualityTatalVRam(true)
  _hHoveringDropDownChanged = Module.SystemSetting.Config.Event.evtHoveringDropDownChangedHD:AddListener(VRamSettingLogicHD.UpdateDropDownEstimatedVRamUsage)
end

-- Original source @VRamSettingLogicHD.lua, lines 408-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD][string:Uninit]
VRamSettingLogicHD.Uninit = function()
  if _hHoveringDropDownChanged then
    Module.SystemSetting.Config.Event.evtHoveringDropDownChangedHD:RemoveListenerByHandle(_hHoveringDropDownChanged)
    _hHoveringDropDownChanged = nil
  end
end

return VRamSettingLogicHD
