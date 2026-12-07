-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Preset.AssemblySaveCustomOutfitConfirmWi<truncated>
-- Debug sources: @AssemblySaveCustomOutfitConfirmWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblySaveCustomOutfitConfirmWi_truncated = {}

-- Original source @AssemblySaveCustomOutfitConfirmWindow.lua, lines 17-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Preset.AssemblySaveCustomOutfitConfirmWi<truncated>][string:Ctor]
AssemblySaveCustomOutfitConfirmWi_truncated.Ctor = function(self)
  self._curCustomOutfit = nil
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtMainRoot = self:Wnd("CanvasPanel_1", UIWidgetBase)
  local dfCommonButtons = self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.ArmedForce.Config.Loc.Confirm,
      fClickCallback = self._OnConfirmBtnClicked,
      caller = self
    }
  })
  self._wtContent = self:Wnd("DFRichTextBlock_0", UITextBlock)
end

-- Original source @AssemblySaveCustomOutfitConfirmWindow.lua, lines 40-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Preset.AssemblySaveCustomOutfitConfirmWi<truncated>][string:OnShowBegin]
AssemblySaveCustomOutfitConfirmWi_truncated.OnShowBegin = function(self)
  self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtMainRoot, self, "Hittest")
  if self._NavGroup then
    self._NavGroup:MarkIsStackControlGroup()
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @AssemblySaveCustomOutfitConfirmWindow.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Preset.AssemblySaveCustomOutfitConfirmWi<truncated>][string:OnHide]
AssemblySaveCustomOutfitConfirmWi_truncated.OnHide = function(self)
end

-- Original source @AssemblySaveCustomOutfitConfirmWindow.lua, lines 51-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Preset.AssemblySaveCustomOutfitConfirmWi<truncated>][string:OnInitExtraData]
AssemblySaveCustomOutfitConfirmWi_truncated.OnInitExtraData = function(self, customOutfit)
  self._curCustomOutfit = customOutfit
  local schemeIndex = Module.ArmedForce:Index_To_SchemeIndex(self._curCustomOutfit.index)
  local defaultName = string.format(Module.ArmedForce.Config.Loc.DefaultPlanString, Module.ArmedForce:Index_To_SchemeIndex(self._curCustomOutfit.index))
  local name = not string.isempty(self._curCustomOutfit.name) and self._curCustomOutfit.name or defaultName
  self._wtContent:SetText(string.format(Module.ArmedForce.Config.Loc.NewSchemeConfirmStr, name))
end

-- Original source @AssemblySaveCustomOutfitConfirmWindow.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Preset.AssemblySaveCustomOutfitConfirmWi<truncated>][string:_OnCloseBtnClicked]
AssemblySaveCustomOutfitConfirmWi_truncated.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @AssemblySaveCustomOutfitConfirmWindow.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Preset.AssemblySaveCustomOutfitConfirmWi<truncated>][string:_OnConfirmBtnClicked]
AssemblySaveCustomOutfitConfirmWi_truncated.OnConfirmBtnClicked = function(self)
  OutfitDataLogic.SaveCustomOutfitReq(self._curCustomOutfit.index)
end

return AssemblySaveCustomOutfitConfirmWi_truncated
