-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GVoiceModule.UI.SpeakerListPanel
-- Debug sources: @SpeakerListPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SpeakerListPanel = {}

-- Original source @SpeakerListPanel.lua, lines 318-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.SpeakerListPanel][string:Ctor]
SpeakerListPanel.Ctor = function(self)
  self._wtSpeakerItemRoot = self:Wnd("DFVerticalBox_57", UIWidgetBase)
  self._wtCampSpeakerItemRoot = self:Wnd("DFVerticalBox_46", UIWidgetBase)
  self._speakerContainer = nil
  self._speakerMaxViewNum = 4
  self._speakerCampContainer = nil
  self._speakerCampMaxViewNum = 4
  self._posType = -1
end

-- Original source @SpeakerListPanel.lua, lines 328-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.SpeakerListPanel][string:OnClose]
SpeakerListPanel.OnClose = function(self)
  self:StopTick()
  loginfo("SpeakerListPanel:OnClose")
  Facade.UIManager:ClearSubUIByParent(self, self._wtSpeakerItemRoot)
  Facade.UIManager:ClearSubUIByParent(self, self._wtCampSpeakerItemRoot)
  self._speakerContainer = nil
  self._speakerCampContainer = nil
  Module.GVoice.Field:SetSpeakerListPanel(nil)
  if IsPS5Family() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    if DFMOnlineIdentityManager and DFMOnlineIdentityManager.OnPS5OnlineIdCacheUpdateDelegate and self._OnlineIdUpdateHandle then
      DFMOnlineIdentityManager.OnPS5OnlineIdCacheUpdateDelegate:Remove(self._OnlineIdUpdateHandle)
      self._OnlineIdUpdateHandle = nil
    end
  end
end

-- Original source @SpeakerListPanel.lua, lines 349-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.SpeakerListPanel][string:OnOpen]
SpeakerListPanel.OnOpen = function(self)
  self:_AdjustPos()
  self:StartTick()
  if IsPS5Family() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    if DFMOnlineIdentityManager and DFMOnlineIdentityManager.OnPS5OnlineIdCacheUpdateDelegate then
      self._OnlineIdUpdateHandle = DFMOnlineIdentityManager.OnPS5OnlineIdCacheUpdateDelegate:Add(CreateCPlusCallBack(self.HandleOnlineIdCacheUpdate, self))
    end
  end
end

-- Original source @SpeakerListPanel.lua, lines 367-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.SpeakerListPanel][string:_AdjustPos]
SpeakerListPanel.AdjustPos = function(self)
  if self._isInGame then
    if self._posType ~= 1 then
      self._posType = 1
      self:SetType(self._posType)
    end
  elseif self._posType ~= 0 then
    self._posType = 0
    self:SetType(self._posType)
  end
end

-- Original source @SpeakerListPanel.lua, lines 381-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.SpeakerListPanel][string:OnInitExtraData]
SpeakerListPanel.OnInitExtraData = function(self, openId, isSpeaking, isInGame, roomChannel, identityInfo)
  self._isInGame = isInGame
  self:_AdjustPos()
  local isCamp = false
  if IsPS5Family() then
    self:UpdatePS5OnlineIdsByOpenId(openId)
  end
  if roomChannel == EGVoiceRoomChannel.Camp then
    isCamp = true
  end
  if isCamp then
    if not self._speakerCampContainer then
      self._speakerCampContainer = SpeakerContainer:NewIns(self, self._wtCampSpeakerItemRoot, self._speakerCampMaxViewNum)
    end
    self._speakerCampContainer:SetData(openId, isSpeaking, roomChannel, identityInfo)
  else
    if not self._speakerContainer then
      self._speakerContainer = SpeakerContainer:NewIns(self, self._wtSpeakerItemRoot, self._speakerMaxViewNum)
    end
    self._speakerContainer:SetData(openId, isSpeaking, roomChannel, identityInfo)
  end
end

-- Original source @SpeakerListPanel.lua, lines 417-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.SpeakerListPanel][string:StartTick]
SpeakerListPanel.StartTick = function(self)
  self:StopTick()
  self.timeHandleTick = Timer:NewIns(1, 0)
  self.timeHandleTick:AddListener(self.OnTick, self)
  self.timeHandleTick:Start()
end

-- Original source @SpeakerListPanel.lua, lines 425-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.SpeakerListPanel][string:StopTick]
SpeakerListPanel.StopTick = function(self)
  if self.timeHandleTick then
    self.timeHandleTick:Release()
    self.timeHandleTick = nil
  end
end

-- Original source @SpeakerListPanel.lua, lines 432-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.SpeakerListPanel][string:OnTick]
SpeakerListPanel.OnTick = function(self)
  if self._speakerContainer then
    self._speakerContainer:OnTick()
  end
  if self._speakerCampContainer then
    self._speakerCampContainer:OnTick()
  end
end

-- Original source @SpeakerListPanel.lua, lines 442-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.SpeakerListPanel][string:HandleOnlineIdCacheUpdate]
SpeakerListPanel.HandleOnlineIdCacheUpdate = function(self)
  if IsPS5Family() and self:IsVisible() then
    if self._speakerContainer then
      self._speakerContainer:UpdateViews()
    end
    if self._speakerCampContainer then
      self._speakerCampContainer:UpdateViews()
    end
  end
end

-- Original source @SpeakerListPanel.lua, lines 454-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.SpeakerListPanel][string:UpdatePS5OnlineIdsByOpenId]
SpeakerListPanel.UpdatePS5OnlineIdsByOpenId = function(self, OpenIdStr)
  if IsPS5Family() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    if DFMOnlineIdentityManager then
      local numOpenId = ULuautils.GetUInt64StrToInt64(OpenIdStr)
      DFMOnlineIdentityManager:AddPendingUpdateOpenId(numOpenId)
      DFMOnlineIdentityManager:BeginUpdatePendingOpenId()
    end
  end
end

return SpeakerListPanel
