-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.NetworkControlModule.Logic.NetworkControlLogic
-- Debug sources: @NetworkControlLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NetworkControlLogic = {}

-- Original source @NetworkControlLogic.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.Logic.NetworkControlLogic][string:OnInitModule]
NetworkControlLogic.OnInitModule = function()
  NetworkControlField = Module.NetworkControl.Field
  if NetworkControl and NetworkControl.Get then
    NetworkControlField.mNetworkControlObj = NetworkControl.Get()
  end
end

-- Original source @NetworkControlLogic.lua, lines 27-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.Logic.NetworkControlLogic][string:OnDestoryModule]
NetworkControlLogic.OnDestoryModule = function()
  if NetworkControlField then
    NetworkControlLogic.ReleaseNetworkControl(NetworkControlLogic.GetCurrentNetworkControlType())
    NetworkControlField.mNetworkControlObj = nil
    NetworkControlField = nil
  end
end

-- Original source @NetworkControlLogic.lua, lines 38-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.Logic.NetworkControlLogic][string:RequestNetworkControl]
NetworkControlLogic.RequestNetworkControl = function(networkControlType, seconds)
  if NetworkControlField and NetworkControlField.mNetworkControlObj and NetworkControlField.mNetworkControlObj.RequestNetworkControl then
    NetworkControlField.mNetworkControlObj:RequestNetworkControl(networkControlType, seconds)
  end
end

-- Original source @NetworkControlLogic.lua, lines 48-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.Logic.NetworkControlLogic][string:ReleaseNetworkControl]
NetworkControlLogic.ReleaseNetworkControl = function(networkControlType)
  if NetworkControlField and NetworkControlField.mNetworkControlObj and NetworkControlField.mNetworkControlObj.ReleaseNetworkControl then
    NetworkControlField.mNetworkControlObj:ReleaseNetworkControl(networkControlType)
  end
end

-- Original source @NetworkControlLogic.lua, lines 58-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.Logic.NetworkControlLogic][string:GetCurrentNetworkControlType]
NetworkControlLogic.GetCurrentNetworkControlType = function()
  if NetworkControlField and NetworkControlField.mNetworkControlObj and NetworkControlField.mNetworkControlObj.GetCurrentNetworkControlType then
    return NetworkControlField.mNetworkControlObj:GetCurrentNetworkControlType()
  end
  return NetworkControlType.Invaild
end

-- Original source @NetworkControlLogic.lua, lines 69-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.Logic.NetworkControlLogic][string:ShouldControlNetworkOrNot]
NetworkControlLogic.ShouldControlNetworkOrNot = function()
  if NetworkControlField and NetworkControlField.mNetworkControlObj and NetworkControlField.mNetworkControlObj.ShouldControlNetworkOrNot then
    return NetworkControlField.mNetworkControlObj:ShouldControlNetworkOrNot()
  end
  return false
end

-- Original source @NetworkControlLogic.lua, lines 80-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.Logic.NetworkControlLogic][string:GetNetworkControlEvent]
NetworkControlLogic.GetNetworkControlEvent = function()
  if NetworkControlField and NetworkControlField.mNetworkControlObj and NetworkControlField.mNetworkControlObj.OnNetworkControlEvent then
    return NetworkControlField.mNetworkControlObj.OnNetworkControlEvent
  end
  return nil
end

return NetworkControlLogic
