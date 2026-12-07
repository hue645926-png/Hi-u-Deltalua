-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.PopWindowThrowModeItem
-- Debug sources: @PopWindowThrowModeItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PopWindowThrowModeItem = {}

-- Original source @PopWindowThrowModeItem.lua, lines 15-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.PopWindowThrowModeItem][string:Ctor]
PopWindowThrowModeItem.Ctor = function(self)
  self._wtItemName = self:Wnd("DFTextBlock_74", UITextBlock)
  self._wtDefaultVal = self:Wnd("DFTextBlock", UITextBlock)
  self._wtItemVal = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtCanChangeFastThrow = self:Wnd("Image_137", UIWidgetBase)
end

-- Original source @PopWindowThrowModeItem.lua, lines 23-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.PopWindowThrowModeItem][string:SetInfo]
PopWindowThrowModeItem.SetInfo = function(self, info)
  self._wtItemName:SetText(info.itemName)
  self._wtDefaultVal:SetText(ThrowModeTxt[info.DefaultVal] and ThrowModeTxt[info.DefaultVal] or Module.SystemSetting.Config.Loc.ThrowMode.IdletoThrowMode)
  if info.bCanChange then
    self._wtCanChangeFastThrow:SelfHitTestInvisible()
    self._wtItemVal:SetText(ThrowModeTxt[info.Val] and ThrowModeTxt[info.Val] or Module.SystemSetting.Config.Loc.ThrowMode.IdletoThrowMode)
  else
    self._wtItemVal:SetText("")
    self._wtCanChangeFastThrow:Collapsed()
  end
end

return PopWindowThrowModeItem
