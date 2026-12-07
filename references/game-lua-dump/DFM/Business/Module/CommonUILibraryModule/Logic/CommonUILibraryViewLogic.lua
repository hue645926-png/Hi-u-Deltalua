-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonUILibraryModule.Logic.CommonUILibraryViewLogic
-- Debug sources: @CommonUILibraryViewLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonUILibraryViewLogic = {}

-- Original source @CommonUILibraryViewLogic.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.Logic.CommonUILibraryViewLogic][string:CreateDFCommonButtonV1S1Process]
CommonUILibraryViewLogic.CreateDFCommonButtonV1S1Process = function(owner, parent, instanceId, ...)
  return Facade.UIManager:AddSubUI(owner, UIName2ID.DFCommonButtonV1S1, parent, instanceId, ...)
end

-- Original source @CommonUILibraryViewLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.Logic.CommonUILibraryViewLogic][string:CreateDFCommonButtonV1S2Process]
CommonUILibraryViewLogic.CreateDFCommonButtonV1S2Process = function(owner, parent, instanceId, ...)
  return Facade.UIManager:AddSubUI(owner, UIName2ID.DFCommonButtonV1S2, parent, instanceId, ...)
end

-- Original source @CommonUILibraryViewLogic.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.Logic.CommonUILibraryViewLogic][string:CreateDFCommonButtonV3S1Process]
CommonUILibraryViewLogic.CreateDFCommonButtonV3S1Process = function(owner, parent, instanceId, ...)
  return Facade.UIManager:AddSubUI(owner, UIName2ID.DFCommonButtonV3S1, parent, instanceId, ...)
end

return CommonUILibraryViewLogic
