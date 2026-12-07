-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>
-- Debug sources: @SimpleBtnListPanelItemTypeText.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SimpleBtnListPanelItemTy_truncated = {}

-- Original source @SimpleBtnListPanelItemTypeText.lua, lines 16-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>][string:Ctor]
SimpleBtnListPanelItemTy_truncated.Ctor = function(self)
  self._wBtn = self:Wnd("DFButton_68", UIButton)
  self._wText = self:Wnd("DFTextBlock_118", UITextBlock)
  self._wBtn:Event("OnClicked", self._OnBtnClick, self)
  self._wtIconImage = self:Wnd("DFImage_118", UIImage)
  self._btnInfo = nil
end

-- Original source @SimpleBtnListPanelItemTypeText.lua, lines 37-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>][string:OnHide]
SimpleBtnListPanelItemTy_truncated.OnHide = function(self)
end

-- Original source @SimpleBtnListPanelItemTypeText.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>][string:OnInitExtraData]
SimpleBtnListPanelItemTy_truncated.OnInitExtraData = function(self, btnInfo)
  self:UpdateBtnInfo(btnInfo)
end

-- Original source @SimpleBtnListPanelItemTypeText.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>][string:UpdateBtnInfo]
SimpleBtnListPanelItemTy_truncated.UpdateBtnInfo = function(self, btnInfo)
  if not btnInfo then
    return
  end
  self._btnInfo = btnInfo
  self:_UpdateContent()
end

-- Original source @SimpleBtnListPanelItemTypeText.lua, lines 58-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>][string:_UpdateContent]
SimpleBtnListPanelItemTy_truncated.UpdateContent = function(self)
  self._wText:SetText(self._btnInfo.txt or "")
  if not self._btnInfo.pcRightIcon then
    self._btnInfo.pcRightIcon = Module.ItemDetail.Config.pcRightIconList.Source
    logerror("pcRightIcon is not configured. txt: %s", self._btnInfo.txt or "")
  end
  self._wtIconImage:AsyncSetImagePath(self._btnInfo.pcRightIcon, false)
end

-- Original source @SimpleBtnListPanelItemTypeText.lua, lines 67-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanelItemTy<truncated>][string:_OnBtnClick]
SimpleBtnListPanelItemTy_truncated.OnBtnClick = function(self)
  if self._btnInfo.fOnClick then
    self._btnInfo.fOnClick(self)
  end
end

return SimpleBtnListPanelItemTy_truncated
