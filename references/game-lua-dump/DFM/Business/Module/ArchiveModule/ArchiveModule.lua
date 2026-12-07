-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArchiveModule.ArchiveModule
-- Debug source: @ArchiveModule.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArchiveModule/ArchiveModule.lua
-- Native chunk: module_bytecode/000173_ArchiveModule.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArchive)
local ArchiveModule = class("ArchiveModule", require("DFM.YxFramework.Managers.Module.ModuleBase"))
local ArchiveLogic = require("DFM.Business.Module.ArchiveModule.Logic.ArchiveLogic")

local function xxww(...)
  loginfo("[xxww] ", ...)
end

function ArchiveModule:OpenInsuranceMainPanel()
end

function ArchiveModule:ProcessArchiveDesc(item)
  return ArchiveLogic.ProcessArchiveDescInternal(item)
end

function ArchiveModule:OnDestroyModule()
  self:RemoveAllLuaEvent()
end

return ArchiveModule
