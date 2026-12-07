-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Main.ShopPopInstruction
-- Debug sources: @ShopPopInstruction.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopPopInstruction = {}

-- Original source @ShopPopInstruction.lua, lines 11-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopPopInstruction][string:Ctor]
ShopPopInstruction.Ctor = function(self)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self.OnCloseBtnClick, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtCommonPopWinV2:SetCloseSound(DFMAudioRes.UIClose)
end

-- Original source @ShopPopInstruction.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopPopInstruction][string:OnOpen]
ShopPopInstruction.OnOpen = function(self)
  self:PlayWidgetAnim(self.Anim_in)
end

-- Original source @ShopPopInstruction.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopPopInstruction][string:OnCloseBtnClick]
ShopPopInstruction.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

return ShopPopInstruction
