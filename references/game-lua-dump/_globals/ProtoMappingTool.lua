-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ProtoMappingTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProtoMappingTool = {}

-- Original source @ProtoMappingTool.lua, lines 6-51.
-- First live path: PRIMARY._G[string:__pb_pairs]
ProtoMappingTool.pb_pairs = function(t)
  local raw_data = t
  local meta = getmetatable(t) or {}
  local meta_data = meta.__index or {}
  local visited = {}
  local stage = 0
  local raw_last_key, meta_last_key
  return function()
    while true do
      if stage == 0 then
        local key, value = next(raw_data, raw_last_key)
        if key ~= nil then
          raw_last_key = key
          if not visited[key] then
            visited[key] = true
            return key, value
          end
        else
          stage = 1
          meta_last_key = nil
        end
      elseif stage == 1 then
        local key, value = next(meta_data, meta_last_key)
        if key ~= nil then
          meta_last_key = key
          if not visited[key] then
            visited[key] = true
            return key, value
          end
        else
          return nil
        end
      else
        return nil
      end
    end
  end
end

return ProtoMappingTool
