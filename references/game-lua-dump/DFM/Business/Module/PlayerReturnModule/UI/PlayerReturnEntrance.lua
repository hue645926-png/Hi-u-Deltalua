-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance
-- Debug sources: =?, @PlayerReturnEntrance.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnEntrance = {}

-- Original source @PlayerReturnEntrance.lua, lines 15-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance][string:Ctor]
PlayerReturnEntrance.Ctor = function(self)
  self._wtCountDownText = self:Wnd("DFTextBlock", UITextBlock)
  self._wtButton = self:Wnd("DFButton_1", UIButton)
  self._wtButton:Event("OnClicked", self.OnClicked, self)
  self._updateTicker = nil
  if IsHD() then
    self.wtKeyIconBox = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
    self._navMgr = NavigationAgent.Create(self)
  end
end

-- Original source @PlayerReturnEntrance.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance][string:OnOpen]
PlayerReturnEntrance.OnOpen = function(self)
  Module.PlayerReturn.Field._lobbyEntranceUiIns = self
end

-- Original source @PlayerReturnEntrance.lua, lines 33-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance][string:RegisterRedDot]
PlayerReturnEntrance.RegisterRedDot = function(self)
  self:UnregisterRedDot()
  self.redDot = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(self, {
    {
      obType = EReddotTrieObserverType.PlayerReturn,
      key = string.format("Mode%d", Server.ArmedForceServer:GetCurArmedForceMode())
    }
  })
end

-- Original source @PlayerReturnEntrance.lua, lines 43-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance][string:UnregisterRedDot]
PlayerReturnEntrance.UnregisterRedDot = function(self)
  if self.redDot then
    logerror("PlayerReturnEntrance:OnClose 反注册红点")
    Module.ReddotTrie:UnRegisterStaticReddotDot(self.redDot)
    self.redDot = nil
  end
end

-- Original source @PlayerReturnEntrance.lua, lines 105-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance][string:_SetCountDownEnable]
PlayerReturnEntrance.SetCountDownEnable = function(self, bEnable)
  if self._updateTicker then
    ChronoTimer:Cancel(self._updateTicker)
  end
  if bEnable then
    self._updateTicker = ChronoTimer:New("minute", nil, CreateCallBack(self._UpdateCountdownText, self))
    self:_UpdateCountdownText()
  end
end

-- Original source @PlayerReturnEntrance.lua, lines 116-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance][string:OnClose]
PlayerReturnEntrance.OnClose = function(self)
  self:RemoveAllLuaEvent()
  self:_SetCountDownEnable(false)
  Module.PlayerReturn.Field._lobbyEntranceUiIns = nil
  self:UnregisterRedDot()
end

-- Original source @PlayerReturnEntrance.lua, lines 132-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance][string:OnClicked].<upvalue:_origEntranceOnClicked>
PlayerReturnEntrance.OnClicked = function(self)
  Module.PlayerReturn.Field:SetMainPanelLastSubPanel(ReturnActivityType.ReturnActivityTypeMainPage)
  if not IsHD() then
    local actv = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeMainPage, Server.ArmedForceServer:GetCurArmedForceMode())
    actv:SetPlayerReturnClickEntrance(true)
  end
  Module.PlayerReturn:DoPopupSequence(false, true):Then(function(result)
    if result and result.reply == EPopupReply.Continue then
      Module.PlayerReturn:ShowMainPanel(true)
    end
  end)
end

-- Original source =?, lines 166-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance][string:_UpdateCountdownText]
PlayerReturnEntrance.UpdateCountdownText = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._wtCountDownText
  if not L1_1 then
    return
  end
  L1_1 = _ENV
  L2_1 = A0_1
  L1_1(L2_1)
end

-- Original source =?, lines 173-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance][string:OnShowBegin]
PlayerReturnEntrance.OnShowBegin = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1._cname
  if L1_1 == "PlayerReturnEntrance_OS" then
    L1_1 = OnShowBegin
    L2_1 = A0_1
    return L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_
  L2_1 = "[PlayerReturnEntrance_OS] trunk OnShowBegin fallback cname="
  L3_1 = A0_1._cname
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RefreshLobbyVisibility
  L1_1(L2_1)
end

return PlayerReturnEntrance
