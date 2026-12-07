-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.LocalizeTool
-- Debug sources: @LocalizeTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LocalizeTool = {}

-- Original source @LocalizeTool.lua, lines 22-40.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:GetTransByNamespaceAndKey]
LocalizeTool.GetTransByNamespaceAndKey = function(namespace, key)
  if not DFMLocalizationManager then
    logwarning("DFMLocalizationManager is invalid")
    return nil
  end
  if 0 < #key then
    local displayStr = DFMLocalizationManager:GetDisplayString(namespace, key)
    if 0 < #displayStr then
      loginfo("Get Display Str = ", displayStr, "Namespace = ", namespace, "Key = ", key)
      return displayStr
    else
      logwarning("Get Display Str Failed", namespace, key)
    end
  else
    logwarning("Key Could Not Be Nil")
  end
  return nil
end

-- Original source @LocalizeTool.lua, lines 48-54.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:UpdateDisplayStr]
LocalizeTool.UpdateDisplayStr = function(sourceString, newString, namespace, key)
  if not DFMLocalizationManager then
    logwarning("DFMLocalizationManager is invalid")
    return false
  end
  return DFMLocalizationManager:UpdateDisplayString(sourceString, newString, namespace, key)
end

-- Original source @LocalizeTool.lua, lines 59-103.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:FindTrans]
LocalizeTool.FindTrans = function(findedStr)
  local info = string.split(findedStr, ",")
  local namespace = ""
  local key = ""
  if table.maxn(info) == 1 then
    key = info[1]
  elseif table.maxn(info) == 2 then
    namespace = info[1]
    key = info[2]
  end
  if string.starts_with(namespace, "Common_") then
    namespace = string.gsub(namespace, "Common_", "LOC_")
  end
  if string.starts_with(namespace, "GA_") then
    namespace = string.gsub(namespace, "GA_", "LOC_")
  end
  if string.starts_with(namespace, "Global_") then
    namespace = string.gsub(namespace, "Global_", "LOC_")
  end
  if string.starts_with(namespace, "LOC_") then
    local transText = UKismetLocalizeLibrary.Loc_GetTextFromLoc(namespace, key)
    if not VersionUtil.IsShipping() then
      local tempStr = tostring(transText)
      if string.starts_with(tempStr, "<MISSING STRING") and string.find(namespace, "SystemMail") then
        return UKismetLocalizeLibrary.Loc_GetTextFromLoc("LOC_SystemMail", "4_Sender")
      end
    end
    return transText
  end
  return findedStr
end

-- Original source @LocalizeTool.lua, lines 109-127.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:GetTransStr]
LocalizeTool.GetTransStr = function(str)
  local prefix = string.sub(str, 1, 4)
  if prefix == "LOC_" then
    keyInfo = string.split(str, ",")
    tableName = keyInfo[1]
    key = keyInfo[2]
    return UKismetLocalizeLibrary.Loc_GetTextFromLoc(tableName, key)
  end
  if str == nil or str == "" then
    return str
  end

  local function subStrFunc(findedStr)
    return findedStr
  end

  local subKeyInfo = string.gsub(str, DEFAULT_REGULAR_EXPRESSION, subStrFunc)
  return LocalizeTool.FindTrans(subKeyInfo)
end

-- Original source @LocalizeTool.lua, lines 131-143.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:GetCurrentCulture]
LocalizeTool.GetCurrentCulture = function()
  if LocalizeTool.curCulture then
    return LocalizeTool.curCulture
  end
  if DFMLocalizationManager then
    LocalizeTool.curCulture = DFMLocalizationManager:GetCurrentCulture()
  else
    LocalizeTool.curCulture = "en"
  end
  return LocalizeTool.curCulture
end

-- Original source @LocalizeTool.lua, lines 149-154.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:GetCommonText]
LocalizeTool.GetCommonText = function(textKey, textType)
  textType = textType or ECommonTextType.OutGame
  return UKismetLocalizeLibrary.Loc_GetCommonText(textType, textKey)
end

-- Original source @LocalizeTool.lua, lines 156-160.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:InitCulture]
LocalizeTool.InitCulture = function()
  if DFMLocalizationManager and DFMLocalizationManager.InitCurrentCulture then
    DFMLocalizationManager:InitCurrentCulture()
  end
end

-- Original source @LocalizeTool.lua, lines 163-173.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:RefreshCulture]
LocalizeTool.RefreshCulture = function()
  if DFMLocalizationManager then
    LocalizeTool.curCulture = DFMLocalizationManager:GetCurrentCulture()
    if DFMLocalizationManager.GetSecurityReportId then
      LocalizeTool.curReportLanguageId = DFMLocalizationManager:GetSecurityReportId()
    end
  else
    LocalizeTool.curCulture = "en"
  end
end

-- Original source @LocalizeTool.lua, lines 176-182.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:GetReportId]
LocalizeTool.GetReportId = function()
  if LocalizeTool.curReportLanguageId == 0 and DFMLocalizationManager then
    LocalizeTool.curReportLanguageId = DFMLocalizationManager:GetSecurityReportId()
  end
  return LocalizeTool.curReportLanguageId
end

-- Original source @LocalizeTool.lua, lines 185-194.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:SetCurrentCulture]
LocalizeTool.SetCurrentCulture = function(inCulture)
  loginfo("LocalizeTool.SetCurrentCUlture()", inCulture)
  if DFMLocalizationManager and DFMLocalizationManager:SetCurrentCulture(inCulture, false) then
    LocalizeTool.RefreshCulture()
    return true
  end
  return false
end

-- Original source @LocalizeTool.lua, lines 196-211.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:DecompressCultureDb]
LocalizeTool.DecompressCultureDb = function(inCulture)
  if IsHD() then
    return
  end
  local curVersion = LocalizeTool.GetCurDbVersionByCulture(inCulture)
  local curAppVersion = UGameVersionUtils.GetVersion()
  loginfo("[Debug] GetCurVersion", curVersion, "CurAppVersion", curAppVersion)
  if curVersion ~= curAppVersion then
    UKismetLocalizeLibrary.Loc_DecompressCultureDB(inCulture, true)
    LocalizeTool.UpdateDbVersionByCulture(inCulture, curAppVersion)
  else
    UKismetLocalizeLibrary.Loc_DecompressCultureDB(inCulture, false)
  end
end

-- Original source @LocalizeTool.lua, lines 213-220.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:GetCurDbVersionByCulture]
LocalizeTool.GetCurDbVersionByCulture = function(inCulture)
  if DFMLocalizationManager then
    local curVersion = DFMLocalizationManager:GetDbVersionByCulture(inCulture)
    logwarning("LocalizeTool.GetCurDbVersionByCulture", inCulture, curVersion)
    return curVersion
  end
  return ""
end

-- Original source @LocalizeTool.lua, lines 222-227.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:UpdateDbVersionByCulture]
LocalizeTool.UpdateDbVersionByCulture = function(inCulture, inNewVersion)
  logwarning("LocalizeTool.UpdateDbVersionByCulture", inCulture, inNewVersion)
  if DFMLocalizationManager then
    DFMLocalizationManager:UpdateDbVersionByCulture(inCulture, inNewVersion)
  end
end

-- Original source @LocalizeTool.lua, lines 230-235.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:SetCurrentAudioCulture]
LocalizeTool.SetCurrentAudioCulture = function(inCulture)
  loginfo("LocalizeTool.SetCurrentAudioCulture", inCulture)
  if DFMLocalizationManager then
    DFMLocalizationManager:SetCurrentVoiceCulture(inCulture)
  end
end

-- Original source @LocalizeTool.lua, lines 238-243.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:GetCurrentAudioCulture]
LocalizeTool.GetCurrentAudioCulture = function()
  if DFMLocalizationManager then
    return DFMLocalizationManager:GetCurrentVoiceCulture()
  end
  return "English"
end

-- Original source @LocalizeTool.lua, lines 246-251.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:GetLanguageVoiceCulture]
LocalizeTool.GetLanguageVoiceCulture = function()
  if DFMLocalizationManager then
    return DFMLocalizationManager:GetCurLanguageVoiceCulture()
  end
  return "English"
end

-- Original source @LocalizeTool.lua, lines 253-258.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:GetLocalizedCultures]
LocalizeTool.GetLocalizedCultures = function()
  if DFMLocalizationManager then
    return DFMLocalizationManager:GetLocalizedCultures()
  end
  return {}
end

-- Original source @LocalizeTool.lua, lines 260-265.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:GetRegionName]
LocalizeTool.GetRegionName = function()
  if DFMLocalizationManager then
    return DFMLocalizationManager:GetRegionName()
  end
  return ""
end

-- Original source @LocalizeTool.lua, lines 268-297.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:CheckPlatform]
LocalizeTool.CheckPlatform = function(plat_list)
  local CurAppRegion = VersionUtil.GetGameBuildRegion()
  if table.contains(plat_list, ECulturePlatformType.Common) then
    return true
  end
  if IsConsole() and table.contains(plat_list, ECulturePlatformType.Console_Only) then
    return true
  end
  return false
end

-- Original source @LocalizeTool.lua, lines 299-305.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:CompatibleCultureSign]
LocalizeTool.CompatibleCultureSign = function(CultureSign)
  local sign_code = CultureSign
  if sign_code == "ID" or sign_code == "in-ID" then
    sign_code = "id"
  end
  return sign_code
end

-- Original source @LocalizeTool.lua, lines 307-309.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:IsChineseEnv]
LocalizeTool.IsChineseEnv = function()
  return string.find(LocalizeTool.GetCurrentCulture(), "^zh") ~= nil
end

-- Original source @LocalizeTool.lua, lines 311-314.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:IsSimpleChineseEnv]
LocalizeTool.IsSimpleChineseEnv = function()
  local culture = LocalizeTool.GetCurrentCulture()
  return culture:match("^zh") and not culture:match("^zh%-Hant")
end

-- Original source @LocalizeTool.lua, lines 316-322.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LocalizeTool][string:ConvertTermText]
LocalizeTool.ConvertTermText = function(termText)
  local success, result = UGPBlueprintUtils.ConvertTermText(termText, "")
  if success then
    return result
  end
  return termText
end

return LocalizeTool
