-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Misc.DFMGlobalEvents
-- Debug source: @DFMGlobalEvents.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Misc/DFMGlobalEvents.lua
-- Native chunk: module_bytecode/000136_DFMGlobalEvents.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

DFMGlobalEvents = {}
DFMGlobalEvents.evtHeartBeat = LuaEvent:NewIns("DFMGlobalEvents.evtHeartBeat")
DFMGlobalEvents.evtWorldCleanUp = LuaEvent:NewIns("DFMGlobalEvents.evtWorldCleanUp")
DFMGlobalEvents.evtCleanUpDynamicObj = LuaEvent:NewIns("DFMGlobalEvents.evtCleanUpDynamicObj")
DFMGlobalEvents.evtMouseButtonUp = LuaEvent:NewIns("DFMGlobalEvents.evtMouseButtonUp")
DFMGlobalEvents.evtBusinessShutDown = LuaEvent:NewIns("DFMGlobalEvents.evtBusinessShutDown")
DFMGlobalEvents.evtReportEvent = LuaEvent:NewIns("DFMGlobalEvents.evtReportEvent")
DFMGlobalEvents.evtAutoLootOnPCEnabledOrNot = LuaEvent:NewIns("DFMGlobalEvents.evtAutoLootOnPCEnabledOrNot")
return DFMGlobalEvents
