-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.DFDevopsModule.DFDevopsTest
-- Debug sources: @DFDevopsTest.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFDevopsTest = {}

-- Original source @DFDevopsTest.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFDevopsModule.DFDevopsTest][string:End].<upvalue:log>
DFDevopsTest.End = function(...)
  loginfo("[DFDevopsTest]", ...)
end

-- Original source @DFDevopsTest.lua, lines 18-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFDevopsModule.DFDevopsTest][string:Begin]
DFDevopsTest.Begin = function()
  log("Begin")
  local UDFDevopsTest = import("DFDevopsTest")
  local TestValue = "Console Test 2025-5-8 15:10:33"
  if PLATFORM_WINDOWS then
    local TestValue = "2025-4-8 15:23:15"
  end
  UDFDevopsTest.Echo("This is a DevopsTest message from lua. Test CN" .. "[" .. TestValue .. "]")
  local BP_DFDevopsTest_Path = "/Game/BluePrints/DFDevops/DFDevopsTest.DFDevopsTest_C"

  local function fOnBpLoadFinished(mapPath2ResIns)
    log("[DFDevopsTest] on bp load finished")
    local _, asset = next(mapPath2ResIns)
    if asset and isvalid(asset) then
      asset.Echo("[DFDevopsTest]This is a DevopsTest message from lua.")
    else
      log("BP_DFDevopsTest is invalid")
      UDFDevopsTest.Echo("[DFDevopsTest]BP_DFDevopsTest is not valid, skip BP log")
    end
  end

  Facade.ResourceManager:AsyncLoadResource(nil, BP_DFDevopsTest_Path, fOnBpLoadFinished)
end

-- Original source @DFDevopsTest.lua, lines 45-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFDevopsModule.DFDevopsTest][string:End]
DFDevopsTest.End__L45_48 = function()
  log("End")
end

return DFDevopsTest
