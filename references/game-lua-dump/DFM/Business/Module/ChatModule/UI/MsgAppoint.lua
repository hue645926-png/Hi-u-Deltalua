-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.MsgAppoint
-- Debug sources: @MsgAppoint.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MsgAppoint = {}

-- Original source @MsgAppoint.lua, lines 10-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgAppoint][string:Ctor]
MsgAppoint.Ctor = function(self)
  self._wtTextName = self:Wnd("DFTextBlock_83", UITextBlock)
  self._wtTextContent = self:Wnd("DFTextBlock_256", UITextBlock)
  self._wtBtnAccept = self:Wnd("WBP_CommonButtonV3S1_1", CommonButton)
  self._wtBtnReject = self:Wnd("WBP_CommonButtonV3S1", CommonButton)
  self._wtHandlePanel = self:Wnd("DFBorder_223", UIWidgetBase)
end

-- Original source @MsgAppoint.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgAppoint][string:OnOpen]
MsgAppoint.OnOpen = function(self)
  self._wtBtnAccept:Event("OnClicked", self._OnAcceptBtnClicked, self)
  self._wtBtnReject:Event("OnClicked", self._OnRejectBtnClicked, self)
end

-- Original source @MsgAppoint.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgAppoint][string:OnInitExtraData]
MsgAppoint.OnInitExtraData = function(self, txtInfo)
  self:SetInfo(txtInfo)
end

-- Original source @MsgAppoint.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgAppoint][string:SetInfo]
MsgAppoint.SetInfo = function(self, chatMsg)
  self._chatMsg = chatMsg
  self._wtTextContent:SetText(self._chatMsg.content)
  self._wtTextName:SetText(self._chatMsg.senderName)
  self:RefreshState()
end

-- Original source @MsgAppoint.lua, lines 39-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgAppoint][string:_OnAcceptBtnClicked]
MsgAppoint.OnAcceptBtnClicked = function(self)
  local function fUpdateState(self, newStateList)
    local duration = 5
    
    for _, playerInfo in pairs(newStateList) do
      if playerInfo.fighting_time > 0 then
        duration = math.ceil((os.time() - playerInfo.fighting_time) / 60.0)
      end
    end
    local txt = string.format(Module.Chat.Config.Loc.AppointAccept, duration)
    Server.ChatServer:RespAppoint(self._chatMsg.senderId, txt, false)
    self._chatMsg.bHandle = true
    self._chatMsg.Accept = true
    self:RefreshState()
  end

  local updateList = {
    Server.AccountServer:GetPlayerId()
  }
  Server.SocialServer:ReqPlayerState(updateList, CreateCallBack(fUpdateState, self))
end

-- Original source @MsgAppoint.lua, lines 57-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgAppoint][string:_OnRejectBtnClicked]
MsgAppoint.OnRejectBtnClicked = function(self)
  local txt = Module.Chat.Config.Loc.AppointReject
  Server.ChatServer:RespAppoint(self._chatMsg.senderId, txt, true)
  self._chatMsg.bHandle = true
  self:RefreshState()
end

-- Original source @MsgAppoint.lua, lines 64-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgAppoint][string:RefreshState]
MsgAppoint.RefreshState = function(self)
  if self._chatMsg.bHandle then
    self:Set_State(self._chatMsg.Accept or false)
    self._wtBtnAccept:Collapsed()
    self._wtBtnReject:Collapsed()
    self._wtHandlePanel:Visible()
  else
    self._wtBtnAccept:Visible()
    self._wtBtnReject:Visible()
    self._wtHandlePanel:Collapsed()
  end
end

-- Original source @MsgAppoint.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgAppoint][string:OnClose]
MsgAppoint.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

return MsgAppoint
