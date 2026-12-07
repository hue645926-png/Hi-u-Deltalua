-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.CurrencyHelperTool
-- Debug sources: @CurrencyHelperTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CurrencyHelperTool = {}

-- Original source @CurrencyHelperTool.lua, lines 20-46.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.CurrencyHelperTool][string:GetCurrencyNumFormatStr]
CurrencyHelperTool.GetCurrencyNumFormatStr = function(currencyNum, eKMThousandsType, bSeparator)
  local EKMThousandsType = CurrencyHelperTool.EKMThousandsType
  currencyNum = setdefault(currencyNum, 0)
  eKMThousandsType = setdefault(eKMThousandsType, EKMThousandsType.KMThousandsS1)
  bSeparator = setdefault(bSeparator, true)
  local numStr, flag
  if eKMThousandsType ~= EKMThousandsType.None then
    if eKMThousandsType == EKMThousandsType.KMThousandsS1 then
      currencyNum, flag = CurrencyHelperTool._GetKMThousandsFormatStr(currencyNum, 7, 9)
    elseif eKMThousandsType == EKMThousandsType.KMThousandsS2 then
      currencyNum, flag = CurrencyHelperTool._GetKMThousandsFormatStr(currencyNum, 6, 6)
    end
  end
  if bSeparator then
    numStr = MathUtil.GetNumberFormatStr(currencyNum)
  else
    numStr = tostring(currencyNum)
  end
  if flag then
    numStr = numStr .. flag
  end
  return numStr
end

-- Original source @CurrencyHelperTool.lua, lines 49-103.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.CurrencyHelperTool][string:_GetKMThousandsFormatStr]
CurrencyHelperTool.GetKMThousandsFormatStr = function(currencyNum, minDigit, maxDigit)
  minDigit = setdefault(minDigit, 7)
  maxDigit = setdefault(maxDigit, 9)
  local minDigitNum = 10 ^ (minDigit - 1)
  local maxDigitNum = 10 ^ (maxDigit - 1)
  local kFactor = 1000
  local mFactor = 1000000
  local roundingFactor = 10 ^ (CurrencyHelperTool.SystemDigitLimit - 6)
  local flag
  local finalNum = currencyNum

  local function fOnHandleMDigit(currencyNum)
    currencyNum = math.floor(currencyNum / mFactor)
    if currencyNum >= roundingFactor then
      currencyNum = roundingFactor - 1
    end
    flag = "M"
    finalNum = currencyNum
  end

  local function fOnHandleKDigit(currencyNum)
    currencyNum = math.floor(currencyNum / kFactor)
    flag = "K"
    finalNum = currencyNum
  end

  if minDigit < maxDigit then
    if currencyNum >= maxDigitNum then
      fOnHandleMDigit(currencyNum)
    elseif currencyNum >= minDigitNum then
      fOnHandleKDigit(currencyNum)
    else
      finalNum = currencyNum
    end
  elseif maxDigit == minDigit then
    if currencyNum >= maxDigitNum then
      fOnHandleMDigit(currencyNum)
    else
      fOnHandleKDigit(currencyNum)
    end
  else
    logerror("CurrencyHelperTool._GetKMThousandsFormatStr param invalid")
    if currencyNum >= mFactor then
      fOnHandleMDigit(currencyNum)
    elseif currencyNum >= kFactor and currencyNum < mFactor then
      fOnHandleKDigit(currencyNum)
    else
      finalNum = currencyNum
    end
  end
  return finalNum, flag
end

return CurrencyHelperTool
