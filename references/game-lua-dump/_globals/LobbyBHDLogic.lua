-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LobbyBHDLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBHDLogic = {}

-- Original source @LobbyBHDLogic.lua, lines 296-329.
-- First live path: PRIMARY._G[string:TestTeamInfo].<upvalue:SimplifyTeamInfo>
LobbyBHDLogic.TestTeamInfo = function(rawInfo)
  local visited = {}

  local function _deepcopy(dst, src, idx)
    for k, v in pairs(src) do
      print(k, v, idx)
      if type(v) == "table" then
        if not visited[v] then
          visited[v] = true
          if k ~= "_meta_" and not v._cname then
            if type(dst[k]) ~= "table" then
              dst[k] = {}
            end
            _deepcopy(dst[k], v, idx + 1)
          end
        end
      else
        dst[k] = v
      end
    end
  end

  local newInfo = {}
  _deepcopy(newInfo, rawInfo, 1)
  return newInfo
end

-- Original source @LobbyBHDLogic.lua, lines 371-373.
-- First live path: PRIMARY._G[string:TestTeamInfo]
LobbyBHDLogic.TestTeamInfo__L371_373 = function()
  SimplifyTeamInfo(Server.TeamServer:GetTeamInfos())
end

return LobbyBHDLogic
