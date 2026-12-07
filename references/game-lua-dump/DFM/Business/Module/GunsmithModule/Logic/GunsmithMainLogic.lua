-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.GunsmithMainLogic
-- Debug sources: @GunsmithMainLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithMainLogic = {}

-- Original source @GunsmithMainLogic.lua, lines 12-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithMainLogic][string:OpenGunsmithMainUI]
GunsmithMainLogic.OpenGunsmithMainUI = function(uiParam)
  GunsmithMainLogic.PreOpenGunsmithMainUI(uiParam)

  local function fLoadFinCallback()
    GunsmithMainLogic.ProcessLoadGunsmithMainUIFinish(uiParam)
  end

  Module.Gunsmith:OpenStackUIWithParam(UIName2ID.GunsmithMainUI, uiParam, fLoadFinCallback)
  GunsmithMainLogic.PostOpenGunsmithMainUI(uiParam)
end

-- Original source @GunsmithMainLogic.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithMainLogic][string:PreOpenGunsmithMainUI]
GunsmithMainLogic.PreOpenGunsmithMainUI = function(uiParam)
  GunsmithUIContextLogic.SetWeaponItemGUIDFormUser(nil)
end

-- Original source @GunsmithMainLogic.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithMainLogic][string:PostOpenGunsmithMainUI]
GunsmithMainLogic.PostOpenGunsmithMainUI = function(uiParam)
end

-- Original source @GunsmithMainLogic.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithMainLogic][string:ProcessLoadGunsmithMainUIFinish]
GunsmithMainLogic.ProcessLoadGunsmithMainUIFinish = function(uiParam)
  GunsmithSolutionMainLogic.CSWeaponGetRecommendSharingCodeReq(uiParam)
end

-- Original source @GunsmithMainLogic.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithMainLogic][string:OpenModelMainUI]
GunsmithMainLogic.OpenModelMainUI = function()
  Module.Gunsmith:OpenStackUIWithParam(UIName2ID.GunsmithModelMainUI, nil)
end

return GunsmithMainLogic
