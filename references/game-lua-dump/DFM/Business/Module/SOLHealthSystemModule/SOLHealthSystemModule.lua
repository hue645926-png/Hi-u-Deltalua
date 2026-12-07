-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemModule
-- Debug sources: @SOLHealthSystemModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthSystemModule = {}

-- Original source @SOLHealthSystemModule.lua, lines 11-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemModule][string:Ctor]
SOLHealthSystemModule.Ctor = function(self)
end

-- Original source @SOLHealthSystemModule.lua, lines 14-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemModule][string:OpenMainView]
SOLHealthSystemModule.OpenMainView = function(self)
  local character = UGameplayBlueprintHelper.GetLocalFocusCharacterBase(GetGameInstance())
  if isvalid(character) then
    local healthCom = character:GetComponentByClass(USOLHealthDataComponent)
    if isvalid(healthCom) then
      Module.Looting:OpenHealthView()
    end
  end
end

-- Original source @SOLHealthSystemModule.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemModule][string:CloseMainView]
SOLHealthSystemModule.CloseMainView = function(self)
  Module.Looting:StopAllLoots()
end

return SOLHealthSystemModule
