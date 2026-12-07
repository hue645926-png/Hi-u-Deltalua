-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeItem
-- Debug sources: @CustomLayoutSchemeItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutSchemeItem = {}

-- Original source @CustomLayoutSchemeItem.lua, lines 12-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeItem][string:Ctor]
CustomLayoutSchemeItem.Ctor = function(self)
  self._wtSaveBtn = self:Wnd("wtSaveBtn", UIWidgetBase)
  self._wtSaveBtn:Event("OnClicked", self.SaveCustomScheme, self)
  self._wtLoadBtn = self:Wnd("wtLoadBtn", UIWidgetBase)
  self._wtLoadBtn:Event("OnClicked", self.LoadCustomScheme, self)
  self._wtShareBtn = self:Wnd("wtShareBtn", UIWidgetBase)
  self._wtShareBtn:Event("OnClicked", self.ShareCustomScheme, self)
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtCustomImage = self:Wnd("DFImage_385", UIImage)
  self._isSave = false
end

-- Original source @CustomLayoutSchemeItem.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeItem][string:OnInitExtraData]
CustomLayoutSchemeItem.OnInitExtraData = function(self, layoutName, index)
  self:SetItemData(layoutName, index)
end

-- Original source @CustomLayoutSchemeItem.lua, lines 32-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeItem][string:SetSchemeItemData]
CustomLayoutSchemeItem.SetSchemeItemData = function(self, layoutName, index)
  self._layoutName = layoutName
  self._index = index
  self._wtCustomImage:AsyncSetImagePath(Module.SystemSetting.Config.Loc.CustomImageTbl[layoutName], false)
end

-- Original source @CustomLayoutSchemeItem.lua, lines 38-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeItem][string:SetNotSave]
CustomLayoutSchemeItem.SetNotSave = function(self)
  self._wtLoadBtn:SetIsEnabled(false)
  self._wtShareBtn:SetIsEnabled(false)
  self._wtTitle:SetText(Module.SystemSetting.Config.Loc.CustomSchemeTitle .. self._index)
  self._isSave = false
end

-- Original source @CustomLayoutSchemeItem.lua, lines 45-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeItem][string:SetHaveSave]
CustomLayoutSchemeItem.SetHaveSave = function(self, value)
  self._wtLoadBtn:SetIsEnabled(true)
  self._wtShareBtn:SetIsEnabled(true)
  self._customValue = value
  self._wtTitle:SetText(value.title)
  self._isSave = true
end

-- Original source @CustomLayoutSchemeItem.lua, lines 53-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeItem][string:SaveCustomScheme]
CustomLayoutSchemeItem.SaveCustomScheme = function(self)
  if self._isSave then
    local function fOnConfirmCallbackIns()
      Facade.UIManager:AsyncShowUI(UIName2ID.CustomLayoutSchemeName, nil, nil, tostring(self._wtTitle:GetText()), self._layoutName, self._index)
      
      Module.SystemSetting.Config.Event.evtCloseSchemePanel:Invoke()
    end
    
    Module.CommonTips:ShowConfirmWindow(string.format(Module.SystemSetting.Config.Loc.NewCloudSave, self._customValue.title), fOnConfirmCallbackIns, nil, Module.SystemSetting.Config.Loc.CancelShare, Module.SystemSetting.Config.Loc.Save)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.CustomLayoutSchemeName, nil, nil, tostring(self._wtTitle:GetText()), self._layoutName, self._index)
    Module.SystemSetting.Config.Event.evtCloseSchemePanel:Invoke()
  end
end

-- Original source @CustomLayoutSchemeItem.lua, lines 67-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeItem][string:LoadCustomScheme]
CustomLayoutSchemeItem.LoadCustomScheme = function(self)
  Server.SystemSettingServer:LoadCustomScheme(self._layoutName, self._customValue)
  Module.SystemSetting.Config.Event.evtCloseSchemePanel:Invoke()
end

-- Original source @CustomLayoutSchemeItem.lua, lines 72-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeItem][string:ShareCustomScheme]
CustomLayoutSchemeItem.ShareCustomScheme = function(self)
  local function fOnConfirmCallbackIns()
    Server.SystemSettingServer:DoPresetShareKeyValueReq(self._customValue.key, self._customValue.title)
  end

  Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.NewShareCode, fOnConfirmCallbackIns, nil, Module.SystemSetting.Config.Loc.CancelShare, Module.SystemSetting.Config.Loc.GanerateNewShareCode)
  Module.SystemSetting.Config.Event.evtCloseSchemePanel:Invoke()
end

-- Original source @CustomLayoutSchemeItem.lua, lines 83-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeItem][string:OnClose]
CustomLayoutSchemeItem.OnClose = function(self)
end

return CustomLayoutSchemeItem
