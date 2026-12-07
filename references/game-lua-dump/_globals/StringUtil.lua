-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @StringUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StringUtil = {}

-- Original source @StringUtil.lua, lines 2-4.
-- First live path: PRIMARY._G[string:StringUtil][string:ReplaceEscapedCharWithChar]
StringUtil.StringUtil_ReplaceEscapedCharWithChar = function(str)
  return string.gsub(str, "\\n", "\n")
end

-- Original source @StringUtil.lua, lines 6-8.
-- First live path: PRIMARY._G[string:StringUtil][string:Trim]
StringUtil.StringUtil_Trim = function(str)
  return (str:gsub("^%s*(.-)%s*$", "%1"))
end

-- Original source @StringUtil.lua, lines 12-17.
-- First live path: PRIMARY._G[string:StringUtil][string:Split]
StringUtil.StringUtil_Split = function(str, sep)
  if str == nil then
    return nil
  end
  local str1, str2 = string.match(str, "(.-)" .. sep .. "(.*)")
  if str1 == nil then
    return str
  end
  return str1, StringUtil.Split(str2, sep)
end

-- Original source @StringUtil.lua, lines 22-28.
-- First live path: PRIMARY._G[string:StringUtil][string:StringSplit]
StringUtil.StringUtil_StringSplit = function(str, separator)
  local retStrTable = {}
  local str = string.gsub(str, "[^" .. separator .. "]+", function(word)
    table.insert(retStrTable, word)
  end)
  return retStrTable
end

-- Original source @StringUtil.lua, lines 35-37.
-- First live path: PRIMARY._G[string:StringUtil][string:StringReplaceChar]
StringUtil.StringUtil_StringReplaceChar = function(str, pos, r)
  return str:sub(1, pos - 1) .. r .. str:sub(pos + 1)
end

-- Original source @StringUtil.lua, lines 41-88.
-- First live path: PRIMARY._G[string:StringUtil][string:tostring]
StringUtil.StringUtil_tostring = function(t)
  local mark = {}
  local assign = {}

  local function serialize(tbl, parent)
    mark[tbl] = parent
    local tmp = {}
    for k, v in pairs(tbl) do
      local typek = type(k)
      local typev = type(v)
      local key = typek == "number" and "[" .. k .. "]" or k
      if typev == "table" then
        local dotkey = parent .. (typek == "number" and key or "." .. key)
        if mark[v] then
          table.insert(assign, dotkey .. "=" .. mark[v])
        elseif typek == "number" then
          table.insert(tmp, serialize(v, dotkey))
        else
          table.insert(tmp, key .. "=" .. serialize(v, dotkey))
        end
      else
        if typev == "string" then
          v = string.gsub(v, "\n", "\\n")
          if string.match(string.gsub(v, "[^'\"]", ""), "^\"+$") then
            v = "'" .. v .. "'"
          else
            v = "\"" .. v .. "\""
          end
        else
          v = tostring(v)
        end
        if typek == "number" then
          table.insert(tmp, v)
        else
          table.insert(tmp, key .. "=" .. v)
        end
      end
    end
    return "{" .. table.concat(tmp, ",") .. "}"
  end

  return serialize(t, "ret") .. table.concat(assign, " ")
end

-- Original source @StringUtil.lua, lines 91-96.
-- First live path: PRIMARY._G[string:StringUtil][string:loadstring]
StringUtil.StringUtil_loadstring = function(str)
  local chunk = loadstring("do local ret = " .. str .. " return ret end")
  if chunk then
    return chunk()
  end
end

-- Original source @StringUtil.lua, lines 100-134.
-- First live path: PRIMARY._G[string:StringUtil][string:NumberWithThousandBit]
StringUtil.StringUtil_NumberWithThousandBit = function(n)
  logframe("StringUtil.NumberWithThousandBit(n)", numberThousandBitStr)
  return MathUtil.GetNumberFormatStr(n, 1)
end

-- Original source @StringUtil.lua, lines 141-185.
-- First live path: PRIMARY._G[string:StringUtil][string:GetRealWidth]
StringUtil.StringUtil_GetRealWidth = function(inputstr, maxLen)
  if IsLuaLoc(inputstr) then
    inputstr = tostring(inputstr)
  end
  local lenInByte = #inputstr
  local newStr = ""
  local width = 0
  local oneByteWidth = 0
  local twoByteWidth = 0
  local threeByteWidth = 0
  local fourByteWidth = 0
  local i = 1
  while lenInByte >= i do
    local curByte = string.byte(inputstr, i)
    local byteCount = 1
    if 0 < curByte and curByte <= 127 then
      byteCount = 1
      oneByteWidth = oneByteWidth + 1
    elseif 192 <= curByte and curByte <= 223 then
      byteCount = 2
      twoByteWidth = twoByteWidth + 1
    elseif 224 <= curByte and curByte <= 239 then
      byteCount = 3
      threeByteWidth = threeByteWidth + 1
    elseif 240 <= curByte and curByte <= 247 then
      byteCount = 4
      fourByteWidth = fourByteWidth + 1
    end
    local char = string.sub(inputstr, i, i + byteCount - 1)
    i = i + byteCount
    width = width + 1
    if maxLen then
      if maxLen >= width then
        newStr = newStr .. char
      end
    else
      newStr = newStr .. char
    end
  end
  return width, newStr
end

-- Original source @StringUtil.lua, lines 193-234.
-- First live path: PRIMARY._G[string:StringUtil][string:GetShowWidth]
StringUtil.StringUtil_GetShowWidth = function(inputstr, maxLen)
  if IsLuaLoc(inputstr) then
    inputstr = tostring(inputstr)
  end
  local lenInByte = #inputstr
  local newStr = ""
  local width = 0
  local curwidth = 1
  local i = 1
  while lenInByte >= i do
    local curByte = string.byte(inputstr, i)
    local byteCount = 1
    if 0 < curByte and curByte <= 127 then
      curwidth = 1
      byteCount = 1
    elseif 192 <= curByte and curByte <= 223 then
      curwidth = 1
      byteCount = 2
    elseif 224 <= curByte and curByte <= 239 then
      curwidth = 2
      byteCount = 3
    elseif 240 <= curByte and curByte <= 247 then
      curwidth = 1
      byteCount = 4
    end
    local char = string.sub(inputstr, i, i + byteCount - 1)
    i = i + byteCount
    width = width + curwidth
    if maxLen then
      if maxLen >= width then
        newStr = newStr .. char
      end
    else
      newStr = newStr .. char
    end
  end
  return width, newStr
end

-- Original source @StringUtil.lua, lines 243-284.
-- First live path: PRIMARY._G[string:StringUtil][string:GetShowWidthV2]
StringUtil.StringUtil_GetShowWidthV2 = function(inputstr, maxLen)
  if IsLuaLoc(inputstr) then
    inputstr = tostring(inputstr)
  end
  local lenInByte = #inputstr
  local newStr = ""
  local width = 0
  local curwidth = 1
  local i = 1
  while lenInByte >= i do
    local curByte = string.byte(inputstr, i)
    local byteCount = 1
    if 0 < curByte and curByte <= 127 then
      curwidth = 1
      byteCount = 1
    elseif 192 <= curByte and curByte <= 223 then
      curwidth = 2
      byteCount = 2
    elseif 224 <= curByte and curByte <= 239 then
      curwidth = 2
      byteCount = 3
    elseif 240 <= curByte and curByte <= 247 then
      curwidth = 2
      byteCount = 4
    end
    local char = string.sub(inputstr, i, i + byteCount - 1)
    i = i + byteCount
    width = width + curwidth
    if maxLen then
      if maxLen >= width then
        newStr = newStr .. char
      end
    else
      newStr = newStr .. char
    end
  end
  return width, newStr
end

-- Original source @StringUtil.lua, lines 289-304.
-- First live path: PRIMARY._G[string:StringUtil][string:GetFileSizeString]
StringUtil.StringUtil_GetFileSizeString = function(NumBytes)
  local Unit = 1024
  local PrefixNum = 0
  while 1024 < NumBytes do
    NumBytes = NumBytes / Unit
    PrefixNum = PrefixNum + 1
  end
  if 0 < PrefixNum then
    return string.format("%.2f %siB", NumBytes, string.sub(Prefixes, PrefixNum, PrefixNum))
  else
    return string.format("%f B", NumBytes)
  end
end

-- Original source @StringUtil.lua, lines 316-354.
-- First live path: PRIMARY._G[string:StringUtil][string:SequentialFormat]
StringUtil.StringUtil_SequentialFormat = function(str, ...)
  local args = {
    ...
  }
  local num = #args
  local baseNamespace = ""
  local baseKey = "Format:"
  if IsLuaLoc(str) and str:IsFromText() then
    baseNamespace = str:GetNamespace()
    baseKey = baseKey .. str:GetTextKey()
  end

  local function replaceStr(findedStr)
    local n = tonumber(findedStr)
    if not n then
      return
    end
    local index = n + 1
    if index <= num then
      local formatData = args[index]
      if not formatData then
        return
      end
      if IsLuaLoc(formatData) then
        baseKey = baseKey .. "##" .. formatData:GetTextKey()
      end
      return tostring(formatData)
    end
  end

  local newstr = string.gsub(str, DEFAULT_REGULAR_EXPRESSION, replaceStr)
  local strHash = UKismetLocalizationLibrary.Loc_GetStrMD5Hash(newstr)
  baseKey = baseKey .. "[" .. strHash .. "]"
  return NewLuaLocText(newstr, baseNamespace, baseKey)
end

-- Original source @StringUtil.lua, lines 364-396.
-- First live path: PRIMARY._G[string:StringUtil][string:Key2StrFormat]
StringUtil.StringUtil_Key2StrFormat = function(str, tb)
  if not type(tb) == "table" then
    return str
  end
  local baseNamespace = ""
  local baseKey = "Format:"
  if IsLuaLoc(str) and str:IsFromText() then
    baseNamespace = str:GetNamespace()
    baseKey = baseKey .. str:GetTextKey()
  end

  local function replaceStr(findedStr)
    local formatData = tb[findedStr]
    if not formatData then
      return
    end
    if IsLuaLoc(formatData) then
      baseKey = baseKey .. "##" .. formatData:GetTextKey()
    end
    return tostring(formatData)
  end

  local newstr = string.gsub(str, DEFAULT_KEY_2_STR_REGULAR_EXPRESSION, replaceStr)
  local strHash = UKismetLocalizationLibrary.Loc_GetStrMD5Hash(newstr)
  baseKey = baseKey .. "[" .. strHash .. "]"
  return NewLuaLocText(newstr, baseNamespace, baseKey)
end

-- Original source @StringUtil.lua, lines 409-411.
-- First live path: PRIMARY._G[string:StringUtil][string:PluralTextFormat]
StringUtil.StringUtil_PluralTextFormat = function(str, tb)
  return StringUtil.FTextFormat(str, tb)
end

-- Original source @StringUtil.lua, lines 417-444.
-- First live path: PRIMARY._G[string:StringUtil][string:FTextFormat]
StringUtil.StringUtil_FTextFormat = function(str, tb)
  local formatData = UDFMTextFormatData.CreateNewFormatData()
  if not formatData then
    logerror("Create New Text Format Data Failed!")
    return str
  end
  formatData:SetFormatText(str)
  for valName, val in pairs(tb) do
    if type(val) == "string" then
      formatData:AddArg_Text(valName, val)
    elseif math.type(val) == "integer" then
      formatData:AddArg_Int(valName, val)
    elseif math.type(val) == "float" then
      formatData:AddArg_Double(valName, val)
    elseif IsLuaLoc(val) then
      formatData:AddArg_Text(valName, val)
    else
      logerror("Get Invalid Value Type:", valName, type(val), val)
      return str
    end
  end
  return formatData:DoFormatText()
end

-- Original source @StringUtil.lua, lines 449-460.
-- First live path: PRIMARY._G[string:StringUtil][string:Base64Encode]
StringUtil.StringUtil_Base64Encode = function(data)
  return (data:gsub(".", function(x)
    local r, b = "", x:byte()
    for i = 8, 1, -1 do
      r = r .. (b % 2 ^ i - b % 2 ^ (i - 1) > 0 and "1" or "0")
    end
    return r
  end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(x)
    if #x < 6 then
      return ""
    end
    local c = 0
    for i = 1, 6 do
      c = c + (x:sub(i, i) == "1" and 2 ^ (6 - i) or 0)
    end
    return base64CharTable:sub(c + 1, c + 1)
  end) .. ({
    "",
    "==",
    "="
  })[#data % 3 + 1]
end

-- Original source @StringUtil.lua, lines 463-476.
-- First live path: PRIMARY._G[string:StringUtil][string:Base64Decode]
StringUtil.StringUtil_Base64Decode = function(data)
  data = string.gsub(data, "[^" .. base64CharTable .. "=]", "")
  return (data:gsub(".", function(x)
    if x == "=" then
      return ""
    end
    local r, f = "", base64CharTable:find(x) - 1
    for i = 6, 1, -1 do
      r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0")
    end
    return r
  end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
    if #x ~= 8 then
      return ""
    end
    local c = 0
    for i = 1, 8 do
      c = c + (x:sub(i, i) == "1" and 2 ^ (8 - i) or 0)
    end
    return string.char(c)
  end))
end

-- Original source @StringUtil.lua, lines 491-524.
-- First live path: PRIMARY._G[string:StringUtil][string:C85Encode]
StringUtil.StringUtil_C85Encode = function(bytes)
  if not bytes or #bytes == 0 then
    return ""
  end
  local out = {}
  local n = #bytes
  local i = 1
  while n >= i + 3 do
    local b1, b2, b3, b4 = string.byte(bytes, i, i + 3)
    i = i + 4
    local val = ((b1 * 256 + b2) * 256 + b3) * 256 + b4
    local chars = {}
    for k = 5, 1, -1 do
      local rem = val % 85
      val = (val - rem) / 85
      chars[k] = string.sub(C85_ALPHABET, rem + 1, rem + 1)
    end
    out[#out + 1] = table.concat(chars)
  end
  local rem = n - (i - 1)
  if 0 < rem then
    local b1 = string.byte(bytes, i) or 0
    local b2 = string.byte(bytes, i + 1) or 0
    local b3 = string.byte(bytes, i + 2) or 0
    local val = ((b1 * 256 + b2) * 256 + b3) * 256
    local chars = {}
    for k = 5, 1, -1 do
      local r = val % 85
      val = (val - r) / 85
      chars[k] = string.sub(C85_ALPHABET, r + 1, r + 1)
    end
    out[#out + 1] = table.concat(chars, "", 1, rem + 1)
  end
  local s = table.concat(out)
  return s
end

-- Original source @StringUtil.lua, lines 526-576.
-- First live path: PRIMARY._G[string:StringUtil][string:C85Decode]
StringUtil.StringUtil_C85Decode = function(s)
  if not s or #s == 0 then
    return ""
  end
  local out = {}
  local n = #s
  local i = 1
  while n >= i do
    local rem = n - i + 1
    if 5 <= rem then
      local c1, c2, c3, c4, c5 = string.byte(s, i, i + 4)
      i = i + 5
      local d1 = C85_INDEX[c1] or -1
      local d2 = C85_INDEX[c2] or -1
      local d3 = C85_INDEX[c3] or -1
      local d4 = C85_INDEX[c4] or -1
      local d5 = C85_INDEX[c5] or -1
      if d1 < 0 or d2 < 0 or d3 < 0 or d4 < 0 or d5 < 0 then
        return ""
      end
      local val = (((d1 * 85 + d2) * 85 + d3) * 85 + d4) * 85 + d5
      local b1 = math.floor(val / 16777216) % 256
      local b2 = math.floor(val / 65536) % 256
      local b3 = math.floor(val / 256) % 256
      local b4 = val % 256
      out[#out + 1] = string.char(b1, b2, b3, b4)
    else
      if rem < 2 or 4 < rem then
        return ""
      end
      local c1 = string.byte(s, i) or 0
      local c2 = string.byte(s, i + 1) or 0
      local c3 = string.byte(s, i + 2) or 0
      local c4 = string.byte(s, i + 3) or 0
      i = n + 1
      local d1 = C85_INDEX[c1] or -1
      local d2 = C85_INDEX[c2] or -1
      local d3 = 3 <= rem and (C85_INDEX[c3] or -1) or 84
      local d4 = 4 <= rem and (C85_INDEX[c4] or -1) or 84
      local d5 = 84
      if d1 < 0 or d2 < 0 or 3 <= rem and d3 < 0 or 4 <= rem and d4 < 0 then
        return ""
      end
      local val = (((d1 * 85 + d2) * 85 + d3) * 85 + d4) * 85 + d5
      local b1 = math.floor(val / 16777216) % 256
      local b2 = math.floor(val / 65536) % 256
      local b3 = math.floor(val / 256) % 256
      local emit = rem - 1
      if emit == 1 then
        out[#out + 1] = string.char(b1)
      elseif emit == 2 then
        out[#out + 1] = string.char(b1, b2)
      else
        out[#out + 1] = string.char(b1, b2, b3)
      end
    end
  end
  return table.concat(out)
end

-- Original source @StringUtil.lua, lines 586-621.
-- First live path: PRIMARY._G[string:StringUtil][string:C91Encode]
StringUtil.StringUtil_C91Encode = function(bytes)
  if not bytes or #bytes == 0 then
    return ""
  end
  local out = {}
  local b, n = 0, 0
  for i = 1, #bytes do
    local v = string.byte(bytes, i)
    b = b + v * 2 ^ n
    n = n + 8
    while 13 < n do
      local v13 = b % 8192
      local val
      if 88 < v13 then
        val = v13
        b = math.floor(b / 8192)
        n = n - 13
      else
        val = b % 16384
        b = math.floor(b / 16384)
        n = n - 14
      end
      local c1 = val % 91
      local c2 = (val - c1) / 91
      out[#out + 1] = string.sub(C91_ALPHABET, c1 + 1, c1 + 1)
      out[#out + 1] = string.sub(C91_ALPHABET, c2 + 1, c2 + 1)
    end
  end
  if 0 < n then
    local c1 = b % 91
    out[#out + 1] = string.sub(C91_ALPHABET, c1 + 1, c1 + 1)
    local c2 = math.floor(b / 91)
    if 7 < n or 90 < b then
      out[#out + 1] = string.sub(C91_ALPHABET, c2 + 1, c2 + 1)
    end
  end
  return table.concat(out)
end

-- Original source @StringUtil.lua, lines 623-662.
-- First live path: PRIMARY._G[string:StringUtil][string:C91Decode]
StringUtil.StringUtil_C91Decode = function(s)
  if not s or #s == 0 then
    return ""
  end
  local out = {}
  local b, n = 0, 0
  local v = -1
  for i = 1, #s do
    local c = string.byte(s, i)
    local d = C91_INDEX[c]
    if d == nil then
      return ""
    end
    if v < 0 then
      v = d
    else
      v = v + d * 91
      if v % 8192 > 88 then
        b = b + v % 8192 * 2 ^ n
        n = n + 13
      else
        b = b + v % 16384 * 2 ^ n
        n = n + 14
      end
      repeat
        if n < 8 then
          break
        end
        out[#out + 1] = string.char(b % 256)
        b = math.floor(b / 256)
        n = n - 8
      until false
      v = -1
    end
  end
  if 0 <= v then
    b = b + v * 2 ^ n
    n = n + 13
    while 8 <= n do
      out[#out + 1] = string.char(b % 256)
      b = math.floor(b / 256)
      n = n - 8
    end
  end
  return table.concat(out)
end

-- Original source @StringUtil.lua, lines 665-677.
-- First live path: PRIMARY._G[string:StringUtil][string:ToByteArray]
StringUtil.StringUtil_ToByteArray = function(s)
  if not s or #s == 0 then
    return {}
  end
  local t = {}
  local n = #s
  local i = 1
  while n >= i do
    local b = string.byte(s, i)
    t[#t + 1] = b
    i = i + 1
  end
  return t
end

-- Original source @StringUtil.lua, lines 680-737.
-- First live path: PRIMARY._G[string:StringUtil][string:ByteArrayToString]
StringUtil.StringUtil_ByteArrayToString = function(t)
  if not t then
    return ""
  end
  local type_t = type(t)
  if type_t ~= "table" then
    local num = 0
    if t.Num then
      num = t:Num()
    elseif t.Length then
      num = t.Length
    elseif t.Count then
      num = t.Count
    end
    if not num or num <= 0 then
      return ""
    end
    local chunks = {}
    local buf = {}
    local cnt = 0
    for i = 0, num - 1 do
      local v
      if t.Get then
        local ok, vv = pcall(function()
          return t:Get(i)
        end)
        if ok then
          v = vv
        end
      end
      if v == nil then
        v = t[i + 1]
      end
      v = v or 0
      cnt = cnt + 1
      buf[cnt] = string.char(v & 255)
      if 4096 <= cnt then
        chunks[#chunks + 1] = table.concat(buf, "", 1, cnt)
        cnt = 0
      end
    end
    if 0 < cnt then
      chunks[#chunks + 1] = table.concat(buf, "", 1, cnt)
    end
    return table.concat(chunks)
  end
  if #t == 0 then
    return ""
  end
  local chunks = {}
  local buf = {}
  local cnt = 0
  for i = 1, #t do
    cnt = cnt + 1
    buf[cnt] = string.char(t[i] & 255)
    if 4096 <= cnt then
      chunks[#chunks + 1] = table.concat(buf, "", 1, cnt)
      cnt = 0
    end
  end
  if 0 < cnt then
    chunks[#chunks + 1] = table.concat(buf, "", 1, cnt)
  end
  return table.concat(chunks)
end

return StringUtil
