-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FacePopModule.FacePopModule
-- Debug sources: @FacePopModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FacePopModule = {}

-- Original source @FacePopModule.lua, lines 14-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:Ctor]
FacePopModule.Ctor = function(self)
end

-- Original source @FacePopModule.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:OnInitModule]
FacePopModule.OnInitModule = function(self)
  FacePopEventLogic.BindEvents()
  GetOnLobbyBusinessInit():AddListener(FacePopModule._OnLobbyBusinessInitialized, self)
end

-- Original source @FacePopModule.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:_OnLobbyBusinessInitialized]
FacePopModule.OnLobbyBusinessInitialized = function(self)
  FacePopEventLogic.BindPostLobbyInitEvents()
  GetOnLobbyBusinessInit():RemoveListener(FacePopModule._OnLobbyBusinessInitialized, self)
end

-- Original source @FacePopModule.lua, lines 46-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:OnDestroyModule]
FacePopModule.OnDestroyModule = function(self)
  FacePopEventLogic.UnbindPostLobbyInitEvents()
  FacePopEventLogic.UnbindEvents()
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @FacePopModule.lua, lines 55-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:OnGameFlowChangeLeave]
FacePopModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall then
    Module.FacePop.Field._bOpeningUI = false
  end
end

-- Original source @FacePopModule.lua, lines 63-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:OnGameFlowChangeEnter]
FacePopModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHallToLobby then
    local flow = FacePopLogic.GameFlow2FacePopStage(EGameFlowStageType.Lobby)
    if flow then
      Server.FacePopServer:ReportFacePopFlowEnter(flow)
    end
  elseif gameFlowType == EGameFlowStageType.ModeHallToSafeHouse then
    local flow = FacePopLogic.GameFlow2FacePopStage(EGameFlowStageType.SafeHouse)
    if flow then
      Server.FacePopServer:ReportFacePopFlowEnter(flow)
    end
  end
end

-- Original source @FacePopModule.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:OnLoadingLogin2Frontend]
FacePopModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  FacePopLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @FacePopModule.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:OnLoadingGame2Frontend]
FacePopModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  FacePopLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @FacePopModule.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:OnLoadingFrontend2Game]
FacePopModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  FacePopLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @FacePopModule.lua, lines 116-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:_GetFilteredFaceIdsAndDetectTemplate5]
FacePopModule.GetFilteredFaceIdsAndDetectTemplate5 = function(self, curFacePopStage)
  local availableFaceIds = Server.FacePopServer:GetAllNeedShowFacePopIDs(curFacePopStage)
  local VALID_TEMPLATE_MIN = 1
  local VALID_TEMPLATE_MAX = 5
  local FULL_SCREEN_POSTER_VAL = 5
  local validFaceIds = {}
  for _, id in ipairs(availableFaceIds) do
    local faceData = Server.FacePopServer:GetFacePopDataByID(id)
    if not faceData or VALID_TEMPLATE_MIN > faceData.prompt_mod or VALID_TEMPLATE_MAX < faceData.prompt_mod then
      logwarning("[ScreenPoster][FacePopModule] 过滤非法模板 id:", id, " prompt_mod:", faceData and faceData.prompt_mod or "nil")
    elseif (IsHD() or IsConsole()) and faceData.prompt_mod == FULL_SCREEN_POSTER_VAL then
      logwarning("[ScreenPoster][FacePopModule] PC/主机端过滤模板5 id:", id)
    else
      table.insert(validFaceIds, id)
    end
  end
  availableFaceIds = validFaceIds
  local FacePopLocalStorage = require("DFM.Business.Module.FacePopModule.Logic.FacePopLocalStorage_OS")
  FacePopLocalStorage.LoadNotShowToday()
  availableFaceIds = FacePopLocalStorage.FilterNotShowTodayIds(availableFaceIds)
  local FULL_SCREEN_POSTER = 5
  local template5Id, template5Data
  for _, id in ipairs(availableFaceIds) do
    local faceData = Server.FacePopServer:GetFacePopDataByID(id)
    if faceData and faceData.prompt_mod == FULL_SCREEN_POSTER then
      template5Id = id
      template5Data = faceData
      break
    end
  end
  return availableFaceIds, template5Id, template5Data
end

-- Original source @FacePopModule.lua, lines 159-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:CheckAndShowFacePop]
FacePopModule.CheckAndShowFacePop = function(self, ...)
  local function info(...)
    loginfo("CheckAndShowFacePop", ...)
  end

  local curFacePopStage = FacePopLogic.GetCurPosterStageAndModule()
  if not curFacePopStage then
    logwarning("Invalid context with substage", curFacePopStage)
    return
  end
  if not Server.FacePopServer.isFetchDone[curFacePopStage] then
    info("current stage server data has not fetch done, stage: ", curFacePopStage)
    if not table.contains(Module.FacePop.Field._pendingFacepopStage, curFacePopStage) then
      table.insert(Module.FacePop.Field._pendingFacepopStage, curFacePopStage)
    end
    return
  end
  if not FacePopLogic.CanShowFacePop() then
    info("can not show face pop")
    return
  end
  if REGION_OVERSEAS then
    local availableFaceIds, template5Id, template5Data = self:_GetFilteredFaceIdsAndDetectTemplate5(curFacePopStage)
    loginfo("[ScreenPoster][FacePopModule] GetAllNeedShowFacePopIDsWithGameFlow nums: ", #availableFaceIds)
    for idx, faceId in ipairs(availableFaceIds) do
      local fd = Server.FacePopServer:GetFacePopDataByID(faceId)
      loginfo("[ScreenPoster][FacePopModule]  index:", idx, " id:", faceId, " prompt_mod:", fd and fd.prompt_mod or "nil")
    end
    if not availableFaceIds or #availableFaceIds == 0 then
      loginfo("[ScreenPoster][FacePopModule]过滤完之后一个也没有了")
      return
    end
    if template5Id then
      if FacePopLogic.IsExclusive(template5Data) then
        FacePopLogic.ShowFacePop({template5Id}, nil)
        loginfo("[ScreenPoster][FacePopModule]本次包含异形拍脸图-排他模式")
        return
      else
        local FULL_SCREEN_POSTER = 5
        local remainingIds = {}
        for _, id in ipairs(availableFaceIds) do
          if id ~= template5Id then
            local fd = Server.FacePopServer:GetFacePopDataByID(id)
            if not fd or fd.prompt_mod ~= FULL_SCREEN_POSTER then
              table.insert(remainingIds, id)
            end
          end
        end
        local count = FacePopConfig.maxDisplayCountPerMode
        if count < #remainingIds then
          for i = count + 1, #remainingIds do
            table.remove(remainingIds, count + 1)
          end
        end
        loginfo("[ScreenPoster][FacePopModule] 接续模式-传入剩余拍脸图, template5Id:", template5Id, "remainingCount:", #remainingIds)
        FacePopLogic.ShowFacePop({template5Id}, remainingIds)
        return
      end
    end
    local count = FacePopConfig.maxDisplayCountPerMode
    if count < #availableFaceIds then
      for i = count + 1, #availableFaceIds do
        table.remove(availableFaceIds, count + 1)
      end
    end
    FacePopLogic.ShowFacePop(availableFaceIds, nil)
    return
  end
  local availableFaceIds = Server.FacePopServer:GetAllNeedShowFacePopIDs(curFacePopStage)
  info("GetAllNeedShowFacePopIDsWithGameFlow nums: ", #availableFaceIds)
  if not availableFaceIds or #availableFaceIds == 0 then
    return
  end
  local count = FacePopConfig.maxDisplayCountPerMode
  if count < #availableFaceIds then
    for i = count + 1, #availableFaceIds do
      table.remove(availableFaceIds, count + 1)
    end
  end
  FacePopLogic.ShowFacePop(availableFaceIds)
end

-- Original source @FacePopModule.lua, lines 261-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:HasFacePop]
FacePopModule.HasFacePop = function(self)
  local curFacePopStage = FacePopLogic.GetCurPosterStageAndModule()
  if not curFacePopStage then
    logwarning("Invalid context with substage", curFacePopStage)
    return false
  end
  if not Server.FacePopServer.isFetchDone[curFacePopStage] then
    logwarning("HasFacePop current stage prompt data has not fetch done, stage: ", curFacePopStage)
    return false
  end
  if not FacePopLogic.CanShowFacePop() then
    loginfo("HasFacePop can not show face pop")
    return false
  end
  return Server.FacePopServer:HasFacePop(curFacePopStage)
end

-- Original source @FacePopModule.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:CloseMainPanel]
FacePopModule.CloseMainPanel = function(self)
  return FacePopLogic.CloseMainPanelProcess()
end

-- Original source @FacePopModule.lua, lines 287-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:DevMockPromptData]
FacePopModule.DevMockPromptData = function(self, n, ...)
  local bMock = 0 < n
  Server.FacePopServer.bDevMockPromptData = bMock
  if bMock then
    Server.FacePopServer:FetchServerData()
    Server.FacePopServer:DevMockPromptData(n, ...)
    Server.FacePopServer.dictFaceReveal = {}
    self:CheckAndShowFacePop()
  end
end

-- Original source @FacePopModule.lua, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:GetCurPosterStageAndModule]
FacePopModule.GetCurPosterStageAndModule = function(self)
  return FacePopLogic.GetCurPosterStageAndModule()
end

-- Original source @FacePopModule.lua, lines 302-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopModule][string:CheckAndShowFacePopWithPromise]
FacePopModule.CheckAndShowFacePopWithPromise = function(self)
  local Promise = require("DFM.Business.DataStruct.Common.Base.Promise")
  local p = Promise:NewIns(function()
  end, "FacePop")
  if not Module.FacePop:HasFacePop() then
    p:Resolve()
    return p
  end
  local OnceListener = require("DFM.Business.DataStruct.Common.Agent.Event.OnceListener")
  if REGION_OVERSEAS then
    local curFacePopStage = FacePopLogic.GetCurPosterStageAndModule()
    local availableFaceIds, template5Id, template5Data = self:_GetFilteredFaceIdsAndDetectTemplate5(curFacePopStage)
    local bSequentialPending = template5Id ~= nil and template5Data ~= nil and not FacePopLogic.IsExclusive(template5Data) and 1 < #availableFaceIds
    if bSequentialPending then
      loginfo("[ScreenPoster][FacePopModule]本次包含异形拍脸图-接续模式-进入接续模式")
      local listener
      listener = OnceListener.New({
        Module.FacePop.Config.evtManualClosePoster
      }, function()
        local reason = listener._eventParams and listener._eventParams[1]
        loginfo("[ScreenPoster][FacePopModule]本次包含异形拍脸图-接续模式-模板5关闭, reason:", reason)
        if reason == "_OnSpaceSkip" or reason == "_OnEscapePressed" then
          OnceListener.New({
            Module.FacePop.Config.evtManualClosePoster
          }, function()
            loginfo("[ScreenPoster][FacePopModule]本次包含异形拍脸图-接续模式-剩余关闭")
            p:Resolve()
          end)
        else
          loginfo("[ScreenPoster][FacePopModule]本次包含异形拍脸图-接续模式-非手动关闭，直接Resolve")
          p:Resolve()
        end
      end)
    else
      loginfo("[ScreenPoster][FacePopModule]本次包含异形拍脸图-非接续模式")
      OnceListener.New({
        Module.FacePop.Config.evtManualClosePoster
      }, function()
        p:Resolve()
      end)
    end
    Module.FacePop:CheckAndShowFacePop()
    return p
  end
  OnceListener.New({
    Module.FacePop.Config.evtManualClosePoster
  }, function()
    p:Resolve()
  end)
  Module.FacePop:CheckAndShowFacePop()
  return p
end

return FacePopModule
