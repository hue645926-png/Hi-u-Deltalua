-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.LogUploadServer
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LogUploadServer = {}

-- Original source =?, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:Ctor]
LogUploadServer.Ctor = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "Ctor"
  L1_1(L2_1)
end

-- Original source =?, lines 42-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:OnInitServer]
LogUploadServer.OnInitServer = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "OnInitServer"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSPlayerLogReportNtf"
  L4_1 = A0_1._PlayerLogReportNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE2_.Get
  L2_1 = _UPVALUE1_.GetWorld
  L2_1, L3_1, L4_1, L5_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = L1_1.OnUploadFinish
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = A0_1.OnSendUploadTlog
  L4_1 = A0_1
  L1_1(L2_1, L3_1, L4_1)
  L2_1 = A0_1
  L1_1 = A0_1.OnInitMemoryStatsTimer
  L1_1(L2_1)
end

-- Original source =?, lines 49-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:OnInitMemoryStatsTimer]
LogUploadServer.OnInitMemoryStatsTimer = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = FPaths
  L1_1 = L1_1.ProjectSavedDir
  L1_1 = L1_1()
  L2_1 = L1_1
  L3_1 = "MSFLAG_.txt"
  L2_1 = L2_1 .. L3_1
  L3_1 = ULuaExtension
  L3_1 = L3_1.Ext_FileExists
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = print
    L4_1 = "MemoryStats正在录制，开始计时器"
    L3_1(L4_1)
    L3_1 = ULuaExtension
    L3_1 = L3_1.Ext_LoadFileToString
    L4_1 = ""
    L5_1 = L2_1
    L3_1, L4_1 = L3_1(L4_1, L5_1)
    L5_1 = tonumber
    L6_1 = L4_1
    L5_1 = L5_1(L6_1)
    A0_1.LimitNum = L5_1
    L5_1 = _UPVALUE1_
    L6_1 = "记录MemoryStats对局数为"
    L7_1 = A0_1.LimitNum
    L6_1 = L6_1 .. L7_1
    L5_1(L6_1)
    A0_1.LastFlow = nil
    L5_1 = GetGameInstance
    L5_1 = L5_1()
    L6_1 = A0_1.timer
    if not L6_1 then
      L6_1 = Timer
      L7_1 = L6_1
      L6_1 = L6_1.NewIns
      L8_1 = 3600
      L9_1 = 1
      L6_1 = L6_1(L7_1, L8_1, L9_1)
      A0_1.timer = L6_1
      L6_1 = A0_1.timer
      L7_1 = L6_1
      L6_1 = L6_1.AddListener
      
      function L8_1()
        local L0_2, L1_2, L2_2
        L0_2 = print
        L1_2 = "计时结束，上传MemoryStat"
        L0_2(L1_2)
        L0_2 = UKismetSystemLibrary
        L0_2 = L0_2.ExecuteConsoleCommand
        L1_2 = _UPVALUE1_
        L2_2 = "MemoryStat.stop"
        L0_2(L1_2, L2_2)
        L0_2 = A0_1
        L1_2 = L0_2
        L0_2 = L0_2.RequestMemoryStatsUpload
        L0_2(L1_2)
        A0_1.LimitNum = nil
        A0_1.timer = nil
      end
      
      L9_1 = A0_1
      L6_1(L7_1, L8_1, L9_1)
      L6_1 = A0_1.timer
      L7_1 = L6_1
      L6_1 = L6_1.Start
      L6_1(L7_1)
    end
  else
    L3_1 = print
    L4_1 = "没有MemoryStats正在录制"
    L3_1(L4_1)
  end
end

-- Original source =?, lines 80-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:OnGameFlowChangeEnter]
LogUploadServer.OnGameFlowChangeEnter = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = _ENV
  L3_1 = "LogUploadServer:OnGameFlowChangeEnter"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.DFHD_LUA
  if L2_1 == 1 then
    L2_1 = _UPVALUE1_.PLATFORM_WINDOWS
    if L2_1 == 1 then
      L2_1 = _UPVALUE1_.EGameFlowStageType
      L2_1 = L2_1.Game
      if A1_1 == L2_1 then
        L2_1 = _UPVALUE1_.UMetaperfUploader
        L2_1 = L2_1.SetGameState
        L3_1 = true
        L2_1(L3_1)
        L2_1 = _UPVALUE1_.UKismetSystemLibrary
        L2_1 = L2_1.ExecuteConsoleCommand
        L3_1 = _UPVALUE1_.GetGameInstance
        L3_1 = L3_1()
        L4_1 = "ThreadCache.SetInMatch 1"
        L5_1 = nil
        L2_1(L3_1, L4_1, L5_1)
        L2_1 = _ENV
        L3_1 = "ThreadCache.SetInMatch 1"
        L2_1(L3_1)
        L2_1 = _UPVALUE1_.import
        L3_1 = "WeGameSDKManager"
        L2_1 = L2_1(L3_1)
        L3_1 = L2_1.ReportDistributeIDToPerfSight
        L3_1()
        L3_1 = _UPVALUE1_.Server
        L3_1 = L3_1.MatchServer
        L4_1 = L3_1
        L3_1 = L3_1.GetDsRoomId
        L3_1 = L3_1(L4_1)
        if L3_1 and L3_1 ~= "" then
          L4_1 = _UPVALUE1_.type
          L5_1 = L3_1
          L4_1 = L4_1(L5_1)
          if L4_1 ~= "string" then
            goto lbl_57
          end
          L4_1 = _UPVALUE1_.string
          L4_1 = L4_1.match
          L5_1 = L3_1
          L6_1 = "^%s*$"
          L4_1 = L4_1(L5_1, L6_1)
          if not L4_1 then
            goto lbl_57
          end
        end
        L4_1 = _UPVALUE1_.print
        L5_1 = "Error: Invalid DSRoomID (nil, empty, or whitespace)"
        L4_1(L5_1)
        goto lbl_88
        ::lbl_57::
        L4_1 = _UPVALUE2_.Get
        L5_1 = _UPVALUE1_.GetWorld
        L5_1, L6_1, L7_1, L8_1, L9_1 = L5_1()
        L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
        L4_1 = _UPVALUE1_.tostring
        L5_1 = L3_1
        L4_1 = L4_1(L5_1)
        L5_1 = _UPVALUE1_.tonumber
        L6_1 = L3_1
        L5_1 = L5_1(L6_1)
        if L5_1 and 0 < L5_1 then
          L6_1 = _ENV
          L7_1 = "GameGPM:ReportEventIS "
          L8_1 = L4_1
          L7_1 = L7_1 .. L8_1
          L6_1(L7_1)
          L6_1 = _UPVALUE2_.ReportEventIS
          L7_1 = 101
          L8_1 = L4_1
          L6_1(L7_1, L8_1)
        else
          L6_1 = _UPVALUE1_.print
          L7_1 = "Error: Cannot convert DSRoomID to valid positive number: "
          L8_1 = _UPVALUE1_.tostring
          L9_1 = L3_1
          L8_1 = L8_1(L9_1)
          L7_1 = L7_1 .. L8_1
          L6_1(L7_1)
        end
        ::lbl_88::
        
        function L4_1()
          local L0_2, L1_2
          L0_2 = _ENV
          L1_2 = "LogUploadServer:RequestMetaperfRecord"
          L0_2(L1_2)
          L0_2 = _UPVALUE1_.RequestMetaperfRecord
          L0_2()
        end
        
        L5_1 = _UPVALUE1_.Timer
        L5_1 = L5_1.DelayCall
        L6_1 = 15
        L7_1 = L4_1
        L5_1(L6_1, L7_1)
      end
    end
  end
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.LoginToLobby
  if A1_1 ~= L2_1 then
    L2_1 = _UPVALUE1_.EGameFlowStageType
    L2_1 = L2_1.LoginToModeHall
    if A1_1 ~= L2_1 then
      L2_1 = _UPVALUE1_.EGameFlowStageType
      L2_1 = L2_1.LoginToBattleField
      if A1_1 ~= L2_1 then
        L2_1 = _UPVALUE1_.EGameFlowStageType
        L2_1 = L2_1.LoginToSafeHouse
        if A1_1 ~= L2_1 then
          L2_1 = _UPVALUE1_.EGameFlowStageType
          L2_1 = L2_1.GameToLobby
          if A1_1 ~= L2_1 then
            L2_1 = _UPVALUE1_.EGameFlowStageType
            L2_1 = L2_1.GameToSafeHouse
            if A1_1 ~= L2_1 then
              goto lbl_144
            end
          end
        end
      end
    end
  end
  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.CSPlayerInfoGetLogReportStatusNtf
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.SendNtf
  L3_1(L4_1)
  L3_1 = _ENV
  L4_1 = "Send LogReport Request"
  L3_1(L4_1)
  L3_1 = _UPVALUE1_.DFHD_LUA
  if L3_1 == 1 then
    L3_1 = _UPVALUE1_.PLATFORM_WINDOWS
    if L3_1 == 1 then
      L3_1 = _ENV
      L4_1 = "RequestCosParamsForThreadCache"
      L3_1(L4_1)
      
      function L3_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
        if A0_2 then
          L1_2 = A0_2.result
          if L1_2 == 0 then
            L1_2 = _ENV
            L2_2 = "RequestCosParamsForThreadCache OnRes Success"
            L1_2(L2_2)
            L1_2 = _UPVALUE1_.UMetaperfUploader
            L1_2 = L1_2.SetMetaperfDownloadNtf
            L2_2 = A0_2.app_id
            L3_2 = A0_2.secret_id
            L4_2 = A0_2.secret_key
            L5_2 = A0_2.bucket_name
            L6_2 = A0_2.host_name
            L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
            L1_2 = _UPVALUE1_.UKismetSystemLibrary
            L1_2 = L1_2.ExecuteConsoleCommand
            L2_2 = _UPVALUE1_.GetGameInstance
            L2_2 = L2_2()
            L3_2 = "MetaPerfGetThreadCacheControl CPP"
            L4_2 = nil
            L1_2(L2_2, L3_2, L4_2)
          end
        end
      end
      
      L4_1 = _UPVALUE1_.pb
      L4_1 = L4_1.CSPlayerInfoGetDownloadCosParamsReq
      L5_1 = L4_1
      L4_1 = L4_1.New
      L4_1 = L4_1(L5_1)
      L6_1 = L4_1
      L5_1 = L4_1.Request
      L7_1 = L3_1
      L5_1(L6_1, L7_1)
    end
  end
  ::lbl_144::
  L2_1 = A0_1.LimitNum
  if L2_1 then
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.CheckMainFlowSOL
    L4_1 = A1_1
    L5_1 = _UPVALUE1_.EMainFlowStageType
    L5_1 = L5_1.SOL
    L2_1 = L2_1(L3_1, L4_1, L5_1)
    if L2_1 then
      L2_1 = A0_1.LastFlow
      L3_1 = _UPVALUE1_.EGameFlowStageType
      L3_1 = L3_1.Game
      if L2_1 == L3_1 then
        L2_1 = A0_1.LimitNum
        L2_1 = L2_1 - 1
        A0_1.LimitNum = L2_1
        L2_1 = A0_1.LimitNum
        if L2_1 == 0 then
          L2_1 = _ENV
          L3_1 = "对局次数满足，上传MemoryStats"
          L2_1(L3_1)
          L2_1 = _UPVALUE1_.UKismetSystemLibrary
          L2_1 = L2_1.ExecuteConsoleCommand
          L3_1 = _UPVALUE1_.GameInstance
          L4_1 = "MemoryStat.stop"
          L2_1(L3_1, L4_1)
          L3_1 = A0_1
          L2_1 = A0_1.RequestMemoryStatsUpload
          L2_1(L3_1)
          A0_1.timer = nil
          A0_1.LimitNum = nil
        end
      end
      L2_1 = _UPVALUE1_.EGameFlowStageType
      L2_1 = L2_1.SafeHouse
      A0_1.LastFlow = L2_1
    end
    L2_1 = _UPVALUE1_.EGameFlowStageType
    L2_1 = L2_1.Game
    if A1_1 == L2_1 then
      L2_1 = _UPVALUE1_.EGameFlowStageType
      L2_1 = L2_1.Game
      A0_1.LastFlow = L2_1
      L2_1 = A0_1.LimitNum
      if L2_1 == 0 then
        L2_1 = _ENV
        L3_1 = "对局次数满足，上传MemoryStats"
        L2_1(L3_1)
        L2_1 = _UPVALUE1_.UKismetSystemLibrary
        L2_1 = L2_1.ExecuteConsoleCommand
        L3_1 = _UPVALUE1_.GameInstance
        L4_1 = "MemoryStat.stop"
        L2_1(L3_1, L4_1)
        L3_1 = A0_1
        L2_1 = A0_1.RequestMemoryStatsUpload
        L2_1(L3_1)
        A0_1.timer = nil
        A0_1.LimitNum = nil
      end
    end
  end
end

-- Original source =?, lines 176-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:_PlayerLogReportNtf]
LogUploadServer.PlayerLogReportNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = _ENV
  L3_1 = "_PlayerLogReportNtf"
  L4_1 = A1_1.flag
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_
  L3_1 = "LogUploadServer:_PlayerLogReportNtf"
  L4_1 = A1_1.flag
  L2_1(L3_1, L4_1)
  L2_1 = nil
  L3_1 = _UPVALUE2_.GetPlayerCharacter
  L4_1 = _UPVALUE3_.GetWorld
  L4_1 = L4_1()
  L5_1 = 0
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = _UPVALUE3_.isvalid
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = L3_1.GetActorLocation
    L5_1 = L3_1
    L4_1 = L4_1(L5_1)
    L2_1 = L4_1
    L4_1 = _UPVALUE2_.RebaseLocalOriginOntoZero
    L5_1 = L3_1
    L6_1 = L2_1
    L4_1 = L4_1(L5_1, L6_1)
    L2_1 = L4_1
  end
  L4_1 = _UPVALUE4_
  L4_1 = L4_1()
  L5_1 = A1_1.bucket_name_app_id
  L4_1.bucket_name_app_id = L5_1
  L5_1 = A1_1.region
  L4_1.region = L5_1
  L5_1 = A1_1.secret_id
  L4_1.secret_id = L5_1
  L5_1 = A1_1.secret_key
  L4_1.secret_key = L5_1
  L5_1 = A1_1.size_limit
  L4_1.size_limit = L5_1
  L5_1 = A1_1.upload_path
  L4_1.upload_path = L5_1
  L5_1 = A1_1.session_token
  L4_1.session_token = L5_1
  L5_1 = _UPVALUE3_.isvalid
  L6_1 = L2_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L4_1.PlayerLoc = L2_1
  end
  L5_1 = _UPVALUE5_.Log
  L6_1 = A1_1.flag
  L7_1 = _UPVALUE5_.LogAndUObject
  if L6_1 == L7_1 then
    L5_1 = _UPVALUE5_.LogAndUObject
  else
    L6_1 = A1_1.flag
    L6_1 = L6_1 // 100
    L7_1 = _UPVALUE5_.MemoryStats
    if L6_1 == L7_1 then
      L5_1 = _UPVALUE5_.MemoryStats
      L6_1 = A1_1.flag
      L6_1 = L6_1 % 100
      L7_1 = _ENV
      L8_1 = "StartMSUpload:Step_1"
      L7_1(L8_1)
      L7_1 = _UPVALUE3_.UUploadToolsModuleBPTools
      L7_1 = L7_1.SetMemoryStatsFlag
      L8_1 = true
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
      return
    end
  end
  L6_1 = _UPVALUE3_.UUploadToolsModuleBPTools
  L6_1 = L6_1.UploadZippedFile
  L7_1 = L4_1
  L8_1 = L5_1
  L6_1(L7_1, L8_1)
end

-- Original source =?, lines 220-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:RequestLogUpload]
LogUploadServer.RequestLogUpload = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  if A1_1 == nil then
    A1_1 = true
  end
  L2_1 = _ENV
  L3_1 = "LogUploadServer:RequestLogUpload needShowResult:"
  L4_1 = _UPVALUE1_.tostring
  L5_1 = A1_1
  L4_1 = L4_1(L5_1)
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    if A0_2 then
      L1_2 = A0_2.result
      if L1_2 == 0 then
        L1_2 = nil
        L2_2 = _UPVALUE0_.GetPlayerCharacter
        L3_2 = _UPVALUE1_.GetWorld
        L3_2 = L3_2()
        L4_2 = 0
        L2_2 = L2_2(L3_2, L4_2)
        L3_2 = _UPVALUE1_.isvalid
        L4_2 = L2_2
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L3_2 = L2_2.GetActorLocation
          L4_2 = L2_2
          L3_2 = L3_2(L4_2)
          L1_2 = L3_2
          L3_2 = _UPVALUE0_.RebaseLocalOriginOntoZero
          L4_2 = L2_2
          L5_2 = L1_2
          L3_2 = L3_2(L4_2, L5_2)
          L1_2 = L3_2
        end
        L3_2 = _UPVALUE2_
        L3_2 = L3_2()
        L4_2 = A0_2.bucket_name_app_id
        L3_2.bucket_name_app_id = L4_2
        L4_2 = A0_2.region
        L3_2.region = L4_2
        L4_2 = A0_2.tmp_secret_id
        L3_2.secret_id = L4_2
        L4_2 = A0_2.tmp_secret_key
        L3_2.secret_key = L4_2
        L3_2.size_limit = 1073741824
        L4_2 = A0_2.upload_path
        L3_2.upload_path = L4_2
        L4_2 = A0_2.session_token
        L3_2.session_token = L4_2
        L4_2 = _UPVALUE1_.isvalid
        L5_2 = L1_2
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L3_2.PlayerLoc = L1_2
        end
        L4_2 = _UPVALUE1_.UUploadToolsModuleBPTools
        L4_2 = L4_2.UploadZippedFile
        L5_2 = L3_2
        L6_2 = _UPVALUE3_.LogAndDump
        L4_2(L5_2, L6_2)
        L4_2 = _UPVALUE4_
        if L4_2 then
          L4_2 = _UPVALUE1_.LuaGlobalEvents
          L4_2 = L4_2.evtLogUploadResult
          L5_2 = L4_2
          L4_2 = L4_2.Invoke
          L6_2 = true
          L4_2(L5_2, L6_2)
        end
        L4_2 = _UPVALUE5_
        L5_2 = "LogUploadServer:RequestLogUpload success"
        L4_2(L5_2)
    end
    else
      L1_2 = _UPVALUE4_
      if L1_2 then
        L1_2 = _UPVALUE1_.LuaGlobalEvents
        L1_2 = L1_2.evtLogUploadResult
        L2_2 = L1_2
        L1_2 = L1_2.Invoke
        L3_2 = false
        L1_2(L2_2, L3_2)
      end
      L1_2 = _UPVALUE5_
      L2_2 = "LogUploadServer:RequestLogUpload failed"
      L1_2(L2_2)
    end
  end

  L3_1 = _UPVALUE1_.pb
  L3_1 = L3_1.CSPlayerInfoUploadLogReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 273-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:RequestMetaperfRecord]
LogUploadServer.RequestMetaperfRecord = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "RequestMetaperfRecord"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_._AutoUploadWhenLagGetter
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = _UPVALUE2_.UKismetSystemLibrary
    L2_1 = L2_1.ExecuteConsoleCommand
    L3_1 = _UPVALUE2_.GetGameInstance
    L3_1 = L3_1()
    L4_1 = "MetaPerfGPUCapture START"
    L5_1 = nil
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE2_.UKismetSystemLibrary
    L2_1 = L2_1.ExecuteConsoleCommand
    L3_1 = _UPVALUE2_.GetGameInstance
    L3_1 = L3_1()
    L4_1 = "MetaPerfXPerfCapture START"
    L5_1 = nil
    L2_1(L3_1, L4_1, L5_1)
  else
    function L2_1(A0_2)
      local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
      
      if A0_2 then
        L1_2 = A0_2.result
        if L1_2 == 0 then
          L1_2 = _ENV
          L2_2 = "OnCSPlayerInfoGetDownloadCosParamsRes Suceess"
          L1_2(L2_2)
          L1_2 = A0_2.app_id
          L2_2 = A0_2.secret_id
          L3_2 = A0_2.secret_key
          L4_2 = A0_2.bucket_name
          L5_2 = A0_2.host_name
          L6_2 = _UPVALUE1_.UMetaperfUploader
          L6_2 = L6_2.SetMetaperfDownloadNtf
          L7_2 = L1_2
          L8_2 = L2_2
          L9_2 = L3_2
          L10_2 = L4_2
          L11_2 = L5_2
          L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
          L6_2 = _UPVALUE1_.UKismetSystemLibrary
          L6_2 = L6_2.ExecuteConsoleCommand
          L7_2 = _UPVALUE1_.GetGameInstance
          L7_2 = L7_2()
          L8_2 = "MetaPerfGetCOSControl LUA"
          L9_2 = nil
          L6_2(L7_2, L8_2, L9_2)
        end
      end
    end
    
    _UPVALUE2_.OnCSPlayerInfoGetDownloadCosParamsRes = L2_1
    L2_1 = _UPVALUE2_.pb
    L2_1 = L2_1.CSPlayerInfoGetDownloadCosParamsReq
    L3_1 = L2_1
    L2_1 = L2_1.New
    L2_1 = L2_1(L3_1)
    L4_1 = L2_1
    L3_1 = L2_1.Request
    L5_1 = _UPVALUE2_.OnCSPlayerInfoGetDownloadCosParamsRes
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 302-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:OnUploadMetaperf]
LogUploadServer.OnUploadMetaperf = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = _ENV
  L2_1 = "LogUploadServer:OnUploadMetaperf"
  L1_1(L2_1)
  L1_1 = _ENV
  L2_1 = "ThreadCache.SetInMatch 0"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = _UPVALUE1_.GetGameInstance
  L2_1 = L2_1()
  L3_1 = "ThreadCache.SetInMatch 0"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.string
  L1_1 = L1_1.lower
  L2_1 = _UPVALUE1_.UKismetSystemLibrary
  L2_1 = L2_1.GetCommandLine
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L2_1 = _UPVALUE1_.string
  L2_1 = L2_1.find
  L3_1 = L1_1
  L4_1 = "perfdogsession"
  L2_1 = L2_1(L3_1, L4_1)
  L2_1 = L2_1 ~= nil
  L3_1 = _UPVALUE1_.string
  L3_1 = L3_1.lower
  L4_1 = _UPVALUE1_.VersionUtil
  L4_1 = L4_1.GetUEBuildConfiguration
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L4_1()
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L4_1 = _UPVALUE1_.string
  L4_1 = L4_1.find
  L5_1 = L3_1
  L6_1 = "shipping"
  L4_1 = L4_1(L5_1, L6_1)
  L4_1 = L4_1 == nil
  L5_1 = _UPVALUE2_
  L6_1 = "OnUploadMetaperf NotShipping "
  L7_1 = _UPVALUE1_.tostring
  L8_1 = L4_1
  L7_1 = L7_1(L8_1)
  L6_1 = L6_1 .. L7_1
  L5_1(L6_1)
  L5_1 = _UPVALUE2_
  L6_1 = "OnUploadMetaperf AttachPerfDog "
  L7_1 = _UPVALUE1_.tostring
  L8_1 = L2_1
  L7_1 = L7_1(L8_1)
  L6_1 = L6_1 .. L7_1
  L5_1(L6_1)
  if L2_1 then
    L5_1 = _UPVALUE2_
    L6_1 = "In QA test mode, Need MetaperfGUI to stop capture"
    L5_1(L6_1)
  else
    L5_1 = _UPVALUE2_
    L6_1 = "Not in QA test mode, stop AUTO Capture"
    L5_1(L6_1)
    L5_1 = _UPVALUE1_.UKismetSystemLibrary
    L5_1 = L5_1.ExecuteConsoleCommand
    L6_1 = _UPVALUE1_.GetGameInstance
    L6_1 = L6_1()
    L7_1 = "MetaPerfXPerfCapture STOP"
    L8_1 = nil
    L5_1(L6_1, L7_1, L8_1)
    L5_1 = _UPVALUE1_.UKismetSystemLibrary
    L5_1 = L5_1.ExecuteConsoleCommand
    L6_1 = _UPVALUE1_.GetGameInstance
    L6_1 = L6_1()
    L7_1 = "MetaPerfGPUCapture STOP"
    L8_1 = nil
    L5_1(L6_1, L7_1, L8_1)
    L5_1 = _UPVALUE1_.UKismetSystemLibrary
    L5_1 = L5_1.ExecuteConsoleCommand
    L6_1 = _UPVALUE1_.GetGameInstance
    L6_1 = L6_1()
    L7_1 = "MetaPerfMarker STOP"
    L8_1 = nil
    L5_1(L6_1, L7_1, L8_1)
  end
  L5_1 = _UPVALUE1_.UMetaperfUploader
  L5_1 = L5_1.SetGameState
  L6_1 = false
  L5_1(L6_1)
  L5_1 = _UPVALUE1_.UMetaperfUploader
  L5_1 = L5_1.GetMetaperfJankInfo
  L5_1 = L5_1()
  L6_1 = L5_1.lag_count
  L7_1 = _ENV
  L8_1 = "RequestMetaperfUpload lag_count"
  L9_1 = L6_1
  L7_1(L8_1, L9_1)
  L7_1 = L5_1.lag_count
  if L7_1 ~= nil then
    L7_1 = L5_1.lag_count
    if L7_1 ~= 0 then
      goto lbl_110
    end
  end
  L7_1 = _ENV
  L8_1 = "[RequestMetaperfUpload] Jank Data is Empty, Do not Request"
  L7_1(L8_1)
  goto lbl_112
  ::lbl_110::
  L8_1 = A0_1
  L7_1 = A0_1.RequestMetaperfUpload
  L7_1(L8_1)
  ::lbl_112::
end

-- Original source =?, lines 336-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:RequestMetaperfUpload]
LogUploadServer.RequestMetaperfUpload = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "RequestMetaperfUpload"
  L1_1(L2_1)

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _ENV
    L2_2 = "OnCSUploadMetaperfRes"
    L1_2(L2_2)
    if A0_2 then
      L1_2 = A0_2.result
      if L1_2 == 0 then
        L1_2 = A0_2.allow
        L2_2 = _ENV
        L3_2 = "OnCSUploadMetaperfRes allowUpload:"
        L4_2 = A0_2.allow
        L2_2(L3_2, L4_2)
        if L1_2 then
          L2_2 = _UPVALUE1_
          L2_2 = L2_2()
          L3_2 = A0_2.bucket_name_app_id
          L2_2.bucket_name_app_id = L3_2
          L3_2 = A0_2.region
          L2_2.region = L3_2
          L3_2 = A0_2.tmp_secret_id
          L2_2.secret_id = L3_2
          L3_2 = A0_2.tmp_secret_key
          L2_2.secret_key = L3_2
          L2_2.size_limit = 1073741824
          L3_2 = A0_2.upload_path
          L2_2.upload_path = L3_2
          L3_2 = A0_2.session_token
          L2_2.session_token = L3_2
          L3_2 = _UPVALUE2_.UMetaperfUploader
          L3_2 = L3_2.UploadMetaperfFile
          L4_2 = L2_2
          L3_2(L4_2)
        end
      end
    end
  end

  L2_1 = _UPVALUE2_.pb
  L2_1 = L2_1.CSPlayerInfoUploadMetaPerfReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_.UMetaperfUploader
  L3_1 = L3_1.GetMetaperfJankInfo
  L3_1 = L3_1()
  L4_1 = L3_1.file_size
  L2_1.file_size = L4_1
  L4_1 = L3_1.lag_count
  L2_1.lag_count = L4_1
  L4_1 = _UPVALUE2_.Server
  L4_1 = L4_1.MatchServer
  L5_1 = L4_1
  L4_1 = L4_1.GetDsRoomId
  L4_1 = L4_1(L5_1)
  L2_1.room_id = L4_1
  L4_1 = _ENV
  L5_1 = "RequestMetaperfUpload file_size:"
  L6_1 = L2_1.file_size
  L4_1(L5_1, L6_1)
  L4_1 = _ENV
  L5_1 = "RequestMetaperfUpload lag_count:"
  L6_1 = L2_1.lag_count
  L4_1(L5_1, L6_1)
  L4_1 = _ENV
  L5_1 = "RequestMetaperfUpload room_id:"
  L6_1 = L2_1.room_id
  L4_1(L5_1, L6_1)
  L4_1 = L3_1.lag_count
  if L4_1 ~= nil then
    L4_1 = L3_1.lag_count
    if L4_1 ~= 0 then
      goto lbl_44
    end
  end
  L4_1 = _ENV
  L5_1 = "[RequestMetaperfUpload] Jank Data is Empty, Do not Request"
  L4_1(L5_1)
  do return end
  goto lbl_50
  ::lbl_44::
  L4_1 = _ENV
  L5_1 = "[RequestMetaperfUpload] Found Jank Data, Will Request For Upload"
  L4_1(L5_1)
  L5_1 = L2_1
  L4_1 = L2_1.Request
  L6_1 = L1_1
  L4_1(L5_1, L6_1)
  ::lbl_50::
end

-- Original source =?, lines 386-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:RequestMemoryStatsUpload]
LogUploadServer.RequestMemoryStatsUpload = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    if A0_2 then
      L1_2 = A0_2.result
      if L1_2 == 0 then
        L1_2 = _ENV
        L1_2 = L1_2()
        L2_2 = A0_2.bucket_name_app_id
        L1_2.bucket_name_app_id = L2_2
        L2_2 = A0_2.region
        L1_2.region = L2_2
        L2_2 = A0_2.tmp_secret_id
        L1_2.secret_id = L2_2
        L2_2 = A0_2.tmp_secret_key
        L1_2.secret_key = L2_2
        L1_2.size_limit = 1073741824
        L2_2 = A0_2.memorystat_upload_path
        if L2_2 then
          L2_2 = A0_2.memorystat_upload_path
          L1_2.upload_path = L2_2
        else
          L2_2 = A0_2.upload_path
          L1_2.upload_path = L2_2
        end
        L2_2 = A0_2.session_token
        L1_2.session_token = L2_2
        L2_2 = _UPVALUE1_.UUploadToolsModuleBPTools
        L2_2 = L2_2.UploadZippedFile
        L3_2 = L1_2
        L4_2 = _UPVALUE2_.MemoryStats
        L2_2(L3_2, L4_2)
        L2_2 = _UPVALUE3_
        L3_2 = "LogUploadServer:RequestMemoryStatsUpload success"
        L2_2(L3_2)
        L2_2 = _UPVALUE1_.UUploadToolsModuleBPTools
        L2_2 = L2_2.SetMemoryStatsFlag
        L3_2 = false
        L4_2 = 0
        L2_2(L3_2, L4_2)
    end
    else
      L1_2 = _UPVALUE3_
      L2_2 = "LogUploadServer:RequestMemoryStatsUpload failed"
      L1_2(L2_2)
      L1_2 = _UPVALUE1_.UUploadToolsModuleBPTools
      L1_2 = L1_2.SetMemoryStatsFlag
      L2_2 = false
      L3_2 = 0
      L1_2(L2_2, L3_2)
    end
  end

  L2_1 = _UPVALUE3_
  L3_1 = "StartMSUpload:Step_2"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.CSPlayerInfoUploadLogReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 423-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:OnUploadCodeUsageTrack]
LogUploadServer.OnUploadCodeUsageTrack = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = VersionUtil
  L1_1 = L1_1.IsShipping
  L1_1 = L1_1()
  L2_1 = VersionUtil
  L3_1 = L2_1
  L2_1 = L2_1.IsBuildInExper
  L2_1 = L2_1(L3_1)
  if L1_1 and not L2_1 then
    return
  end
  L3_1 = _UPVALUE1_
  L4_1 = "LogUploadServer:OnUploadCodeUsageTrack begin"
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1.RequestCodeUsageTrackerUpload
  L3_1(L4_1)
end

-- Original source =?, lines 433-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:RequestCodeUsageTrackerUpload]
LogUploadServer.RequestCodeUsageTrackerUpload = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    if A0_2 then
      L1_2 = A0_2.result
      if L1_2 == 0 then
        L1_2 = _ENV
        L1_2 = L1_2()
        L2_2 = A0_2.bucket_name_app_id
        L1_2.bucket_name_app_id = L2_2
        L2_2 = A0_2.region
        L1_2.region = L2_2
        L2_2 = A0_2.tmp_secret_id
        L1_2.secret_id = L2_2
        L2_2 = A0_2.tmp_secret_key
        L1_2.secret_key = L2_2
        L1_2.size_limit = 1073741824
        L2_2 = A0_2.upload_path
        L1_2.upload_path = L2_2
        L2_2 = A0_2.session_token
        L1_2.session_token = L2_2
        L2_2 = _UPVALUE1_
        L3_2 = "LogUploadServer:RequestCodeUsageTrackerUpload Success code_usage_upload_path="
        L4_2 = A0_2.code_usage_upload_path
        L2_2(L3_2, L4_2)
        L2_2 = A0_2.code_usage_upload_path
        if L2_2 then
          L2_2 = A0_2.code_usage_upload_path
          L1_2.upload_path = L2_2
        else
          L2_2 = A0_2.upload_path
          L1_2.upload_path = L2_2
        end
        L2_2 = _UPVALUE2_.ReportCodeUsageData
        L3_2 = L1_2
        L2_2(L3_2)
        L2_2 = _UPVALUE1_
        L3_2 = "LogUploadServer:RequestCodeUsageTrackerUpload Success upload_path="
        L4_2 = L1_2.upload_path
        L2_2(L3_2, L4_2)
    end
    else
      L1_2 = _UPVALUE1_
      L2_2 = "LogUploadServer:RequestCodeUsageTrackerUpload Faile errcode:"
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
    end
  end

  L2_1 = _UPVALUE3_.pb
  L2_1 = L2_1.CSPlayerInfoUploadLogReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 475-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:DebugLogUpload]
LogUploadServer.DebugLogUpload = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "DebugLogUpload is Empty"
  L1_1(L2_1)
end

-- Original source =?, lines 479-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LogUploadServer][string:OnDestroyServer]
LogUploadServer.OnDestroyServer = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "OnDestroyServer"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveAllNtfListenerByCaller
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.Get
  L2_1 = _UPVALUE1_.GetWorld
  L2_1, L3_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1)
  L1_1 = L1_1.OnUploadFinish
  L2_1 = L1_1
  L1_1 = L1_1.Clear
  L1_1(L2_1)
end

return LogUploadServer
