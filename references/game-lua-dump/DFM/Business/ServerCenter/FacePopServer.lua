-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.FacePopServer
-- Debug sources: @FacePopServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FacePopServer = {}

-- Original source @FacePopServer.lua, lines 7-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:ReportPromptBehaviorClient].<upvalue:concat_int_arr>
FacePopServer.ReportPromptBehaviorClient = function(arr)
  local ret = ""
  for _, v in ipairs(arr) do
    ret = ret .. v .. ","
  end
  if string.sub(ret, -1) == "," then
    ret = string.sub(ret, 1, -2)
  end
  return ret
end

-- Original source @FacePopServer.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:ReportPromptBehaviorClient].<upvalue:map>
FacePopServer.ReportPromptBehaviorClient__L17_23 = function(t, f)
  local ret = {}
  for k, v in pairs(t) do
    ret[k] = f(v)
  end
  return ret
end

-- Original source @FacePopServer.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:Ctor]
FacePopServer.Ctor = function(self)
  self.bDevMockPromptData = false
end

-- Original source @FacePopServer.lua, lines 49-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:OnInitServer]
FacePopServer.OnInitServer = function(self)
  self.EFacePopFlowMode = {
    SOLSafeHouseAndMPLobby = 0,
    SOLSafeHouse = 1,
    MPLobby = 2,
    ModeHall = 3
  }
  self.dictFaceData = {}
  self.mapId2DictFaceData = {}
  self.dictFaceReveal = {}
  self.bMockReval = false
  self._mockFaceData = {}
  local bDefaultFetchDone = false
  self.isFetchDone = {
    [self.EFacePopFlowMode.ModeHall] = bDefaultFetchDone,
    [self.EFacePopFlowMode.SOLSafeHouse] = bDefaultFetchDone,
    [self.EFacePopFlowMode.MPLobby] = bDefaultFetchDone
  }
  self.Events = {
    evtFetchFacePopDataDone = LuaEvent:NewIns("evtFetchFacePopDataDone")
  }
  loginfo("FacePopServer:OnInitServer")
end

-- Original source @FacePopServer.lua, lines 83-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:FetchServerData]
FacePopServer.FetchServerData = function(self)
  Timer.DelayCall(1, function()
    self:RequestFacePopData(Server.FacePopServer.EFacePopFlowMode.ModeHall)
    Timer.DelayCall(2, function()
      self:RequestFacePopData(Server.FacePopServer.EFacePopFlowMode.SOLSafeHouse)
      Timer.DelayCall(3, function()
        self:RequestFacePopData(Server.FacePopServer.EFacePopFlowMode.MPLobby)
      end)
    end)
  end)
end

-- Original source @FacePopServer.lua, lines 98-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:OnDestroyServer]
FacePopServer.OnDestroyServer = function(self)
  self:RemoveAllLuaEvent()
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @FacePopServer.lua, lines 103-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:DevMockPromptData]
FacePopServer.DevMockPromptData = function(self, case, ...)
  for j, v in ipairs(self._mockFaceData) do
    local facedata = self:GetFacePopDataByID(v.id)
    if facedata ~= nil and facedata.id == v.id then
      self:RemoveFacePopDataByFaceData(v)
    end
  end
  self._mockFaceData = {}
  if not self.bDevMockPromptData then
    return
  end
  local optArguments = {
    ...
  }
  local img = "C=F9D7CD8629EFAA92747F36903D70813E874ED6AB13E27C2E40BB5A19A310317B.jpg"
  local opt_imgs = {
    "C=EDA580F265EE16D5C4F075FC120A61ED63E5186A79F3DB942CE2A4F82DFF6A5F9711668FA865990DD92CA5DDBF5D94AD.jpg",
    "C=49BDE632FEEE05E42BF29CFC252448DF327FFDC3032E151131D4738DB787CD95.jpeg",
    "C=8C99E71CFE727DF9A70872AEF44DD6C1520E417210EFC27285FAE0D6FDD9B3CE.jpeg",
    "C=49BDE632FEEE05E42BF29CFC252448DF327FFDC3032E151131D4738DB787CD95.jpeg",
    "C=F9D7CD8629EFAA92747F36903D70813E874ED6AB13E27C2E40BB5A19A310317B.jpg"
  }

  local function getTemplate(n, m, p)
    local test = {
      prompt_mod = EPosterPanelTemplate.Commercialization_1,
      ending_place = 2,
      type = 2,
      pic_resource = opt_imgs[m or 1],
      prompt_type = 1,
      pic_resource_mobile = opt_imgs[m or 1],
      jump_id = 2000001,
      mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby,
      priority = 3,
      art_text_resource = img,
      icon_resource = 1
    }
    test.id = 10000 + n * (m or 1) * (p or 1)
    test.art_text_resource = "C=193F0F78BA00ECD8F29683CDAEF5B7BBC6D1C6D71664362787F8BAD6CDCD85F29711668FA865990DD92CA5DDBF5D94AD.png"
    return test
  end

  local caseIdx = 0

  local function testCase(name)
    caseIdx = caseIdx + 1
    local unit = {
      caseName = name,
      caseStorage = {}
    }
    
    function unit.add(index, apply)
      local test = getTemplate(caseIdx, index)
      apply(test, unit.caseName, index)
      table.insert(unit.caseStorage, simpleclone(test))
      return unit
    end
    
    function unit.addN(count, apply)
      for i = 1, count do
        unit.add(i, apply)
      end
      return unit
    end
    
    function unit.modifiy(idx, apply)
      local test = unit.caseStorage[idx]
      apply(test, unit.caseName)
      return unit
    end
    
    function unit.modifiyAll(apply)
      for k, v in pairs(unit.caseStorage) do
        apply(v, unit.caseName)
      end
      return unit
    end
    
    function unit.apply()
      for k, v in pairs(unit.caseStorage) do
        table.insert(self._mockFaceData, v)
      end
    end
    
    return unit
  end

  local function applyActiviyList(test, count)
    for idx = 1, count do
      test["sub_resource" .. tostring(idx)] = img
      local str1 = "diy_string" .. tostring(idx * 2 + 1)
      local str2 = "diy_string" .. tostring(idx * 2 + 2)
      test[str1] = str1
      test[str2] = str2
    end
  end

  if case == 1 then
    testCase("测试不同的拍脸 ").add(1, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouse
      test.prompt_mod = EPosterPanelTemplate.Commercialization_1
      prefix = caseName .. "商业化模板1 sol"
      test.diy_string1 = prefix .. "diy_string1"
      test.diy_time1 = prefix .. "diy_time1"
      test.diy_string3 = prefix .. "diy_string3"
    end).add(2, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.MPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_2
      prefix = caseName .. "商业化模板2 mp"
      test.diy_string1 = prefix .. "diy_string1"
      test.diy_time1 = prefix .. "diy_time1"
    end).add(3, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.SeasonOrActivity
      prefix = caseName .. "赛季或活动 列表3个 "
      test.diy_string1 = prefix .. "diy_string1"
      test.diy_time1 = prefix .. "diy_time1"
      applyActiviyList(test, 3)
    end).add(4, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_1
      prefix = caseName .. "商业化模板1 *底部*  "
      test.diy_string4 = prefix .. "diy_string4"
      test.diy_time2 = prefix .. "diy_time2"
      test.diy_string5 = prefix .. "diy_string5"
    end).add(5, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_1
      prefix = caseName .. "赛季或活动 列表4个 "
      test.diy_string4 = prefix .. "diy_string4"
      test.diy_time2 = prefix .. "diy_time2"
      test.diy_string5 = prefix .. "diy_string5"
      applyActiviyList(test, 4)
    end).apply()
  elseif case == 2 then
    testCase("测试只有1个拍脸数据").add(1, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_1
      prefix = caseName .. "商业化模板1 sol"
      test.diy_string1 = prefix .. "diy_string1"
      test.diy_time1 = prefix .. "diy_time1"
      test.diy_string3 = prefix .. "diy_string3"
    end).apply()
  elseif case == 3 then
    testCase("测试超过5个拍脸数据").addN(10, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_1
      prefix = caseName .. "商业化模板1 sol"
      test.diy_string1 = prefix .. "diy_string1"
      test.diy_time1 = prefix .. "diy_time1"
      test.diy_string3 = prefix .. "diy_string3"
    end).apply()
  elseif case == 4 then
    testCase("测试活动模板").addN(2, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.SeasonOrActivity
      prefix = caseName .. "赛季或活动 列表3个 "
      test.diy_string1 = prefix .. "diy_string1"
      test.diy_time1 = prefix .. "diy_time1"
      applyActiviyList(test, 4)
    end).modifiy(2, function(test, caseName)
      test.diy_title = "                    <bug> 测试富文本活动模板</>\n                "
    end).apply()
  elseif case == 5 then
    testCase("测试富文本替换cdn图标").addN(4, function(test, caseName)
      local prefix = caseName .. "左上角"
      test.prompt_mod = EPosterPanelTemplate.Commercialization_1
      test.diy_string1 = prefix .. "diy_string1"
      test.diy_time1 = prefix .. "diy_time1"
      test.diy_string3 = prefix .. "diy_string3"
      test.art_text_resource = "C=193F0F78BA00ECD8F29683CDAEF5B7BBC6D1C6D71664362787F8BAD6CDCD85F29711668FA865990DD92CA5DDBF5D94AD.png"
      test.icon_resource = 1
      test.diy_title = [[
                      <bug> 123456</>
                  ]]
      local customStr
      if optArguments[0] then
        customStr = tostring(optArguments[0])
      end
      test.diy_title = customStr or test.diy_title
    end).modifiy(4, function(test, caseName)
      applyActiviyList(test, 4)
    end).apply()
  elseif case == 6 then
    testCase("测试模式大厅的拍脸图").addN(2, function(test, caseName, index)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.ModeHall
      test.prompt_mod = EPosterPanelTemplate.Commercialization_1
      prefix = caseName .. tostring(index)
      test.diy_string1 = prefix .. "diy_string1"
      test.diy_time1 = prefix .. "diy_time1"
      test.diy_string3 = prefix .. "diy_string3"
    end).apply()
  elseif case == 7 then
    testCase("测试礼品包模板").add(1, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.GiftBag
      prefix = caseName .. "礼品包"
      test.rec_season_special_id = prefix .. "rec_season_special_id"
      test.diy_time1 = prefix .. "diy_time1"
      test.diy_string1 = 104010001
      test.rec_season_special_id = 10401001
      if optArguments[0] then
        test.rec_season_special_id = tonumber(optArguments[0])
      end
    end).apply()
  elseif case == 8 then
    testCase("测试礼品包模板和其他模板(不同模板的刷新ui是否有残留)").addN(4, function(test, caseName)
      local prefix = caseName .. "左上角"
      test.prompt_mod = EPosterPanelTemplate.Commercialization_1
      test.diy_string1 = prefix .. "diy_string1"
      test.diy_time1 = prefix .. "diy_time1"
      test.diy_string3 = prefix .. "diy_string3"
      test.art_text_resource = "C=193F0F78BA00ECD8F29683CDAEF5B7BBC6D1C6D71664362787F8BAD6CDCD85F29711668FA865990DD92CA5DDBF5D94AD.png"
      test.icon_resource = 1
      test.diy_title = [[
                      <bug> 123456</>
                  ]]
      local customStr
      if optArguments[0] then
        customStr = tostring(optArguments[0])
      end
      test.diy_title = customStr or test.diy_title
    end).add(1, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.GiftBag
      prefix = caseName .. "礼品包"
      test.rec_season_special_id = prefix .. "rec_season_special_id"
      test.diy_time1 = prefix .. "diy_time1"
      test.diy_string1 = 104010001
      test.rec_season_special_id = 10401001
    end).apply()
  elseif case == 9 then
    testCase("测试全屏海报 exclusive=true").add(1, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.FullScreenPoster
      test.exclusive = true
      test.priority = 10
      test.type = 2
      test.diy_string2 = "前往获取-异形拍脸1"
    end).add(2, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.FullScreenPoster
      test.exclusive = true
      test.priority = 8
      test.type = 2
      test.diy_string2 = "前往获取-异形拍脸2"
    end).add(3, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_1
      test.diy_string1 = caseName .. "商业化模板1-1"
      test.diy_time1 = caseName .. "diy_time1"
      test.diy_string3 = caseName .. "diy_string3"
    end).add(4, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_2
      test.diy_string1 = caseName .. "商业化模板2-1"
      test.diy_time1 = caseName .. "diy_time1"
    end).add(5, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.SeasonOrActivity
      test.diy_string1 = caseName .. "赛季或活动-1"
      test.diy_time1 = caseName .. "diy_time1"
      applyActiviyList(test, 3)
    end).add(6, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_1
      test.diy_string1 = caseName .. "商业化模板1-2"
      test.diy_time1 = caseName .. "diy_time1"
      test.diy_string3 = caseName .. "diy_string3"
    end).add(7, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_2
      test.diy_string1 = caseName .. "商业化模板2-2"
      test.diy_time1 = caseName .. "diy_time1"
    end).add(8, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.SeasonOrActivity
      test.diy_string1 = caseName .. "赛季或活动-2"
      test.diy_time1 = caseName .. "diy_time1"
      applyActiviyList(test, 3)
    end).apply()
  elseif case == 10 then
    testCase("测试全屏海报 exclusive=false").add(1, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.FullScreenPoster
      test.exclusive = false
      test.priority = 10
      test.type = 2
      test.diy_string2 = "前往获取-异形拍脸1-F"
    end).add(2, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.FullScreenPoster
      test.exclusive = false
      test.priority = 8
      test.type = 2
      test.diy_string2 = "前往获取-异形拍脸2-F"
    end).add(3, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_1
      test.diy_string1 = caseName .. "商业化模板1-1-F"
      test.diy_time1 = caseName .. "diy_time1"
      test.diy_string3 = caseName .. "diy_string3"
    end).add(4, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_2
      test.diy_string1 = caseName .. "商业化模板2-1-F"
      test.diy_time1 = caseName .. "diy_time1"
    end).add(5, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.SeasonOrActivity
      test.diy_string1 = caseName .. "赛季或活动1-F"
      test.diy_time1 = caseName .. "diy_time1"
      applyActiviyList(test, 3)
    end).add(6, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_1
      test.diy_string1 = caseName .. "商业化模板1-2-F"
      test.diy_time1 = caseName .. "diy_time1"
      test.diy_string3 = caseName .. "diy_string3"
    end).add(7, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.Commercialization_2
      test.diy_string1 = caseName .. "商业化模板2-2-F"
      test.diy_time1 = caseName .. "diy_time1"
    end).add(8, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.SeasonOrActivity
      test.diy_string1 = caseName .. "赛季或活动2-F"
      test.diy_time1 = caseName .. "diy_time1"
      applyActiviyList(test, 3)
    end).apply()
  elseif case == 11 then
    testCase("测试全屏海报 仅两个模板5").add(1, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.FullScreenPoster
      test.exclusive = false
      test.priority = 10
      test.type = 2
      test.diy_string2 = "前往获取-异形拍脸1-F"
    end).add(2, function(test, caseName)
      test.mode_config = Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby
      test.prompt_mod = EPosterPanelTemplate.FullScreenPoster
      test.exclusive = false
      test.priority = 8
      test.type = 2
      test.diy_string2 = "前往获取-异形拍脸2-F"
    end).apply()
  end
  for _, data in pairs(self._mockFaceData) do
    self:AddFacePopData(data)
  end
end

-- Original source @FacePopServer.lua, lines 510-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:RequestFacePopData]
FacePopServer.RequestFacePopData = function(self, facePopSubStage)
  local function OnCSPlayerPromptGetRes(res)
    if res.result == 0 then
      if res.prompts ~= nil and 0 < #res.prompts then
        local existingIds = {}
        
        for _, facedata in ipairs(self.dictFaceData) do
          existingIds[facedata.id] = true
        end
        for idx, facedata in ipairs(res.prompts) do
          if facedata.id then
            if not existingIds[facedata.id] then
              self:AddFacePopData(facedata)
              existingIds[facedata.id] = true
              loginfo("[FacePopServer] add facedata into dictFaceData id:", facedata.id, "mode_config:", facedata.mode_config)
            else
              loginfo("[FacePopServer] facedata with id " .. facedata.id .. " already exists. Skipping.")
            end
          else
            logerror("[FacePopServer] facedata missing id")
          end
        end
      end
      table.sort(self.dictFaceData, function(a, b)
        if a.priority and b.priority then
          return a.priority > b.priority
        end
        return a.id < b.id
      end)
      for _, facedata in pairs(self.dictFaceData) do
        self.mapId2DictFaceData[facedata.id] = facedata
      end
      self.isFetchDone[facePopSubStage] = true
      self.Events.evtFetchFacePopDataDone:Invoke(facePopSubStage)
      loginfo("[FacePopServer] OnCSPlayerPromptGetRes.", facePopSubStage)
    else
      logerror("[FacePopServer] OnCSPlayerPromptGetRes failed with result: ", res.result)
    end
  end

  local Req = pb.CSPlayerPromptGetReq:New()
  Req.mode = facePopSubStage
  loginfo("[FacePopServer] CSPlayerPromptGetReq.", facePopSubStage)
  Req:Request(OnCSPlayerPromptGetRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @FacePopServer.lua, lines 566-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:HasShownFacePop]
FacePopServer.HasShownFacePop = function(self, mode)
  local revealedCount = self:GetModeFacePopRevealedCount(mode)
  loginfo("[FacePopServer] HasShownFacePop. mode: ", mode, "revealedCount: ", revealedCount)
  return 0 < revealedCount
end

-- Original source @FacePopServer.lua, lines 574-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:GetAllNeedShowFacePopIDs]
FacePopServer.GetAllNeedShowFacePopIDs = function(self, mode)
  local needShowFaceIDs = {}
  if self:HasShownFacePop(mode) then
    return needShowFaceIDs
  end
  for _, facedata in pairs(self.dictFaceData) do
    local modeConfig = facedata.mode_config
    local revealInfo = self:GetFacePopReveal(facedata.id)
    loginfo("GetAllNeedShowFacePopIDs. facedata.id: ", facedata.id, "modeConfig: ", modeConfig, "revealInfo: ", revealInfo, "mode: ", mode)
    if revealInfo == nil or revealInfo.bReveal ~= true then
      if mode ~= Server.FacePopServer.EFacePopFlowMode.ModeHall and modeConfig == Server.FacePopServer.EFacePopFlowMode.SOLSafeHouseAndMPLobby then
        table.insert(needShowFaceIDs, facedata.id)
      elseif modeConfig == mode then
        table.insert(needShowFaceIDs, facedata.id)
      end
    end
  end
  return needShowFaceIDs
end

-- Original source @FacePopServer.lua, lines 607-616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:HasFacePop]
FacePopServer.HasFacePop = function(self, mode)
  local needShowFaceIDs = self:GetAllNeedShowFacePopIDs(mode)
  loginfo("[FacePopServer] HasFacePop. mode: ", mode, "num: ", #needShowFaceIDs)
  if 0 < #needShowFaceIDs then
    for _, id in pairs(needShowFaceIDs) do
      loginfo("[FacePopServer] HasFacePop. id: ", id)
    end
  end
  return 0 < #needShowFaceIDs
end

-- Original source @FacePopServer.lua, lines 618-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:GetFacePopDataByID]
FacePopServer.GetFacePopDataByID = function(self, id)
  return self.mapId2DictFaceData[id]
end

-- Original source @FacePopServer.lua, lines 622-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:AddFacePopData]
FacePopServer.AddFacePopData = function(self, facedata)
  table.insert(self.dictFaceData, facedata)
  self.mapId2DictFaceData[facedata.id] = facedata
end

-- Original source @FacePopServer.lua, lines 627-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:RemoveFacePopDataByFaceData]
FacePopServer.RemoveFacePopDataByFaceData = function(self, facedata)
  self.mapId2DictFaceData[facedata.id] = nil
  table.removebyvalue(self.dictFaceData, facedata)
end

-- Original source @FacePopServer.lua, lines 632-640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:SetFacePopReveal]
FacePopServer.SetFacePopReveal = function(self, id, isReval, facePopFlowStage)
  local info = {bReveal = isReval, stage = facePopFlowStage}
  self.dictFaceReveal[id] = info
end

-- Original source @FacePopServer.lua, lines 642-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:GetFacePopReveal]
FacePopServer.GetFacePopReveal = function(self, id)
  if not self.dictFaceReveal[id] then
    loginfo("[FacePopServer] GetFacePopReveal of id ", id, "  result ", self.dictFaceReveal[id])
    return nil
  end
  if self.bMockReval then
    local data = simpleclone(self.dictFaceReveal[id])
    data.bReveal = false
    return data
  end
  return self.dictFaceReveal[id]
end

-- Original source @FacePopServer.lua, lines 658-670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:GetModeFacePopRevealedCount]
FacePopServer.GetModeFacePopRevealedCount = function(self, mode)
  local count = 0
  for _, facedata in pairs(self.dictFaceData) do
    local revalInfo = self:GetFacePopReveal(facedata.id)
    if revalInfo and revalInfo.bReveal == true and revalInfo.stage ~= nil and revalInfo.stage == mode then
      count = count + 1
    end
  end
  return count
end

-- Original source @FacePopServer.lua, lines 674-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:ReportFacePopReveal]
FacePopServer.ReportFacePopReveal = function(self, ids, facePopFlowStage)
  if not ids or #ids == 0 then
    return
  end

  local function CSPlayerPromptShowRes(res)
    if res.result == 0 then
      for _, id in ipairs(ids) do
        self:SetFacePopReveal(id, true, facePopFlowStage)
      end
      loginfo("[FacePopServer] ReportFacePopReveal CSPlayerPromptShowRes. success.")
    else
      if self.bDevMockPromptData then
        logerror("[FacePopServer] ReportFacePopReveal CSPlayerPromptShowRes. errorcode:", res.result, "but in dev mock mode do not reset facepop reveal.")
      end
      for _, id in ipairs(ids) do
        self:SetFacePopReveal(id, false, facePopFlowStage)
      end
      loginfo("[FacePopServer] ReportFacePopReveal CSPlayerPromptShowRes. errorcode:", res.result)
    end
  end

  local Req = pb.CSPlayerPromptShowReq:New()
  Req.prompt_ids = ids
  Req:Request(CSPlayerPromptShowRes)
  loginfo("[FacePopServer] ReportFacePopReveal facepop ids: " .. concat_int_arr(ids))
  for _, id in ipairs(ids) do
    self:SetFacePopReveal(id, true, facePopFlowStage)
  end
end

-- Original source @FacePopServer.lua, lines 708-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:ReportPromptBehaviorClient]
FacePopServer.ReportPromptBehaviorClient__L708_727 = function(self, instrument)
  local req = pb.PromptBehaviorClientFlow:New()
  req.PromptCase = concat_int_arr(instrument.Case)
  req.QuitWay = instrument.QuitWay
  req.CurPromptId = instrument.CurPrompt
  req.PromptIds = concat_int_arr(instrument.PromptIDs)
  req.PromptTimes = concat_int_arr(map(instrument.PromptTime, math.ceil))
  req.IsNotShowToday = instrument.IsNotShowToday and 1 or 0
  LogAnalysisTool.AddTglog(req)
end

-- Original source @FacePopServer.lua, lines 730-742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FacePopServer][string:ReportFacePopFlowEnter]
FacePopServer.ReportFacePopFlowEnter = function(self, flow)
  local EFacePopFlowMode = Server.FacePopServer.EFacePopFlowMode
  assert(flow == EFacePopFlowMode.MPLobby or flow == EFacePopFlowMode.SOLSafeHouse, "invalid flow: ", flow)
  local req = pb.CSClientEnterHallModeReq:New()
  req.enter_mode_id = flow
  req:Request(function(res)
    if res.result == 0 then
      loginfo("[FacePopServer] ReportFacePopFlowEnter success.")
    else
      logerror("[FacePopServer] ReportFacePopFlowEnter errorcode:", res.result)
    end
  end)
end

return FacePopServer
