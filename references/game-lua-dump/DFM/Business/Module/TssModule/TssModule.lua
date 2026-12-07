-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TssModule.TssModule
-- Debug sources: @TssModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TssModule = {}

-- Original source @TssModule.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssModule][string:SetTssSDKCdn].<upvalue:log>
TssModule.SetTssSDKCdn = function(...)
  loginfo("[TssModule]", ...)
end

-- Original source @TssModule.lua, lines 14-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssModule][string:Ctor]
TssModule.Ctor = function(self)
end

-- Original source @TssModule.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssModule][string:TssOnPause]
TssModule.TssOnPause = function(self)
  log("TssModule:TssOnPause")
  TssLogic.CallGameTssFunc("OnPause")
end

-- Original source @TssModule.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssModule][string:TssOnResume]
TssModule.TssOnResume = function(self)
  log("TssModule:TssOnResume")
  TssLogic.CallGameTssFunc("OnResume")
end

-- Original source @TssModule.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssModule][string:SetTssSDKCdn]
TssModule.SetTssSDKCdn__L27_30 = function(self)
  log("TssModule:SetTssSDKCdn")
  TssLogic.CallGameTssFunc("SetSDKCdn")
end

-- Original source @TssModule.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssModule][string:SetTssSDKCs]
TssModule.SetTssSDKCs = function(self)
  log("TssModule:SetTssSDKCs")
  TssLogic.CallGameTssFunc("SetSDKCs")
end

-- Original source @TssModule.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssModule][string:SetTssSDKIp]
TssModule.SetTssSDKIp = function(self)
  log("TssModule:SetTssSDKIp")
  TssLogic.CallGameTssFunc("SetSDKIp")
end

-- Original source @TssModule.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssModule][string:OnInitModule]
TssModule.OnInitModule = function(self)
  log("TssModule:OnInitModule")
  TssLogic.AddListener()
end

-- Original source @TssModule.lua, lines 47-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssModule][string:OnDestroyModule]
TssModule.OnDestroyModule = function(self)
  log("TssModule:OnDestroyModule")
  TssLogic.RemoveListener()
end

-- Original source @TssModule.lua, lines 52-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssModule][string:Logout]
TssModule.Logout = function(self)
  log("TssModule:Logout")
  TssLogic.Logout()
end

-- Original source @TssModule.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssModule][string:RecordTouchStart]
TssModule.RecordTouchStart = function(self, sceneName)
  TssLogic.RecordTouchStart(sceneName)
end

-- Original source @TssModule.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssModule][string:RecordTouchStop]
TssModule.RecordTouchStop = function(self)
  TssLogic.RecordTouchStop()
end

return TssModule
