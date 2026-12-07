-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitleComp
-- Debug sources: @ItemDetailTitleComp.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailTitleComp = {}

-- Original source @ItemDetailTitleComp.lua, lines 10-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitleComp][string:Ctor]
ItemDetailTitleComp.Ctor = function(self)
  self._wtItemNameTxt = self:Wnd("wtItemNameTxt", UITextBlock)
  self._wtItemDescTxt = self:Wnd("wtItemDescTxt", UITextBlock)
  self._wtDetailBtn = self:Wnd("wtDetailBtn", DFCommonButtonOnly)
  self._wtDetailBtn:Event("OnClicked", self._OnDetailBtnClicked, self)
  self._wtKeyIconSlot_2 = self._wtDetailBtn.wtCommonBtn:Wnd("KeyIconSlot_2", UIWidgetBase)
  self._wtDownloadBtn = self:Wnd("wtDownloadBtn", DFCommonButtonOnly)
  self._wtDownloadBtn:Collapsed()
end

-- Original source @ItemDetailTitleComp.lua, lines 20-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitleComp][string:OnClose]
ItemDetailTitleComp.OnClose = function(self)
  if not hasdestroy(self._wtKeyIconSlot_2) then
    Facade.UIManager:ClearSubUIByParent(self, self._wtKeyIconSlot_2)
  end
end

-- Original source @ItemDetailTitleComp.lua, lines 26-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitleComp][string:SetInfo]
ItemDetailTitleComp.SetInfo = function(self, name, desc, quality)
  self:BpSetQuality(quality and quality - 1 or 0)
  if not hasdestroy(self._wtItemNameTxt) then
    self._wtItemNameTxt:SetText(name or "")
  end
  if not hasdestroy(self._wtItemDescTxt) then
    if desc then
      self._wtItemDescTxt:SetText(desc)
      self._wtItemDescTxt:SelfHitTestInvisible()
    else
      self._wtItemDescTxt:Collapsed()
    end
  end
end

-- Original source @ItemDetailTitleComp.lua, lines 41-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitleComp][string:_OnDetailBtnClicked]
ItemDetailTitleComp.OnDetailBtnClicked = function(self)
  if self._detailCallback then
    self._detailCallback()
  end
end

-- Original source @ItemDetailTitleComp.lua, lines 47-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitleComp][string:SetDetailBtnVisible]
ItemDetailTitleComp.SetDetailBtnVisible = function(self, bVisible)
  if not hasdestroy(self._wtDetailBtn) then
    self._wtDetailBtn:SetVisibility(bVisible and ESlateVisibility.Visible or ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailTitleComp.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitleComp][string:BindDetailCallback]
ItemDetailTitleComp.BindDetailCallback = function(self, fCallback)
  self._detailCallback = fCallback
end

-- Original source @ItemDetailTitleComp.lua, lines 58-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitleComp][string:SetDisplayInputAction]
ItemDetailTitleComp.SetDisplayInputAction = function(self, displayInputAction, bShowNoneKey, keyIconHeight, bOnlyDisplayOnGamepad)
  if not IsHD() or hasdestroy(self._wtKeyIconSlot_2) then
    return
  end
  self._wtKeyIconSlot_2:Visible()
  Facade.UIManager:RemoveSubUIByParent(self, self._wtKeyIconSlot_2)
  local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.HDKeyIconBox, self._wtKeyIconSlot_2)
  local keyIcon = getfromweak(uiIns)
  if keyIcon then
    bShowNoneKey = setdefault(bShowNoneKey, true)
    keyIconHeight = setdefault(keyIconHeight, 0)
    keyIcon:SetOnlyDisplayOnGamepad(bOnlyDisplayOnGamepad)
    keyIcon:InitByDisplayInputActionName(displayInputAction, bShowNoneKey, keyIconHeight, true)
  end
end

-- Original source @ItemDetailTitleComp.lua, lines 74-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitleComp][string:SetKeyIconVisibility]
ItemDetailTitleComp.SetKeyIconVisibility = function(self, bVisible)
  if not hasdestroy(self._wtKeyIconSlot_2) then
    if bVisible then
      self._wtKeyIconSlot_2:Visible()
    else
      self._wtKeyIconSlot_2:Collapsed()
    end
  end
end

-- Original source @ItemDetailTitleComp.lua, lines 84-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitleComp][string:SetDownloadBtnEvent]
ItemDetailTitleComp.SetDownloadBtnEvent = function(self, delegateName, fCallback, caller, ...)
  if self._wtDownloadBtn then
    self._wtDownloadBtn:Event(delegateName, fCallback, caller, ...)
  end
end

-- Original source @ItemDetailTitleComp.lua, lines 90-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitleComp][string:SetDownloadBtnVisible]
ItemDetailTitleComp.SetDownloadBtnVisible = function(self, bVisible)
  if not hasdestroy(self._wtDownloadBtn) then
    if bVisible then
      self._wtDownloadBtn:Visible()
    else
      self._wtDownloadBtn:Collapsed()
    end
  end
end

return ItemDetailTitleComp
