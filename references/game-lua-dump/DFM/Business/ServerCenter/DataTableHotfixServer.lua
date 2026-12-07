-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.DataTableHotfixServer
-- Debug sources: @DataTableHotfixServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DataTableHotfixServer = {}

-- Original source @DataTableHotfixServer.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.DataTableHotfixServer][string:OnInitServer]
DataTableHotfixServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSQuestGetCsvTablesNtf", self._S2C_CSQuestGetCsvTablesNtf, self)
end

-- Original source @DataTableHotfixServer.lua, lines 29-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.DataTableHotfixServer][string:FetchServerData]
DataTableHotfixServer.FetchServerData = function(self)
end

-- Original source @DataTableHotfixServer.lua, lines 38-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.DataTableHotfixServer][string:OnLoadingLogin2Frontend]
DataTableHotfixServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  logwarning("[DataTableHotfixServer] OnLoadingLogin2Frontend ProcessLoading2Frontend")
  self:ProcessLoading2Frontend()
end

-- Original source @DataTableHotfixServer.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.DataTableHotfixServer][string:OnLoadingGame2Frontend]
DataTableHotfixServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  logwarning("[DataTableHotfixServer] OnLoadingGame2Frontend ProcessLoading2Frontend")
  self:ProcessLoading2Frontend()
end

-- Original source @DataTableHotfixServer.lua, lines 50-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.DataTableHotfixServer][string:OnLoadingFrontend2Game]
DataTableHotfixServer.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @DataTableHotfixServer.lua, lines 54-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.DataTableHotfixServer][string:ProcessLoading2Frontend]
DataTableHotfixServer.ProcessLoading2Frontend = function(self)
  local hotfixer = Facade.DataTableHotfixManager:GetEnabledDataTableHotfixer()
  if hotfixer == nil then
    return
  end
  hotfixer:ProcessBegin()
  self:_ProcessC2SReqs()
end

-- Original source @DataTableHotfixServer.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.DataTableHotfixServer][string:_ProcessC2SReqs]
DataTableHotfixServer.ProcessC2SReqs = function(self)
  self:_C2S_CSQuestGetCsvTablesReq()
  self:_C2S_CSMPGetCsvTablesReq()
end

-- Original source @DataTableHotfixServer.lua, lines 71-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.DataTableHotfixServer][string:_C2S_CSQuestGetCsvTablesReq]
DataTableHotfixServer.C2S_CSQuestGetCsvTablesReq = function(self)
  local function fCSQuestGetCsvTablesResCallback(res)
    if res == nil or res.result ~= 0 then
      return
    end
    Facade.DataTableHotfixManager:Write(res.pkg)
  end

  local req = pb.CSQuestGetCsvTablesReq:New()
  if req.tables == nil then
    req.tables = {}
  end
  local token = EDataTableHotfixToken.Quest
  req.seq = token
  local params = Facade.DataTableHotfixManager:CollectC2SParam(token)
  if params ~= nil then
    for key, value in pairs(params) do
      local hash_table = pb.CSQuestHashTable:New()
      hash_table.csv_names = value.Name
      hash_table.csv_hash = value.Hash
      table.insert(req.tables, hash_table)
    end
  end
  req:Request(fCSQuestGetCsvTablesResCallback)
end

-- Original source @DataTableHotfixServer.lua, lines 100-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.DataTableHotfixServer][string:_C2S_CSMPGetCsvTablesReq]
DataTableHotfixServer.C2S_CSMPGetCsvTablesReq = function(self)
  local function func(res)
    if res and res.result == 0 then
      Facade.DataTableHotfixManager:Write(res.pkg)
    end
  end

  local req = pb.CSMPGetCsvTablesReq:New()
  req.tables = {}
  local token = EDataTableHotfixToken.WeaponPart
  req.seq = token
  local params = Facade.DataTableHotfixManager:CollectC2SParam(token)
  for key, value in pairs(params or {}) do
    local hash_table = pb.CsvClientHashTable:New()
    hash_table.csv_names = value.Name
    hash_table.csv_hash = value.Hash
    table.insert(req.tables, hash_table)
  end
  req:Request(func)
end

-- Original source @DataTableHotfixServer.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.DataTableHotfixServer][string:_S2C_CSQuestGetCsvTablesNtf]
DataTableHotfixServer.S2C_CSQuestGetCsvTablesNtf = function(self, res)
  Facade.DataTableHotfixManager:Write(res.pkg)
end

return DataTableHotfixServer
