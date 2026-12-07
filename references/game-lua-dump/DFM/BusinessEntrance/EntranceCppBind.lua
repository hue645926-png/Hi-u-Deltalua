-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.BusinessEntrance.EntranceCppBind
-- Debug sources: @EntranceCppBind.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EntranceCppBind = {}

-- Original source @EntranceCppBind.lua, lines 7-34.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceCppBind][string:CtorBind]
EntranceCppBind.CtorBind = function(classpath, inscpp, ...)
  local newLuaIns
  if classpath ~= nil then
    if type(inscpp) == "table" then
      newLuaIns = inscpp
    else
      local class = require(classpath)
      if class then
        if AnalysisUtil.ShouldTraceUI() then
          AnalysisUtil.StartCtor(class, inscpp)
          newLuaIns = class:NewOnCallFromCpp(inscpp, ...)
          AnalysisUtil.StopCtor(class, inscpp)
        else
          newLuaIns = class:NewOnCallFromCpp(inscpp, ...)
        end
        loginfo("CtorBind", class._cname, inscpp)
      else
        logerror("CtorBind(classpath, inscpp, ...) classpath isnt exist:", classpath, inscpp)
      end
    end
  end
  return newLuaIns
end

-- Original source @EntranceCppBind.lua, lines 36-47.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceCppBind][string:Call]
EntranceCppBind.Call = function(functionName, inscpp, ...)
  if type(inscpp) == "table" and not hasdestroy(inscpp) then
    local funcToCall = inscpp[functionName]
    if funcToCall then
      return funcToCall(inscpp, ...)
    else
      error("error in LuaCall:" .. functionName)
    end
  else
  end
end

return EntranceCppBind
