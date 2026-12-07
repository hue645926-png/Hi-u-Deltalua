-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindowsRichText
-- Debug sources: @CommonPopWindowsRichText.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonPopWindowsRichText = {}

-- Original source @CommonPopWindowsRichText.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindowsRichText][string:Ctor]
CommonPopWindowsRichText.Ctor = function(self)
  loginfo("CommonPopWindowsRichText:Ctor")
  self._wtRichDescText = self:Wnd("wStateText", UITextBlock)
  self._wtCommonPopWindow = self:Wnd("wtCommonPopWin", CommonPopWindows)
  self._wtCommonPopWindow:BindCloseCallBack(CreateCallBack(self._OnPopWindowClose, self))
  self.textContent = nil
end

-- Original source @CommonPopWindowsRichText.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindowsRichText][string:OnInitExtraData]
CommonPopWindowsRichText.OnInitExtraData = function(self, textContent)
  loginfo("CommonPopWindowsRichText:OnInitExtraData")
  self.textContent = textContent
end

-- Original source @CommonPopWindowsRichText.lua, lines 27-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindowsRichText][string:OnOpen]
CommonPopWindowsRichText.OnOpen = function(self)
  loginfo("CommonPopWindowsRichText:OnOpen")
  if self.textContent then
    self:SetTextContent(self.textContent)
  end
end

-- Original source @CommonPopWindowsRichText.lua, lines 34-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindowsRichText][string:OnShowBegin]
CommonPopWindowsRichText.OnShowBegin = function(self)
  loginfo("CommonPopWindowsRichText:OnShowBegin")
  if IsHD() then
    self:_EnableGamepadFeature(true)
  end
end

-- Original source @CommonPopWindowsRichText.lua, lines 42-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindowsRichText][string:OnHideBegin]
CommonPopWindowsRichText.OnHideBegin = function(self)
  loginfo("CommonPopWindowsRichText:OnHideBegin")
  if IsHD() then
    self:_EnableGamepadFeature(false)
  end
end

-- Original source @CommonPopWindowsRichText.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindowsRichText][string:OnClose]
CommonPopWindowsRichText.OnClose = function(self)
  loginfo("CommonPopWindowsRichText:OnClose")
end

-- Original source @CommonPopWindowsRichText.lua, lines 55-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindowsRichText][string:SetTextContent]
CommonPopWindowsRichText.SetTextContent = function(self, textContent)
  loginfo("CommonPopWindowsRichText:SetTextContent")
  if type(textContent) ~= "table" then
    logerror("textContent is not table!!!")
    return
  end
  logtable(textContent, true)
  if textContent.Content then
    self._wtRichDescText:SetText(textContent.Content)
  end
  if textContent.Title then
    self._wtCommonPopWindow:SetTitle(textContent.Title)
  end
  if textContent.BtnEnable then
    self:SetType(1)
    local btnMode = CommonPopWindows.EConfirmBtnType.CenterConfirm
    local btn = {
      btnText = textContent.BtnText,
      fClickCallback = textContent.Callback,
      caller = self,
      bNeedClose = true,
      bNeedDeClose = true
    }
    self._wtCommonPopWindow:SetConfirmBtnType(btnMode, {btn}, false)
  end
end

-- Original source @CommonPopWindowsRichText.lua, lines 85-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindowsRichText][string:OnNavBack]
CommonPopWindowsRichText.OnNavBack = function(self)
  loginfo("CommonPopWindowsRichText:OnNavBack")
  self:_CloseSelf()
  return true
end

-- Original source @CommonPopWindowsRichText.lua, lines 91-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindowsRichText][string:_OnPopWindowClose]
CommonPopWindowsRichText.OnPopWindowClose = function(self)
  loginfo("CommonPopWindowsRichText:_OnPopWindowClose")
  self:_CloseSelf()
end

-- Original source @CommonPopWindowsRichText.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindowsRichText][string:_CloseSelf]
CommonPopWindowsRichText.CloseSelf = function(self)
  loginfo("CommonPopWindowsRichText:_CloseSelf")
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonPopWindowsRichText.lua, lines 102-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindowsRichText][string:_EnableGamepadFeature]
CommonPopWindowsRichText.EnableGamepadFeature = function(self, bEnable)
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

return CommonPopWindowsRichText
