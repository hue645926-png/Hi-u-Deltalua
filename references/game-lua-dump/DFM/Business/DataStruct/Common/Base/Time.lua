-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.Time
-- Debug source: @Time.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/Time.lua
-- Native chunk: module_bytecode/000038_Time.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local Time = {}

function Time.TestRange(t, optStartInclusive, optEndExclusive, zeroAsUndefined)
  zeroAsUndefined = setdefault(zeroAsUndefined, true)
  local noStart = not optStartInclusive or zeroAsUndefined and optStartInclusive == 0
  local noEnd = not optEndExclusive or zeroAsUndefined and optEndExclusive == 0
  local boundStart = not noStart
  local boundEnd = not noEnd
  optStartInclusive = optStartInclusive or 0
  optEndExclusive = optEndExclusive or 0
  if boundStart and boundEnd and optStartInclusive > optEndExclusive then
    return "invalid", 0
  end
  if boundStart and t < optStartInclusive then
    return "unbegun", optStartInclusive - t
  end
  if boundEnd and t >= optEndExclusive then
    return "past", t - optEndExclusive + 1
  end
  return "current", t - (optStartInclusive or 0)
end

function Time.ParseTime(str)
  local _, _, y, M, d, h, m, s = string.find(str, "(%d+)-(%d+)-(%d+) (%d+):(%d+):(%d+)")
  local t = {
    year = y,
    month = M,
    day = d,
    hour = h,
    min = m,
    sec = s
  }
  local t1 = os.time(os.date("!*t"))
  local t2 = os.time(os.date("*t"))
  local os_timezone_sec = t2 - t1
  local ts = os.time(t)
  ts = ts + os_timezone_sec
  if not IsBuildRegionCN() then
    return ts
  end
  ts = ts - 28800
  return ts
end

return Time
