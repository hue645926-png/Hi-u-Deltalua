-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Container.ContainerMainPanel
-- Debug source: @ContainerMainPanel.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Container/ContainerMainPanel.lua
-- Native chunk: module_bytecode/000215_ContainerMainPanel.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ContainerMainPanel = ui("ContainerMainPanel")
local ContainerPresetView = require("DFM.Business.Module.ArmedForceModule.UI.Container.ContainerPresetView")

function ContainerMainPanel:Ctor()
  self._wtPresetView = self:Wnd("WBP_ContainerPresetView", ContainerPresetView)
  Module.CommonBar:RegStackUITopBarTitle(self, Module.ArmedForce.Config.Loc.MaterialConfig)
end

function ContainerMainPanel:OnOpen()
end

return ContainerMainPanel
