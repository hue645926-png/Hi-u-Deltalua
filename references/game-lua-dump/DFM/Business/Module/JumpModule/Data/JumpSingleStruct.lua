-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.JumpModule.Data.JumpSingleStruct
-- Debug sources: @JumpSingleStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpSingleStruct = {}

-- Original source @JumpSingleStruct.lua, lines 12-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.Data.JumpSingleStruct][string:Ctor]
JumpSingleStruct.Ctor = function(self, index, cfg, jumpArgs, jumpCallback)
  self._id = index
  self._cfg = cfg
  self._jumpArgs = jumpArgs
  self._jumpCallback = jumpCallback
  self._stage = Module.Jump.Config.EJumpSingleStage.Awake
end

-- Original source @JumpSingleStruct.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.Data.JumpSingleStruct][string:GetIndexID]
JumpSingleStruct.GetIndexID = function(self)
  return self._id
end

-- Original source @JumpSingleStruct.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.Data.JumpSingleStruct][string:GetJumpCfg]
JumpSingleStruct.GetJumpCfg = function(self)
  return self._cfg
end

-- Original source @JumpSingleStruct.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.Data.JumpSingleStruct][string:GetJumpArgs]
JumpSingleStruct.GetJumpArgs = function(self)
  return self._jumpArgs
end

-- Original source @JumpSingleStruct.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.Data.JumpSingleStruct][string:InWaitStage]
JumpSingleStruct.InWaitStage = function(self)
  return self._stage == Module.Jump.Config.EJumpSingleStage.Wait
end

-- Original source @JumpSingleStruct.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.Data.JumpSingleStruct][string:InEndStage]
JumpSingleStruct.InEndStage = function(self)
  return self._stage == Module.Jump.Config.EJumpSingleStage.End
end

-- Original source @JumpSingleStruct.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.Data.JumpSingleStruct][string:SetStage]
JumpSingleStruct.SetStage = function(self, stage)
  self._stage = stage
end

return JumpSingleStruct
