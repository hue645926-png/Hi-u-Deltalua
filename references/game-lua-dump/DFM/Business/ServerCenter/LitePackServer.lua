-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.LitePackServer
-- Debug sources: @LitePackServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LitePackServer = {}

-- Original source @LitePackServer.lua, lines 11-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LitePackServer][string:Ctor]
LitePackServer.Ctor = function(self)
  self.DownloadedQuestIDs = {}
  self.ExpansionQuestIDs = {}
  self.NotShowAndNotDownloadedQuests = {}
end

-- Original source @LitePackServer.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LitePackServer][string:FetchServerData]
LitePackServer.FetchServerData = function(self)
end

-- Original source @LitePackServer.lua, lines 29-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LitePackServer][string:OnDestroyServer]
LitePackServer.OnDestroyServer = function(self)
  self:RemoveAllLuaEvent()
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @LitePackServer.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LitePackServer][string:PrintLogInfo]
LitePackServer.PrintLogInfo = function(self, info)
  local DownloadedQuestIDsStr = table.concat(self.DownloadedQuestIDs, ",")
  logerror("LitePackServer DownloadedQuestIDsStr:" .. info .. DownloadedQuestIDsStr)
end

-- Original source @LitePackServer.lua, lines 40-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LitePackServer][string:ResetAllDownloadedQuestIDs]
LitePackServer.ResetAllDownloadedQuestIDs = function(self, QuestIDs)
  if QuestIDs == nil then
    return
  end
  if not IsMobile() and not IsPS5Family() then
    loginfo("LitePackServer:ResetAllDownloadedQuestIDs not mobile")
    return
  end
  self.DownloadedQuestIDs = {}
  for i = 1, #QuestIDs do
    table.insert(self.DownloadedQuestIDs, QuestIDs[i])
  end
  local cachAllDownloadQuestIDs = litePackageMgr:GetDownloadedQuestIDs()
  if IsPS5Family() then
    cachAllDownloadQuestIDs = Module.ConsolePackage:GetDownloadedQuestIDs()
    if cachAllDownloadQuestIDs == nil then
      cachAllDownloadQuestIDs = {}
    end
  end
  for k, v in pairs(cachAllDownloadQuestIDs) do
    if table.contains(self.DownloadedQuestIDs, v) == false then
      local bCouldReportToServer = true
      if self.blackQuestIDs ~= nil and self.blackQuestIDs[v] == true then
        bCouldReportToServer = false
      end
      if bCouldReportToServer then
        table.insert(self.DownloadedQuestIDs, v)
        loginfo("LitePackServer:ResetAllDownloadedQuestIDs table.insert(self.DownloadedQuestIDs, v)")
      else
        logerror("LitePackServer:ResetAllDownloadedQuestIDs questid is in blacklist:" .. tostring(v))
      end
    end
  end
  litePackageMgr:ResetDownloadedQuestIDs(self.DownloadedQuestIDs)
  local DownloadedQuestIDsStr = table.concat(self.DownloadedQuestIDs, ",")
  logerror("LitePackServer ResetAllDownloadedQuestIDs DownloadedQuestIDsStr:" .. DownloadedQuestIDsStr)
end

-- Original source @LitePackServer.lua, lines 84-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LitePackServer][string:SetQuestIDBlackList]
LitePackServer.SetQuestIDBlackList = function(self, blackQuestIDs)
  if blackQuestIDs == nil or #blackQuestIDs <= 0 then
    return
  end
  if self.blackQuestIDs == nil then
    self.blackQuestIDs = {}
  end
  for i = 1, #blackQuestIDs do
    self.blackQuestIDs[blackQuestIDs[i]] = true
    logerror("[LitePackServer] SetQuestIDBlackList black questid:" .. tostring(blackQuestIDs[i]))
  end
end

-- Original source @LitePackServer.lua, lines 99-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LitePackServer][string:GetAllDownloadedQuestIDs]
LitePackServer.GetAllDownloadedQuestIDs = function(self)
  if IsMobile() then
    self.DownloadedQuestIDs = {}
    local datas = litePackageMgr:GetDownloadedQuestIDs()
    for i = 1, #datas do
      table.insert(self.DownloadedQuestIDs, datas[i])
    end
  elseif IsConsole() then
    self.DownloadedQuestIDs = Module.ConsolePackage:GetDownloadedQuestIDs()
    if self.DownloadedQuestIDs == nil then
      self.DownloadedQuestIDs = self:GetAllQuestIDs()
    end
  else
    self.DownloadedQuestIDs = nil
    self.DownloadedQuestIDs = {}
    if PLATFORM_WINDOWS and self.IsSupportLitePackageOnPC == true then
      self.DownloadedQuestIDs = self:GetAllQuestIDs(true)
      table.append(self.DownloadedQuestIDs, self.ExpansionQuestIDs)
    else
      self.DownloadedQuestIDs = self:GetAllQuestIDs()
    end
  end
  local DownloadedQuestIDsStr = table.concat(self.DownloadedQuestIDs, ",")
  logerror("LitePackServer DownloadedQuestIDsStr:" .. DownloadedQuestIDsStr)
  return self.DownloadedQuestIDs
end

-- Original source @LitePackServer.lua, lines 128-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LitePackServer][string:SetSupportLitePackageOnPC]
LitePackServer.SetSupportLitePackageOnPC = function(self, enable)
  self.IsSupportLitePackageOnPC = enable
  logerror("LitePackServer IsSupportLitePackageOnPC:" .. tostring(self.IsSupportLitePackageOnPC))
end

-- Original source @LitePackServer.lua, lines 133-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LitePackServer][string:AddInstalledExpansionPackQuestID]
LitePackServer.AddInstalledExpansionPackQuestID = function(self, questID)
  local isAdded = false
  for i, v in ipairs(self.ExpansionQuestIDs) do
    if v == questID then
      isAdded = true
    end
  end
  if not isAdded then
    table.insert(self.ExpansionQuestIDs, questID)
  end
  local ExpansionQuestIDsStr = table.concat(self.ExpansionQuestIDs, ",")
  logerror("LitePackServer ExpansionQuestIDsStr:" .. ExpansionQuestIDsStr)
end

-- Original source @LitePackServer.lua, lines 149-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LitePackServer][string:GetAllQuestIDs]
LitePackServer.GetAllQuestIDs = function(self, withoutShow)
  logerror("LitePackServer:GetAllQuestIDs withoutShow:" .. tostring(withoutShow))
  local LiteDownloadDataTable = Facade.TableManager:GetTable("LitePackageDownload", true)
  local ShowDownloadQuestID = {}
  local NotShowDownloadQuestID = {}
  if LiteDownloadDataTable then
    for k, v in pairs(LiteDownloadDataTable) do
      if v.IsShow == 1 then
        table.insert(ShowDownloadQuestID, v.QuestID)
      else
        local needDownload = false
        for i, quest in ipairs(self.NotShowAndNotDownloadedQuests) do
          if quest == v.QuestID then
            needDownload = true
            break
          end
        end
        if not needDownload then
          table.insert(NotShowDownloadQuestID, v.QuestID)
        end
      end
    end
  end
  local NotShowDownloadQuestIDStr = table.concat(NotShowDownloadQuestID, ",")
  logerror("LitePackServer NotShowDownloadQuestIDStr:" .. NotShowDownloadQuestIDStr)
  local ShowDownloadQuestIDStr = table.concat(ShowDownloadQuestID, ",")
  logerror("LitePackServer ShowDownloadQuestIDStr:" .. ShowDownloadQuestIDStr)
  if withoutShow then
    return NotShowDownloadQuestID
  end
  local ids = {}
  table.append(ids, NotShowDownloadQuestID)
  table.append(ids, ShowDownloadQuestID)
  return ids
end

-- Original source @LitePackServer.lua, lines 190-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LitePackServer][string:AddNotShowAndNotDownloadedQuestID]
LitePackServer.AddNotShowAndNotDownloadedQuestID = function(self, questID)
  local isAdded = false
  for i, v in ipairs(self.NotShowAndNotDownloadedQuests) do
    if v == questID then
      isAdded = true
    end
  end
  if not isAdded then
    table.insert(self.NotShowAndNotDownloadedQuests, questID)
  end
end

return LitePackServer
