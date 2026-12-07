-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaMemTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaMemTool = {}

-- Original source @LuaMemTool.lua, lines 1-3.
-- First live path: PRIMARY._G[string:gFindTablesByCName].<upvalue:log>
LuaMemTool.gFindTablesByCName = function(...)
  loginfo("[LuaMemTool]", ...)
end

-- Original source @LuaMemTool.lua, lines 52-54.
-- First live path: PRIMARY._G[string:gClassifyAllTables].<upvalue:check_table_is_pb>
LuaMemTool.gClassifyAllTables = function(tbl)
  return rawget(tbl, "__pairs") == __pb_pairs
end

-- Original source @LuaMemTool.lua, lines 56-419.
-- First live path: PRIMARY._G[string:gClassifyAllTables]
LuaMemTool.gClassifyAllTables__L56_419 = function(minimum_total_pairs, min_occurrence_rate, minimum_other_pairs)
  minimum_total_pairs = minimum_total_pairs or 5000
  min_occurrence_rate = min_occurrence_rate or 25
  minimum_other_pairs = minimum_other_pairs or 1000
  local maximum_average_kv = 100
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.LuaDataTableCheckLargeIteration 0")
  collectgarbage("collect")
  collectgarbage("collect")
  local t1 = os.clock()
  collectgarbage("collect")
  local fullGCCost = os.clock() - t1
  local mem = collectgarbage("count")
  local total_pairs = 0
  local pb_total_pairs = 0
  processed_tables = {}
  local categories = {}
  local default_category = "default"
  local lazy_category = "lazy"
  categories[default_category] = {
    count = 0,
    total_pairs = 0,
    has_cname = false,
    tables = {}
  }

  local function traverse_and_classify(tbl, processed, from_1, from_2, from_3)
    if processed[tbl] then
      return
    end
    processed[tbl] = true
    local category, postfix
    local has_cname = false
    if tbl.__lazy then
      postfix = lazy_category
    elseif rawget(tbl, "_cname") then
      postfix = rawget(tbl, "_cname")
      has_cname = true
    else
      if tbl.__name then
        postfix = tbl.__name
      else
      end
    end
    if type(postfix) ~= "string" then
      postfix = default_category
    end
    local from
    if from_1 then
      from = from_1 .. "." .. from_2 .. "." .. from_3
    elseif from_2 then
      from = from_2 .. "." .. from_3
    else
      from = from_3
    end
    if postfix == default_category or postfix == lazy_category then
      category = from .. "@" .. postfix
    else
      category = postfix
    end
    if not categories[category] then
      categories[category] = {
        count = 0,
        total_pairs = 0,
        has_cname = has_cname,
        tables = {}
      }
    end
    local pair_count = 0
    for key, value in pairs(tbl) do
      pair_count = pair_count + 1
    end
    categories[category].count = categories[category].count + 1
    categories[category].total_pairs = categories[category].total_pairs + pair_count
    table.insert(categories[category].tables, tbl)
    if check_table_is_pb(tbl) then
      pb_total_pairs = pb_total_pairs + pair_count
    end
    total_pairs = total_pairs + pair_count
    for key, value in pairs(tbl) do
      if type(value) == "table" then
        if type(key) == "number" then
          key = "ArrayIdx"
        elseif type(key) ~= "string" then
          key = tostring(key)
        end
        traverse_and_classify(value, processed, from_2, from_3, key)
      elseif type(value) == "userdata" then
        local userValue = debug.getuservalue(value)
        if type(userValue) == "table" then
          if type(key) == "number" then
            key = "ArrayIdx"
          elseif type(key) ~= "string" then
            key = tostring(key)
          end
          traverse_and_classify(userValue, processed, from_2, from_3, key .. "[UserValue]")
        end
      end
    end
  end

  traverse_and_classify(_G, processed_tables, nil, nil, "_G")
  traverse_and_classify(debug.getregistry(), processed_tables, nil, nil, "registry")
  local reserver_fields = {
    _cname = true,
    _has_destroy_ = true,
    _meta_ = true
  }

  local function generate_field_definition(category, stats)
    if #stats.tables == 0 then
      return ""
    end
    local unique_keys = {}
    local unique_keys_is_float = {}
    local key_occurrence_count = {}
    local table_count = #stats.tables
    for _, tbl in ipairs(stats.tables) do
      if not rawget(tbl, "__ismeta") then
        for key, value in pairs(tbl) do
          if type(key) == "string" then
            local value_type = type(value)
            if value_type == "number" then
              local sample_value = value
              if math.type(sample_value) == "float" then
                unique_keys_is_float[key] = true
              end
            end
            if not unique_keys[key] and value_type ~= "function" then
              unique_keys[key] = value_type
            end
            if value_type ~= "function" then
              key_occurrence_count[key] = (key_occurrence_count[key] or 0) + 1
            end
          end
        end
      end
    end
    local sorted_keys = {}
    for key in pairs(unique_keys) do
      table.insert(sorted_keys, key)
    end
    table.sort(sorted_keys)
    local bLuaObject = stats.has_cname
    local valid_keys = {}
    for _, key in ipairs(sorted_keys) do
      local occurrence_rate = key_occurrence_count[key] / table_count * 100
      if occurrence_rate > min_occurrence_rate and (not bLuaObject or not reserver_fields[key]) then
        table.insert(valid_keys, key)
      end
    end
    local output = ""
    local function_name = bLuaObject and "OverrideClassByDynamicUD" or "MakeDynamicUDClass"
    if bLuaObject then
      output = function_name .. "(" .. category .. ", \n"
    else
      output = function_name .. "(\"" .. category .. "\", \n"
    end
    local valid_index = 0
    for i, key in ipairs(sorted_keys) do
      local lua_type = unique_keys[key]
      local field_type
      if lua_type == "number" then
        if unique_keys_is_float[key] then
          field_type = "FieldType.Number"
        else
          field_type = "FieldType.Integer"
        end
      elseif lua_type == "integer" then
        field_type = "FieldType.Integer"
      elseif lua_type == "string" then
        field_type = "FieldType.String"
      elseif lua_type == "boolean" then
        field_type = "FieldType.Boolean"
      elseif lua_type == "table" then
        field_type = "FieldType.Table"
      elseif lua_type == "userdata" then
        field_type = "FieldType.Userdata"
      elseif lua_type == "function" then
        field_type = "FieldType.Function"
      else
        field_type = "FieldType.Userdata"
      end
      local occurrence_rate = key_occurrence_count[key] / table_count * 100
      if occurrence_rate > min_occurrence_rate then
        valid_index = valid_index + 1
        if valid_index == #valid_keys then
          output = output .. string.format("    {\"%s\", %s}  -- %.2f%%\n", key, field_type, occurrence_rate)
        else
          output = output .. string.format("    {\"%s\", %s},  -- %.2f%%\n", key, field_type, occurrence_rate)
        end
      else
        output = output .. string.format("    -- {\"%s\", %s},  -- %.2f%%\n", key, field_type, occurrence_rate)
      end
    end
    output = output .. ")"
    return output
  end

  local ULuaSubsystem = import("LuaSubsystem")
  local saveDir = ULuaSubsystem.Convert2PublicSavedPath() .. "LuaMem/"
  if not ULuaExtension.Ext_DirectoryExists(saveDir) then
    ULuaExtension.Ext_MakeDirectory(saveDir)
  end
  local timestamp = tostring(os.date("%Y-%m-%d %H-%M-%S"))
  local snapshotFileNameFormat = "LuaMem %s.csv"
  local fieldDefFileNameFormat = "LuaMem %s_FieldDefinitions.txt"
  local savePath = saveDir .. string.format(snapshotFileNameFormat, timestamp)
  local fieldDefPath = saveDir .. string.format(fieldDefFileNameFormat, timestamp)
  local file = io.open(savePath, "w")
  if not file then
    error("无法创建CSV文件")
  end
  local fieldDefFile = io.open(fieldDefPath, "w")
  if not fieldDefFile then
    file:close()
    error("无法创建字段定义文件")
  end
  file:write("Category,num,average_kv,total_kv\n")
  fieldDefFile:write("-- Lua Table Field Definitions\n")
  fieldDefFile:write("-- Generated at: " .. timestamp .. "\n")
  fieldDefFile:write("-- Minimum occurrence rate: " .. min_occurrence_rate .. "%\n")
  fieldDefFile:write("-- Field definition threshold: " .. minimum_total_pairs .. "\n")
  fieldDefFile:write("-- Merge to other threshold: " .. minimum_other_pairs .. "\n")
  fieldDefFile:write("\n")
  local other_category = "other"
  categories[other_category] = {
    count = 0,
    total_pairs = 0,
    has_cname = false,
    tables = {}
  }
  for category, stats in pairs(categories) do
    if category ~= other_category and minimum_other_pairs > stats.total_pairs then
      categories[other_category].count = categories[other_category].count + stats.count
      categories[other_category].total_pairs = categories[other_category].total_pairs + stats.total_pairs
    end
  end
  local sorted_categories = {}
  for category, stats in pairs(categories) do
    if category ~= other_category and minimum_other_pairs <= stats.total_pairs then
      table.insert(sorted_categories, {category = category, stats = stats})
    end
  end
  table.sort(sorted_categories, function(a, b)
    return a.stats.total_pairs > b.stats.total_pairs
  end)
  log("开始生成字段定义（最小出现率: " .. min_occurrence_rate .. "%，字段定义阈值: " .. minimum_total_pairs .. "，合并到other阈值: " .. minimum_other_pairs .. "）")
  for _, item in ipairs(sorted_categories) do
    local category = item.category
    local stats = item.stats
    local avg_pairs = stats.total_pairs / stats.count
    local safe_category = string.gsub(category, ",", ";")
    file:write(string.format("%s,%d,%.2f,%d\n", safe_category, stats.count, avg_pairs, stats.total_pairs))
    if minimum_total_pairs <= stats.total_pairs and maximum_average_kv > avg_pairs then
      local field_def = generate_field_definition(category, stats)
      fieldDefFile:write("-- ========================================\n")
      fieldDefFile:write(string.format("-- Category: %s\n", category))
      fieldDefFile:write(string.format("-- Count: %d, Average KV: %.2f, Total KV: %d\n", stats.count, avg_pairs, stats.total_pairs))
      fieldDefFile:write("-- ========================================\n")
      fieldDefFile:write(field_def)
      fieldDefFile:write([[


  ]])
    end
  end
  if categories[other_category].count > 0 then
    file:write(string.format("%s,%d,%.2f,%d\n", other_category, categories[other_category].count, categories[other_category].total_pairs / categories[other_category].count, categories[other_category].total_pairs))
  end
  file:write("\n")
  file:write(string.format("total_pairs=%d\n", total_pairs))
  file:write(string.format("pb_total_pairs=%d\n", pb_total_pairs))
  file:write(string.format("gc_cost=%f\n", fullGCCost))
  file:write(string.format("lua_mem=%.2f MB\n", mem / 1000))
  file:close()
  fieldDefFile:close()
  log("统计结果已保存到: " .. savePath)
  log("字段定义已保存到: " .. fieldDefPath)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.LuaDataTableCheckLargeIteration 1")
end

-- Original source @LuaMemTool.lua, lines 421-566.
-- First live path: PRIMARY._G[string:gFindTablesByCName]
LuaMemTool.gFindTablesByCName__L421_566 = function(target_cname, min_occurrence_rate)
  min_occurrence_rate = min_occurrence_rate or 25
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.LuaDataTableCheckLargeIteration 0")
  log("查找_cname为 " .. target_cname .. " 的table（最小出现率: " .. min_occurrence_rate .. "%）：")
  local found_count = 0
  local unique_keys = {}
  local unique_keys_is_float = {}
  local key_occurrence_count = {}

  local function traverse_and_collect(tbl, processed)
    if processed[tbl] then
      return
    end
    processed[tbl] = true
    if not rawget(tbl, "__ismeta") and rawget(tbl, "_cname") == target_cname then
      found_count = found_count + 1
      for key, value in pairs(tbl) do
        if type(key) == "string" then
          local value_type = type(value)
          if value_type == "number" then
            local sample_value = value
            if math.type(sample_value) == "number" then
              unique_keys_is_float[key] = true
            end
          end
          if not unique_keys[key] and value_type ~= "function" then
            unique_keys[key] = value_type
          end
          if value_type ~= "function" then
            key_occurrence_count[key] = (key_occurrence_count[key] or 0) + 1
          end
        end
      end
    end
    for key, value in pairs(tbl) do
      if type(value) == "table" then
        traverse_and_collect(value, processed)
      elseif type(value) == "userdata" then
        local userValue = debug.getuservalue(value)
        if type(userValue) == "table" then
          traverse_and_collect(userValue, processed)
        end
      end
    end
  end

  local processed_tables_local = {}
  traverse_and_collect(_G, processed_tables_local)
  traverse_and_collect(debug.getregistry(), processed_tables_local)
  if 0 < found_count then
    log("\n所有不重复的string类型key及其value类型:")
    local sorted_keys = {}
    for key in pairs(unique_keys) do
      table.insert(sorted_keys, key)
    end
    table.sort(sorted_keys)
    for _, key in ipairs(sorted_keys) do
      log(string.format("  [%s] = (%s)", key, unique_keys[key]))
    end
    log("\n生成的字段定义:")
    local output = "OverrideClassByDynamicUD(" .. target_cname .. ", \n"
    local valid_keys = {}
    for _, key in ipairs(sorted_keys) do
      local occurrence_rate = key_occurrence_count[key] / found_count * 100
      if min_occurrence_rate < occurrence_rate then
        table.insert(valid_keys, key)
      end
    end
    local valid_index = 0
    for i, key in ipairs(sorted_keys) do
      local lua_type = unique_keys[key]
      local field_type
      if lua_type == "number" then
        if unique_keys_is_float[key] then
          field_type = "FieldType.Number"
        else
          field_type = "FieldType.Integer"
        end
      elseif lua_type == "integer" then
        field_type = "FieldType.Integer"
      elseif lua_type == "string" then
        field_type = "FieldType.String"
      elseif lua_type == "boolean" then
        field_type = "FieldType.Boolean"
      elseif lua_type == "table" then
        field_type = "FieldType.Table"
      elseif lua_type == "userdata" then
        field_type = "FieldType.Userdata"
      elseif lua_type == "function" then
        field_type = "FieldType.Function"
      else
        field_type = "FieldType.Userdata"
      end
      local occurrence_rate = key_occurrence_count[key] / found_count * 100
      if min_occurrence_rate < occurrence_rate then
        valid_index = valid_index + 1
        if valid_index == #valid_keys then
          output = output .. string.format("    {\"%s\", %s}  -- %.2f%%\n", key, field_type, occurrence_rate)
        else
          output = output .. string.format("    {\"%s\", %s},  -- %.2f%%\n", key, field_type, occurrence_rate)
        end
      else
        output = output .. string.format("    -- {\"%s\", %s},  -- %.2f%%\n", key, field_type, occurrence_rate)
      end
    end
    output = output .. ")"
    log(output)
    log("\n总共找到 " .. found_count .. " 个table，_cname为 " .. target_cname)
    log("不重复的string类型key总数: " .. #sorted_keys)
  else
    log("未找到_cname为 " .. target_cname .. " 的table")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.LuaDataTableCheckLargeIteration 1")
end

-- Original source @LuaMemTool.lua, lines 572-620.
-- First live path: PRIMARY._G[string:gTestDynamicUD]
LuaMemTool.gTestDynamicUD = function()
  local ud = NewDynamicUD("TestUD", {
    "key_1",
    FieldType.Integer,
    111
  }, {
    "key_2",
    FieldType.Number,
    222.222
  }, {
    "key_3",
    FieldType.String
  }, {
    "key_4",
    FieldType.Boolean,
    true
  }, {
    "key_5",
    FieldType.Table
  }, {
    "key_6",
    FieldType.Userdata
  }, {
    "func_1",
    FieldType.Function,
    function(self)
      log("call func_1", self, self.key_1)
    end
  }, {
    "func_2",
    FieldType.Function,
    function(self)
      log("call func_2", self, self.key_2)
    end
  })
  log(ud)
  local ud_ins = ud:new()
  log(ud_ins, type(ud_ins), #ud_ins)
  log(ud_ins.key_1)
  log(ud_ins.key_2)
  log(ud_ins.key_3)
  log(ud_ins.key_4)
  log(ud_ins.key_5)
  log(ud_ins.key_6)
  ud_ins.key_1 = 333
  ud_ins.key_2 = 444.444
  ud_ins.key_3 = "success"
  ud_ins.key_4 = false
  ud_ins.key_5 = {x = 1, y = 2}
  ud_ins.key_6 = GetWorld()
  log(ud_ins.key_1)
  log(ud_ins.key_2)
  log(ud_ins.key_3)
  log(ud_ins.key_4)
  log(ud_ins.key_5, ud_ins.key_5.x, ud_ins.key_5.y)
  log(ud_ins.key_6)
  ud_ins.key_5.x = 3
  ud_ins.key_5.y = 4
  log(ud_ins.key_5, ud_ins.key_5.x, ud_ins.key_5.y)
  ud_ins:func_1()
  ud_ins:func_2()
end

-- Original source @LuaMemTool.lua, lines 622-696.
-- First live path: PRIMARY._G[string:gTestDynamicUDPerf]
LuaMemTool.gTestDynamicUDPerf = function()
  local ud = NewDynamicUD("TestUD", {
    "key_1",
    FieldType.Integer,
    111
  }, {
    "key_2",
    FieldType.Number,
    222.222
  }, {
    "key_3",
    FieldType.String
  }, {
    "key_4",
    FieldType.Boolean,
    true
  }, {
    "key_5",
    FieldType.Table
  }, {
    "key_6",
    FieldType.Userdata
  }, {
    "func_1",
    FieldType.Function,
    function(self)
      log("call func_1", self, self.key_1)
    end
  }, {
    "func_2",
    FieldType.Function,
    function(self)
      log("call func_2", self, self.key_2)
    end
  })
  local ud_ins = ud:new()
  ud_ins.key_1 = 111
  ud_ins.key_2 = 222.222
  ud_ins.key_3 = "fail"
  ud_ins.key_4 = true
  ud_ins.key_5 = {}
  ud_ins.key_6 = GetWorld()
  local raw_ins = {}
  raw_ins.key_1 = 111
  raw_ins.key_2 = 222.222
  raw_ins.key_3 = "fail"
  raw_ins.key_4 = true
  raw_ins.key_5 = {}
  raw_ins.key_6 = GetWorld()

  function raw_ins:func_1()
    log("call func_1", self, self.key_1)
  end

  function raw_ins:func_2()
    log("call func_2", self, self.key_2)
  end

  local wrap_ins = setmetatable({}, {
    __index = function(t, k)
      return rawget(raw_ins, k)
    end
  })
  local tmp
  local num = 1000000

  local function test_performance(key_name, type_name)
    log(string.format("\n测试 %s 类型 (%s) 的性能:", type_name, key_name))
    local a = os.clock()
    for i = 1, num do
      tmp = ud_ins[key_name]
    end
    local b = os.clock()
    for i = 1, num do
      tmp = raw_ins[key_name]
    end
    local c = os.clock()
    for i = 1, num do
      tmp = wrap_ins[key_name]
    end
    local d = os.clock()
    log(string.format("UD访问: %.2f ms, 直接访问: %.2f ms, 元表访问: %.2f ms", (b - a) * 1000, (c - b) * 1000, (d - c) * 1000))
  end

  test_performance("key_1", "Integer")
  test_performance("key_2", "Number")
  test_performance("key_3", "String")
  test_performance("key_4", "Boolean")
  test_performance("key_5", "Table")
  test_performance("key_6", "Userdata")
  test_performance("func_1", "Function")
end

-- Original source @LuaMemTool.lua, lines 698-775.
-- First live path: PRIMARY._G[string:gTestDynamicUDSetPerf]
LuaMemTool.gTestDynamicUDSetPerf = function()
  local ud = NewDynamicUD("TestUD", {
    "key_1",
    FieldType.Integer,
    111
  }, {
    "key_2",
    FieldType.Number,
    222.222
  }, {
    "key_3",
    FieldType.String
  }, {
    "key_4",
    FieldType.Boolean,
    true
  }, {
    "key_5",
    FieldType.Table
  }, {
    "key_6",
    FieldType.Userdata
  }, {
    "func_1",
    FieldType.Function,
    function(self)
      log("call func_1", self, self.key_1)
    end
  }, {
    "func_2",
    FieldType.Function,
    function(self)
      log("call func_2", self, self.key_2)
    end
  })
  local ud_ins = ud:new()
  ud_ins.key_1 = 111
  ud_ins.key_2 = 222.222
  ud_ins.key_3 = "fail"
  ud_ins.key_4 = true
  ud_ins.key_5 = {}
  ud_ins.key_6 = GetWorld()
  local raw_ins = {}
  raw_ins.key_1 = 111
  raw_ins.key_2 = 222.222
  raw_ins.key_3 = "fail"
  raw_ins.key_4 = true
  raw_ins.key_5 = {}
  raw_ins.key_6 = GetWorld()

  function raw_ins:func_1()
    log("call func_1", self, self.key_1)
  end

  function raw_ins:func_2()
    log("call func_2", self, self.key_2)
  end

  local wrap_ins = setmetatable({}, {
    __index = function(t, k)
      return rawget(raw_ins, k)
    end,
    __newindex = function(t, k, v)
      rawset(raw_ins, k, v)
    end
  })
  local num = 1000000

  local function test_set_performance(key_name, type_name, value)
    log(string.format("\n测试 %s 类型 (%s) 赋值性能:", type_name, key_name))
    local a = os.clock()
    for i = 1, num do
      ud_ins[key_name] = value
    end
    local b = os.clock()
    for i = 1, num do
      raw_ins[key_name] = value
    end
    local c = os.clock()
    for i = 1, num do
      wrap_ins[key_name] = value
    end
    local d = os.clock()
    log(string.format("UD赋值: %.2f ms, 直接赋值: %.2f ms, 元表赋值: %.2f ms", (b - a) * 1000, (c - b) * 1000, (d - c) * 1000))
  end

  test_set_performance("key_1", "Integer", 222)
  test_set_performance("key_2", "Number", 333.333)
  test_set_performance("key_3", "String", "test")
  test_set_performance("key_4", "Boolean", false)
  test_set_performance("key_5", "Table", {})
  test_set_performance("key_6", "Userdata", GetWorld())
end

-- Original source @LuaMemTool.lua, lines 777-816.
-- First live path: PRIMARY._G[string:gTestDynamicUDRef]
LuaMemTool.gTestDynamicUDRef = function()
  local ud = NewDynamicUD("TestUD", {
    "key_1",
    FieldType.Integer,
    111
  }, {
    "key_2",
    FieldType.Number,
    222.222
  }, {
    "key_3",
    FieldType.String
  }, {
    "key_4",
    FieldType.Boolean,
    true
  }, {
    "key_5",
    FieldType.Table
  }, {
    "key_6",
    FieldType.Userdata
  }, {
    "func_1",
    FieldType.Function,
    function(self)
      log("call func_1", self, self.key_1)
    end
  }, {
    "func_2",
    FieldType.Function,
    function(self)
      log("call func_2", self, self.key_2)
    end
  })
  local ud_ins = ud:new()
  local t1 = setmetatable({}, {
    __gc = function()
      log("__gc t1")
    end
  })
  ud_ins.key_5 = t1
  local t2 = setmetatable({}, {
    __gc = function()
      log("__gc t2")
    end
  })
  ud_ins.key_5 = t2
  ud_ins.key_5 = nil
  Timer.DelayCall(0.1, function()
    collectgarbage("collect")
    collectgarbage("collect")
  end)
end

return LuaMemTool
