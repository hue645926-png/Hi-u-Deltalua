-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD
-- Debug sources: @PrivacySettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PrivacySettingLogicHD = {}

-- Original source @PrivacySettingLogicHD.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:OpenPrivacy>
PrivacySettingLogicHD.Register = function()
  local url = "https://df.qq.com/cp/a20240125main/tencent_other_privacy_PC.shtml"
  Module.GCloudSDK:OpenUrl(url)
end

-- Original source @PrivacySettingLogicHD.lua, lines 26-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:OpenPrivacy_SDK>
PrivacySettingLogicHD.Register__L26_29 = function()
  local url = "https://df.qq.com/cp/a20240125main/tencent_other_privacy_SDK_PC.shtml"
  Module.GCloudSDK:OpenUrl(url)
end

-- Original source @PrivacySettingLogicHD.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:OpenContract>
PrivacySettingLogicHD.Register__L31_34 = function()
  local url = "https://df.qq.com/cp/a20240125main/tencent_other_contract.shtml"
  Module.GCloudSDK:OpenUrl(url)
end

-- Original source @PrivacySettingLogicHD.lua, lines 36-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:OpenChildren_Privacy>
PrivacySettingLogicHD.Register__L36_39 = function()
  local url = "https://df.qq.com/cp/a20240125main/tencent_other_children_privacy.shtml"
  Module.GCloudSDK:OpenUrl(url)
end

-- Original source @PrivacySettingLogicHD.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:OpenCredit>
PrivacySettingLogicHD.Register__L41_44 = function()
  local url = "https://gamecredit.qq.com/static/index.htm#/"
  Module.GCloudSDK:OpenUrl(url)
end

-- Original source @PrivacySettingLogicHD.lua, lines 46-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:OpenPrivacyAssistant>
PrivacySettingLogicHD.Register__L46_58 = function()
  local originUrl = "https://xyapi.game.qq.com/xiaoyue/service/redirect"
  local game_id = 21198
  local source = "xy_privacy"
  local login_type = "msdk"
  local system_id = PLATFORM_WINDOWS and 2 or Server.SDKInfoServer:GetChannel() == EChannelType.kChannelQQ and 1 or 2
  local plat_id = PLATFORM_WINDOWS and 2 or (PLATFORM_ANDROID or PLATFORM_OPENHARMONY) and 1 or 0
  local role_id = Server.SDKInfoServer:GetOpenIdStr()
  local msdktype = "pcsdk"
  local url = string.format("%s?game_id=%d&source=%s&login_type=%s&system_id=%d&plat_id=%d&role_id=%s&msdktype=%s", originUrl, game_id, source, login_type, system_id, plat_id, role_id, msdktype)
  Module.GCloudSDK:OpenUrl(url, 1, false, true, "", false)
end

-- Original source @PrivacySettingLogicHD.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_showDeleteAccountConfirmWindow>.<upvalue:OpenDeleteAccount>
PrivacySettingLogicHD.Register__L60_62 = function()
  Module.Login:DeleteAccount()
end

-- Original source @PrivacySettingLogicHD.lua, lines 69-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:OpenBindAccount>
PrivacySettingLogicHD.Register__L69_79 = function()
  if IsConsole() then
    Module.Login:SetLIUIRoot(Module.SystemSetting.Field:GetLIUIRoot())
    local UGPUINavigationManager = import("GPUINavigationManager")
    local UDFNavigationSelectorBase = import("DFNavigationSelectorBase")
    WidgetUtil.SetFreeAnalogCursorIsBlockedByKey("INTL", true)
    UDFNavigationSelectorBase.SetHighlight_DirectlyOrNavigation(true)
    Module.Login:BindChannelWithLIPassQueryInfo()
  end
end

-- Original source @PrivacySettingLogicHD.lua, lines 81-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:OpenUnbindAccount>
PrivacySettingLogicHD.Register__L81_90 = function()
  if IsConsole() then
    Module.CustomerServices:OpenEntrance(CustomerServicesEntranceType.ESCPage)
  else
    local url = "https://global.yzfchat.com/newgames/scene_product.html?scene_id=1712823211546810&gameid=29158&platid=2&topc=1&lang_type=en"
    SystemUtil.OpenWeb(url)
  end
end

-- Original source @PrivacySettingLogicHD.lua, lines 108-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegBindAccountBatch>
PrivacySettingLogicHD.Register__L108_111 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _BindAccountGetter, _BindAccountSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 113-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegUnbindAccountBatch>
PrivacySettingLogicHD.Register__L113_116 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _UnbindAccountGetter, _UnbindAccountSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 119-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:OpenKRParentalControl>
PrivacySettingLogicHD.Register__L119_124 = function()
  if IsConsole() then
    local url = "https://www.playdeltaforce.com/kr/parentalcontrol/"
    SystemUtil.OpenWeb(url)
  end
end

-- Original source @PrivacySettingLogicHD.lua, lines 134-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegKRParentalControl>
PrivacySettingLogicHD.Register__L134_137 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _BindKRParentalControlGetter, _BindKRParentalControlSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegPrivacyPolicyBatch>.<upvalue:_PrivacyPolicyGetter>
PrivacySettingLogicHD.Register__L140_142 = function(settingObj, key)
  return nil
end

-- Original source @PrivacySettingLogicHD.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegPrivacyPolicyBatch>.<upvalue:_PrivacyPolicySetter>
PrivacySettingLogicHD.Register__L144_146 = function(settingObj, key, value)
end

-- Original source @PrivacySettingLogicHD.lua, lines 204-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegShowHistoricalRecordsBatch>.<upvalue:_HistoricalRecordsGetter>
PrivacySettingLogicHD.Register__L204_206 = function(settingObj, key)
  return Module.SystemSetting.Field:GetIsShowHistoricalRecords()
end

-- Original source @PrivacySettingLogicHD.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegRankingInformation>.<upvalue:_RankingInformationGetter>
PrivacySettingLogicHD.Register__L228_230 = function(settingObj, key)
  return Module.SystemSetting.Field:GetIsShowRankingInformation()
end

-- Original source @PrivacySettingLogicHD.lua, lines 244-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegInvisible>.<upvalue:_InvisibleGetter>
PrivacySettingLogicHD.Register__L244_246 = function(settingObj, key)
  return settingObj[key]
end

-- Original source @PrivacySettingLogicHD.lua, lines 248-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegInvisible>.<upvalue:_InvisibleSetter>
PrivacySettingLogicHD.Register__L248_250 = function(settingObj, key, value)
  settingObj[key] = value
end

-- Original source @PrivacySettingLogicHD.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegPermitStrangerPrivateChat>.<upvalue:_StrangerPrivateChatGetter>
PrivacySettingLogicHD.Register__L260_262 = function(settingObj, key)
  return Module.SystemSetting.Field:GetIsPermitStrangerPrivateChat()
end

-- Original source @PrivacySettingLogicHD.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegPermitStrangerApplyFriends>.<upvalue:_StrangerApplyFriendsGetter>
PrivacySettingLogicHD.Register__L268_270 = function(settingObj, key)
  return Module.SystemSetting.Field:GetIsPermitStrangerApplyFriends()
end

-- Original source @PrivacySettingLogicHD.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegInvisible>.<upvalue:OnInvisibleStateChanged>
PrivacySettingLogicHD.Register__L276_278 = function()
  Module.SystemSetting.Config.Event.evtChangeInvisibleState:Invoke()
end

-- Original source @PrivacySettingLogicHD.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegLootingVisible>.<upvalue:OnSpectateLootingStateChanged>
PrivacySettingLogicHD.Register__L280_282 = function()
  Module.SystemSetting.Config.Event.evtSpectateLootingStateChanged:Invoke()
end

-- Original source @PrivacySettingLogicHD.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegSecondaryPassword>.<upvalue:OnSecondarypasswordBtnStateChanged>
PrivacySettingLogicHD.Register__L284_286 = function()
  Module.SystemSetting.Config.Event.evtSecondaryPasswordStateChanged:Invoke()
end

-- Original source @PrivacySettingLogicHD.lua, lines 289-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_showDeleteAccountConfirmWindow>
PrivacySettingLogicHD.Register__L289_306 = function()
  if IsConsole() then
    Module.CustomerServices:OpenEntrance(CustomerServicesEntranceType.ESCPage)
  else
    local tipText = Module.SystemSetting.Config.Loc.HDSetting.DeleteAccountTxt
    local confirmText = Module.SystemSetting.Config.Loc.HDSetting.DeleteAccountConfirmTxt
    local cancelText = Module.SystemSetting.Config.Loc.HDSetting.DeleteAccountCancelTxt
    Module.CommonTips:ShowConfirmWindow(tipText, OpenDeleteAccount, nil, cancelText, confirmText)
  end
end

-- Original source @PrivacySettingLogicHD.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_openPersonalInformationPanel>
PrivacySettingLogicHD.Register__L308_310 = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDPersonalInformation)
end

-- Original source @PrivacySettingLogicHD.lua, lines 312-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegPrivacyPolicyBatch>
PrivacySettingLogicHD.Register__L312_315 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _PrivacyPolicyGetter, _PrivacyPolicySetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 317-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegTermsOfUseBatch>
PrivacySettingLogicHD.Register__L317_320 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _TermsOfUseGetter, _TermsOfUseSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 322-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegPrivacyBatch>
PrivacySettingLogicHD.Register__L322_325 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _PrivacyGetter, _PrivacySetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 327-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegPrivacy_SDKBatch>
PrivacySettingLogicHD.Register__L327_330 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _Privacy_SDKGetter, _Privacy_SDKSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 332-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegContractBatch>
PrivacySettingLogicHD.Register__L332_335 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _ContractGetter, _ContractSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 337-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegChildren_PrivacyBatch>
PrivacySettingLogicHD.Register__L337_340 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _Children_PrivacyGetter, _Children_PrivacySetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 342-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegCreditBatch>
PrivacySettingLogicHD.Register__L342_345 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _CreditGetter, _CreditSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 347-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegDeleteAccountBatch>
PrivacySettingLogicHD.Register__L347_350 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _DeleteAccountGetter, _DeleteAccountSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 352-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegShowHistoricalRecordsBatch>
PrivacySettingLogicHD.Register__L352_355 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _HistoricalRecordsGetter, _HistoricalRecordsSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 357-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegPersonalInformationBatch>
PrivacySettingLogicHD.Register__L357_360 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _PersonalInformationGetter, _PersonalInformationSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 362-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegPrivacyAssistant>
PrivacySettingLogicHD.Register__L362_365 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _PrivacyAssistantGetter, _PrivacyAssistantSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 367-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegRankingInformation>
PrivacySettingLogicHD.Register__L367_370 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _RankingInformationGetter, _RankingInformationSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 372-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegSecondaryPassword>
PrivacySettingLogicHD.Register__L372_375 = function(id, key)
  local settingObj = _privacySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _SettingGetter, _SettingSetter, OnSecondarypasswordBtnStateChanged, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 382-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegInvisible>
PrivacySettingLogicHD.Register__L382_385 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, _privacySetting, key, _InvisibleGetter, _InvisibleSetter, OnInvisibleStateChanged, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 387-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegPermitStrangerPrivateChat>
PrivacySettingLogicHD.Register__L387_390 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _StrangerPrivateChatGetter, _StrangerPrivateChatSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 392-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegPermitStrangerApplyFriends>
PrivacySettingLogicHD.Register__L392_395 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _StrangerApplyFriendsGetter, _StrangerApplyFriendsSetter, nil, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 397-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register].<upvalue:_RegLootingVisible>
PrivacySettingLogicHD.Register__L397_400 = function(id, key)
  local settingObj = _privacySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _SettingGetter, _SettingSetter, OnSpectateLootingStateChanged, nil)
end

-- Original source @PrivacySettingLogicHD.lua, lines 411-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:_GPUCrashDebuggingGetter]
PrivacySettingLogicHD.GPUCrashDebuggingGetter = function(settingObj, _, _)
  if isinvalid(_videoSetting) then
    log("Error : UClientVideoSettingHD is not valid")
    return
  end
  return _videoSetting:IsGPUCrashDebuggingEnabled()
end

-- Original source @PrivacySettingLogicHD.lua, lines 419-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:_GPUCrashDebuggingSetter]
PrivacySettingLogicHD.GPUCrashDebuggingSetter = function(settingObj, _, value)
  if isinvalid(_videoSetting) then
    log("Error : UClientVideoSettingHD is not valid")
    return
  end
  local enable = value
  _videoSetting:SetGPUCrashDebuggingEnable(enable)
end

-- Original source @PrivacySettingLogicHD.lua, lines 428-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:_GPUCrashDebuggingApplyFunc]
PrivacySettingLogicHD.GPUCrashDebuggingApplyFunc = function(settingObj, key, value)
  if isinvalid(_videoSetting) then
    log("Error : UClientVideoSettingHD is not valid")
    return
  end
  local enable = value
  _videoSetting:SetGPUCrashDebuggingEnable(enable)
end

-- Original source @PrivacySettingLogicHD.lua, lines 437-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:_RegGPUCrashDebuggingBatch]
PrivacySettingLogicHD.RegGPUCrashDebuggingBatch = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegGetMapping(id, settingObj, key, PrivacySettingLogicHD._GPUCrashDebuggingGetter)
  SettingRegLogicHD.RegSetMapping(id, settingObj, key, PrivacySettingLogicHD._GPUCrashDebuggingSetter)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, PrivacySettingLogicHD._GPUCrashDebuggingApplyFunc)
end

-- Original source @PrivacySettingLogicHD.lua, lines 444-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:_AutoUploadWhenLagGetter]
PrivacySettingLogicHD.AutoUploadWhenLagGetter = function(settingObj, _, _)
  local iniResult, autoUploadWhenLag = UGPGConfigUtils.GetBool("ClientSettingHD", "bAutoUploadWhenLag", nil, "UserSystemSettingHD")
  autoUploadWhenLag = iniResult and autoUploadWhenLag
  loginfo("_AutoUploadWhenLagGetter", autoUploadWhenLag)
  return autoUploadWhenLag
end

-- Original source @PrivacySettingLogicHD.lua, lines 451-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:_AutoUploadWhenLagSetter]
PrivacySettingLogicHD.AutoUploadWhenLagSetter = function(settingObj, _, value)
  loginfo("_GPUCrashDebuggingSetter", value)
  UGPGConfigUtils.SetBool("ClientSettingHD", "bAutoUploadWhenLag", value == true, "UserSystemSettingHD")
end

-- Original source @PrivacySettingLogicHD.lua, lines 456-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:_AutoUploadWhenLagApplyFunc]
PrivacySettingLogicHD.AutoUploadWhenLagApplyFunc = function(settingObj, key, value)
  loginfo("_GPUCrashDebuggingApplyFunc", value)
  UGPGConfigUtils.SetBool("ClientSettingHD", "bAutoUploadWhenLag", value == true, "UserSystemSettingHD")
end

-- Original source @PrivacySettingLogicHD.lua, lines 461-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:_RegAutoUploadWhenLagBatch]
PrivacySettingLogicHD.RegAutoUploadWhenLagBatch = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegGetMapping(id, settingObj, key, PrivacySettingLogicHD._AutoUploadWhenLagGetter)
  SettingRegLogicHD.RegSetMapping(id, settingObj, key, PrivacySettingLogicHD._AutoUploadWhenLagSetter)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, PrivacySettingLogicHD._AutoUploadWhenLagApplyFunc)
end

-- Original source @PrivacySettingLogicHD.lua, lines 476-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Register]
PrivacySettingLogicHD.Register__L476_536 = function()
  SettingRegLogicHD.BeginRegSection(_displaySetting)
  _RegInvisible("bInvisible", "bInvisible")
  _RegPrivacyPolicyBatch("PrivacyPolicy", "PrivacyPolicy")
  _RegTermsOfUseBatch("TermsOfUse", "TermsOfUse")
  SettingRegLogicHD.RegJumpMapping("PrivacyPolicy", PrivacySettingCommonLogic.OpenPrivacyPolicy)
  SettingRegLogicHD.RegJumpMapping("TermsOfUse", PrivacySettingCommonLogic.OpenTermsOfUse)
  if IsConsole() then
    _RegBindAccountBatch("BindAccount", "BindAccount")
    _RegUnbindAccountBatch("UnbindAccount", "UnbindAccount")
    _RegUnbindAccountBatch("UnbindAccount_Sony", "UnbindAccount_Sony")
    SettingRegLogicHD.RegJumpMapping("BindAccount", OpenBindAccount)
    SettingRegLogicHD.RegJumpMapping("UnbindAccount", OpenUnbindAccount)
    SettingRegLogicHD.RegJumpMapping("UnbindAccount_Sony", OpenUnbindAccount)
    _RegKRParentalControl("KRParentalControl", "KRParentalControl")
    SettingRegLogicHD.RegJumpMapping("KRParentalControl", OpenKRParentalControl)
  end
  _RegPrivacyBatch("Privacy", "Privacy")
  _RegPrivacy_SDKBatch("Privacy_SDK", "Privacy_SDK")
  _RegContractBatch("Contract", "Contract")
  _RegChildren_PrivacyBatch("Children_Privacy", "Children_Privacy")
  _RegCreditBatch("Credit", "Credit")
  _RegDeleteAccountBatch("DeleteAccount", "DeleteAccount")
  _RegShowHistoricalRecordsBatch("bShowHistoricalRecords", "bShowHistoricalRecords")
  _RegPersonalInformationBatch("PersonalInformation", "PersonalInformation")
  _RegPrivacyAssistant("PrivacyAssistant", "PrivacyAssistant")
  _RegRankingInformation("bShowRankingInformation", "bShowRankingInformation")
  _RegSecondaryPassword("SecondaryPassword", "bSecondaryPassword")
  _RegPermitStrangerPrivateChat("bPermitStrangerPrivateChat", "bPermitStrangerPrivateChat")
  _RegPermitStrangerApplyFriends("bPermitStrangerApplyFriends", "bPermitStrangerApplyFriends")
  _RegLootingVisible("bLootingVisible", "bLootingVisible")
  SettingRegLogicHD.RegEmptyMapping("UserFeedBack")
  PrivacySettingLogicHD._RegGPUCrashDebuggingBatch("GPUCrashDebugging", "GPUCrashDebugging")
  PrivacySettingLogicHD._RegAutoUploadWhenLagBatch("AutoUploadWhenLag", "AutoUploadWhenLag")
  SettingRegLogicHD.RegJumpMapping("Privacy", OpenPrivacy)
  SettingRegLogicHD.RegJumpMapping("Privacy_SDK", OpenPrivacy_SDK)
  SettingRegLogicHD.RegJumpMapping("Contract", OpenContract)
  SettingRegLogicHD.RegJumpMapping("Children_Privacy", OpenChildren_Privacy)
  SettingRegLogicHD.RegJumpMapping("Credit", OpenCredit)
  SettingRegLogicHD.RegJumpMapping("DeleteAccount", _showDeleteAccountConfirmWindow)
  SettingRegLogicHD.RegJumpMapping("PersonalInformation", _openPersonalInformationPanel)
  SettingRegLogicHD.RegJumpMapping("PrivacyAssistant", OpenPrivacyAssistant)
  SettingRegLogicHD.RegJumpMapping("UserFeedBack", function()
    Module.FeedBack:ShowMainPanel()
  end)
  SettingRegLogicHD.EndRegSection()
end

-- Original source @PrivacySettingLogicHD.lua, lines 543-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.PrivacySettingLogicHD][string:Uninit]
PrivacySettingLogicHD.Uninit = function()
end

return PrivacySettingLogicHD
