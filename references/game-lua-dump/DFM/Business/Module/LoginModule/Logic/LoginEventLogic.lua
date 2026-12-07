-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.Logic.LoginEventLogic
-- Debug sources: @LoginEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LoginEventLogic = {}

-- Original source @LoginEventLogic.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.LoginEventLogic][string:AddLoginListeners]
LoginEventLogic.AddLoginListeners = function()
  Module.CommonBar.Config.evtOnCommonBarBasisViewReady:AddListener(LoginEventLogic.OnTopBarBasisViewReady_Login)
end

-- Original source @LoginEventLogic.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.LoginEventLogic][string:RemoveLoginListeners]
LoginEventLogic.RemoveLoginListeners = function()
  Module.CommonBar.Config.evtOnCommonBarBasisViewReady:RemoveListener(LoginEventLogic.OnTopBarBasisViewReady_Login)
end

-- Original source @LoginEventLogic.lua, lines 17-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.LoginEventLogic][string:OnTopBarBasisViewReady_Login]
LoginEventLogic.OnTopBarBasisViewReady_Login = function(uiIns)
  local stackUIHandleList = Module.Login.Field:GetStackUI()
  for index, uiHandle in ipairs(stackUIHandleList) do
    if uiHandle then
      local uiIns = uiHandle:GetUIIns()
      if not uiIns or uiIns.UINavID == UIName2ID.LoginInterface then
      end
    end
  end
end

-- Original source @LoginEventLogic.lua, lines 31-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.LoginEventLogic][string:OnLeaveLoginProcess]
LoginEventLogic.OnLeaveLoginProcess = function()
end

return LoginEventLogic
