-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>
-- Debug sources: @CommonPopWindowV2Scroll.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonPopWindowV2Scrol_truncated = {}

-- Original source @CommonPopWindowV2Scroll.lua, lines 13-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:Ctor]
CommonPopWindowV2Scrol_truncated.Ctor = function(self)
  self._wtCommonPopWindow = self:Wnd("wtCommonPopWin", CommonPopWindows)
  self._wtScrollView = self:Wnd("DFScrollView_Content", UIWidgetBase)
  self._wtRichText = self:Wnd("DFRichTextBlock_Content", UITextBlock)
  self._wtSlotExtraContent = self:Wnd("DFNamedSlot_ExtraContent", UINamedSlot)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWindow:BindCloseCallBack(fCallbackIns)
end

-- Original source @CommonPopWindowV2Scroll.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:OnInitExtraData]
CommonPopWindowV2Scrol_truncated.OnInitExtraData = function(self, windowTitleStr, richTextStr)
  self.windowTitleStr = setdefault(windowTitleStr, "")
  self.richTextStr = setdefault(richTextStr, "")
end

-- Original source @CommonPopWindowV2Scroll.lua, lines 29-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:OnOpen]
CommonPopWindowV2Scrol_truncated.OnOpen = function(self)
  if self.windowTitleStr then
    self._wtCommonPopWindow:SetTitle(self.windowTitleStr)
  end
  if self.richTextStr then
    self._wtRichText:SetText(self.richTextStr)
  end
end

-- Original source @CommonPopWindowV2Scroll.lua, lines 38-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:OnClose]
CommonPopWindowV2Scrol_truncated.OnClose = function(self)
end

-- Original source @CommonPopWindowV2Scroll.lua, lines 41-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:OnShowBegin]
CommonPopWindowV2Scrol_truncated.OnShowBegin = function(self)
  loginfo("CommonPopWindowV2Scroll:OnShowBegin")
  if IsHD() then
    self:_EnableGamepadFeature(true)
  end
end

-- Original source @CommonPopWindowV2Scroll.lua, lines 49-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:OnHideBegin]
CommonPopWindowV2Scrol_truncated.OnHideBegin = function(self)
  loginfo("CommonPopWindowV2Scroll:OnHideBegin")
  if IsHD() then
    self:_EnableGamepadFeature(false)
  end
end

-- Original source @CommonPopWindowV2Scroll.lua, lines 57-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:OnNavBack]
CommonPopWindowV2Scrol_truncated.OnNavBack = function(self)
  self:_OnCloseBtnClicked()
  return true
end

-- Original source @CommonPopWindowV2Scroll.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:_OnCloseBtnClicked]
CommonPopWindowV2Scrol_truncated.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonPopWindowV2Scroll.lua, lines 66-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:_EnableGamepadFeature]
CommonPopWindowV2Scrol_truncated.EnableGamepadFeature = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._wtNavGroup then
      self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self, self, "Hittest")
      if self._wtNavGroup then
        self._wtNavGroup:AddNavWidgetToArray(self)
        self._wtNavGroup:MarkIsStackControlGroup()
        WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
        WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self, WidgetUtil.ENavConfigPriority.UI_Pop)
      end
    end
  else
    if self._wtNavGroup then
      WidgetUtil.RemoveNavigationGroup(self)
      self._wtNavGroup = nil
    end
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  end
end

-- Original source @CommonPopWindowV2Scroll.lua, lines 91-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:UpdateSingleRichText]
CommonPopWindowV2Scrol_truncated.UpdateSingleRichText = function(self, richTextStr)
  self.richTextStr = richTextStr
  self._wtRichText:SetText(richTextStr)
end

-- Original source @CommonPopWindowV2Scroll.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:SetConfirmBtnType]
CommonPopWindowV2Scrol_truncated.SetConfirmBtnType = function(self, eEConfirmBtnType, mapHandleType2BindData, bNeedBlock)
  self._wtCommonPopWindow:SetConfirmBtnType(eEConfirmBtnType, mapHandleType2BindData, bNeedBlock)
end

-- Original source @CommonPopWindowV2Scroll.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:GetCommonPopWindow]
CommonPopWindowV2Scrol_truncated.GetCommonPopWindow = function(self)
  return self._wtCommonPopWindow
end

-- Original source @CommonPopWindowV2Scroll.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Scrol<truncated>][string:GetSlotForExtraContent]
CommonPopWindowV2Scrol_truncated.GetSlotForExtraContent = function(self)
  return self._wtSlotExtraContent
end

return CommonPopWindowV2Scrol_truncated
