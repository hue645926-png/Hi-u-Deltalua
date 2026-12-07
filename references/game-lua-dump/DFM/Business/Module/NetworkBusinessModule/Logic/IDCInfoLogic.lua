-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.NetworkBusinessModule.Logic.IDCInfoLogic
-- Debug sources: @IDCInfoLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IDCInfoLogic = {}

-- Original source @IDCInfoLogic.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCInfoLogic][string:OnInitModule]
IDCInfoLogic.OnInitModule = function()
end

-- Original source @IDCInfoLogic.lua, lines 15-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCInfoLogic][string:GetIdcDesc]
IDCInfoLogic.GetIdcDesc = function(area, delay)
  local delayDesc = ""
  if 160 < delay then
    delayDesc = "%s <customstyle color=\"Color_DarkNegative\">%s</>ms"
  elseif 100 < delay and delay <= 160 then
    delayDesc = "%s <customstyle color=\"Color_Highlight01\">%s</>ms"
  elseif 0 < delay and delay <= 100 then
    delayDesc = "%s <customstyle color=\"Color_Highlight02\">%s</>ms"
  else
    delayDesc = Module.NetworkBusiness.Config.Loc.IDCInfo_Unknow
  end
  area = IDCInfoLogic._GetAreaNameByLoc(area)
  return string.format(delayDesc, area, tostring(delay))
end

-- Original source @IDCInfoLogic.lua, lines 30-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCInfoLogic][string:GetIdcRtt]
IDCInfoLogic.GetIdcRtt = function(callback)
  if callback == nil then
    logerror("[IDCInfoLogic] GetIdcRtt, callback is nil")
    return
  end
  local req = pb.CSGetMatchAreaRttReq:New()

  local function rttback(res)
    if res.result == 0 then
      table.sort(res.area_list, function(a, b)
        local indexA = IDCInfoLogic._GetIdcIndex(a.area)
        local indexB = IDCInfoLogic._GetIdcIndex(b.area)
        return indexA > indexB
      end)
      callback(res)
    else
      logerror("[IDCInfoLogic] GetIdcRtt failed, result: %d", res.result)
    end
  end

  req:Request(rttback)
end

-- Original source @IDCInfoLogic.lua, lines 53-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCInfoLogic][string:SetSelectIdc]
IDCInfoLogic.SetSelectIdc = function(area)
  logerror("[IDCInfoLogic] SetSelectIdc, area:", area)
  if area == nil or area == "" then
    logerror("[IDCInfoLogic] SetSelectIdc, area is nil or empty")
    return
  end
  local req = pb.CSMatchDataSetPlayerMatchAreaReq:New()
  req.match_area = area

  local function callback(res)
    if res.result == 0 then
      logerror("[IDCInfoLogic] SetSelectIdc, result: %d", res.result)
    end
  end

  req:Request(callback)
end

-- Original source @IDCInfoLogic.lua, lines 71-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCInfoLogic][string:GetSelectIdcInfo]
IDCInfoLogic.GetSelectIdcInfo = function(callback)
  if callback == nil then
    logerror("[IDCInfoLogic] GetSelectIdcInfo, callback is nil")
    return
  end
  local req = pb.CSMatchDataGetPlayerMatchAreaReq:New()

  local function rttback(res)
    if res.result == 0 then
      callback(res)
      Module.NetworkBusiness.Field:SetCurSelectedIdc(res.match_area)
    else
      logerror("[IDCInfoLogic] GetSelectIdcInfo failed, result: %d", res.result)
    end
  end

  req:Request(rttback, {bEnableHighFrequency = true})
end

-- Original source @IDCInfoLogic.lua, lines 91-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCInfoLogic][string:_GetIdcIndex]
IDCInfoLogic.GetIdcIndex = function(area)
  local idcInfo = Facade.TableManager:GetTable("MatchIdcToAreaConfig")
  if idcInfo then
    for key, addr in pairs(idcInfo) do
      if string.find(addr.AreaName, area) then
        return addr.Index
      end
    end
  else
    logerror("[IDCInfoLogic] _GetIdcIndex, idcInfo is nil")
  end
  return 100
end

-- Original source @IDCInfoLogic.lua, lines 105-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCInfoLogic][string:_GetAreaNameByLoc]
IDCInfoLogic.GetAreaNameByLoc = function(area)
  local idcInfo = Facade.TableManager:GetTable("MatchIdcToAreaConfig")
  if idcInfo then
    for key, addr in pairs(idcInfo) do
      if string.find(addr.AreaName, area) then
        return LocalizeTool.GetTransStr(addr.LocAreaName)
      end
    end
  else
    logerror("[IDCInfoLogic] _GetAreaNameByLoc, idcInfo is nil")
  end
  return area
end

return IDCInfoLogic
