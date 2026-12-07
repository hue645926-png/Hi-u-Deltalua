-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutScheme
-- Debug sources: @CustomLayoutScheme.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutScheme = {}

-- Original source @CustomLayoutScheme.lua, lines 12-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutScheme][string:Ctor]
CustomLayoutScheme.Ctor = function(self)
  self._wtPopWindows = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtPopWindows:BindCloseCallBack(fCallbackIns)
  self._schemeItemTbl = {}
  for index = 1, 2 do
    self._schemeItemTbl[index] = self:Wnd("wtScheme_" .. index, UIWidgetBase)
  end
  self._wtTitle = self:Wnd("DFRichTextBlock", UITextBlock)
  self._wtTextshareCode = self:Wnd("EditableTextBox_232", UITextBlock)
  self._wtLoadShareBtn = self:Wnd("WBP_CommonButtonV2S1", UIWidgetBase)
  self._wtLoadShareBtn:Event("OnClicked", self._OnLoadShareBtnClick, self)
  self._wtHoverBtn = self:Wnd("wtHoverBtn", UIWidgetBase)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnHover, self._OnUnhovered)
end

-- Original source @CustomLayoutScheme.lua, lines 33-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutScheme][string:OnInitExtraData]
CustomLayoutScheme.OnInitExtraData = function(self, layoutName)
  self._layoutName = layoutName
  Server.SystemSettingServer:LoadCustomLayoutManage(self._layoutName, CreateCallBack(self._SetSchemeItem, self))
  for index = 1, 2 do
    self._schemeItemTbl[index]:SetSchemeItemData(layoutName, index)
  end
  self._schemeItemTbl[1]:SetNotSave()
  self._schemeItemTbl[2]:SetNotSave()
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtCloseSchemePanel, self._OnCloseBtnClicked, self)
end

-- Original source @CustomLayoutScheme.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutScheme][string:_OnCloseBtnClicked]
CustomLayoutScheme.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutScheme.lua, lines 51-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutScheme][string:_SetSchemeItem]
CustomLayoutScheme.SetSchemeItem = function(self, array)
  self._schemeItemTbl[1]:SetNotSave()
  self._schemeItemTbl[2]:SetNotSave()
  self._array = array
  for _, value in ipairs(self._array) do
    local strtbl = string.split(value.key, "_")
    local num = 0
    if strtbl[2] then
      num = tonumber(strtbl[2])
    end
    if self._schemeItemTbl[num] then
      self._schemeItemTbl[num]:SetHaveSave(value)
    end
  end
end

-- Original source @CustomLayoutScheme.lua, lines 67-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutScheme][string:OnClose]
CustomLayoutScheme.OnClose = function(self)
end

-- Original source @CustomLayoutScheme.lua, lines 70-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutScheme][string:_OnLoadShareBtnClick]
CustomLayoutScheme.OnLoadShareBtnClick = function(self)
  self._shareCode = self._wtTextshareCode:GetText()
  if string.len(self._shareCode) ~= 24 then
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.checkShareCode)
    return
  end
  Server.SystemSettingServer:SendSearchGUID(self._shareCode)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutScheme.lua, lines 80-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutScheme][string:_OnHover]
CustomLayoutScheme.OnHover = function(self)
  if self._wtDFTipsAnchor then
    local datas = {}
    table.insert(datas, {
      textContent = Module.SystemSetting.Config.Loc.CustomSchemeTipTxt
    })
    if not self.hoverHandle then
      self.hoverHandle = Module.CommonTips:ShowCommonMessagesWithAnchor(datas, self._wtDFTipsAnchor)
    end
  end
end

-- Original source @CustomLayoutScheme.lua, lines 90-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutScheme][string:_OnUnhovered]
CustomLayoutScheme.OnUnhovered = function(self)
  if self.hoverHandle and self._wtDFTipsAnchor then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self.hoverHandle, self._wtDFTipsAnchor)
    self._wtHoverBtn:SetIsChecked(false, false)
    self.hoverHandle = nil
  end
end

return CustomLayoutScheme
