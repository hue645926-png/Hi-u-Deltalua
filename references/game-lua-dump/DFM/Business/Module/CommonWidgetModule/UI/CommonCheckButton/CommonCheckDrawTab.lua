-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonCheckButton.CommonCheckDrawTab
-- Debug sources: @CommonCheckDrawTab.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonCheckDrawTab = {}

-- Original source @CommonCheckDrawTab.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonCheckButton.CommonCheckDrawTab][string:Ctor]
CommonCheckDrawTab.Ctor = function(self)
  self._bIsSelected = false
  self._wtSubBtn = self:Wnd("Button_175", UIButton)
  self._wtSubBtn:Event("OnClicked", self.OnBtnClicked, self)
  self._wtImgArrow = self:Wnd("Image_372", UIImage)
  self._callBackIns = nil
end

-- Original source @CommonCheckDrawTab.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonCheckButton.CommonCheckDrawTab][string:OnInitExtraData]
CommonCheckDrawTab.OnInitExtraData = function(self, arrowType, bSeleced)
  self:SetArrowTypeAndState(arrowType, bSeleced)
end

-- Original source @CommonCheckDrawTab.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonCheckButton.CommonCheckDrawTab][string:SetArrowTypeAndState]
CommonCheckDrawTab.SetArrowTypeAndState = function(self, arrowType, bSeleced)
  self._arrowType = arrowType or 0
  self._bIsSelected = bSeleced or false
  self:BP_SetType(arrowType, bSeleced)
end

-- Original source @CommonCheckDrawTab.lua, lines 37-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonCheckButton.CommonCheckDrawTab][string:OnOpen]
CommonCheckDrawTab.OnOpen = function(self)
end

-- Original source @CommonCheckDrawTab.lua, lines 44-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonCheckButton.CommonCheckDrawTab][string:Event]
CommonCheckDrawTab.Event = function(self, delegateName, fCallback, caller, ...)
  if delegateName == "OnClicked" then
    self._callBackIns = SafeCallBack(fCallback, caller, ...)
  end
end

-- Original source @CommonCheckDrawTab.lua, lines 53-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonCheckButton.CommonCheckDrawTab][string:SetIsSelected]
CommonCheckDrawTab.SetIsSelected = function(self, bIsSelected, bTriggerCallback)
  bIsSelected = setdefault(bIsSelected, false)
  self._arrowType = self._arrowType or 0
  self._bIsSelected = bIsSelected
  self:BP_SetType(self._arrowType, self._bIsSelected)
  if bTriggerCallback and self._callBackIns then
    self._callBackIns(self._bIsSelected)
  end
end

-- Original source @CommonCheckDrawTab.lua, lines 66-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonCheckButton.CommonCheckDrawTab][string:OnBtnClicked]
CommonCheckDrawTab.OnBtnClicked = function(self)
  self._bIsSelected = not self._bIsSelected
  self:BP_SetType(self._arrowType, self._bIsSelected)
  if self._callBackIns then
    self._callBackIns(self._bIsSelected)
  end
end

-- Original source @CommonCheckDrawTab.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonCheckButton.CommonCheckDrawTab][string:SetTabTitle]
CommonCheckDrawTab.SetTabTitle = function(self, titleStr)
  self:BP_SetTitle(titleStr)
end

return CommonCheckDrawTab
