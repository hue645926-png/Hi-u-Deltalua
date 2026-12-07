-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.MiniProgramDotUnit.MiniProgramTrie.<truncated>
-- Debug sources: @MiniProgramDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local truncated = {}

-- Original source @MiniProgramDataTrie.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.MiniProgramDotUnit.MiniProgramTrie.<truncated>][string:InitTrie]
truncated.InitTrie = function(self)
  self:GenerateSubTrie(MiniProgramManifest)
end

-- Original source @MiniProgramDataTrie.lua, lines 11-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.MiniProgramDotUnit.MiniProgramTrie.<truncated>][string:CheckMiniProgramMsgFun]
truncated.CheckMiniProgramMsgFun = function(id)
  if rawget(Server, "TipsRecordServer") then
    return Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.MiniProgramMsgRedDot) == false
  end
  return false
end

return truncated
