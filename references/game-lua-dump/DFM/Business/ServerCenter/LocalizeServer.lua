-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.LocalizeServer
-- Debug sources: @LocalizeServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LocalizeServer = {}

-- Original source @LocalizeServer.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LocalizeServer][string:OnDestroyServer].<upvalue:log>
LocalizeServer.OnDestroyServer = function(...)
  loginfo("[LocalizeServer]", ...)
end

-- Original source @LocalizeServer.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LocalizeServer][string:Ctor]
LocalizeServer.Ctor = function(self)
  log("LocalizeServer:Ctor()")
end

-- Original source @LocalizeServer.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LocalizeServer][string:OnInitServer]
LocalizeServer.OnInitServer = function(self)
  log("OnInitServer()")
end

-- Original source @LocalizeServer.lua, lines 32-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LocalizeServer][string:GetCurHotPatchVersion]
LocalizeServer.GetCurHotPatchVersion = function(self)
  if DFMLocalizationManager then
    return DFMLocalizationManager:GetCurHotPatchVersion()
  end
  logerror("LocalizeServer: DFMLocalizationManager Invalid!")
  return -1
end

-- Original source @LocalizeServer.lua, lines 41-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LocalizeServer][string:GetCurLanguage]
LocalizeServer.GetCurLanguage = function(self)
  return LocalizeTool.GetCurrentCulture()
end

-- Original source @LocalizeServer.lua, lines 50-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LocalizeServer][string:FetchLocalizationPatch]
LocalizeServer.FetchLocalizationPatch = function(self, clientVersion, curHotUpdateVersion, callback, caller)
  log("SendPullUpdateReq : ClientVersion", clientVersion, "HotUpdateVersion", curHotUpdateVersion)
  clientVersion = setdefault(clientVersion, DEFAULT_CLIENT_VERSION)
  curHotUpdateVersion = setdefault(curHotUpdateVersion, DEFAULT_LOCALIZE_VERSION)

  local function fOnServerPatchRes(res)
    if IsInEditor() then
      log("fOnCSUpdateRes()")
      logtable(res)
    end
    if res.result == 0 then
      log("Fetch Success")
      local newLocalizationVersion = res.NewLocalizationVersion
      local hotpatchDataList = {}
      for _, hotpatchEntry in ipairs(res.TextList) do
        local hotpatchDataIns = ServerHotPatchData()
        hotpatchDataIns.Namespace = hotpatchEntry.TextNamespace
        hotpatchDataIns.Key = hotpatchEntry.TextKey
        hotpatchDataIns.SourceString = hotpatchEntry.SourceString
        hotpatchDataIns.Trans = hotpatchEntry.LanguageString
        table.insert(hotpatchDataList, hotpatchDataIns)
      end
      if 0 < #hotpatchDataList then
        local retVal = DFMLocalizationManager:AddServerHotPatchData(hotpatchDataList, newLocalizationVersion)
        if not retVal then
          logerror("[LocalizeServer] Save server localize patch failed!")
        else
          log("update localize patch successed!")
        end
      end
    else
      log("Fetch localize server localize patch failed!")
    end
  end

  local req = pb.CSPatchLocalizationTextGetReq:New()
  req.ClientVersion = VersionUtil.GetVersionFull() or clientVersion
  req.LocalizationVersion = self:GetCurHotPatchVersion() or curHotUpdateVersion
  req.LanguageName = self:GetCurLanguage()
  log("Client version = ", req.ClientVersion, "Cur language = ", req.LanguageName, "Version = ", req.LocalizationVersion)
  if req.LocalizationVersion == -1 or req.LanguageName == nil then
    logerror("[LocalizeServer] Get invalid localize version or DFMLocalizationManager init failed!")
    return
  end
  req:Request(fOnServerPatchRes)
end

-- Original source @LocalizeServer.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LocalizeServer][string:OnDestroyServer]
LocalizeServer.OnDestroyServer__L106_108 = function(self)
  log("OnDestroyServer()")
end

-- Original source @LocalizeServer.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LocalizeServer][string:FetchServerData]
LocalizeServer.FetchServerData = function(self)
  self:FetchLocalizationPatch()
end

return LocalizeServer
