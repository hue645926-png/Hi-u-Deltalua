-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>
-- Debug sources: @CommonPopWindowV2Waterfall.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonPopWindowV2Water_truncated = {}

-- Original source @CommonPopWindowV2Waterfall.lua, lines 20-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:Ctor]
CommonPopWindowV2Water_truncated.Ctor = function(self)
  self._wtCommonPopWindow = self:Wnd("wtCommonPopWin", CommonPopWindows)
  self._wtWaterfallScrollView = UIUtil.WndWaterfallScrollBox(self, "DFWaterfallScrollView_Content", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtTbTitle = self:Wnd("DFTextBlock_ContentTitle", UITextBlock)
  self._wtImgTitleLine = self:Wnd("DFImage_Line", UIImage)
  self._wtSlotExtraContent = self:Wnd("DFNamedSlot_ExtraContent", UINamedSlot)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWindow:BindCloseCallBack(fCallbackIns)
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:OnInitExtraData]
CommonPopWindowV2Water_truncated.OnInitExtraData = function(self, windowTitleStr, contentTitleText, itemDescDataList, bShowTitle)
  self.windowTitleStr = setdefault(windowTitleStr, "")
  self.contentTitleText = contentTitleText
  self.itemDescDataList = itemDescDataList or {}
  self.bShowTitle = setdefault(bShowTitle, true)
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 39-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:OnOpen]
CommonPopWindowV2Water_truncated.OnOpen = function(self)
  if self.windowTitleStr then
    self._wtCommonPopWindow:SetTitle(self.windowTitleStr)
  end
  self._wtWaterfallScrollView:RefreshAllItems()
  if self.bShowTitle then
    self._wtTbTitle:Visible()
    self._wtImgTitleLine:Visible()
  else
    self._wtTbTitle:Collapsed()
    self._wtImgTitleLine:Collapsed()
  end
  if self.contentTitleText then
    self._wtTbTitle:SetText(self.contentTitleText)
    self._wtTbTitle:Visible()
    self._wtImgTitleLine:Visible()
  else
    self._wtTbTitle:Collapsed()
    self._wtImgTitleLine:Collapsed()
  end
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:OnClose]
CommonPopWindowV2Water_truncated.OnClose = function(self)
  self.itemDescDataList = {}
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 66-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:OnShowBegin]
CommonPopWindowV2Water_truncated.OnShowBegin = function(self)
  loginfo("CommonPopWindowV2Waterfall:OnShowBegin")
  if IsHD() then
    self:_EnableGamepadFeature(true)
  end
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 74-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:OnHideBegin]
CommonPopWindowV2Water_truncated.OnHideBegin = function(self)
  loginfo("CommonPopWindowV2Waterfall:OnHideBegin")
  if IsHD() then
    self:_EnableGamepadFeature(false)
  end
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 82-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:OnNavBack]
CommonPopWindowV2Water_truncated.OnNavBack = function(self)
  self:_OnCloseBtnClicked()
  return true
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:_OnCloseBtnClicked]
CommonPopWindowV2Water_truncated.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:_OnGetItemCount]
CommonPopWindowV2Water_truncated.OnGetItemCount = function(self)
  return #self.itemDescDataList or 0
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 95-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:_OnProcessItemWidget]
CommonPopWindowV2Water_truncated.OnProcessItemWidget = function(self, position, itemWidget)
  local itemData = self.itemDescDataList[position]
  itemWidget:SetData(itemData)
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 100-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:_EnableGamepadFeature]
CommonPopWindowV2Water_truncated.EnableGamepadFeature = function(self, bEnable)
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

-- Original source @CommonPopWindowV2Waterfall.lua, lines 125-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:UpdateIsShowTitle]
CommonPopWindowV2Water_truncated.UpdateIsShowTitle = function(self, bShowTitle)
  self.bShowTitle = setdefault(bShowTitle, true)
  if self.bShowTitle then
    self._wtTbTitle:Visible()
    self._wtImgTitleLine:Visible()
  else
    self._wtTbTitle:Collapsed()
    self._wtImgTitleLine:Collapsed()
  end
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 136-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:UpdateContentTitle]
CommonPopWindowV2Water_truncated.UpdateContentTitle = function(self, contentTitleText)
  self.contentTitleText = contentTitleText
  self._wtTbTitle:SetText(contentTitleText)
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 141-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:UpdateItemDataDescList]
CommonPopWindowV2Water_truncated.UpdateItemDataDescList = function(self, itemDescDataList)
  self.itemDescDataList = itemDescDataList or {}
  self._wtWaterfallScrollView:RefreshAllItems()
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:SetConfirmBtnType]
CommonPopWindowV2Water_truncated.SetConfirmBtnType = function(self, eEConfirmBtnType, mapHandleType2BindData, bNeedBlock)
  self._wtCommonPopWindow:SetConfirmBtnType(eEConfirmBtnType, mapHandleType2BindData, bNeedBlock)
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:GetCommonPopWindow]
CommonPopWindowV2Water_truncated.GetCommonPopWindow = function(self)
  return self._wtCommonPopWindow
end

-- Original source @CommonPopWindowV2Waterfall.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopWindowV2Water<truncated>][string:GetSlotForExtraContent]
CommonPopWindowV2Water_truncated.GetSlotForExtraContent = function(self)
  return self._wtSlotExtraContent
end

return CommonPopWindowV2Water_truncated
