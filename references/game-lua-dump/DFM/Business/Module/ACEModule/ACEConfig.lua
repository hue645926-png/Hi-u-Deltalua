-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ACEModule.ACEConfig
-- Debug source: @ACEConfig.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ACEModule/ACEConfig.lua
-- Native chunk: module_bytecode/000139_ACEConfig.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMACE)
UITable[UIName2ID.ACEMainPanel] = {
  UILayer = EUILayer.Stack,
  LuaPath = "DFM.Business.Module.ACEModule.UI.ACEMainPanel",
  BPKey = "ACEMainPanel"
}
local ACEConfig = {}
return ACEConfig
