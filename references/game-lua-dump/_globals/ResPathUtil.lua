-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ResPathUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ResPathUtil = {}

-- Original source @ResPathUtil.lua, lines 13-25.
-- First live path: PRIMARY._G[string:ResPathUtil][string:GetResSoftPath]
ResPathUtil.ResPathUtil_GetResSoftPath = function(path)
  local objectSoftPath
  if type(path) == "string" then
    if string.isempty(path) then
      return nil
    end
    objectSoftPath = FSoftObjectPath()
    objectSoftPath:SetPath(path)
  else
    objectSoftPath = path
  end
  return objectSoftPath.AssetPathName
end

-- Original source @ResPathUtil.lua, lines 29-42.
-- First live path: PRIMARY._G[string:ResPathUtil][string:ParseFullPath]
ResPathUtil.ResPathUtil_ParseFullPath = function(path, bIsBP)
  bIsBP = setdefault(bIsBP, true)
  local words = StringUtil.StringSplit(path, "%.")
  local fullPath = ""
  for k, word in pairs(words) do
    fullPath = fullPath .. "/" .. word
  end
  if bIsBP then
    fullPath = fullPath .. "." .. words[#words] .. "_C"
  else
    fullPath = fullPath .. "." .. words[#words]
  end
  return fullPath
end

-- Original source @ResPathUtil.lua, lines 46-88.
-- First live path: PRIMARY._G[string:ResPathUtil][string:ConvertFullPathByUIBPPath]
ResPathUtil.ResPathUtil_ConvertFullPathByUIBPPath = function(BPPath)
  if DFHD_LUA == 1 then
    local uiPath
    if string.starts_with(BPPath, "Unique:") then
      local BPPath_unique = string.sub(BPPath, 8, -1)
      uiPath = ResourcePath.DEFAULT_UIBP_PCUnique_DIR .. BPPath_unique
    elseif string.starts_with(BPPath, "Commercial") then
      uiPath = string.gsub(BPPath, "Commercial.", ResourcePath.DEFAULT_UIBP_CommercialUnique_DIR, 1)
    elseif string.starts_with(BPPath, "Oversea_HD/") then
      uiPath = string.gsub(BPPath, "Oversea_HD.", ResourcePath.DEFAULT_UIBP_OverseaHDUnique_DIR, 1)
    elseif string.starts_with(BPPath, "Oversea/") then
      uiPath = string.gsub(BPPath, "Oversea.", ResourcePath.DEFAULT_UIBP_OverseaUnique_DIR, 1)
    else
      uiPath = ResourcePath.DEFAULT_UIBP_DIR .. BPPath
    end
    local fullPath = ResPathUtil.ParseFullPath(uiPath)
    return fullPath
  end
  local uiPath, fullPath
  if string.starts_with(BPPath, "Commercial") then
    uiPath = string.gsub(BPPath, "Commercial.", ResourcePath.DEFAULT_UIBP_CommercialUnique_DIR, 1)
    fullPath = ResPathUtil.ParseFullPath(uiPath)
  end
  if fullPath == nil and string.starts_with(BPPath, "Oversea_HD/") then
    uiPath = string.gsub(BPPath, "Oversea_HD.", ResourcePath.DEFAULT_UIBP_OverseaHDUnique_DIR, 1)
    fullPath = ResPathUtil.ParseFullPath(uiPath)
  end
  if fullPath == nil and string.starts_with(BPPath, "Oversea/") then
    uiPath = string.gsub(BPPath, "Oversea.", ResourcePath.DEFAULT_UIBP_OverseaUnique_DIR, 1)
    fullPath = ResPathUtil.ParseFullPath(uiPath)
  end
  if fullPath == nil then
    uiPath = ResourcePath.DEFAULT_UIBP_DIR .. BPPath
    fullPath = ResPathUtil.ParseFullPath(uiPath)
  end
  return fullPath
end

-- Original source @ResPathUtil.lua, lines 92-136.
-- First live path: PRIMARY._G[string:ResPathUtil][string:ConvertUIBPPathByFullPath]
ResPathUtil.ResPathUtil_ConvertUIBPPathByFullPath = function(fullPath)
  local rawPath = fullPath
  fullPath = string.sub_start(rawPath, "/" .. ResourcePath.DEFAULT_UIBP_DIR)
  if DFHD_LUA == 1 and fullPath == nil then
    fullPath = string.sub_start(rawPath, "/" .. ResourcePath.DEFAULT_UIBP_PCUnique_DIR)
    if fullPath == nil then
      fullPath = string.sub_start(rawPath, "/" .. ResourcePath.DEFAULT_UIBP_ConsoleUnique_DIR)
    end
  end
  if fullPath == nil and rawPath:starts_with("/" .. ResourcePath.DEFAULT_UIBP_CommercialUnique_DIR) then
    fullPath = string.sub_start(rawPath, "/" .. ResourcePath.DEFAULT_UIBP_CommercialUnique_DIR)
    fullPath = "Commercial/" .. fullPath
  end
  if fullPath == nil and rawPath:starts_with("/" .. ResourcePath.DEFAULT_UIBP_OverseaHDUnique_DIR) then
    fullPath = string.sub_start(rawPath, "/" .. ResourcePath.DEFAULT_UIBP_OverseaHDUnique_DIR)
    fullPath = "Oversea_HD/" .. fullPath
  end
  if fullPath == nil and rawPath:starts_with("/" .. ResourcePath.DEFAULT_UIBP_OverseaUnique_DIR) then
    fullPath = string.sub_start(rawPath, "/" .. ResourcePath.DEFAULT_UIBP_OverseaUnique_DIR)
    fullPath = "Oversea/" .. fullPath
  end
  if fullPath == nil then
    logerror("ConvertUIBPPathByFullPath failed, path not in default dir", rawPath)
    return nil
  end
  local words = StringUtil.StringSplit(fullPath, "%/")
  local uiPathParts = {}
  for k, word in ipairs(words) do
    if not string.ends_with(word, "_C") then
      if #uiPathParts == 0 then
        table.insert(uiPathParts, word)
      else
        table.insert(uiPathParts, ".")
        table.insert(uiPathParts, word)
      end
    else
      local clsWords = StringUtil.StringSplit(word, "%.")
      table.insert(uiPathParts, ".")
      table.insert(uiPathParts, clsWords[1])
    end
  end
  return table.concat(uiPathParts)
end

-- Original source @ResPathUtil.lua, lines 138-144.
-- First live path: PRIMARY._G[string:ResPathUtil][string:GetModuleStateByModuleName]
ResPathUtil.ResPathUtil_GetModuleStateByModuleName = function(moduleName)
  if IsMobile() then
    return litePackageMgr:GetModuleStateByModuleName(moduleName)
  else
    return 1
  end
end

return ResPathUtil
