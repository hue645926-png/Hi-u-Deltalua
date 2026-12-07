-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @EpllipseHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EpllipseHelper = {}

-- Original source @EpllipseHelper.lua, lines 9-33.
-- First live path: PRIMARY._G[string:CaculateEllipse]
EpllipseHelper.CaculateEllipse = function(long, short, lineDir)
  local unitDir = lineDir:GetSafeNormal(0.01)
  local k = 0
  if unitDir.X == 0 then
    k = unitDir.Y
    return 0, short * k
  else
    k = unitDir.Y / unitDir.X
  end
  local x, y
  local long2 = long * long
  local short2 = short * short
  local k2 = k * k
  local fx = UKismetMathLibrary.Sqrt(long2 * short2 / (long2 * k2 + short2))
  if 0 < unitDir.X then
    x = fx
  else
    x = -fx
  end
  y = k * x
  return x, y
end

-- Original source @EpllipseHelper.lua, lines 35-81.
-- First live path: PRIMARY._G[string:CaculateNormalEllipse]
EpllipseHelper.CaculateNormalEllipse = function(long, short, lineDir, centerPos, b, quadrantIndex)
  if isinvalid(b) then
    return CaculateEllipse(long, short, lineDir)
  end
  local b2 = b * b
  local short2 = short * short
  local long2 = long * long
  local delta = long2 + short2 - b2
  if delta < 0 then
    return true, CaculateEllipse(long, short, lineDir)
  end

  local function fGetK(quadrantI)
    if quadrantI == 1 or quadrantI == 3 then
      return 1
    end
    return -1
  end

  local k = fGetK(quadrantIndex)
  local centerPosX = centerPos.X
  local centerPosY = centerPos.Y
  local squareRoot = UKismetMathLibrary.Sqrt(delta)
  local p = long * short * squareRoot
  local d = long2 + short2
  local first = -1 * long2 * k * b
  local x1 = (first + p) / d
  local y1 = k * x1 + b
  local findPos1QuadrantIndex = GetQuadrantIndex(x1, y1, centerPosX, centerPosY)
  if findPos1QuadrantIndex == quadrantIndex then
    return false, x1, y1
  end
  local x2 = (first - p) / d
  local y2 = k * x2 + b
  local findPos2QuadrantIndex = GetQuadrantIndex(x2, y2, centerPosX, centerPosY)
  if findPos2QuadrantIndex == quadrantIndex then
    return false, x2, y2
  end
  return true, CaculateEllipse(long, short, lineDir)
end

-- Original source @EpllipseHelper.lua, lines 97-111.
-- First live path: PRIMARY._G[string:GetQuadrantIndex]
EpllipseHelper.GetQuadrantIndex = function(x, y, centerPosX, centerPosY)
  local bXSymbol = centerPosX < x
  local bYSymbol = centerPosY < y
  if bXSymbol then
    if bYSymbol then
      return 1
    end
    return 4
  end
  if bYSymbol then
    return 2
  end
  return 3
end

-- Original source @EpllipseHelper.lua, lines 113-159.
-- First live path: PRIMARY._G[string:CaculateEllipsePos]
EpllipseHelper.CaculateEllipsePos = function(centerPos, long, short, focue, pos)
  local centerPosX = centerPos.X
  local centerPosY = centerPos.Y
  local leftFocueX = centerPosX - focue
  local rightFocueX = centerPosX + focue
  local centerDir = pos - centerPos
  local quadrantIndex = GetQuadrantIndex(pos.X, pos.Y, centerPosX, centerPosY)
  local quadrantDir = DirList[quadrantIndex]
  local bForceNormal = false
  if quadrantIndex == 1 or quadrantIndex == 4 then
    bForceNormal = rightFocueX < pos.X
  else
    bForceNormal = leftFocueX > pos.X
  end
  if bForceNormal then
    return true, CaculateEllipse(long, short, centerDir)
  end

  local function crossProduct(xa, ya, xb, yb)
    return xa * yb - ya * xb
  end

  local bInLeft = crossProduct(centerDir.X, centerDir.Y, quadrantDir.X, quadrantDir.Y) >= 0
  if quadrantIndex == 1 or quadrantIndex == 3 then
    if not bInLeft then
      return true, CaculateEllipse(long, short, centerDir)
    end
    local b = pos.Y - pos.X
    return CaculateNormalEllipse(long, short, centerDir, centerPos, b, quadrantIndex)
  end
  if bInLeft then
    return true, CaculateEllipse(long, short, centerDir)
  end
  local b = pos.Y + pos.X
  return CaculateNormalEllipse(long, short, centerDir, centerPos, b, quadrantIndex)
end

-- Original source @EpllipseHelper.lua, lines 162-170.
-- First live path: PRIMARY._G[string:GetRealAngleForVec]
EpllipseHelper.GetRealAngleForVec = function(dirA, dirB)
  local angle = UKismetMathLibrary.DegAcos(UKismetMathLibrary.DotProduct2D(dirA, dirB))
  local crossA = UKismetMathLibrary.CrossProduct2D(dirA, dirB)
  if 0 < crossA then
    return angle
  else
    return 360 - angle
  end
end

-- Original source @EpllipseHelper.lua, lines 173-179.
-- First live path: PRIMARY._G[string:CaculateEllipseFromAngle]
EpllipseHelper.CaculateEllipseFromAngle = function(long, short, angle)
  local radians = UKismetMathLibrary.DegreesToRadians(angle)
  local x = long * UKismetMathLibrary.Cos(radians)
  local y = short * UKismetMathLibrary.Sin(radians)
  return x, -y
end

-- Original source @EpllipseHelper.lua, lines 182-185.
-- First live path: PRIMARY._G[string:ConvertAngleToEAngle]
EpllipseHelper.ConvertAngleToEAngle = function(long, short, angle)
  local x, y = CaculateEllipseFromAngle(long, short, angle)
  return GetEllipseAngle(long, short, FVector2D(x, y))
end

-- Original source @EpllipseHelper.lua, lines 188-197.
-- First live path: PRIMARY._G[string:GetEllipseAngle]
EpllipseHelper.GetEllipseAngle = function(long, short, pos, asix)
  local crossA = UKismetMathLibrary.CrossProduct2D(pos, asix)
  local cosT = pos.X / long
  local angle = UKismetMathLibrary.DegAcos(cosT)
  if crossA < 0 then
    angle = 360 - angle
  end
  return angle
end

-- Original source @EpllipseHelper.lua, lines 200-205.
-- First live path: PRIMARY._G[string:GetRatio]
EpllipseHelper.GetRatio = function(long, short, Angle)
  local cos = UKismetMathLibrary.Abs(UKismetMathLibrary.DegCos(Angle))
  return UKismetMathLibrary.Lerp(short / long, 1, cos)
end

-- Original source @EpllipseHelper.lua, lines 208-215.
-- First live path: PRIMARY._G[string:GetRealAngle]
EpllipseHelper.GetRealAngle = function(angle)
  if 360 <= angle then
    return angle - 360
  elseif angle < 0 then
    return 360 - angle
  end
  return angle
end

-- Original source @EpllipseHelper.lua, lines 218-221.
-- First live path: PRIMARY._G[string:GetEpllipseLength]
EpllipseHelper.GetEpllipseLength = function(long, short, angle)
  local radians = UKismetMathLibrary.DegreesToRadians(angle)
  return radians * short + 4 * (long - short)
end

-- Original source @EpllipseHelper.lua, lines 225-231.
-- First live path: PRIMARY._G[string:GetEpllipseLengthToAngle]
EpllipseHelper.GetEpllipseLengthToAngle = function(long, short, length)
  local radians = (length - 4 * (long - short)) / short
  local angle = UKismetMathLibrary.RadiansToDegrees(radians)
  return angle
end

-- Original source @EpllipseHelper.lua, lines 234-241.
-- First live path: PRIMARY._G[string:Epllipse][string:Ctor]
EpllipseHelper.Epllipse_Ctor = function(self, long, short, midPos)
  self.long = long
  self.short = short
  self.asix = FVector2D(1, 0)
  self.midPos = midPos
  self.Circumference = GetEpllipseLength(self.long, self.short, 360)
end

-- Original source @EpllipseHelper.lua, lines 243-285.
-- First live path: PRIMARY._G[string:Epllipse][string:Move]
EpllipseHelper.Epllipse_Move = function(self, isLeft, pos, dist)
  local eAngle = self:GetEllipseAngle(pos - self.midPos)
  local nextPoint = FVector2D(pos.X, pos.Y)
  local span = 1
  if isLeft then
    eAngle = eAngle + 5
  else
    eAngle = eAngle - 5
  end
  nextPoint = self:GetPostion(eAngle) + self.midPos
  local mDist = UKismetMathLibrary.Distance2D(pos, nextPoint)
  local diff = math.abs(mDist - dist)
  span = diff / 6
  local fac = 1
  while 5 < diff do
    if dist < mDist then
      fac = -1
    else
      fac = 1
    end
    if isLeft then
      eAngle = eAngle + span * fac
    else
      eAngle = eAngle - span * fac
    end
    nextPoint = self:GetPostion(eAngle) + self.midPos
    local x, y = pos.X, pos.Y
    local nx, ny = nextPoint.X, nextPoint.Y
    mDist = UKismetMathLibrary.Distance2D(pos, nextPoint)
    diff = math.abs(mDist - dist)
    span = span * 0.5
    if span < 0.2 then
      span = 0.2
    end
  end
  return nextPoint
end

-- Original source @EpllipseHelper.lua, lines 287-289.
-- First live path: PRIMARY._G[string:Epllipse][string:GetEllipseAngle]
EpllipseHelper.Epllipse_GetEllipseAngle = function(self, pos)
  return GetEllipseAngle(self.long, self.short, pos, self.asix)
end

-- Original source @EpllipseHelper.lua, lines 291-295.
-- First live path: PRIMARY._G[string:Epllipse][string:GetPostion]
EpllipseHelper.Epllipse_GetPostion = function(self, angle)
  local x, y = CaculateEllipseFromAngle(self.long, self.short, angle)
  return FVector2D(x, y)
end

return EpllipseHelper
