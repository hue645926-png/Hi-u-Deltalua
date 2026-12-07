-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Base.FrontChatBase_PC
-- Debug sources: @FrontChatBase_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatBase_PC = {}

-- Original source @FrontChatBase_PC.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatBase_PC][string:Ctor]
FrontChatBase_PC.Ctor = function(self)
  self._isActivated = false
  self._UIInst = nil
end

-- Original source @FrontChatBase_PC.lua, lines 20-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatBase_PC][string:ActivateState]
FrontChatBase_PC.ActivateState = function(self, UIInst)
  self._isActivated = true
  self._UIInst = UIInst
end

-- Original source @FrontChatBase_PC.lua, lines 30-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatBase_PC][string:TriggerUIActivate]
FrontChatBase_PC.TriggerUIActivate = function(self)
end

-- Original source @FrontChatBase_PC.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatBase_PC][string:GetChatList]
FrontChatBase_PC.GetChatList = function(self)
  return {}
end

return FrontChatBase_PC
