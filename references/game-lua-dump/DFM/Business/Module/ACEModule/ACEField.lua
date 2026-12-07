-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ACEModule.ACEField
-- Debug source: @ACEField.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ACEModule/ACEField.lua
-- Native chunk: module_bytecode/000140_ACEField.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMACE)
local ACEField = class("ACEField", require("DFM.YxFramework.Managers.Module.FieldBase"))

function ACEField:Ctor()
end

function ACEField:SetIsACEVar(bACEVar)
end

function ACEField:GetIsACEVar()
end

function ACEField:SetMainPanel(mainPanel)
end

function ACEField:GetMainPanel()
end

function ACEField:OnDeclareField()
end

function ACEField:OnClearField()
end

function ACEField:OnDestroyField()
end

return ACEField
