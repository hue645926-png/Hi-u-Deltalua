-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.AccountBindModule.AccountBindModule
-- Debug source: @AccountBindModule.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/AccountBindModule/AccountBindModule.lua
-- Native chunk: module_bytecode/000145_AccountBindModule.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMAccountBind)
local AccountBindModule = class("AccountBindModule", require("DFM.YxFramework.Managers.Module.ModuleBase"))
local AccountBindLogic = require("DFM.Business.Module.AccountBindModule.Logic.AccountBindLogic")

function AccountBindModule:Ctor()
end

function AccountBindModule:OnInitModule()
  AccountBindLogic.OnInitModule()
end

function AccountBindModule:OnLoadModule()
end

function AccountBindModule:OnUnloadModule()
end

function AccountBindModule:OnDestroyModule()
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

function AccountBindModule:ShouldShowAccountBind()
  if IsBuildRegionGA() and (PLATFORM_ANDROID or PLATFORM_IOS) and Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemGarenaAccountBind) ~= EFirstLockResult.Open then
    loginfo("LoginSubChannelID is " .. Server.SDKInfoServer:GetLoginSubChannelID())
    loginfo("SwitchSystemGarenaAccountBind is " .. Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemGarenaAccountBind))
    return false
  end
  return true
end

function AccountBindModule:Bind(ChannelID, Permission, ExtraJson)
  return AccountBindLogic.Bind(ChannelID)
end

function AccountBindModule:ShowMainPanel(...)
  return AccountBindLogic.ShowMainPanelProcess(...)
end

function AccountBindModule:CloseMainPanel()
  return AccountBindLogic.CloseMainPanelProcess()
end

function AccountBindModule:DoSomeThing(...)
  return AccountBindLogic.DoSomeThingProcess(...)
end

return AccountBindModule
