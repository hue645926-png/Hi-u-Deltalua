-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>
-- Debug sources: @SimpleBtnListPanelItemTypeCheckbox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SimpleBtnListPanelItemTy_truncated = {}

-- Original source @SimpleBtnListPanelItemTypeCheckbox.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>][string:Ctor]
SimpleBtnListPanelItemTy_truncated.Ctor = function(self)
  self._wBtn = self:Wnd("DFCheckBox_92", UICheckBox)
  self._wText = self:Wnd("DFTextBlock_118", UITextBlock)
  self._wBtn:Event("OnCheckStateChanged", self._OnBtnClick, self)
  self._btnInfo = nil
end

-- Original source @SimpleBtnListPanelItemTypeCheckbox.lua, lines 36-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>][string:OnHide]
SimpleBtnListPanelItemTy_truncated.OnHide = function(self)
end

-- Original source @SimpleBtnListPanelItemTypeCheckbox.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>][string:OnInitExtraData]
SimpleBtnListPanelItemTy_truncated.OnInitExtraData = function(self, btnInfo)
  self:UpdateBtnInfo(btnInfo)
end

-- Original source @SimpleBtnListPanelItemTypeCheckbox.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>][string:UpdateBtnInfo]
SimpleBtnListPanelItemTy_truncated.UpdateBtnInfo = function(self, btnInfo)
  if not btnInfo then
    return
  end
  self._btnInfo = btnInfo
  self:_UpdateContent()
end

-- Original source @SimpleBtnListPanelItemTypeCheckbox.lua, lines 58-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>][string:_UpdateContent]
SimpleBtnListPanelItemTy_truncated.UpdateContent = function(self)
  self._wText:SetText(self._btnInfo.txt or "")
  local checkValue = ECheckBoxState.Unchecked
  if self._btnInfo.exParams.fGetSelectState then
    checkValue = self._btnInfo.exParams.fGetSelectState() and ECheckBoxState.Checked or ECheckBoxState.Unchecked
  end
  self:SetCppValue("check", checkValue)
  self:SetStyle()
end

-- Original source @SimpleBtnListPanelItemTypeCheckbox.lua, lines 69-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>][string:_OnBtnClick]
SimpleBtnListPanelItemTy_truncated.OnBtnClick = function(self)
  if self._btnInfo.fOnClick then
    self._btnInfo.fOnClick(self)
  end
end

return SimpleBtnListPanelItemTy_truncated
