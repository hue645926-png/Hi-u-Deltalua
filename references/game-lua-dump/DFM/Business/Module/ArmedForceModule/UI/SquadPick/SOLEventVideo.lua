-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.SquadPick.SOLEventVideo
-- Debug sources: @SOLEventVideo.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLEventVideo = {}

-- Original source @SOLEventVideo.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.SOLEventVideo][string:Ctor]
SOLEventVideo.Ctor = function(self)
  loginfo("SOLEventVideo:Ctor")
  self._wtCommonMediaView = self:Wnd("DFCommonMediaView", UIWidgetBase)
end

-- Original source @SOLEventVideo.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.SOLEventVideo][string:OnInitExtraData]
SOLEventVideo.OnInitExtraData = function(self, mediaName, fPlayEndCallback, fGetTotalTime)
  loginfo("SOLEventVideo:OnInitExtraData", mediaName)
  self._mediaName = mediaName
  self._fPlayEndCallback = fPlayEndCallback
  self._fGetTotalTime = fGetTotalTime
end

-- Original source @SOLEventVideo.lua, lines 25-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.SOLEventVideo][string:OnOpen]
SOLEventVideo.OnOpen = function(self)
  loginfo("SOLEventVideo:OnOpen")
  if self._mediaName then
    self._wtCommonMediaView:Play(self._mediaName)
    self._wtCommonMediaView.OnMediaPlayEnd:Clear()
    self._wtCommonMediaView.OnMediaPlayEnd:Add(self._OnMediaPlayEnd, self)
    if self._fGetTotalTime then
      self._fGetTotalTime(math.ceil(self._wtCommonMediaView:GetTotalTime() / 1000))
    end
  else
    logerror("SOLEventVideo:OnOpen, mediaName is nil!!!")
    self:_CloseSelf()
    if self._fPlayEndCallback then
      self._fPlayEndCallback()
    end
  end
end

-- Original source @SOLEventVideo.lua, lines 45-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.SOLEventVideo][string:OnClose]
SOLEventVideo.OnClose = function(self)
  loginfo("SOLEventVideo:OnClose")
end

-- Original source @SOLEventVideo.lua, lines 51-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.SOLEventVideo][string:OnNavBack]
SOLEventVideo.OnNavBack = function(self)
  loginfo("SOLEventVideo:OnNavBack")
  return true
end

-- Original source @SOLEventVideo.lua, lines 56-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.SOLEventVideo][string:_OnMediaPlayEnd]
SOLEventVideo.OnMediaPlayEnd = function(self)
  loginfo("SOLEventVideo:_OnMediaPlayEnd")
  self._wtCommonMediaView.OnMediaPlayEnd:Clear()
  if self._fPlayEndCallback then
  end
end

-- Original source @SOLEventVideo.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.SOLEventVideo][string:_CloseSelf]
SOLEventVideo.CloseSelf = function(self)
  loginfo("SOLEventVideo:_CloseSelf")
  Facade.UIManager:CloseUI(self)
end

return SOLEventVideo
