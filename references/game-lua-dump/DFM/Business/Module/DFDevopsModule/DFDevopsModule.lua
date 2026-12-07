-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.DFDevopsModule.DFDevopsModule
-- Debug sources: @DFDevopsModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFDevopsModule = {}

-- Original source @DFDevopsModule.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFDevopsModule.DFDevopsModule][string:Ctor]
DFDevopsModule.Ctor = function(self)
  loginfo("[DFDevopsModule]:Ctor")
end

-- Original source @DFDevopsModule.lua, lines 26-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFDevopsModule.DFDevopsModule][string:OnInitModule]
DFDevopsModule.OnInitModule = function(self)
  loginfo("DFDevopsModule Init")
  if haveTestInitExcuted == true then
    log("have excuted Devops Init... Pass DFDevopsTest.Begin()")
    return
  else
    DFDevopsTest.Begin()
    haveTestInitExcuted = true
  end
end

-- Original source @DFDevopsModule.lua, lines 40-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFDevopsModule.DFDevopsModule][string:OnDestroyModule]
DFDevopsModule.OnDestroyModule = function(self)
  loginfo("DFDevopsModule Destroy")
  if haveTestDestroyExcuted == true then
    log("have excuted Devops Destroy... Pass DFDevopsTest.End()")
    return
  else
    DFDevopsTest.End()
    haveTestDestroyExcuted = true
  end
end

-- Original source @DFDevopsModule.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFDevopsModule.DFDevopsModule][string:OnGameFlowChangeLeave]
DFDevopsModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

return DFDevopsModule
