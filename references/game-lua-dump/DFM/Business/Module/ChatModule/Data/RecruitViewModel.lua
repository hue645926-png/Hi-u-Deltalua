-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.Data.RecruitViewModel
-- Debug sources: @RecruitViewModel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RecruitViewModel = {}

-- Original source @RecruitViewModel.lua, lines 11-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.RecruitViewModel][string:Ctor]
RecruitViewModel.Ctor = function(self)
  self._recuritList = {}
  self.mHasRecruitList = false
  self.mMaxMsgNum = 100
end

-- Original source @RecruitViewModel.lua, lines 18-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.RecruitViewModel][string:TriggerRecruitListen]
RecruitViewModel.TriggerRecruitListen = function(self)
  if not Module.Recruit.Config or self.mHasRecruitList then
    return
  end
  self.mHasRecruitList = true
  self:AddLuaEvent(Module.Recruit.Config.Events.evtOnLoadMiniChatRecruitments, self.OnLoadMiniChatRecruitments, self)
end

-- Original source @RecruitViewModel.lua, lines 27-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.RecruitViewModel][string:OnLoadMiniChatRecruitments]
RecruitViewModel.OnLoadMiniChatRecruitments = function(self, recruitmentList)
  if not IsHD() then
    return
  end
  for _, value in ipairs(recruitmentList) do
    value.custom_chat_channel = ChatChannelType.RecruitmentChat
    table.insert(self._recuritList, value)
  end
  self._recuritList = ChatLogic.ExtractLastNMsgList_PC(self._recuritList, self.mMaxMsgNum)
  Module.Chat.Config.evtMiniRecruitModelUpdate:Invoke()
end

-- Original source @RecruitViewModel.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.RecruitViewModel][string:GetRecuritList]
RecruitViewModel.GetRecuritList = function(self)
  return self._recuritList
end

-- Original source @RecruitViewModel.lua, lines 49-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.RecruitViewModel][string:OnChatShouldUpdateRecruitePC]
RecruitViewModel.OnChatShouldUpdateRecruitePC = function(self)
  local targetData = ChatLogic.ExtractRightRecruitData(self._recuritList)
  if targetData then
    self._recuritList = targetData
  end
end

return RecruitViewModel
