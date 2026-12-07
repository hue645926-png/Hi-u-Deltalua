-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeName
-- Debug sources: @CustomLayoutSchemeName.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutSchemeName = {}

-- Original source @CustomLayoutSchemeName.lua, lines 12-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeName][string:Ctor]
CustomLayoutSchemeName.Ctor = function(self)
  self._wtPopWindows = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtPopWindows:BindCloseCallBack(fCallbackIns)
  self._wtPopWindows:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.SystemSetting.Config.Loc.SaveCustomSchemeName,
      fClickCallback = self.SaveCustomLayout,
      caller = self
    }
  })
  self._wtChangeNameTxt = self:Wnd("wtChangeNameTxt", UITextBlock)
  self._wtLayoutImage = self:Wnd("DFImage_500", UIImage)
end

-- Original source @CustomLayoutSchemeName.lua, lines 24-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeName][string:OnInitExtraData]
CustomLayoutSchemeName.OnInitExtraData = function(self, title, layoutName, index)
  self._title = title
  self._layoutName = layoutName
  self._index = index
  self._wtChangeNameTxt:SetText(title)
  self._wtLayoutImage:AsyncSetImagePath(Module.SystemSetting.Config.Loc.CustomImageTbl[layoutName], false)
end

-- Original source @CustomLayoutSchemeName.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeName][string:SaveCustomLayout]
CustomLayoutSchemeName.SaveCustomLayout = function(self)
  Server.SystemSettingServer:SaveCustomLayoutToManage(self._layoutName, tostring(self._wtChangeNameTxt:GetText()), self._index)
end

-- Original source @CustomLayoutSchemeName.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeName][string:_OnCloseBtnClicked]
CustomLayoutSchemeName.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutSchemeName.lua, lines 43-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSchemeName][string:OnClose]
CustomLayoutSchemeName.OnClose = function(self)
end

return CustomLayoutSchemeName
