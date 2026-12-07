-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemMarkTipsUI
-- Debug sources: @ItemMarkTipsUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemMarkTipsUI = {}

-- Original source @ItemMarkTipsUI.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemMarkTipsUI][string:Ctor]
ItemMarkTipsUI.Ctor = function(self)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows):BindCloseCallBack(fCallbackIns)
end

-- Original source @ItemMarkTipsUI.lua, lines 15-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemMarkTipsUI][string:OnInitExtraData]
ItemMarkTipsUI.OnInitExtraData = function(self)
end

-- Original source @ItemMarkTipsUI.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemMarkTipsUI][string:_OnCloseBtnClicked]
ItemMarkTipsUI.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

return ItemMarkTipsUI
