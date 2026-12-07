-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MusicPlayerModule.MusicPlayerField
-- Debug sources: @MusicPlayerField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MusicPlayerField = {}

-- Original source @MusicPlayerField.lua, lines 10-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerField][string:Ctor]
MusicPlayerField.Ctor = function(self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self._OnRelayConnected, self)
  self._musicPlayerWidgetInfo = nil
  self._musicLastPercent = 0
end

-- Original source @MusicPlayerField.lua, lines 27-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerField][string:OnDestroyField]
MusicPlayerField.OnDestroyField = function(self)
  loginfo("[MusicPlayerField:OnDestroyField] MusicPlayerField is destroyed")
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
  self._musicPlayerWidgetInfo = nil
end

-- Original source @MusicPlayerField.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerField][string:_OnRelayConnected]
MusicPlayerField.OnRelayConnected = function(self)
end

-- Original source @MusicPlayerField.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerField][string:SetMusicPlayerWidgetInfo]
MusicPlayerField.SetMusicPlayerWidgetInfo = function(self, inInfo)
  self._musicPlayerWidgetInfo = inInfo
end

-- Original source @MusicPlayerField.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerField][string:GetMusicPlayerWidgetInfo]
MusicPlayerField.GetMusicPlayerWidgetInfo = function(self)
  return self._musicPlayerWidgetInfo
end

-- Original source @MusicPlayerField.lua, lines 45-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerField][string:SetCurMusicPercent]
MusicPlayerField.SetCurMusicPercent = function(self, inPercent)
  self._curMusicPercent = inPercent
  Module.MusicPlayer.Config.Events.evtOnMusicPlayerPlayMusicPercentChange:Invoke(inPercent)
end

-- Original source @MusicPlayerField.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerField][string:GetCurMusicPercent]
MusicPlayerField.GetCurMusicPercent = function(self)
  return self._curMusicPercent or 0
end

-- Original source @MusicPlayerField.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerField][string:SetMusicLastPercent]
MusicPlayerField.SetMusicLastPercent = function(self, inPercent)
  self._musicLastPercent = inPercent
end

-- Original source @MusicPlayerField.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerField][string:GetMusicLastPercent]
MusicPlayerField.GetMusicLastPercent = function(self)
  return self._musicLastPercent or 0
end

return MusicPlayerField
