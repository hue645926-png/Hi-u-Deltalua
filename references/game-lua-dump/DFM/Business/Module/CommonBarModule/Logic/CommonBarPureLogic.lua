-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarPureLogic
-- Debug sources: @CommonBarPureLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarPureLogic = {}

-- Original source @CommonBarPureLogic.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarPureLogic][string:EnterPureModeProcess]
CommonBarPureLogic.EnterPureModeProcess = function()
  Facade.UIManager:PlayFrameAnim(EFrameAnimType.FadeOut)
end

-- Original source @CommonBarPureLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarPureLogic][string:ExitPureModeProcess]
CommonBarPureLogic.ExitPureModeProcess = function()
  Facade.UIManager:PlayFrameAnim(EFrameAnimType.FadeIn)
end

return CommonBarPureLogic
