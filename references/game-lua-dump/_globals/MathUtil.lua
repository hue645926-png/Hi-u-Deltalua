-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @MathUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MathUtil = {}

-- Original source @MathUtil.lua, lines 10-16.
-- First live path: PRIMARY._G[string:MathUtil][string:MathDis]
MathUtil.MathUtil_MathDis = function(a, b)
  local total = 0
  for k, v in pairs(a) do
    total = total + (v - b[k]) ^ 2
  end
  return math.sqrt(total)
end

-- Original source @MathUtil.lua, lines 22-30.
-- First live path: PRIMARY._G[string:MathUtil][string:Clamp]
MathUtil.MathUtil_Clamp = function(v, minValue, maxValue)
  if v < minValue then
    return minValue
  end
  if maxValue < v then
    return maxValue
  end
  return v
end

-- Original source @MathUtil.lua, lines 32-34.
-- First live path: PRIMARY._G[string:MathUtil][string:IsOdd]
MathUtil.MathUtil_IsOdd = function(number)
  return number % 2 == 1
end

-- Original source @MathUtil.lua, lines 36-38.
-- First live path: PRIMARY._G[string:MathUtil][string:IsEven]
MathUtil.MathUtil_IsEven = function(number)
  return number % 2 == 0
end

-- Original source @MathUtil.lua, lines 46-49.
-- First live path: PRIMARY._G[string:MathUtil][string:GetRoundingNum]
MathUtil.MathUtil_GetRoundingNum = function(num)
  local resultNum = math.round(num)
  return resultNum
end

-- Original source @MathUtil.lua, lines 54-58.
-- First live path: PRIMARY._G[string:MathUtil][string:GetTheSecondDecimal]
MathUtil.MathUtil_GetTheSecondDecimal = function(num)
  local resultNum = num * 100
  resultNum = MathUtil.GetRoundingNum(resultNum)
  return resultNum / 100
end

-- Original source @MathUtil.lua, lines 76-84.
-- First live path: PRIMARY._G[string:MathUtil][string:GetFristFloatDecimal]
MathUtil.MathUtil_GetFristFloatDecimal = function(num)
  local resultNum = num * 10
  resultNum = math.floor(resultNum)
  resultNum = resultNum / 10
  if resultNum == math.ceil(resultNum) then
    return math.ceil(resultNum)
  end
  return resultNum
end

-- Original source @MathUtil.lua, lines 90-103.
-- First live path: PRIMARY._G[string:MathUtil][string:GetPreciseDecimal]
MathUtil.MathUtil_GetPreciseDecimal = function(num, n)
  if type(num) ~= "number" then
    return num
  end
  n = n or 0
  n = math.floor(n)
  if n < 0 then
    n = 0
  end
  local nDecimal = 10 ^ n
  local resultNum = num * nDecimal
  resultNum = MathUtil.GetRoundingNum(resultNum)
  return resultNum / nDecimal
end

-- Original source @MathUtil.lua, lines 110-115.
-- First live path: PRIMARY._G[string:MathUtil][string:GetIntegerForDivide]
MathUtil.MathUtil_GetIntegerForDivide = function(numerator, denominator, decimalPlaces)
  decimalPlaces = setdefault(decimalPlaces, 1)
  local num = math.modf(numerator * 10 ^ decimalPlaces)
  local den = math.modf(denominator * 10 ^ decimalPlaces)
  return math.modf(num / den)
end

-- Original source @MathUtil.lua, lines 122-127.
-- First live path: PRIMARY._G[string:MathUtil][string:GetIntegerForMultiply]
MathUtil.MathUtil_GetIntegerForMultiply = function(lNumber, rNumber, decimalPlaces)
  decimalPlaces = setdefault(decimalPlaces, 1)
  local lN = math.modf(lNumber * 10 ^ decimalPlaces)
  local rN = math.modf(rNumber * 10 ^ decimalPlaces)
  return math.modf(lN * rN / 100 ^ decimalPlaces)
end

-- Original source @MathUtil.lua, lines 135-166.
-- First live path: PRIMARY._G[string:MathUtil][string:GetNumberFormatStr]
MathUtil.MathUtil_GetNumberFormatStr = function(num, maxDigits)
  maxDigits = maxDigits or 2
  if type(num) == "number" then
    return LocalizationLibrary.Loc_NormalizeNumber2Str_Double(num, "", maxDigits)
  end
  return tostring(num)
end

-- Original source @MathUtil.lua, lines 169-173.
-- First live path: PRIMARY._G[string:MathUtil][string:GetTheThreePositionGradingMethod]
MathUtil.MathUtil_GetTheThreePositionGradingMethod = function(num)
  return MathUtil.GetNumberFormatStr(num)
end

-- Original source @MathUtil.lua, lines 176-198.
-- First live path: PRIMARY._G[string:MathUtil][string:GetNumPrecisionOne]
MathUtil.MathUtil_GetNumPrecisionOne = function(inNum)
  if type(inNum) ~= "number" then
    return "0"
  end
  local scaled = inNum * 10
  local integer, fractional = math.modf(scaled)
  local first_decimal = math.abs(integer) % 10
  if first_decimal == 0 and fractional ~= 0 then
    integer = integer + (0 <= inNum and 1 or -1)
  end
  if integer % 10 == 0 then
    return string.format("%d", integer // 10)
  else
    return string.format("%.1f", integer / 10)
  end
end

-- Original source @MathUtil.lua, lines 201-211.
-- First live path: PRIMARY._G[string:MathUtil][string:GetNumPrecision]
MathUtil.MathUtil_GetNumPrecision = function(inNum, decimalPlaces)
  if type(inNum) ~= "number" then
    return "0"
  end
  local factor = 10 ^ decimalPlaces
  return MathUtil.SafeToInteger(inNum * factor) / factor
end

-- Original source @MathUtil.lua, lines 213-225.
-- First live path: PRIMARY._G[string:MathUtil][string:SafeToInteger]
MathUtil.MathUtil_SafeToInteger = function(x, epsilon)
  epsilon = epsilon or 1.0E-10
  local floor_x = math.floor(x)
  local fraction = x - floor_x
  if epsilon > fraction then
    return floor_x
  elseif epsilon > 1 - fraction then
    return floor_x + 1
  else
    return floor_x
  end
end

-- Original source @MathUtil.lua, lines 240-247.
-- First live path: PRIMARY._G[string:MathUtil][string:ConvertIntToIpAddress]
MathUtil.MathUtil_ConvertIntToIpAddress = function(num)
  local n1 = math.floor(num / 1.6777216E7)
  local n2 = math.floor(num % 1.6777216E7 / 65536.0)
  local n3 = math.floor(num % 65536.0 / 256.0)
  local n4 = math.floor(num % 256.0)
  local s = n4 .. "." .. n3 .. "." .. n2 .. "." .. n1
  return s
end

-- Original source @MathUtil.lua, lines 252-279.
-- First live path: PRIMARY._G[string:MathUtil][string:GetIPType]
MathUtil.MathUtil_GetIPType = function(ip)
  if ip == nil or type(ip) ~= "string" then
    return 0
  end
  local chunks = {
    ip:match("(%d+)%.(%d+)%.(%d+)%.(%d+)")
  }
  if #chunks == 4 then
    for _, v in pairs(chunks) do
      if 0 > tonumber(v) or tonumber(v) > 255 then
        return 0
      end
    end
    return 1
  end
  local _, chunks = ip:gsub("[%a%d]+%:?", "")
  if not (chunks ~= 8 or string.find(ip, "-")) or string.find(ip, "::") then
    logerror("MathUtil.GetIPType is Ipv6, ip:", ip)
    return 2
  end
  return 3
end

return MathUtil
