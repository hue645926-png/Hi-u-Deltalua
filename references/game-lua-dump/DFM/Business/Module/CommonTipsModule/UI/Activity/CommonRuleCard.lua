-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRuleCard
-- Debug sources: @CommonRuleCard.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonRuleCard = {}

-- Original source @CommonRuleCard.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRuleCard][string:Ctor]
CommonRuleCard.Ctor = function(self)
  self._wtImage = self:Wnd("DFImg", DFCDNImage)
  self._wtTitle = self:Wnd("DFText_Title", UITextBlock)
  self._wtContent = self:Wnd("DFText_Des", UITextBlock)
end

-- Original source @CommonRuleCard.lua, lines 16-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRuleCard][string:RefreshInfo]
CommonRuleCard.RefreshInfo = function(self, cardInfo)
  self._wtTitle:SetText(self:LocalizeText(cardInfo.title))
  self._wtContent:SetText(self:LocalizeText(cardInfo.content))
  if cardInfo.image then
    if string.sub(cardInfo.image, 1, 2) == "C=" then
      local fullURL = Module.Activity:GetActivityCDNUrl(cardInfo.image)
      self._wtImage:SetCDNImage(fullURL, false, Module.CDNIcon.Config.ECdnTagEnum.Activity)
    else
      local imagePath = FSoftObjectPath()
      imagePath:SetPath(cardInfo.image)
      self._wtImage:SetBackgroundImage(imagePath, false)
    end
  end
end

-- Original source @CommonRuleCard.lua, lines 31-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRuleCard][string:LocalizeText]
CommonRuleCard.LocalizeText = function(self, txt)
  if txt and type(txt) == "string" and string.starts_with(txt, "LOC_") then
    return LocalizeTool.GetTransStr(txt)
  end
  return txt or ""
end

return CommonRuleCard
