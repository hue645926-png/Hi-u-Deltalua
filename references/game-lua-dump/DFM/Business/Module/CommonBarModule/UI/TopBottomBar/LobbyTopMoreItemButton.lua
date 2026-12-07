-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreItemButton
-- Debug sources: @LobbyTopMoreItemButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyTopMoreItemButton = {}

-- Original source @LobbyTopMoreItemButton.lua, lines 9-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreItemButton][string:Ctor]
LobbyTopMoreItemButton.Ctor = function(self)
  self._wtBtn = self:Wnd("wtSetupBtn", UIButton)
  self._wtBtn:Event("OnClicked", self.OnHandleClicked, self)
  self._wtImgIcon = self:Wnd("DFImage_Icon", UIImage)
  self._wtTitleBtn = self:Wnd("DFTextBlock_Icon", UITextBlock)
  self._lockData = nil
end

-- Original source @LobbyTopMoreItemButton.lua, lines 18-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreItemButton][string:OnInitExtraData]
LobbyTopMoreItemButton.OnInitExtraData = function(self)
end

-- Original source @LobbyTopMoreItemButton.lua, lines 21-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreItemButton][string:SetBtnIcon]
LobbyTopMoreItemButton.SetBtnIcon = function(self, iconID)
  if iconID then
    self._wtImgIcon:AsyncSetImageID(iconID)
  end
end

-- Original source @LobbyTopMoreItemButton.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreItemButton][string:SetLockData]
LobbyTopMoreItemButton.SetLockData = function(self, lockData)
  self._lockData = lockData
end

-- Original source @LobbyTopMoreItemButton.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreItemButton][string:SetBtnTitle]
LobbyTopMoreItemButton.SetBtnTitle = function(self, txt)
  if txt and txt ~= "" then
    self._wtTitleBtn:SetText(txt)
  end
end

-- Original source @LobbyTopMoreItemButton.lua, lines 37-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreItemButton][string:SetBtnEnTitle]
LobbyTopMoreItemButton.SetBtnEnTitle = function(self, txt)
  if txt and txt ~= "" then
    self._wtTitleEnBtn:SetText(txt)
  end
end

-- Original source @LobbyTopMoreItemButton.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreItemButton][string:SetBtnClickedCallback]
LobbyTopMoreItemButton.SetBtnClickedCallback = function(self, fCallbackIns)
  self._fCallbackIns = fCallbackIns
end

-- Original source @LobbyTopMoreItemButton.lua, lines 47-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreItemButton][string:OnHandleClicked]
LobbyTopMoreItemButton.OnHandleClicked = function(self)
  if self._fCallbackIns then
    self._fCallbackIns()
  end
end

-- Original source @LobbyTopMoreItemButton.lua, lines 53-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreItemButton][string:SetLastBtnShow]
LobbyTopMoreItemButton.SetLastBtnShow = function(self, bLastBtn)
  if bLastBtn then
  else
  end
end

return LobbyTopMoreItemButton
