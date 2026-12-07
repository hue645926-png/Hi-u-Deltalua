-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.IrisVoiceDownLogic
-- Debug sources: @IrisVoiceDownLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisVoiceDownLogic = {}

-- Original source @IrisVoiceDownLogic.lua, lines 16-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisVoiceDownLogic][string:ShowVoiceDownTipWindow]
IrisVoiceDownLogic.ShowVoiceDownTipWindow = function()
  local function confirm_func()
    Module.SystemSetting:ShowSystemSettingMainView(Module.SystemSetting.Config.ESystemSettingPanel.LanguageSetting, true)
  end

  local function cancel_func()
    logwarning("IrisVoiceDownLogic.ShowVoiceDownTipWindow cance_func")
  end

  Module.CommonTips:ShowConfirmWindow(Module.IrisSafeHouse.Config.Loc.VoDownTipsContent, confirm_func, cancel_func)
end

-- Original source @IrisVoiceDownLogic.lua, lines 30-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisVoiceDownLogic][string:ShowVoiceDownFinishTipWindow]
IrisVoiceDownLogic.ShowVoiceDownFinishTipWindow = function()
  local function confirm_func()
    logwarning("IrisVoiceDownLogic.ShowVoiceDownFinishTipWindow confirm_func ")
  end

  Module.CommonTips:ShowConfirmWindow(Module.IrisSafeHouse.Config.Loc.VoDownFinishTipsContent, confirm_func, nil, "-1")
end

-- Original source @IrisVoiceDownLogic.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisVoiceDownLogic][string:ShowVoiceDownBreakTipWindow]
IrisVoiceDownLogic.ShowVoiceDownBreakTipWindow = function(confirm_func, cancel_func)
  Module.CommonTips:ShowConfirmWindow(Module.IrisSafeHouse.Config.Loc.VoDownBreakTipsContent, confirm_func, cancel_func)
end

-- Original source @IrisVoiceDownLogic.lua, lines 44-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisVoiceDownLogic][string:IsGuideDownLoad]
IrisVoiceDownLogic.IsGuideDownLoad = function(curLanguage)
  if not IsMobile() then
    return false
  end
  local voiceConfig = Facade.TableManager:GetTable("Localize/LocalizeVoiceConfig")
  for _, voiceInfo in pairs(voiceConfig) do
    if string.find(curLanguage, voiceInfo.CultureSign) and LiteDownloadManager:IsPufferInitSucceed() then
      local bDownloaded = LiteDownloadManager:IsDownloadedByModuleName(voiceInfo.DownloadKey)
      if bDownloaded then
        return false
      end
    end
  end
  local cultureConfig = Facade.TableManager:GetTable("Localize/LocalizeCultureConfig")
  for _, cultureInfo in pairs(cultureConfig) do
    if LocalizeTool.CompatibleCultureSign(cultureInfo.CultureSign) == LocalizeTool.CompatibleCultureSign(curLanguage) and cultureInfo.IsGuideDownload ~= 0 then
      return true
    end
  end
  return false
end

return IrisVoiceDownLogic
