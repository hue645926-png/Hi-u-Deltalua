-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButtonLeft
-- Debug sources: @TopBarButtonLeft.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TopBarButtonLeft = {}

-- Original source @TopBarButtonLeft.lua, lines 9-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButtonLeft][string:Ctor]
TopBarButtonLeft.Ctor = function(self)
  self._wtBtn = self:Wnd("wtSetupBtn", UIButton)
  self._wtBtn:Event("OnClicked", self.OnHandleClicked, self)
  self._wtImgIcon = self:Wnd("DFImage_Icon", UIImage)
  self._wtImgLine = self:Wnd("DFImage_2", UIImage)
  self._wtNameSlot = self:Wnd("DFNamedSlot_FX", UIWidgetBase)
  self._lockData = nil
  Facade.UIManager:RemoveSubUIByParent(self, self._wtNameSlot)
end

-- Original source @TopBarButtonLeft.lua, lines 21-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButtonLeft][string:OnInitExtraData]
TopBarButtonLeft.OnInitExtraData = function(self)
end

-- Original source @TopBarButtonLeft.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButtonLeft][string:SetLockData]
TopBarButtonLeft.SetLockData = function(self, lockData)
  self._lockData = lockData
end

-- Original source @TopBarButtonLeft.lua, lines 28-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButtonLeft][string:SetBtnIcon]
TopBarButtonLeft.SetBtnIcon = function(self, iconID)
  if iconID then
    self._wtImgIcon:AsyncSetImageID(iconID)
  end
end

-- Original source @TopBarButtonLeft.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButtonLeft][string:SetBtnClickedCallback]
TopBarButtonLeft.SetBtnClickedCallback = function(self, fCallbackIns)
  self._fCallbackIns = fCallbackIns
end

-- Original source @TopBarButtonLeft.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButtonLeft][string:OnHandleClicked]
TopBarButtonLeft.OnHandleClicked = function(self)
  if self._fCallbackIns then
    self._fCallbackIns()
  end
end

-- Original source @TopBarButtonLeft.lua, lines 44-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButtonLeft][string:SetLastBtnShow]
TopBarButtonLeft.SetLastBtnShow = function(self, bLastBtn)
  if bLastBtn then
    self._wtImgLine:Collapsed()
  else
    self._wtImgLine:SelfHitTestInvisible()
  end
end

return TopBarButtonLeft
