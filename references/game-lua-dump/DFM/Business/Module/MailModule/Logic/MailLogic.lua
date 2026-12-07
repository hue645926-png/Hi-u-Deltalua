-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MailModule.Logic.MailLogic
-- Debug sources: @MailLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MailLogic = {}

-- Original source @MailLogic.lua, lines 9-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailLogic][string:GetRemainTime]
MailLogic.GetRemainTime = function(endTimeStamp)
  local remainTime = endTimeStamp - Facade.ClockManager:GetServerTimestamp()
  if remainTime <= 0 then
    remainTime = 0
  end
  local hour = math.floor(remainTime / 3600)
  local min = math.floor(remainTime % 3600 / 60)
  local second = remainTime % 60
  local day = math.floor(hour / 24)
  hour = hour - day * 24
  return {
    day = day,
    hour = hour,
    min = min,
    second = second
  }
end

-- Original source @MailLogic.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailLogic][string:ShowMailPanel]
MailLogic.ShowMailPanel = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.BaseMailView, nil, nil)
end

-- Original source @MailLogic.lua, lines 28-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailLogic][string:ShowFriendPanel]
MailLogic.ShowFriendPanel = function()
  local function onSocialMainCreated(uiIns)
    Module.Mail.Field:SetSocialMainUIins(uiIns)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.SocialMainPanel, onSocialMainCreated, nil, Module.Mail.Config.ESocialType.Friend)
end

-- Original source @MailLogic.lua, lines 35-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailLogic][string:ShowChatPanel]
MailLogic.ShowChatPanel = function()
  local function onSocialMainCreated(uiIns)
    Module.Mail.Field:SetSocialMainUIins(uiIns)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.SocialMainPanel, onSocialMainCreated, nil, Module.Mail.Config.ESocialType.Chat)
end

-- Original source @MailLogic.lua, lines 42-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailLogic][string:PreProcess]
MailLogic.PreProcess = function(url)
  if not url then
    return true, url
  end
  if string.find(url, Module.NetworkBusiness.Config.XunYouUrl) then
    logerror("MailLogic.PreProcess is xunyou mail")
    return Module.NetworkBusiness:GetMailUrl(url)
  end
  return true, url
end

return MailLogic
