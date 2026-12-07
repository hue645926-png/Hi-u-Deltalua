-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @OpActWeChatGameHubModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActWeChatGameHubModule = {}

-- Original source @OpActWeChatGameHubModule.lua, lines 88-93.
-- First live path: PRIMARY._G[string:encodeURL]
OpActWeChatGameHubModule.encodeURL = function(s)
  s = string.gsub(s, "([^%w%.%-_~ ])", function(c)
    return string.format("%%%02X", string.byte(c))
  end)
  return string.gsub(s, " ", "+")
end

-- Original source @OpActWeChatGameHubModule.lua, lines 95-108.
-- First live path: PRIMARY._G[string:GenerateURL]
OpActWeChatGameHubModule.GenerateURL = function(url)
  local plat_id = 0
  if PLATFORM_ANDROID or PLATFORM_OPENHARMONY then
    plat_id = 1
  end
  local role_id = Server.SDKInfoServer:GetOpenIdStr()
  local game_user_id = role_id
  local access_token = Server.SDKInfoServer:GetToken()
  local data = string.format("{\"user\":{\"area_id\":1,\"plat_id\":%d,\"partition_id\":1,\"role_id\":\"%s\",\"game_user_id\":\"%s\",\"appid\":\"wx39308a0a1bd83d22\"},\"entry_type\":2}", plat_id, role_id, game_user_id)
  return string.format("%s?access_token=%s&data=%s", url, access_token, encodeURL(data))
end

return OpActWeChatGameHubModule
