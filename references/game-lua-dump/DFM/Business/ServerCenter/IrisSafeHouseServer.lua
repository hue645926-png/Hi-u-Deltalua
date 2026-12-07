-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.IrisSafeHouseServer
-- Debug sources: @IrisSafeHouseServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseServer = {}

-- Original source @IrisSafeHouseServer.lua, lines 13-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.IrisSafeHouseServer][string:Ctor]
IrisSafeHouseServer.Ctor = function(self)
  loginfo("IrisSafeHouseServer:Ctor")
  self.irisStartSpot = 0
  self.bWaitEnterIrisWorld = false
  self.bInIrisWorld = false
  self.bIsInRange = false
  self.bIsInPreviewRoom = false
  self._safehouseLoc = nil
  self:ResetSafehouse3DData()
  self:ResetRangeData(true)
end

-- Original source @IrisSafeHouseServer.lua, lines 31-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.IrisSafeHouseServer][string:OnGameFlowChangeEnter]
IrisSafeHouseServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.LoginToSafeHouse or gameFlowType == EGameFlowStageType.BattleFieldToSafeHouse or gameFlowType == EGameFlowStageType.ModeHallToSafeHouse then
  end
end

-- Original source @IrisSafeHouseServer.lua, lines 40-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.IrisSafeHouseServer][string:FetchServerData]
IrisSafeHouseServer.FetchServerData = function(self)
  local function OnCSSettingGetValueByKeyRes(res)
    if res.result == 0 then
      if res.kv.value ~= "" then
        local absLoc = FVector(0, 0, 0)
        
        local bIsLocValid
        absLoc, bIsLocValid = UKismetStringLibrary.Conv_StringToVector(res.kv.value, absLoc, bIsLocValid)
        if bIsLocValid then
          self._safehouseLoc = absLoc
        else
          self._safehouseLoc = nil
        end
        loginfo("IrisSafeHouseServer:GetSafeHouseLocOnServer ", tostring(res.kv.value), " ", tostring(self._safehouseLoc.X), " ", tostring(self._safehouseLoc.Y), " ", tostring(self._safehouseLoc.Z))
      else
        loginfo("IrisSafeHouseServer:GetSafeHouseLocOnServer empty")
      end
    end
  end

  local Req = pb.CSSettingGetValueByKeyReq:New()
  Req.key = SAFEHOUSE_LOC_KEY
  Req:Request(OnCSSettingGetValueByKeyRes)
end

-- Original source @IrisSafeHouseServer.lua, lines 63-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.IrisSafeHouseServer][string:SaveSafeHouseLoc]
IrisSafeHouseServer.SaveSafeHouseLoc = function(self, absLoc)
  if absLoc == self._safehouseLoc then
    return
  end
  self._safehouseLoc = absLoc
end

-- Original source @IrisSafeHouseServer.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.IrisSafeHouseServer][string:GetSafeHouseLoc]
IrisSafeHouseServer.GetSafeHouseLoc = function(self)
  return self._safehouseLoc
end

-- Original source @IrisSafeHouseServer.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.IrisSafeHouseServer][string:SaveSafeHouseLocTest]
IrisSafeHouseServer.SaveSafeHouseLocTest = function(self, a, b, c)
  self:SaveSafeHouseLoc(FVector(a, b, c))
end

-- Original source @IrisSafeHouseServer.lua, lines 91-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.IrisSafeHouseServer][string:OnDestroyServer]
IrisSafeHouseServer.OnDestroyServer = function(self)
end

-- Original source @IrisSafeHouseServer.lua, lines 94-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.IrisSafeHouseServer][string:ReqTeamEnterWorldT]
IrisSafeHouseServer.ReqTeamEnterWorldT = function(self, teamId, rule, spawnPoint)
  local function OnCSTeamEnterWorldTRes(res)
    loginfo("OnCSTeamWorldEnterTRes: ", res.result)
  end

  local req = pb.CSTeamEnterWorldTReq:New()
  req.TeamID = teamId
  req.rule = rule
  req.spawn_point = spawnPoint
  req:Request(OnCSTeamEnterWorldTRes)
end

-- Original source @IrisSafeHouseServer.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.IrisSafeHouseServer][string:ResetSafehouse3DData]
IrisSafeHouseServer.ResetSafehouse3DData = function(self)
  self.bInSafeHouse3D = false
end

-- Original source @IrisSafeHouseServer.lua, lines 109-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.IrisSafeHouseServer][string:ResetRangeData]
IrisSafeHouseServer.ResetRangeData = function(self, bClearSceneCfg)
  self.bIsInRange = false
  self.bIsInPreviewRoom = false
  self.bRangeSOLMode = true
  if bClearSceneCfg then
    self.rangeDataCfg = nil
  end
  self.bShowDamageHUD = false
  self.bUnlimitedAmmo = true
end

return IrisSafeHouseServer
