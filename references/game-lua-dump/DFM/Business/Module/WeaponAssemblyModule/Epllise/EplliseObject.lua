-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Epllise.EplliseObject
-- Debug sources: @EplliseObject.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EplliseObject = {}

-- Original source @EplliseObject.lua, lines 12-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Epllise.EplliseObject][string:Ctor]
EplliseObject.Ctor = function(self, width, height, calcAccuracy)
  self.width = width
  self.height = height
  self.calcAccuracy = calcAccuracy
  self.PowTwoHeight = height * height
  self.PowTwoWidth = width * width
  self.PowTwoEccentricity = 1.0 - self.PowTwoHeight / self.PowTwoWidth
  self.cachedLengths = {}
  self.length = 0
  self:_CaclulateLengthCache()
end

-- Original source @EplliseObject.lua, lines 43-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Epllise.EplliseObject][string:_CaclulateLengthCache]
EplliseObject.CaclulateLengthCache = function(self)
  local detail = 1 / self.calcAccuracy
  local angle = 0
  local d = 0
  self.cachedLengths[0] = d
  local Index = 0
  local diff
  local lastPos = FVector2D()
  local nextPos = FVector2D()
  lastPos.X, lastPos.Y = self:GetPosFromAngle(angle)
  while angle < 90 do
    angle = angle + detail
    nextPos.X, nextPos.Y = self:GetPosFromAngle(angle)
    d = d + MathLib.Distance2D(lastPos, nextPos)
    Index = Index + 1
    lastPos.X, lastPos.Y = nextPos.X, nextPos.Y
    if Index % self.calcAccuracy == 0 then
      self.cachedLengths[math.round(angle)] = d
    end
  end
  self.length = self.cachedLengths[90] * 4
end

-- Original source @EplliseObject.lua, lines 74-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Epllise.EplliseObject][string:LengthFromAngle]
EplliseObject.LengthFromAngle = function(self, angle)
  while angle < 0 or 360 < angle do
    if angle < 0 then
      angle = angle + 360
    elseif 360 < angle then
      angle = angle - 360
    end
  end
  local num = math.floor(angle)
  local cashLength = self:_GetCashLength(num)
  local diff = self:_GetCurveLengthByAverage(angle)
  return cashLength + diff
end

-- Original source @EplliseObject.lua, lines 126-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Epllise.EplliseObject][string:_GetCurveLengthByIntegral]
EplliseObject.GetCurveLengthByIntegral = function(self, startAngle, angle)
  if math.abs(angle - startAngle) < 0.01 then
    return 0.0
  end
  local detail = 1 / self.calcAccuracy
  local lastPos = FVector2D()
  local nextPos = FVector2D()
  local curAngle = startAngle
  lastPos.X, lastPos.Y = self:GetPosFromAngle(curAngle)
  local d = 0
  curAngle = curAngle + detail
  while angle > curAngle do
    nextPos.X, nextPos.Y = self:GetPosFromAngle(curAngle)
    d = d + MathLib.Distance2D(lastPos, nextPos)
    curAngle = curAngle + detail
    lastPos.X, lastPos.Y = nextPos.X, nextPos.Y
  end
  return d
end

-- Original source @EplliseObject.lua, lines 148-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Epllise.EplliseObject][string:_GetCurveLengthByAverage]
EplliseObject.GetCurveLengthByAverage = function(self, angle)
  local startAngle = math.floor(angle)
  local diffAngle = math.clamp(angle - startAngle, 0.0, 1.0)
  local startCashLength = self:_GetCashLength(startAngle)
  local nextCashLength = self:_GetCashLength(startAngle + 1)
  local d = (nextCashLength - startCashLength) * diffAngle
  return d
end

-- Original source @EplliseObject.lua, lines 158-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Epllise.EplliseObject][string:_GetCashLength]
EplliseObject.GetCashLength = function(self, angle)
  local num = angle / 90
  if angle == 0 then
    return 0
  end
  if num < 1 then
    return self.cachedLengths[angle]
  elseif 1 < num and num < 2 then
    return self.cachedLengths[90] + (self.cachedLengths[90] - self.cachedLengths[180 - angle])
  elseif 2 < num and num < 3 then
    return self.cachedLengths[90] * 2.0 + self.cachedLengths[angle - 180]
  else
    if 3 < num and num < 4 then
      return self.cachedLengths[90] * 3.0 + (self.cachedLengths[90] - self.cachedLengths[360 - angle])
    else
    end
  end
  return num * self.cachedLengths[90]
end

-- Original source @EplliseObject.lua, lines 177-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Epllise.EplliseObject][string:AngleFromLength]
EplliseObject.AngleFromLength = function(self, length)
  while length < 0 or length > self.length do
    if length < 0 then
      length = length + self.length
    elseif length > self.length then
      length = length - self.length
    end
  end
  return self:_GetAngle(length)
end

-- Original source @EplliseObject.lua, lines 189-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Epllise.EplliseObject][string:_GetAngle]
EplliseObject.GetAngle = function(self, length)
  if length < 0 then
    return 0
  end
  local num = length / self.cachedLengths[90]
  if num < 1 then
    return self:GetQuaterAngle(length)
  elseif 1 < num and num < 2 then
    return 90 + (90 - self:GetQuaterAngle(2 * self.cachedLengths[90] - length))
  elseif 2 < num and num < 3 then
    return 180 + self:GetQuaterAngle(length - 2 * self.cachedLengths[90])
  else
    if 3 < num and num < 4 then
      return 270 + (90 - self:GetQuaterAngle(4 * self.cachedLengths[90] - length))
    else
    end
  end
  return num * 90
end

-- Original source @EplliseObject.lua, lines 210-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Epllise.EplliseObject][string:GetQuaterAngle]
EplliseObject.GetQuaterAngle = function(self, length)
  local i = 0
  for index = 0, 90 do
    if 0 > length - self.cachedLengths[index] then
      i = index
      break
    end
  end
  local prev = i - 1
  local prevLenght = 0
  if 0 < prev then
    prevLenght = self.cachedLengths[prev]
  end
  local diff = self.cachedLengths[i] - prevLenght
  local angle = (length - prevLenght) / diff + i
  return angle
end

-- Original source @EplliseObject.lua, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Epllise.EplliseObject][string:GetPosFromAngle]
EplliseObject.GetPosFromAngle = function(self, angle)
  return self.width * MathLib.DegCos(angle), self.height * MathLib.DegSin(angle)
end

return EplliseObject
