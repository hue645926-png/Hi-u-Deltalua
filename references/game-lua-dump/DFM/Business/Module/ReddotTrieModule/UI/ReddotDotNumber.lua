-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.UI.ReddotDotNumber
-- Debug sources: @ReddotDotNumber.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotDotNumber = {}

-- Original source @ReddotDotNumber.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotNumber][string:Ctor]
ReddotDotNumber.Ctor = function(self)
  self._wtContentText = self:Wnd("DFTextBlock_184", UIWidgetBase)
end

-- Original source @ReddotDotNumber.lua, lines 18-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotNumber][string:OnInitExtraData]
ReddotDotNumber.OnInitExtraData = function(self, params)
  ReddotDotBase.OnInitExtraData(self, params)
  if params then
    self._contentText = params.contentText or ""
    if self._contentText then
      self:SetContentText(self._contentText)
    end
  else
    self:SetContentText("")
  end
end

-- Original source @ReddotDotNumber.lua, lines 29-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotNumber][string:SetContentText]
ReddotDotNumber.SetContentText = function(self, content)
  local num = tonumber(content)
  if num and 99 < num then
    content = "99+"
  end
  self._wtContentText:SetText(content)
  loginfo("ReddotDotNunmber:SetContentText(content)", content)
end

-- Original source @ReddotDotNumber.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotNumber][string:OnShowBegin]
ReddotDotNumber.OnShowBegin = function(self)
  ReddotDotBase.OnShowBegin(self)
end

return ReddotDotNumber
