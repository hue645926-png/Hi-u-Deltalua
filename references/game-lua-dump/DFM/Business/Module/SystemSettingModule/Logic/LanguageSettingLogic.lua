-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.LanguageSettingLogic
-- Debug sources: @LanguageSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LanguageSettingLogic = {}

-- Original source @LanguageSettingLogic.lua, lines 18-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.LanguageSettingLogic][string:SetCurrentCulture]
LanguageSettingLogic.SetCurrentCulture = function(culture)
  if culture then
    local retVal = LocalizeTool.SetCurrentCulture(culture)
    if retVal then
      local tips = SystemSettingsConfig.Loc.LanguageChangeSuccess
      Module.CommonTips:ShowSimpleTip(tips)
    else
      local tips = SystemSettingsConfig.Loc.LanguageChangeFailed
      Module.CommonTips:ShowSimpleTip(tips)
    end
    return retVal
  end
  return false
end

-- Original source @LanguageSettingLogic.lua, lines 33-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.LanguageSettingLogic][string:BackToLogin]
LanguageSettingLogic.BackToLogin = function()
  loginfo("Get Back To Login Ntf")
  Module.Login:BackToLogin()
  loginfo("Module.Login:BackToLogin")
end

-- Original source @LanguageSettingLogic.lua, lines 42-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.LanguageSettingLogic][string:GetCurrentCulture]
LanguageSettingLogic.GetCurrentCulture = function()
  return LocalizeTool.GetCurrentCulture()
end

-- Original source @LanguageSettingLogic.lua, lines 50-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.LanguageSettingLogic][string:ShowConfirmWindow]
LanguageSettingLogic.ShowConfirmWindow = function(culture, fOnConfirm, fOnCancel)
  local des = string.format(SystemSettingsConfig.Loc.Language.WeatherExchangeCurCultureTo, LanguageSettingLogic.GetStaticText(culture))
  local confirmTxt = SystemSettingsConfig.Loc.Language.Confirm
  local cancelTxt = SystemSettingsConfig.Loc.Language.Cancel
  Module.CommonTips:ShowConfirmWindow(des, fOnConfirm, fOnCancel, cancelTxt, confirmTxt)
end

-- Original source @LanguageSettingLogic.lua, lines 58-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.LanguageSettingLogic][string:GetStaticText]
LanguageSettingLogic.GetStaticText = function(culture)
  local cultureConfig = Facade.TableManager:GetTable("Localize/LocalizeCultureConfig")
  if cultureConfig then
    for _, cultureInfo in pairs(cultureConfig) do
      if cultureInfo.CultureSign == culture then
        return cultureInfo.CultureDisplayName
      end
    end
  end
  return "Error"
end

return LanguageSettingLogic
