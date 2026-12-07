-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ChatServer
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatServer = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:_CSChatDSChatNtf].<upvalue:logwarning>
ChatServer.CSChatDSChatNtf = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return ChatServer
