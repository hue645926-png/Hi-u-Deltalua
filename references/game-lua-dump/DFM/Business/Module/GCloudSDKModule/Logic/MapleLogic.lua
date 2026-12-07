-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.MapleLogic
-- Debug sources: @MapleLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MapleLogic = {}

-- Original source @MapleLogic.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.MapleLogic][string:IsReview].<upvalue:logmaple>
MapleLogic.IsReview = function(...)
  loginfo("[DFMGameMaple]", ...)
end

-- Original source @MapleLogic.lua, lines 16-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.MapleLogic][string:IsReview]
MapleLogic.IsReview__L16_31 = function()
  if bIsReview ~= nil then
    return bIsReview
  end
  local ins = UDFMGameMaple.GetMapleIns(GetGameInstance())
  if ins and ins:IsMapleInited() then
    bIsReview = ins:GetIsReview()
    logmaple("当前是提审: " .. tostring(bIsReview))
    return bIsReview
  else
    bIsReview = false
    logmaple("Maple 初始化失败，请检查！")
  end
  return false
end

-- Original source @MapleLogic.lua, lines 33-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.MapleLogic][string:InitMapleServerUrl]
MapleLogic.InitMapleServerUrl = function()
  local retUrl = ""
  local ins = UDFMGameMaple.GetMapleIns(GetGameInstance())
  if ins and ins:IsMapleInited() then
    retUrl = ins.ServerUrl or ""
    logmaple("MapleLogic.GetMapleServerUrl1", retUrl)
  else
    retUrl = ""
    logmaple("MapleLogic.GetMapleServerUrl2", retUrl)
  end
  if retUrl and retUrl ~= "" and retUrl ~= "1" then
    Server.SDKInfoServer:SetMapleServerUrl(retUrl)
  end
  return retUrl
end

-- Original source @MapleLogic.lua, lines 51-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.MapleLogic][string:GetServerAddrInfo]
MapleLogic.GetServerAddrInfo = function()
  local serverAddrInfos = {}
  local ins = UDFMGameMaple.GetMapleIns(GetGameInstance())
  local serverNums = ins:GetServerNums()
  local bIsEmpty = true
  for i = 0, serverNums - 1 do
    local mapdata = ins:GetServerInfoByMaple(i)
    if mapdata then
      local serverAddrInfo = {}
      local NodeName = string.split(mapdata.NodeName, "_")
      serverAddrInfo.groupName = NodeName[1]
      serverAddrInfo.displayName = NodeName[2]
      local targetBuildConfiguration = NodeName[3]
      serverAddrInfo.Urls = {}
      if string.find(mapdata.ServerUrl, ";", 1, true) then
        local ipinfos = string.split(mapdata.ServerUrl, ";")
        for index, value in ipairs(ipinfos) do
          if index == 1 then
            for ip, port in value:gmatch("tcp://(.+):(%d+)") do
              if ip and port then
                serverAddrInfo.ip = ip
                serverAddrInfo.port = port
              end
            end
          end
        end
        local serverAddr = {
          Desc = NodeName[2],
          Type = 0,
          Url = mapdata.ServerUrl
        }
        table.insert(serverAddrInfo.Urls, serverAddr)
      else
        local ipinfo = string.split(mapdata.ServerUrl, ":")
        serverAddrInfo.ip = ipinfo[1]
        serverAddrInfo.port = ipinfo[2]
      end
      serverAddrInfo.branchID = mapdata.CustomNum_1
      if string.isempty(mapdata.CustomNum_2) then
        serverAddrInfo.KeyName = tostring(i)
      else
        serverAddrInfo.KeyName = "zone_" .. mapdata.CustomNum_2
      end
      serverAddrInfo.bEditorOnly = false
      serverAddrInfo.TargetBuildConfiguration = tonumber(targetBuildConfiguration)
      serverAddrInfo.targetBuildConfiguration = tonumber(targetBuildConfiguration)
      serverAddrInfo.ConsoleUrls = {}
      serverAddrInfos[serverAddrInfo.KeyName] = serverAddrInfo
      bIsEmpty = false
    end
  end
  if bIsEmpty then
    logerror("MapleLogic.GetServerAddrInfo", "serverAddrInfos is empty")
    serverAddrInfos = nil
  end
  return serverAddrInfos
end

return MapleLogic
