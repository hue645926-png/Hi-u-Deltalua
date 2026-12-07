-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Announcement
-- Debug sources: @Announcement.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Announcement = {}

-- Original source @Announcement.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Announcement][string:Ctor].<upvalue:log>
Announcement.Ctor = function(...)
  loginfo("[Announcement] ", ...)
end

-- Original source @Announcement.lua, lines 14-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Announcement][string:Ctor]
Announcement.Ctor__L14_22 = function(self)
  log("Ctor")
  self._wtRollingText = self:Wnd("DFCommonRichTextBlock_RollingText", UITextBlock)
  self._wtNoRollingText = self:Wnd("DFRichTextBlock_NormalRichTextBlock", UITextBlock)
  self._bShowAnnouncement = false
  self._cacheContent = ""
  self._bAlwaysHide = false
end

-- Original source @Announcement.lua, lines 24-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Announcement][string:PlayAnimIn]
Announcement.PlayAnimIn = function(self)
  if self._bShowAnnouncement or not Server.FrontEndChatServer:GetCanOpenAnouncement() then
    return
  end
  self._bShowAnnouncement = true
  self:PlayAnimation(self.WBP_Hall_Announcement_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @Announcement.lua, lines 32-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Announcement][string:PlayAnimOut]
Announcement.PlayAnimOut = function(self)
  self._cacheContent = ""
  if self._bShowAnnouncement == false then
    self:Collapsed()
    return
  end
  self._bShowAnnouncement = false
  if Server.FrontEndChatServer:GetCanOpenAnouncement() then
    self:PlayAnimation(self.WBP_Hall_Announcement_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:Collapsed()
  end
end

-- Original source @Announcement.lua, lines 46-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Announcement][string:OnAnimFinished]
Announcement.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Hall_Announcement_out then
    self:Collapsed()
  end
end

-- Original source @Announcement.lua, lines 52-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Announcement][string:SetData]
Announcement.SetData = function(self, bRolling, content)
  self:IsRollingType(bRolling)
  if bRolling then
    if self._cacheContent ~= content then
      self._cacheContent = content
      self._wtRollingText:SetText(content)
    end
  else
    self._wtNoRollingText:SetText(content)
  end
end

return Announcement
