-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>
-- Debug sources: @LobbyBannerItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBan_truncated = {}

-- Original source @LobbyBannerItem.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:Ctor]
LobbyBan_truncated.Ctor = function(self)
  self._wtPoster = self:Wnd("wtPoster", DFCDNImage)
end

-- Original source @LobbyBannerItem.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:OnShowBegin]
LobbyBan_truncated.OnShowBegin = function(self)
  self:UpdateCDNImg(self._bannerInfo)
end

-- Original source @LobbyBannerItem.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:SetInfo]
LobbyBan_truncated.SetInfo = function(self, bannerInfo)
  self._bannerInfo = bannerInfo
  self:UpdateCDNImg(bannerInfo)
end

-- Original source @LobbyBannerItem.lua, lines 22-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:UpdateCDNImg]
LobbyBan_truncated.UpdateCDNImg = function(self, bannerInfo)
  if not hasdestroy(self) and not hasdestroy(self._wtPoster) and bannerInfo and bannerInfo.image_url and bannerInfo.image_url ~= "" then
    self._wtPoster:SetCDNImage(Module.Activity:GetActivityCDNUrl(bannerInfo.image_url), false, Module.CDNIcon.Config.ECdnTagEnum.HallActivity)
  end
end

return LobbyBan_truncated
