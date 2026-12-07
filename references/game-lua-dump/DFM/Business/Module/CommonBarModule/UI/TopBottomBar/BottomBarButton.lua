-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBottomBar.BottomBarButton
-- Debug sources: @BottomBarButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BottomBarButton = {}

-- Original source @BottomBarButton.lua, lines 9-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.BottomBarButton][string:Ctor]
BottomBarButton.Ctor = function(self)
  self._wtBtn = self:Wnd("DFButton_Bottom", UIButton)
  self._wtBtn:Event("OnClicked", self.OnHandleClicked, self)
  self._wtTitleBtn = self:Wnd("Text_Chinese", UITextBlock)
  self._wtTitleEnBtn = self:Wnd("Text_English", UITextBlock)
  self._wtImgLock = self:Wnd("DFImage_Lock", UIImage)
  self._wtImgLine = self:Wnd("DFImage_Line", UIImage)
  self._lockData = nil
end

-- Original source @BottomBarButton.lua, lines 20-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.BottomBarButton][string:OnInitExtraData]
BottomBarButton.OnInitExtraData = function(self)
end

-- Original source @BottomBarButton.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.BottomBarButton][string:SetLockData]
BottomBarButton.SetLockData = function(self, lockData)
  self._lockData = lockData
end

-- Original source @BottomBarButton.lua, lines 27-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.BottomBarButton][string:SetBtnTitle]
BottomBarButton.SetBtnTitle = function(self, txt)
  if txt and txt ~= "" then
    self._wtTitleBtn:SetText(txt)
  end
end

-- Original source @BottomBarButton.lua, lines 33-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.BottomBarButton][string:SetBtnEnTitle]
BottomBarButton.SetBtnEnTitle = function(self, txt)
  if txt and txt ~= "" then
    self._wtTitleEnBtn:SetText(txt)
  end
end

-- Original source @BottomBarButton.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.BottomBarButton][string:SetBtnClickedCallback]
BottomBarButton.SetBtnClickedCallback = function(self, fCallbackIns)
  self._fCallbackIns = fCallbackIns
end

-- Original source @BottomBarButton.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.BottomBarButton][string:OnHandleClicked]
BottomBarButton.OnHandleClicked = function(self)
  if self._fCallbackIns then
    self._fCallbackIns()
  end
end

-- Original source @BottomBarButton.lua, lines 49-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.BottomBarButton][string:SetLastBtnShow]
BottomBarButton.SetLastBtnShow = function(self, bLastBtn)
  if bLastBtn then
    self._wtImgLine:Collapsed()
  else
    self._wtImgLine:SelfHitTestInvisible()
  end
end

return BottomBarButton
