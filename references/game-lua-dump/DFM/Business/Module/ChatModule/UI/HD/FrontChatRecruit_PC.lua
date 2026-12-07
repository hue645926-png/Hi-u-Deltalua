-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC
-- Debug sources: @FrontChatRecruit_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatRecruit_PC = {}

-- Original source @FrontChatRecruit_PC.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:Ctor]
FrontChatRecruit_PC.Ctor = function(self)
end

-- Original source @FrontChatRecruit_PC.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:ActivateState]
FrontChatRecruit_PC.ActivateState = function(self, UIInst)
  FrontChatBase_PC.ActivateState(self, UIInst)
  self:OnInit()
end

-- Original source @FrontChatRecruit_PC.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:UnActivateState]
FrontChatRecruit_PC.UnActivateState = function(self)
  self:OnReset()
  FrontChatBase_PC.UnActivateState(self)
end

-- Original source @FrontChatRecruit_PC.lua, lines 33-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:OnInit]
FrontChatRecruit_PC.OnInit = function(self)
  local UIInst = self._UIInst
  if UIInst then
    self._wtRecruitBtn = UIInst:Wnd("DFButton_104", UIButton)
    self._wtRecruitBtn:Event("OnClicked", self.OnRecruitBtnClick, self)
    self._wtCheckBoxEmoji = UIInst:Wnd("DFCheckBox_1", UICheckBox)
    self:_OnUpdateRecruitmentState()
    self._wtCheckBoxEmoji:Collapsed()
  end
  Module.Chat.Field:ResetChatTextHeight()
  self:RefreshAllContent()
  self:AddListeners()
  self:AddTimer()
  self:_LoadNewRecruitData()
end

-- Original source @FrontChatRecruit_PC.lua, lines 52-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:OnRecruitBtnClick]
FrontChatRecruit_PC.OnRecruitBtnClick = function(self)
  logerror("FrontChatRecruit_PC OnRecruitBtnClick")
  if IsConsole() and Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
    return
  end
  if IsHD() and WidgetUtil.IsGamepad() then
    Module.Chat.Config.evtOpenPCChatPanelByEnter:Invoke()
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.RecruitPublishingPanel, nil, self)
end

-- Original source @FrontChatRecruit_PC.lua, lines 66-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:OnReset]
FrontChatRecruit_PC.OnReset = function(self)
  self:ClearTimer()
  self._wtRecruitBtn:RemoveEvent("OnClicked")
  self._wtRecruitBtn:Collapsed()
  self._wtCheckBoxEmoji:Visible()
  self:RemoveAllLuaEvent()
end

-- Original source @FrontChatRecruit_PC.lua, lines 74-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:TriggerUIActivate]
FrontChatRecruit_PC.TriggerUIActivate = function(self)
  local inputInst = self._UIInst:GetInputInst()
  if not inputInst then
    return
  end
  inputInst:RecuritSpeakInit()
end

-- Original source @FrontChatRecruit_PC.lua, lines 83-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:AddListeners]
FrontChatRecruit_PC.AddListeners = function(self)
  self:AddLuaEvent(Module.Chat.Config.evtMiniRecruitModelUpdate, self.OnLoadRecruitments, self)
  self:AddLuaEvent(Server.RecruitServer.Events.evtOnRecruitmentStateChanged, self._OnUpdateRecruitmentState, self)
  self:AddLuaEvent(RecruitConfig.Events.evtOnTeamMemberInfoChanged, self._OnUpdateRecruitmentState, self)
end

-- Original source @FrontChatRecruit_PC.lua, lines 89-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:OnLoadRecruitments]
FrontChatRecruit_PC.OnLoadRecruitments = function(self)
  local chatList = self:GetChatList()
  if #chatList <= 0 then
    return
  end
  self:RefreshAllContent()
end

-- Original source @FrontChatRecruit_PC.lua, lines 98-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:_OnUpdateRecruitmentState]
FrontChatRecruit_PC.OnUpdateRecruitmentState = function(self)
  if Server.TeamServer:IsMember() then
    self._wtRecruitBtn:Collapsed()
  else
    self._wtRecruitBtn:Visible()
  end
  self:_LoadNewRecruitData()
end

-- Original source @FrontChatRecruit_PC.lua, lines 115-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:RefreshAllContent]
FrontChatRecruit_PC.RefreshAllContent = function(self, unreadNum)
  unreadNum = setdefault(unreadNum, 0)
  local channel = ChatChannelType.RecruitmentChat
  local chatList = self:GetChatList()
  self._UIInst:OnReceiveNewChat(channel, #chatList, false, 0)
end

-- Original source @FrontChatRecruit_PC.lua, lines 123-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:GetChatList]
FrontChatRecruit_PC.GetChatList = function(self)
  local chatList = Module.Chat.Field.RecruitViewModel:GetRecuritList()
  return chatList
end

-- Original source @FrontChatRecruit_PC.lua, lines 128-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:AddTimer]
FrontChatRecruit_PC.AddTimer = function(self)
  self:ClearTimer()
  self._recruitReqCount = 0
  self._timeHandle = Timer:NewIns(RecruitConfig.RecruitmentListRefreshCD, 0)
  self._timeHandle:AddListener(self._LoadNewRecruitData, self)
  self._timeHandle:Start()
end

-- Original source @FrontChatRecruit_PC.lua, lines 135-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:ClearTimer]
FrontChatRecruit_PC.ClearTimer = function(self)
  if self._timeHandle then
    self._timeHandle:Release()
  end
end

-- Original source @FrontChatRecruit_PC.lua, lines 141-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:_LoadNewRecruitData]
FrontChatRecruit_PC.LoadNewRecruitData = function(self)
  local curState = Module.Chat.Field:GetChatState_PC():Tail()
  if curState == Module.Chat.Config.EFrontChatStatePC.InVisibly then
    return true
  end
  if self._recruitReqCount == nil then
    self._recruitReqCount = 0
  end
  self._recruitReqCount = self._recruitReqCount + 1
  self._recruitReqCount = self._recruitReqCount % 2
  if self._recruitReqCount == 0 and self._UIInst and not self._UIInst._ChatPanelEnable then
    return
  end
  RecruitLogic.LoadMiniChatRecruitment()
end

-- Original source @FrontChatRecruit_PC.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatRecruit_PC][string:ReleaseResource]
FrontChatRecruit_PC.ReleaseResource = function(self)
  self:ClearTimer()
end

return FrontChatRecruit_PC
