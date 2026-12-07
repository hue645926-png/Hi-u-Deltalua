-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingDataTableLogicHD
-- Debug sources: @SettingDataTableLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingDataTableLogicHD = {}

-- Original source @SettingDataTableLogicHD.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingDataTableLogicHD][string:GetDataTableName]
SettingDataTableLogicHD.GetDataTableName = function(inSettingGameType)
  if inSettingGameType == ESettingGameType.BlackHawkDown then
    return _dataTablePath_BHD
  else
    return _dataTablePath_DF
  end
end

-- Original source @SettingDataTableLogicHD.lua, lines 27-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingDataTableLogicHD][string:GetDataTableRow]
SettingDataTableLogicHD.GetDataTableRow = function(id)
  if IsPS5Family() and table.contains(_dataSonyPolicyList, id) then
    id = id .. "_Sony"
  end
  if IsXboxSeries() and table.contains(_dataXSXCrossList, id) then
    id = id .. "_XSX"
  end
  if not _dataTable then
    _dataTable = Facade.TableManager:GetTable(_dataTablePath_DF)
  end
  if not _dataTable_BHD then
    _dataTable_BHD = Facade.TableManager:GetTable(_dataTablePath_BHD)
  end
  local foundData = _dataTable[id]
  if not foundData and _dataTable_BHD then
    foundData = _dataTable_BHD[id]
  end
  assert(foundData, "Can not find setting data: " .. id)
  return foundData
end

-- Original source @SettingDataTableLogicHD.lua, lines 52-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingDataTableLogicHD][string:GetApplyMode]
SettingDataTableLogicHD.GetApplyMode = function(id)
  local Row = SettingDataTableLogicHD.GetDataTableRow(id)
  return Row.ApplyMode
end

return SettingDataTableLogicHD
