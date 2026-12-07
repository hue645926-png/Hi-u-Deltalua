-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine .
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Util.AnalysisUtil
-- Debug sources: @AnalysisUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AnalysisUtil = {}

-- Original source @AnalysisUtil.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:log]
AnalysisUtil.log = function(...)
  logerror("[AnalysisUtil]", ...)
end

-- Original source @AnalysisUtil.lua, lines 32-38.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:DataTimerStart]
AnalysisUtil.DataTimerStart = function(session, key, costType, emitThreshold)
  costType = setdefault(costType, EUICostType.Other)
  emitThreshold = setdefault(emitThreshold, UIDefaultEmitThreshold)
  local mgr = AnalysisUtil.GetUICostMonitor()
  fDataTimerStart(mgr, session, key, costType, emitThreshold)
end

-- Original source @AnalysisUtil.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:DataTimerEnd]
AnalysisUtil.DataTimerEnd = function(session, key)
  local mgr = AnalysisUtil.GetUICostMonitor()
  fDataTimerEnd(mgr, session, key)
end

-- Original source @AnalysisUtil.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:GetUICostMonitor]
AnalysisUtil.GetUICostMonitor = function()
  return DFUICostMonitor
end

-- Original source @AnalysisUtil.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:ShouldTrace]
AnalysisUtil.ShouldTrace = function()
  return AnalysisUtil.bTraceUI
end

-- Original source @AnalysisUtil.lua, lines 75-87.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:ShouldTraceUI]
AnalysisUtil.ShouldTraceUI = function(uiNavId)
  if not AnalysisUtil.bTraceUI then
    return false
  end
  if uiNavId then
    local uiSetting = UITable[uiNavId]
    return uiSetting and uiSetting.UILayer == EUILayer.Stack or false
  else
    return true
  end
end

-- Original source @AnalysisUtil.lua, lines 89-92.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:ShouldTraceUILife]
AnalysisUtil.ShouldTraceUILife = function(uiNavId)
  local bShouldTraceUILife = AnalysisUtil.ShouldTraceUI() and AnalysisUtil.bTraceUILife
  return bShouldTraceUILife
end

-- Original source @AnalysisUtil.lua, lines 94-107.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:SetCurrentUISession]
AnalysisUtil.SetCurrentUISession = function(sessionName)
  local count = sessionCounts[sessionName]
  if count then
    sessionCounts[sessionName] = count + 1
    sessionName = string.format("%s(%d)", sessionName, count + 1)
  else
    sessionCounts[sessionName] = 1
    sessionName = sessionName .. "(1-FirstLoad)"
  end
  currentSession = sessionName
end

-- Original source @AnalysisUtil.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:ResetCurrentUISession]
AnalysisUtil.ResetCurrentUISession = function()
  currentSession = DefaultUISessionName
end

-- Original source @AnalysisUtil.lua, lines 113-124.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopUITotalTime].<upvalue:getSession>.<upvalue:getSpecialSession>
AnalysisUtil.StopUITotalTime = function(luaCls, uiIns)
  if not luaCls and uiIns then
    luaCls = uiIns:Class()
  end
  local cname = luaCls and luaCls._cname
  if cname == "IVWarehouseTemplate" then
    return cname
  end
  return nil
end

-- Original source @AnalysisUtil.lua, lines 126-148.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopUITotalTime].<upvalue:getSession>
AnalysisUtil.StopUITotalTime__L126_148 = function(luaCls, uiIns)
  local cacheSession = uiIns and rawget(uiIns, "__cacheSession")
  if cacheSession then
    return cacheSession
  end
  if currentSession == DefaultUISessionName then
    local specialSession = getSpecialSession(luaCls, uiIns)
    if specialSession then
      if uiIns then
        rawset(uiIns, "__cacheSession", specialSession)
      end
      return specialSession
    else
      return currentSession
    end
  else
    if uiIns then
      rawset(uiIns, "__cacheSession", currentSession)
    end
    return currentSession
  end
end

-- Original source @AnalysisUtil.lua, lines 150-155.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopUITotalTime].<upvalue:getClsFromUINavId>
AnalysisUtil.StopUITotalTime__L150_155 = function(uiNavId)
  local uiSetting = UITable[uiNavId]
  local cls = require(uiSetting.LuaPath)
  return cls
end

-- Original source @AnalysisUtil.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopCtor].<upvalue:getCtorKey>
AnalysisUtil.StopCtor = function(luaCls, cppInst)
  return string.format("%s|%s|Ctor", luaCls:ToString(), getObjName(cppInst))
end

-- Original source @AnalysisUtil.lua, lines 161-166.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartCtor]
AnalysisUtil.StartCtor = function(luaCls, cppInst)
  local key = getCtorKey(luaCls, cppInst)
  AnalysisUtil.DataTimerStart(getSession(luaCls, nil), key)
end

-- Original source @AnalysisUtil.lua, lines 168-173.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopCtor]
AnalysisUtil.StopCtor__L168_173 = function(luaCls, cppInst)
  local key = getCtorKey(luaCls, cppInst)
  AnalysisUtil.DataTimerEnd(getSession(luaCls, nil), key)
end

-- Original source @AnalysisUtil.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartUILife].<upvalue:getUILifeKey>
AnalysisUtil.StartUILife = function(uiIns, lifeName)
  return string.format("%s|%s|%s", uiIns:ToString(), getObjName(uiIns), lifeName)
end

-- Original source @AnalysisUtil.lua, lines 180-189.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartUILife]
AnalysisUtil.StartUILife__L180_189 = function(uiIns, lifeName)
  local key = getUILifeKey(uiIns, lifeName)
  if uiIns.UINavID and uiIns.UINavID ~= 0 then
    AnalysisUtil.DataTimerStart(getSession(getClsFromUINavId(uiIns.UINavID)), key)
  else
    AnalysisUtil.DataTimerStart(getSession(nil, uiIns), key)
  end
end

-- Original source @AnalysisUtil.lua, lines 191-200.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopUILife]
AnalysisUtil.StopUILife = function(uiIns, lifeName)
  local key = getUILifeKey(uiIns, lifeName)
  if uiIns.UINavID and uiIns.UINavID ~= 0 then
    AnalysisUtil.DataTimerEnd(getSession(getClsFromUINavId(uiIns.UINavID)), key)
  else
    AnalysisUtil.DataTimerEnd(getSession(nil, uiIns), key)
  end
end

-- Original source @AnalysisUtil.lua, lines 202-205.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopUIResAsync].<upvalue:getUIResAsyncKey>
AnalysisUtil.StopUIResAsync = function(uiNavId)
  return string.format("%s|%s|Resource Async", getClsFromUINavId(uiNavId)._cname, string.gsub(UIName2ID.GetBPPathByID(uiNavId), "%.", "_"))
end

-- Original source @AnalysisUtil.lua, lines 207-211.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartUIResAsync]
AnalysisUtil.StartUIResAsync = function(uiNavId)
  local key = getUIResAsyncKey(uiNavId)
  AnalysisUtil.DataTimerStart(getSession(getClsFromUINavId(uiNavId)), key, EUICostType.AsyncLoad)
end

-- Original source @AnalysisUtil.lua, lines 213-217.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopUIResAsync]
AnalysisUtil.StopUIResAsync__L213_217 = function(uiNavId)
  local key = getUIResAsyncKey(uiNavId)
  AnalysisUtil.DataTimerEnd(getSession(getClsFromUINavId(uiNavId)), key)
end

-- Original source @AnalysisUtil.lua, lines 219-224.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartUICreateTime].<upvalue:getUICreateTimeKey>
AnalysisUtil.StartUICreateTime = function(uiNavId)
  local uiSetting = UITable[uiNavId]
  local cls = require(uiSetting.LuaPath)
  return string.format("%s|Create Time(include Ctor)", cls._cname)
end

-- Original source @AnalysisUtil.lua, lines 226-231.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartUICreateTime]
AnalysisUtil.StartUICreateTime__L226_231 = function(uiNavId)
  local key = getUICreateTimeKey(uiNavId)
  AnalysisUtil.DataTimerStart(getSession(getClsFromUINavId(uiNavId)), key)
end

-- Original source @AnalysisUtil.lua, lines 233-238.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopUICreateTime]
AnalysisUtil.StopUICreateTime = function(uiNavId)
  local key = getUICreateTimeKey(uiNavId)
  AnalysisUtil.DataTimerEnd(getSession(getClsFromUINavId(uiNavId)), key)
end

-- Original source @AnalysisUtil.lua, lines 240-245.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartUIOpenTime].<upvalue:getUIOpenTimeKey>
AnalysisUtil.StartUIOpenTime = function(uiNavId)
  local uiSetting = UITable[uiNavId]
  local cls = require(uiSetting.LuaPath)
  return string.format("%s|Open Time", cls._cname)
end

-- Original source @AnalysisUtil.lua, lines 247-252.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartUIOpenTime]
AnalysisUtil.StartUIOpenTime__L247_252 = function(uiNavId)
  local key = getUIOpenTimeKey(uiNavId)
  AnalysisUtil.DataTimerStart(getSession(getClsFromUINavId(uiNavId)), key, EUICostType.Open)
end

-- Original source @AnalysisUtil.lua, lines 254-259.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopUIOpenTime]
AnalysisUtil.StopUIOpenTime = function(uiNavId)
  local key = getUIOpenTimeKey(uiNavId)
  AnalysisUtil.DataTimerEnd(getSession(getClsFromUINavId(uiNavId)), key)
end

-- Original source @AnalysisUtil.lua, lines 261-266.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartUICloseTime].<upvalue:getUICloseTimeKey>
AnalysisUtil.StartUICloseTime = function(uiNavId)
  local uiSetting = UITable[uiNavId]
  local cls = require(uiSetting.LuaPath)
  return string.format("%s|Close Time", cls._cname)
end

-- Original source @AnalysisUtil.lua, lines 268-273.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartUICloseTime]
AnalysisUtil.StartUICloseTime__L268_273 = function(uiNavId)
  local key = getUICloseTimeKey(uiNavId)
  AnalysisUtil.DataTimerStart(getSession(getClsFromUINavId(uiNavId)), key, EUICostType.Close)
end

-- Original source @AnalysisUtil.lua, lines 275-280.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopUICloseTime]
AnalysisUtil.StopUICloseTime = function(uiNavId)
  local key = getUICloseTimeKey(uiNavId)
  AnalysisUtil.DataTimerEnd(getSession(getClsFromUINavId(uiNavId)), key)
end

-- Original source @AnalysisUtil.lua, lines 282-287.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopUITotalTime].<upvalue:getUITotalTimeKey>
AnalysisUtil.StopUITotalTime__L282_287 = function(uiNavId)
  local uiSetting = UITable[uiNavId]
  local cls = require(uiSetting.LuaPath)
  return string.format("%s|Total Time", cls._cname)
end

-- Original source @AnalysisUtil.lua, lines 289-294.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartUITotalTime]
AnalysisUtil.StartUITotalTime = function(uiNavId)
  local key = getUITotalTimeKey(uiNavId)
  AnalysisUtil.DataTimerStart(getSession(getClsFromUINavId(uiNavId)), key, EUICostType.TotalTime)
end

-- Original source @AnalysisUtil.lua, lines 296-301.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopUITotalTime]
AnalysisUtil.StopUITotalTime__L296_301 = function(uiNavId)
  local key = getUITotalTimeKey(uiNavId)
  AnalysisUtil.DataTimerEnd(getSession(getClsFromUINavId(uiNavId)), key)
end

-- Original source @AnalysisUtil.lua, lines 303-308.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopPreloadTime].<upvalue:getUIPreloadKey>
AnalysisUtil.StopPreloadTime = function(uiNavId)
  local uiSetting = UITable[uiNavId]
  local cls = require(uiSetting.LuaPath)
  return string.format("%s|Res Preload", cls._cname)
end

-- Original source @AnalysisUtil.lua, lines 310-316.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartPreloadTime]
AnalysisUtil.StartPreloadTime = function(uiNavId)
  if preloadRecords[uiNavId] then
    return
  end
  AnalysisUtil.DataTimerStart(DefaultUIPreloadSessionName, getUIPreloadKey(uiNavId))
end

-- Original source @AnalysisUtil.lua, lines 318-325.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopPreloadTime]
AnalysisUtil.StopPreloadTime__L318_325 = function(uiNavId)
  if preloadRecords[uiNavId] then
    return
  end
  preloadRecords[uiNavId] = true
  AnalysisUtil.DataTimerEnd(DefaultUIPreloadSessionName, getUIPreloadKey(uiNavId))
end

-- Original source @AnalysisUtil.lua, lines 327-332.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopAddSubUITime].<upvalue:getAddSubUIKey>
AnalysisUtil.StopAddSubUITime = function(uiNavId)
  local uiSetting = UITable[uiNavId]
  local cls = require(uiSetting.LuaPath)
  return string.format("%s|AddSubUI", cls._cname)
end

-- Original source @AnalysisUtil.lua, lines 334-339.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StartAddSubUITime]
AnalysisUtil.StartAddSubUITime = function(uiNavId)
  local key = getAddSubUIKey(uiNavId)
  AnalysisUtil.DataTimerStart(getSession(getClsFromUINavId(uiNavId)), key, EUICostType.CreateSub)
end

-- Original source @AnalysisUtil.lua, lines 341-346.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.AnalysisUtil][string:StopAddSubUITime]
AnalysisUtil.StopAddSubUITime__L341_346 = function(uiNavId)
  local key = getAddSubUIKey(uiNavId)
  AnalysisUtil.DataTimerEnd(getSession(getClsFromUINavId(uiNavId)), key)
end

return AnalysisUtil
