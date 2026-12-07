-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseMatchLogic
-- Debug sources: @HDIrisSafeHouseMatchLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HDIrisSafeHouseMatchLogic = {}

-- Original source @HDIrisSafeHouseMatchLogic.lua, lines 9-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseMatchLogic][string:Init]
HDIrisSafeHouseMatchLogic.Init = function()
  local function _OnTipsLoaded(uiIns)
    Module.IrisSafeHouse.Field:SetMatchTipsHD(uiIns)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.SafeHouseTipsHD, _OnTipsLoaded)
end

-- Original source @HDIrisSafeHouseMatchLogic.lua, lines 16-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseMatchLogic][string:Uninit]
HDIrisSafeHouseMatchLogic.Uninit = function()
  local uiIns = Module.IrisSafeHouse.Field:GetMatchTipsHD()
  if uiIns and not hasdestroy(uiIns) then
    Facade.UIManager:CloseUI(uiIns)
  end
  Module.IrisSafeHouse.Field:SetMatchTipsHD(nil)
end

return HDIrisSafeHouseMatchLogic
