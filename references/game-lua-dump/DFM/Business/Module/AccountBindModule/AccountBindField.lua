-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.AccountBindModule.AccountBindField
-- Debug source: @AccountBindField.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/AccountBindModule/AccountBindField.lua
-- Native chunk: module_bytecode/000144_AccountBindField.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMAccountBind)
local AccountBindField = class("AccountBindField", require("DFM.YxFramework.Managers.Module.FieldBase"))

function AccountBindField:Ctor()
  self._mainPanel = nil
  self._bIsBinding = false
  self._available_platforms = nil
  self._primary_platform = nil
  self._bounded_accounts = nil
end

function AccountBindField:SetIsAccountBindVar(bAccountBindVar)
end

function AccountBindField:GetIsAccountBindVar()
end

function AccountBindField:SetMainPanel(mainPanel)
  self._mainPanel = mainPanel
end

function AccountBindField:GetMainPanel()
  return self._mainPanel
end

function AccountBindField:OnDeclareField()
end

function AccountBindField:OnClearField()
end

function AccountBindField:OnDestroyField()
end

return AccountBindField
