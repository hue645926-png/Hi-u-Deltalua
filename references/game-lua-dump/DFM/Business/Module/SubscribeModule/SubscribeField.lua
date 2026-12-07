-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SubscribeModule.SubscribeField
-- Debug sources: @SubscribeField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubscribeField = {}

-- Original source @SubscribeField.lua, lines 16-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeField][string:Ctor]
SubscribeField.Ctor = function(self)
  self.mCheckGameEventTable = {}
  self.mSubscribeGameEventTable = {}
  self.mOnResumeTable = {}
end

-- Original source @SubscribeField.lua, lines 32-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeField][string:OnClearField]
SubscribeField.OnClearField = function(self)
end

-- Original source @SubscribeField.lua, lines 37-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeField][string:OnDestroyField]
SubscribeField.OnDestroyField = function(self)
  self.mCheckGameEventTable = {}
  self.mSubscribeGameEventTable = {}
  self.mOnResumeTable = {}
  Server.SubscribeServer.evtOnCheckGameEvent:RemoveListener(self.OnResCheckGameEvent, self)
  Server.SubscribeServer.evtOnSubscribeGameEvent:RemoveListener(self.OnResSubscribeGameEvent, self)
  Server.SubscribeServer.evtOnSubscribeOpenLinkEvent:RemoveListener(self.OnResSubscribeOpenLinkEvent, self)
  Module.GVoice.Config.Events.evtOnGVoiceApplicationActive:RemoveListener(self.OnResumeApp, self)
end

-- Original source @SubscribeField.lua, lines 49-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeField][string:DealWithSubscribeServer]
SubscribeField.DealWithSubscribeServer = function(self)
  if Server.SubscribeServer then
    if Server.SubscribeServer.evtOnCheckGameEvent then
      Server.SubscribeServer.evtOnCheckGameEvent:AddListener(self.OnResCheckGameEvent, self)
    end
    if Server.SubscribeServer.evtOnSubscribeGameEvent then
      Server.SubscribeServer.evtOnSubscribeGameEvent:AddListener(self.OnResSubscribeGameEvent, self)
    end
    if Server.SubscribeServer.evtOnSubscribeOpenLinkEvent then
      Server.SubscribeServer.evtOnSubscribeOpenLinkEvent:AddListener(self.OnResSubscribeOpenLinkEvent, self)
    end
  end
  Module.GVoice.Config.Events.evtOnGVoiceApplicationActive:AddListener(self.OnResumeApp, self)
end

-- Original source @SubscribeField.lua, lines 69-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeField][string:OnResCheckGameEvent]
SubscribeField.OnResCheckGameEvent = function(self, res)
  if res and res.event_id then
    loginfo("SubscribeField:OnResCheckGameEvent event_id " .. res.event_id)
    loginfo("SubscribeField:OnResCheckGameEvent url " .. (res.open_link or ""))
    loginfo("SubscribeField:OnResCheckGameEvent subscribe " .. (res.is_subscribe and "true" or "false"))
    for index, callbackFunction in ipairs(self.mCheckGameEventTable[res.event_id]) do
      if callbackFunction then
        callbackFunction(res.event_id, res.is_subscribe)
      end
    end
    self.mCheckGameEventTable[res.event_id] = {}
  end
end

-- Original source @SubscribeField.lua, lines 85-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeField][string:OnResSubscribeGameEvent]
SubscribeField.OnResSubscribeGameEvent = function(self, res)
  if res and res.event_id then
    loginfo("SubscribeField:OnResSubscribeGameEvent event_id " .. res.event_id)
    loginfo("SubscribeField:OnResSubscribeGameEvent result " .. res.result)
    for index, callbackFunction in ipairs(self.mSubscribeGameEventTable[res.event_id]) do
      if callbackFunction then
        callbackFunction(res.event_id, res.result == 0)
      end
    end
    self.mSubscribeGameEventTable[res.event_id] = {}
  end
end

-- Original source @SubscribeField.lua, lines 100-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeField][string:OnResSubscribeOpenLinkEvent]
SubscribeField.OnResSubscribeOpenLinkEvent = function(self, res)
  if res and res.event_id then
    loginfo("SubscribeField:OnResSubscribeOpenLinkEvent event_id " .. res.event_id)
    loginfo("SubscribeField:OnResSubscribeOpenLinkEvent url " .. res.open_link)
    loginfo("SubscribeField:OnResCheckGameEvent subscribe " .. (res.is_subscribe and "true" or "false"))
    for index, callbackFunction in ipairs(self.mSubscribeGameEventTable[res.event_id]) do
      if callbackFunction then
        callbackFunction(res.event_id, res.is_subscribe, res.open_link)
      end
    end
    self.mSubscribeGameEventTable[res.event_id] = {}
  end
end

-- Original source @SubscribeField.lua, lines 116-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeField][string:OnResumeApp]
SubscribeField.OnResumeApp = function(self, bActive)
  if bActive then
    loginfo("SubscribeField:OnResumeApp")
    if self.mOnResumeTable then
      for index, callbackFunction in ipairs(self.mOnResumeTable) do
        if callbackFunction then
          callbackFunction()
        end
      end
      self.mOnResumeTable = {}
    end
  end
end

return SubscribeField
