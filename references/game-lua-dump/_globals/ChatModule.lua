-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ChatModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatModule = {}

-- Original source @ChatModule.lua, lines 1286-1320.
-- First live path: PRIMARY.debug.registry[number:2234]
ChatModule.ChatModule = function(self, ret)
  self.ChatControl = nil
  self.ChatControl = {}
  self.ChatControl.NeedVoiceControl = ret.NeedVoiceControl
  self.ChatControl.VoiceControlStatus = ret.VoiceControlStatus
  loginfo("OnGetVoiceControlStatus ret.NeedVoiceControl:" .. ret.NeedVoiceControl)
  loginfo("OnGetVoiceControlStatus ret.VoiceControlStatus:" .. ret.VoiceControlStatus)
  loginfo("OnGetVoiceControlStatus ret.NeedVoiceControlIngame:" .. ret.NeedVoiceControlIngame)
  loginfo("OnGetVoiceControlStatus ret.NeedVoiceControlParentCert:" .. ret.NeedVoiceControlParentCert)
  if self.ChatControl.NeedVoiceControl == 0 then
    loginfo("self.ChatControl.NeedVoiceControl == 0 CheckIfMinorChatAllowed")
    Facade.ConfigManager:SetBoolean("IsChatUnderageComplianceAgreed", true)
    Facade.ConfigManager:Flush()
    self.isMinorChatAllowed = true
  elseif self.ChatControl.NeedVoiceControl == 1 and (self.ChatControl.VoiceControlStatus == 1 or self.ChatControl.VoiceControlStatus == 2) then
    loginfo("self.ChatControl.NeedVoiceControl == 1")
    local isAgreed = Facade.ConfigManager:GetBoolean("IsChatUnderageComplianceAgreed", false)
    if not isAgreed then
      self.ShowCompliancePop()
    else
      Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.MinorGetAuthorized)
    end
    self.isMinorChatAllowed = isAgreed
  else
    Facade.ConfigManager:SetBoolean("IsChatUnderageComplianceAgreed", false)
    Facade.ConfigManager:Flush()
    self.isMinorChatAllowed = false
    loginfo("OnGetVoiceControlStatus parents withdraw authorization")
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.MinorNotAuthorized)
  end
end

return ChatModule
