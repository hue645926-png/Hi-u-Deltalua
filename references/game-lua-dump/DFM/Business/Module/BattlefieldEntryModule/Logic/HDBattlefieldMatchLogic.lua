-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldMatchLogic
-- Debug sources: @HDBattlefieldMatchLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HDBattlefieldMatchLogic = {}

-- Original source @HDBattlefieldMatchLogic.lua, lines 9-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldMatchLogic][string:Init]
HDBattlefieldMatchLogic.Init = function()
  local function _OnTipsLoaded(uiIns)
    Module.BattlefieldEntry.Field:SetMatchTipsHD(uiIns)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.SafeHouseTipsHD, _OnTipsLoaded)
end

-- Original source @HDBattlefieldMatchLogic.lua, lines 16-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldMatchLogic][string:Uninit]
HDBattlefieldMatchLogic.Uninit = function()
  local uiIns = Module.BattlefieldEntry.Field:GetMatchTipsHD()
  if uiIns and not hasdestroy(uiIns) then
    Facade.UIManager:CloseUI(uiIns)
  end
  Module.BattlefieldEntry.Field:SetMatchTipsHD(nil)
end

return HDBattlefieldMatchLogic
