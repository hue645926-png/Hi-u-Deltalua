-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.SystemSettingEvtLogic
-- Debug sources: @SystemSettingEvtLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingEvtLogic = {}

-- Original source @SystemSettingEvtLogic.lua, lines 13-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingEvtLogic][string:AddRewardListeners]
SystemSettingEvtLogic.AddRewardListeners = function()
  Server.TeamServer.Events.evtSendSecondLanguage:AddListener(SystemSettingEvtLogic.SendSecondLanguage)
  Server.SystemSettingServer.Events.evtInitPlayerPrivacyDataList:AddListener(SystemSettingEvtLogic._InitInvisible)
end

-- Original source @SystemSettingEvtLogic.lua, lines 19-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingEvtLogic][string:RemoveRewardListeners]
SystemSettingEvtLogic.RemoveRewardListeners = function()
  Server.TeamServer.Events.evtSendSecondLanguage:RemoveListener(SystemSettingEvtLogic.SendSecondLanguage)
  Server.SystemSettingServer.Events.evtInitPlayerPrivacyDataList:RemoveListener(SystemSettingEvtLogic._InitInvisible)
end

-- Original source @SystemSettingEvtLogic.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingEvtLogic][string:SendSecondLanguage]
SystemSettingEvtLogic.SendSecondLanguage = function()
  Module.SystemSetting:SendSecondLanguage()
end

-- Original source @SystemSettingEvtLogic.lua, lines 29-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingEvtLogic][string:_InitInvisible]
SystemSettingEvtLogic.InitInvisible = function(privacyDataList)
  local invisibleData
  for key, privacyData in pairs(privacyDataList) do
    if privacyData.type == EPrivacyDataIndex.InvisibleState then
      invisibleData = privacyData
    end
  end
  Module.SystemSetting:_InitInvisible(privacyDataList, invisibleData)
end

return SystemSettingEvtLogic
