-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @JumpModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpModule = {}

-- Original source @JumpModule.lua, lines 94-117.
-- First live path: PRIMARY.debug.registry[number:2882].<upvalue:DeepLinkField>[string:_callBackTable][number:3].<upvalue:callback>
JumpModule.callBackTable = function(self, lastUrl)
  local jump_value, code_value
  if lastUrl:find("&code=") then
    jump_value, code_value = lastUrl:match("?jump=(.*)&code=(.*)")
    logerror("JumpModule:fURLCallbackIns, lastUrl:  jump_value  code_value", lastUrl, jump_value, code_value)
  else
    jump_value = lastUrl:match("?jump=(.*)")
    logerror("JumpModule:fURLCallbackIns, lastUrl:  jump_value", lastUrl, jump_value)
  end
  local jumpID = Server.JumpServer:GetJumpIdByDeepline(jump_value)
  if 0 < jumpID then
    self._deepLinkJumpID = jumpID
  end
  if code_value then
    self._deepLinkJumpArgs = code_value
  end
  if self._deepLinkJumpID and 0 < self._deepLinkJumpID then
    Module.Jump:JumpByID(self._deepLinkJumpID, self._deepLinkJumpArgs)
  end
  return true
end

return JumpModule
