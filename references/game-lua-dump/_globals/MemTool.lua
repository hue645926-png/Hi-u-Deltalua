-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @MemTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MemTool = {}

-- Original source @MemTool.lua, lines 16-19.
-- First live path: PRIMARY._G[string:MemTool][string:DumpByName].<upvalue:log>
MemTool.MemTool_DumpByName = function(...)
  log_cache = log_cache .. LogUtil.CatStrForLog(...) .. "\n"
  loginfo("[MemTool]", ...)
end

-- Original source @MemTool.lua, lines 21-26.
-- First live path: PRIMARY._G[string:MemTool][string:DumpByName].<upvalue:logline>
MemTool.MemTool_DumpByName__L21_26 = function(num)
  num = setdefault(num, 1)
  for i = 1, num do
    log("==============================================================================")
  end
end

-- Original source @MemTool.lua, lines 28-30.
-- First live path: PRIMARY._G[string:MemTool][string:DumpByName].<upvalue:clear_cache>
MemTool.MemTool_DumpByName__L28_30 = function()
  log_cache = ""
end

-- Original source @MemTool.lua, lines 32-50.
-- First live path: PRIMARY._G[string:MemTool][string:DumpByName].<upvalue:log_to_file>
MemTool.MemTool_DumpByName__L32_50 = function(prefix)
  local file_name = "LuaMemory-" .. prefix .. "-" .. os.time()
  local full_file_path = file_dir .. file_name
  loginfo(full_file_path)
  if not LuaExtension.Ext_DirectoryExists(file_dir) then
    LuaExtension.Ext_MakeDirectory(file_dir)
  end
  local logfile = io.open(full_file_path, "w+")
  if logfile then
    logfile:write(log_cache)
    logfile:flush()
    logfile:close()
  end
  clear_cache()
end

-- Original source @MemTool.lua, lines 56-65.
-- First live path: PRIMARY._G[string:MemTool][string:StartDumpRef]
MemTool.MemTool_StartDumpRef = function()
  collectgarbage("collect")
  local file_name = "BeforeLuaSnapshotDump" .. "-" .. os.time()
  local full_file_path = file_dir .. file_name
  if not LuaExtension.Ext_DirectoryExists(full_file_path) then
    LuaExtension.Ext_MakeDirectory(full_file_path)
  end
  mri.m_cMethods.DumpMemorySnapshot(full_file_path, file_name, -1)
end

-- Original source @MemTool.lua, lines 67-76.
-- First live path: PRIMARY._G[string:MemTool][string:EndDumpRef]
MemTool.MemTool_EndDumpRef = function()
  collectgarbage("collect")
  local file_name = "AfterLuaSnapshotDump" .. "-" .. os.time()
  local full_file_path = file_dir
  if not LuaExtension.Ext_DirectoryExists(full_file_path) then
    LuaExtension.Ext_MakeDirectory(full_file_path)
  end
  mri.m_cMethods.DumpMemorySnapshot(full_file_path, file_name, -1)
end

-- Original source @MemTool.lua, lines 79-90.
-- First live path: PRIMARY._G[string:MemTool][string:DumpAll]
MemTool.MemTool_DumpAll = function()
  log("Take a loot at ItemView Memory!!!")
  log("Current Lua Memory Used: ", collectgarbage("count"))
  collectgarbage("collect")
  collectgarbage("collect")
  log("Current Lua Memory Used After Collection: ", collectgarbage("count"))
  MemTool.DumpCppObjs()
end

-- Original source @MemTool.lua, lines 99-111.
-- First live path: PRIMARY._G[string:MemTool][string:CleanAllCppObjects].<upvalue:fShouldPrintLog>
MemTool.MemTool_CleanAllCppObjects = function(value)
  local layer = value and isvalid(value.__cppinst) and value.UISettings and value.UISettings.UILayer
  if layer then
    if layer == EUILayer.Sub then
      return false
    else
      return true
    end
  end
  return false
end

-- Original source @MemTool.lua, lines 113-172.
-- First live path: PRIMARY._G[string:MemTool][string:CleanAllCppObjects]
MemTool.MemTool_CleanAllCppObjects__L113_172 = function()
  logwarning("#[ GFChange VS WorldCleanUp ]--------------------------------MemTool.CleanAllCppObjects Facade.UIManager:OnForceCleanUpUI(uiIns)", #MemTool.CppObj_TrackWeak)
  collectgarbage("collect")
  for k, v in pairs(MemTool.CppObj_TrackWeak) do
    if v.__cppinst and isinvalid(v.__cppinst) then
      v.__cppinst = nil
    end
    if not hasdestroy(v) and not rawget(v, "_bIgnoreWorldForceGc") and v.RemoveFromParent then
      local cppIns = v.__cppinst
      if Facade.UIManager and Facade.UIManager.OnForceCleanUpUI and isvalid(cppIns) and not v.bIsHud and issubclass(LAI.GetObjectClass(v), ULuaUIBaseView) then
        Facade.UIManager:OnForceCleanUpUI(v)
      end
      v:RemoveFromParent()
    end
  end
  for k, v in pairs(MemTool.CppObj_TrackWeak) do
    if not hasdestroy(v) then
      local bShouldPrintLog = fShouldPrintLog(v)
      if rawget(v, "_bIgnoreWorldForceGc") then
      elseif v:IsChildOf(ReObject) then
        v:ReleasePool()
      else
        if bShouldPrintLog then
          logwarning("[ GameFlow Debug ] *******  Force clean up this object -> ", v, v.__cppinst, v._cname)
        end
        v:Release()
      end
    end
  end
  Facade.UIRegisterManager:UnLoadGlobalRegisterUI(true)
  collectgarbage("collect")
  collectgarbage("collect")
  LuaTickController:Get():InvalidateAllTickers()
end

-- Original source @MemTool.lua, lines 198-228.
-- First live path: PRIMARY._G[string:MemTool][string:DumpFunctionByName]
MemTool.MemTool_DumpFunctionByName = function(Name)
  clear_cache()
  ensure(type(Name) == "string" and not string.isempty(Name))
  local NameLower = string.lower(Name)

  local function f(a)
    local type_t = type(a)
    local name = string.lower(tostring(a))
    return type_t == "function" and string.match(name, NameLower)
  end

  logline(2)
  log(string.format("Try search and dump objs with name [%s]", Name))
  local MatchRefs = FindRefsByCondition(f, true)
  log("Number of match: ", table.nums(MatchRefs))
  local i = 0
  for Ins, Refs in pairs(MatchRefs) do
    i = i + 1
    logline()
    log("Match", i, Ins, #Refs)
    for j, Ref in ipairs(Refs) do
      log("\tReference", j)
      log("\t" .. Ref)
    end
  end
  log_to_file("Dump-" .. Name)
end

-- Original source @MemTool.lua, lines 230-260.
-- First live path: PRIMARY._G[string:MemTool][string:DumpByName]
MemTool.MemTool_DumpByName__L230_260 = function(Name)
  clear_cache()
  ensure(type(Name) == "string" and not string.isempty(Name))
  local NameLower = string.lower(Name)

  local function f(a)
    local type_t = type(a)
    local name = string.lower(tostring(a))
    return type_t == "userdata" and string.match(name, NameLower)
  end

  logline(2)
  log(string.format("Try search and dump objs with name [%s]", Name))
  local MatchRefs = FindRefsByCondition(f, true)
  log("Number of match: ", table.nums(MatchRefs))
  local i = 0
  for Ins, Refs in pairs(MatchRefs) do
    i = i + 1
    logline()
    log("Match", i, Ins, #Refs)
    for j, Ref in ipairs(Refs) do
      log("\tReference", j)
      log("\t" .. Ref)
    end
  end
  log_to_file("Dump-" .. Name)
end

-- Original source @MemTool.lua, lines 262-292.
-- First live path: PRIMARY._G[string:MemTool][string:DumpTable]
MemTool.MemTool_DumpTable = function(tableName)
  clear_cache()
  ensure(type(tableName) == "string" and not string.isempty(tableName))
  local NameLower = string.lower(tableName)

  local function f(a)
    local type_t = type(a)
    local name = string.lower(tostring(a))
    return type_t == "table" and string.match(name, NameLower)
  end

  logline(2)
  log(string.format("Try search and dump objs with name [%s]", tableName))
  local MatchRefs = FindRefsByCondition(f, true)
  log("Number of match: ", table.nums(MatchRefs))
  local i = 0
  for Ins, Refs in pairs(MatchRefs) do
    i = i + 1
    logline()
    log("Match", i, Ins, #Refs)
    for j, Ref in ipairs(Refs) do
      log("\tReference", j)
      log("\t" .. Ref)
    end
  end
  log_to_file("Dump-" .. tableName)
end

-- Original source @MemTool.lua, lines 301-388.
-- First live path: PRIMARY._G[string:MemTool][string:DumpAllUD]
MemTool.MemTool_DumpAllUD = function(mode)
  collectgarbage("collect")
  mode = setdefault(mode, MemTool.EUDDumpMode.All)
  local fType = type
  local fIsUObjectClass = LuaExtension.IsUObjectClass
  local fGetClassSize = LuaExtension.GetClassSize

  local function fMatchUDFunc(value)
    return type(value) == "userdata"
  end

  local AllUDs = FindInstanceByCondition(fMatchUDFunc, true)
  log("All UDs Num: ", #table.keys(AllUDs))
  local i = 0
  local CacheClassSize = {}
  local CacehClassIsUClass = {}
  local UDMemoryInfos = {}

  local function f(UD)
    local UDName = tostring(UD)
    local TryMatch = string.match(UDName, "(.*)%(.*%)")
    if not string.isempty(TryMatch) then
      UDName = string.trim(TryMatch)
    end
    local Left, Right = StringUtil.Split(UDName, ":")
    local ClipLeft
    if string.starts_with(Left, "F") or string.starts_with(Left, "U") then
      ClipLeft = string.sub(Left, 2)
    end
    local bIgnore
    if mode ~= MemTool.EUDDumpMode.All then
      if bIgnore == nil then
        bIgnore = fIsUObjectClass(Left)
        if not bIgnore and ClipLeft then
          bIgnore = fIsUObjectClass(ClipLeft)
        end
      end
      if bIgnore == (mode == MemTool.EUDDumpMode.FObject) then
        return
      end
    end
    local ClassSize
    if Left == "LuaSet" then
      ClassSize = UD:GetAllocatedSize()
    else
      ClassSize = CacheClassSize[Left]
    end
    if not ClassSize then
      ClassSize = fGetClassSize(Left)
      if ClassSize == 0 and ClipLeft then
        ClassSize = fGetClassSize(ClipLeft)
      end
      CacheClassSize[Left] = ClassSize
    end
    if not UDMemoryInfos[Left] then
      UDMemoryInfos[Left] = {ObjNums = 0, MemUsed = 0}
    end
    local UDInfo = UDMemoryInfos[Left]
    UDInfo.ObjNums = UDInfo.ObjNums + 1
    UDInfo.MemUsed = UDInfo.MemUsed + ClassSize
  end

  for UD, _ in pairs(AllUDs) do
    i = i + 1
    trycall(f, UD)
  end
  logline()
  local TotalMem = 0
  for ClassName, UDInfo in pairs(UDMemoryInfos) do
    log(string.format("Class %s Num: %d, MemUsed: %d bytes", ClassName, UDInfo.ObjNums, UDInfo.MemUsed))
    TotalMem = TotalMem + UDInfo.MemUsed
  end
  log("All UD Memory Used:", TotalMem / 1024, "KB")
end

-- Original source @MemTool.lua, lines 390-404.
-- First live path: PRIMARY._G[string:MemTool][string:DumpWidgets]
MemTool.MemTool_DumpWidgets = function()
  local AllWidgets = table.values(MemTool.Widgets_TrackWeak)
  log("Leak Widgets Num: ", #AllWidgets)
  if 0 < #AllWidgets then
    for _, LeakWidget in ipairs(AllWidgets) do
      log(" -- ", LeakWidget)
      local Refs = FindRefs(LeakWidget, true)
      for _, Ref in ipairs(Refs) do
        log(" ---------- ", Ref)
      end
    end
  end
end

-- Original source @MemTool.lua, lines 407-427.
-- First live path: PRIMARY._G[string:MemTool][string:DumpCppObjs]
MemTool.MemTool_DumpCppObjs = function()
  local AllCppObj = table.values(MemTool.CppObj_TrackWeak)
  log("Leak Cpp Objs Num: ", #AllCppObj)
  for i, CppObj in ipairs(AllCppObj) do
    local Refs = FindRefs(CppObj, true)
    log("Remain Cpp Obj", i, CppObj, CppObj.__cppinst)
    for _, Ref in ipairs(Refs) do
      log(" -- ", Ref)
    end
    log("================================================================================")
    if i > MAX_Dump_Num then
      break
    end
  end
end

-- Original source @MemTool.lua, lines 429-443.
-- First live path: PRIMARY._G[string:MemTool][string:DumpRegistry]
MemTool.MemTool_DumpRegistry = function()
  log("==================================================================")
  log("Dump All Registry Value")
  local TotalNum = 0
  for k, v in pairs(debug.getregistry()) do
    if type(k) ~= "number" or type(v) ~= "number" then
      TotalNum = TotalNum + 1
      log("[", TotalNum, "]", k, v)
    end
    if type(v) == "function" then
      local info = debug.getinfo(v)
      log("  -- ", info.short_src, info.linedefined, info.what, info.namewhat)
    end
  end
end

-- Original source @MemTool.lua, lines 445-456.
-- First live path: PRIMARY._G[string:MemTool][string:Snapshot]
MemTool.MemTool_Snapshot = function()
  log("==================================================================")
  log("[DEBUG] Snapshot")
  local doctor = require("DFM.YxFramework.Plugin.Memory.doctor")
  local snapshot = doctor.report()
  for index, value in ipairs(snapshot) do
    logerror(string.format("address:%s, count:%s, name:%s", value.point, tostring(value.count), value.name))
  end
end

-- Original source @MemTool.lua, lines 458-476.
-- First live path: PRIMARY._G[string:MemTool][string:catch]
MemTool.MemTool_catch = function(address)
  log("==================================================================")
  log("[DEBUG] catch", address)
  local doctor = require("DFM.YxFramework.Plugin.Memory.doctor")
  local result = doctor.catch(address)
  local count = result == nil and 0 or #result
  log("[DEBUG] catch result:", count)
  for key, value in pairs(result) do
    print("---------------------------")
    print(key, value)
    for k2, v2 in pairs(value) do
      print(k2, v2)
    end
  end
end

-- Original source @MemTool.lua, lines 478-493.
-- First live path: PRIMARY._G[string:MemTool][string:register]
MemTool.MemTool_register = function(index)
  log("==================================================================")
  log("[DEBUG] index", index)
  local r = debug.getregistry()
  local t = rawget(r, tonumber(index))
  if t == nil then
    log("[DEBUG] r.index is nil", index)
    return
  end
  for key, value in pairs(t) do
    log(key, value)
  end
  log("======================[DEBUG] index end============================================")
end

return MemTool
