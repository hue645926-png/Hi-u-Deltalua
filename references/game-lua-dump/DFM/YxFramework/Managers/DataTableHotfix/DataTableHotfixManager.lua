-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager
-- Debug sources: @DataTableHotfixManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DataTableHotfixManager = {}

-- Original source @DataTableHotfixManager.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:Ctor]
DataTableHotfixManager.Ctor = function(self)
  self._callbacks = {}
end

-- Original source @DataTableHotfixManager.lua, lines 29-43.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:AddHotfixCallback]
DataTableHotfixManager.AddHotfixCallback = function(self, tableName, callback, caller)
  if callback == nil then
    return
  end
  local hotfixer = self:GetEnabledDataTableHotfixer()
  if isinvalid(hotfixer) then
    return
  end
  local fcallcak = slua.createDelegate(CreateCPlusCallBack(callback, caller))
  local token = hotfixer:AddHotfixCallback(tableName, fcallcak)
  self._callbacks[token] = fcallcak
  return token
end

-- Original source @DataTableHotfixManager.lua, lines 45-57.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:RemoveHotfixCallback]
DataTableHotfixManager.RemoveHotfixCallback = function(self, token)
  if token == nil then
    return
  end
  local hotfixer = self:GetEnabledDataTableHotfixer()
  if isinvalid(hotfixer) then
    return
  end
  hotfixer:RemoveHotfixCallback(token)
  self._callbacks[token] = nil
end

-- Original source @DataTableHotfixManager.lua, lines 60-68.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:GetHotfixedKeys]
DataTableHotfixManager.GetHotfixedKeys = function(self, tableName)
  local hotfixer = self:GetEnabledDataTableHotfixer()
  if isinvalid(hotfixer) then
    return nil
  end
  local hotfixedData = hotfixer:GetHotfixedDataFromTableName(tableName, true)
  return hotfixedData.Keys
end

-- Original source @DataTableHotfixManager.lua, lines 71-79.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:GetHotfixedPropertyKeys]
DataTableHotfixManager.GetHotfixedPropertyKeys = function(self, tableName)
  local hotfixer = self:GetEnabledDataTableHotfixer()
  if isinvalid(hotfixer) then
    return nil
  end
  local propertyKeys = hotfixer:GetHotfixedPropertyKeysFromTableName(tableName)
  return propertyKeys
end

-- Original source @DataTableHotfixManager.lua, lines 82-98.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:Write]
DataTableHotfixManager.Write = function(self, zipPkg)
  if zipPkg == nil then
    return
  end
  local hotfixer = self:GetEnabledDataTableHotfixer()
  if hotfixer == nil then
    return
  end
  hotfixer:BeginWriteTable(zipPkg.seq, zipPkg.total, zipPkg.idx)
  for key, value in pairs(zipPkg.tables) do
    hotfixer:WriteTableFromParam(value.compress, value.origin_csv_size, value.csv_name, value.hash, value.csv)
  end
  hotfixer:EndWriteTable()
end

-- Original source @DataTableHotfixManager.lua, lines 101-109.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:CollectC2SParam]
DataTableHotfixManager.CollectC2SParam = function(self, token)
  local hotfixer = self:GetEnabledDataTableHotfixer()
  if isinvalid(hotfixer) then
    return nil
  end
  local params = hotfixer:CollectC2SParam(token)
  return params
end

-- Original source @DataTableHotfixManager.lua, lines 111-114.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:GetDataTableHotfixer]
DataTableHotfixManager.GetDataTableHotfixer = function(self)
  local hotfixer = UDataTableHotfixer.Get(GetWorld())
  return hotfixer
end

-- Original source @DataTableHotfixManager.lua, lines 116-127.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:GetEnabledDataTableHotfixer]
DataTableHotfixManager.GetEnabledDataTableHotfixer = function(self)
  local hotfixer = self:GetDataTableHotfixer()
  if isinvalid(hotfixer) then
    return nil
  end
  local bEnabled = self:GetDataTableHotfixerEnabled(hotfixer)
  if not bEnabled then
    return nil
  end
  return hotfixer
end

-- Original source @DataTableHotfixManager.lua, lines 129-140.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:GetDataTableHotfixerEnabled]
DataTableHotfixManager.GetDataTableHotfixerEnabled = function(self, hotfixer)
  if isinvalid(hotfixer) then
    hotfixer = self:GetDataTableHotfixer()
  end
  if isinvalid(hotfixer) then
    return false
  end
  local bEnabled = hotfixer:IsEnable()
  return bEnabled
end

-- Original source @DataTableHotfixManager.lua, lines 142-153.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:GetDataTableHotfixerEnabledDebug]
DataTableHotfixManager.GetDataTableHotfixerEnabledDebug = function(self, hotfixer)
  if isinvalid(hotfixer) then
    hotfixer = self:GetDataTableHotfixer()
  end
  if isinvalid(hotfixer) then
    return false
  end
  local bEnabled = hotfixer:IsEnableDebug()
  return bEnabled
end

-- Original source @DataTableHotfixManager.lua, lines 156-183.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:_UnitTest_1]
DataTableHotfixManager.UnitTest_1 = function(self)
  self._debug_code = setdefault(self._debug_code, 0)
  self._debug_code = self._debug_code + 1
  local hotfixer = self:GetEnabledDataTableHotfixer()
  if hotfixer == nil then
    return
  end
  hotfixer:ProcessBegin()
end

-- Original source @DataTableHotfixManager.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:_UnitTest_3]
DataTableHotfixManager.UnitTest_3 = function(self)
  self.tokent = self:AddHotfixCallback("Quest", self.Callback, self)
end

-- Original source @DataTableHotfixManager.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:_UnitTest_4]
DataTableHotfixManager.UnitTest_4 = function(self)
  self:RemoveHotfixCallback(self.tokent)
end

-- Original source @DataTableHotfixManager.lua, lines 193-197.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:Callback]
DataTableHotfixManager.Callback = function(self, name)
  logframe("DataTableHotfixManager:Callback", name)
end

-- Original source @DataTableHotfixManager.lua, lines 200-218.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:_UnitTest_5]
DataTableHotfixManager.UnitTest_5 = function(self)
  local keys = self:GetHotfixedKeys("Quest")
  if keys == nil then
    return
  end
  for index, value in ipairs(keys) do
    logframe("DataTableHotfix, key:", index, value)
  end
  local props = self:GetHotfixedPropertyKeys("Quest")
  if props == nil then
    return
  end
  for index, value in ipairs(props) do
    logframe("DataTableHotfix, prop:", index, value)
  end
end

-- Original source @DataTableHotfixManager.lua, lines 220-234.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:_UnitTest_6]
DataTableHotfixManager.UnitTest_6 = function(self)
  local t = Facade.TableManager:GetTable("Quest")
  local row_31001 = t["31001"]
  if isvalid(row_31001) then
    logframe("DataTableHotfix 31001, ", row_31001.MapID)
  end
  local row_41001 = t["41001"]
  if isvalid(row_41001) then
    logframe("DataTableHotfix 41001, ", row_41001.MapID)
  else
    logframe("DataTableHotfix 41001 is null")
  end
end

-- Original source @DataTableHotfixManager.lua, lines 236-247.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:_UnitTest_7]
DataTableHotfixManager.UnitTest_7 = function(self)
  logerror("DataTableHotfixManager:_UnitTest_7")
  local t = Facade.TableManager:GetTable("QuestObjectives")
  local row = t["7000102"]
  if isinvalid(row) or isinvalid(row.MapID) then
    return
  end
  for key, value in pairs(row.MapID) do
    logframe("QuestObjectives 7000102, ", key, value)
  end
end

-- Original source @DataTableHotfixManager.lua, lines 249-258.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:_UnitTest_8]
DataTableHotfixManager.UnitTest_8 = function(self)
  logerror("DataTableHotfixManager:_UnitTest_8")
  local token = 1
  local name = "QuestObjectives.csv"
  local header = "MapID"
  local keys = "7000102"
  local values = "(1901,1902)"
  self:_DebugWrite(token, name, header, keys, values)
end

-- Original source @DataTableHotfixManager.lua, lines 260-269.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:_DebugWrite]
DataTableHotfixManager.DebugWrite = function(self, token, name, header, keys, values)
  local hotfixer = self:GetEnabledDataTableHotfixer()
  if hotfixer == nil then
    return
  end
  self._debug_code = setdefault(self._debug_code, 0)
  self._debug_code = self._debug_code + 1
  local hash = tostring(self._debug_code)
  hotfixer:DebugWrite(token, name, hash, header, keys, values)
end

return DataTableHotfixManager
