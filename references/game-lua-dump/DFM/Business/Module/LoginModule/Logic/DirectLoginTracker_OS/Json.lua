-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS
-- Debug sources: @Json.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DirectLoginTracker_OS = {}

-- Original source @Json.lua, lines 176-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:encode]
DirectLoginTracker_OS.ReportFriendPlayingExposure_encode = function(v, params)
  if v == nil then
    return "null"
  end
  local vtype = type(v)
  if vtype == "string" then
    return "\"" .. json_private.encodeString(v) .. "\""
  end
  if vtype == "number" or vtype == "boolean" then
    return tostring(v)
  end
  if vtype == "table" then
    local rval = {}
    local bArray, maxCount = isArray(v)
    if bArray then
      for i = 1, maxCount do
        table.insert(rval, json.encode(v[i]))
      end
    else
      for i, j in pairs(v) do
        if isEncodable(i) and isEncodable(j) then
          if params and params.numberAsKey and type(i) == "number" then
            table.insert(rval, "\"" .. json_private.encodeNumberKey(i) .. "\":" .. json.encode(j, params))
          else
            table.insert(rval, "\"" .. json_private.encodeString(i) .. "\":" .. json.encode(j, params))
          end
        end
      end
    end
    if bArray then
      return "[" .. table.concat(rval, ",") .. "]"
    else
      return "{" .. table.concat(rval, ",") .. "}"
    end
  end
  if vtype == "function" and v == json.null then
    return "null"
  end
  assert(false, "encode attempt to encode unsupported type " .. vtype .. ":" .. tostring(v))
end

-- Original source @Json.lua, lines 236-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:decode]
DirectLoginTracker_OS.ReportFriendPlayingExposure_decode = function(s, startPos, params)
  startPos = startPos and startPos or 1
  startPos = decode_scanWhitespace(s, startPos)
  assert(startPos <= string.len(s), "Unterminated JSON encoded object found at position in [" .. s .. "]")
  local curChar = string.sub(s, startPos, startPos)
  if curChar == "{" then
    return decode_scanObject(s, startPos, params)
  end
  if curChar == "[" then
    return decode_scanArray(s, startPos)
  end
  if string.find("+-0123456789.e", curChar, 1, true) then
    return decode_scanNumber(s, startPos)
  end
  if curChar == "\"" or curChar == "'" then
    return decode_scanString(s, startPos)
  end
  if string.sub(s, startPos, startPos + 1) == "/*" then
    return json.decode(s, decode_scanComment(s, startPos))
  end
  return decode_scanConstant(s, startPos)
end

-- Original source @Json.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:null]
DirectLoginTracker_OS.ReportFriendPlayingExposure_null = function()
  return json.null
end

-- Original source @Json.lua, lines 281-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:decode].<upvalue:decode_scanArray>
DirectLoginTracker_OS.ReportFriendPlayingExposure_decode__L281_303 = function(s, startPos)
  local array = {}
  local stringLen = string.len(s)
  assert(string.sub(s, startPos, startPos) == "[", "decode_scanArray called but array does not start at position " .. startPos .. " in string:\n" .. s)
  startPos = startPos + 1
  local index = 1
  repeat
    startPos = decode_scanWhitespace(s, startPos)
    assert(stringLen >= startPos, "JSON String ended unexpectedly scanning array.")
    local curChar = string.sub(s, startPos, startPos)
    if curChar == "]" then
      return array, startPos + 1
    end
    if curChar == "," then
      startPos = decode_scanWhitespace(s, startPos + 1)
    end
    assert(stringLen >= startPos, "JSON String ended unexpectedly scanning array.")
    object, startPos = json.decode(s, startPos)
    array[index] = object
    index = index + 1
  until false
end

-- Original source @Json.lua, lines 309-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:decode].<upvalue:decode_scanComment>
DirectLoginTracker_OS.ReportFriendPlayingExposure_decode__L309_314 = function(s, startPos)
  assert(string.sub(s, startPos, startPos + 1) == "/*", "decode_scanComment called but comment does not start at position " .. startPos)
  local endPos = string.find(s, "*/", startPos + 2)
  assert(endPos ~= nil, "Unterminated comment in string at " .. startPos)
  return endPos + 2
end

-- Original source @Json.lua, lines 322-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:decode].<upvalue:decode_scanConstant>
DirectLoginTracker_OS.ReportFriendPlayingExposure_decode__L322_333 = function(s, startPos)
  local consts = {
    ["true"] = true,
    ["false"] = false,
    null = nil
  }
  local constNames = {
    "true",
    "false",
    "null"
  }
  for i, k in pairs(constNames) do
    if string.sub(s, startPos, startPos + string.len(k) - 1) == k then
      return consts[k], startPos + string.len(k)
    end
  end
  return false
end

-- Original source @Json.lua, lines 343-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:decode].<upvalue:decode_scanNumber>
DirectLoginTracker_OS.ReportFriendPlayingExposure_decode__L343_357 = function(s, startPos)
  local endPos = startPos + 1
  local stringLen = string.len(s)
  local acceptableChars = "+-0123456789.e"
  while string.find(acceptableChars, string.sub(s, endPos, endPos), 1, true) and endPos <= stringLen do
    endPos = endPos + 1
  end
  local numberValue = tonumber(string.sub(s, startPos, endPos - 1))
  return numberValue, endPos
end

-- Original source @Json.lua, lines 365-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:decode].<upvalue:decode_scanObject>
DirectLoginTracker_OS.ReportFriendPlayingExposure_decode__L365_400 = function(s, startPos, params)
  local object = {}
  local stringLen = string.len(s)
  local key, value
  assert(string.sub(s, startPos, startPos) == "{", "decode_scanObject called but object does not start at position " .. startPos .. " in string:\n" .. s)
  startPos = startPos + 1
  repeat
    startPos = decode_scanWhitespace(s, startPos)
    assert(stringLen >= startPos, "JSON string ended unexpectedly while scanning object.")
    local curChar = string.sub(s, startPos, startPos)
    if curChar == "}" then
      return object, startPos + 1
    end
    if curChar == "," then
      startPos = decode_scanWhitespace(s, startPos + 1)
    end
    assert(stringLen >= startPos, "JSON string ended unexpectedly scanning object.")
    key, startPos = json.decode(s, startPos)
    if params and params.numberAsKey and type(key) == "string" and string.find(key, numberKeyPrefix, 1, true) == 1 then
      key = string.sub(key, string.len(numberKeyPrefix) + 1)
      key = tonumber(key)
    end
    assert(stringLen >= startPos, "JSON string ended unexpectedly searching for value of key " .. key)
    startPos = decode_scanWhitespace(s, startPos)
    assert(stringLen >= startPos, "JSON string ended unexpectedly searching for value of key " .. key)
    assert(string.sub(s, startPos, startPos) == ":", "JSON object key-value assignment mal-formed at " .. startPos)
    startPos = decode_scanWhitespace(s, startPos + 1)
    assert(stringLen >= startPos, "JSON string ended unexpectedly searching for value of key " .. key)
    value, startPos = json.decode(s, startPos, params)
    object[key] = value
  until false
end

-- Original source @Json.lua, lines 412-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:decode].<upvalue:decode_scanString>.<upvalue:escapeSequences>.<metatable>[string:__index]
DirectLoginTracker_OS.ReportFriendPlayingExposure_decode_index = function(t, k)
  return string.sub(k, 2)
end

-- Original source @Json.lua, lines 426-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:decode].<upvalue:decode_scanString>
DirectLoginTracker_OS.ReportFriendPlayingExposure_decode__L426_471 = function(s, startPos)
  assert(startPos, "decode_scanString(..) called without start position")
  local startChar = string.sub(s, startPos, startPos)
  assert(startChar == "\"" or startChar == "'", "decode_scanString called for a non-string")
  local t = {}
  local i, j = startPos, startPos
  while string.find(s, startChar, j + 1) ~= j + 1 do
    local oldj = j
    i, j = string.find(s, "\\.", j + 1)
    local x, y = string.find(s, startChar, oldj + 1)
    if not i or i > x then
      i, j = x, y - 1
    end
    table.insert(t, string.sub(s, oldj + 1, i - 1))
    if string.sub(s, i, j) == "\\u" then
      local a = string.sub(s, j + 1, j + 4)
      j = j + 4
      local n = tonumber(a, 16)
      assert(n, "String decoding failed: bad Unicode escape " .. a .. " at position " .. i .. " : " .. j)
      local x
      if n < 128 then
        x = string.char(n % 128)
      elseif n < 2048 then
        x = string.char(192 + math.floor(n / 64) % 32, 128 + n % 64)
      else
        x = string.char(224 + math.floor(n / 4096) % 16, 128 + math.floor(n / 64) % 64, 128 + n % 64)
      end
      table.insert(t, x)
    else
      table.insert(t, escapeSequences[string.sub(s, i, j)])
    end
  end
  table.insert(t, string.sub(j, j + 1))
  assert(string.find(s, startChar, j + 1), "String decoding failed: missing closing " .. startChar .. " at position " .. j .. "(for string at position " .. startPos .. ")")
  return table.concat(t, ""), j + 2
end

-- Original source @Json.lua, lines 479-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:decode].<upvalue:decode_scanWhitespace>
DirectLoginTracker_OS.ReportFriendPlayingExposure_decode__L479_486 = function(s, startPos)
  local whitespace = " \n\r\t"
  local stringLen = string.len(s)
  while string.find(whitespace, string.sub(s, startPos, startPos), 1, true) and startPos <= stringLen do
    startPos = startPos + 1
  end
  return startPos
end

-- Original source @Json.lua, lines 504-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:encode].<upvalue:json_private>[string:encodeString]
DirectLoginTracker_OS.ReportFriendPlayingExposure_encode_encodeString = function(s)
  local s = tostring(s)
  return s:gsub(".", function(c)
    return escapeList[c]
  end)
end

-- Original source @Json.lua, lines 509-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:encode].<upvalue:json_private>[string:encodeNumberKey]
DirectLoginTracker_OS.ReportFriendPlayingExposure_encode_encodeNumberKey = function(s)
  return numberKeyPrefix .. tostring(s)
end

-- Original source @Json.lua, lines 521-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:encode].<upvalue:isArray>
DirectLoginTracker_OS.ReportFriendPlayingExposure_encode__L521_550 = function(t)
  if t == json.EMPTY_ARRAY then
    return true, 0
  end
  if t == json.EMPTY_OBJECT then
    return false
  end
  local maxIndex = 0
  local count = 0
  for k, v in pairs(t) do
    if type(k) == "number" and math.floor(k) == k and 1 <= k then
      if not isEncodable(v) then
        return false
      end
      maxIndex = math.max(maxIndex, k)
      count = count + 1
    elseif k == "n" then
      if v ~= (t.n or #t) then
        return false
      end
    elseif isEncodable(v) then
      return false
    end
  end
  if maxIndex == count then
    return true, maxIndex
  else
    return false
  end
end

-- Original source @Json.lua, lines 557-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>.<upvalue:_JsonCache>[string:encode].<upvalue:isEncodable>
DirectLoginTracker_OS.ReportFriendPlayingExposure_encode__L557_561 = function(o)
  local t = type(o)
  return t == "string" or t == "boolean" or t == "number" or t == "nil" or t == "table" or t == "function" and o == json.null
end

return DirectLoginTracker_OS
