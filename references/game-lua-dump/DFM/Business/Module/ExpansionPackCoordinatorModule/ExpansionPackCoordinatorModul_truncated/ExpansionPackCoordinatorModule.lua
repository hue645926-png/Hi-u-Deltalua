-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>
-- Debug sources: @ExpansionPackCoordinatorModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ExpansionPackCoordinatorModul_truncated = {}

-- Original source @ExpansionPackCoordinatorModule.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:Ctor]
ExpansionPackCoordinatorModul_truncated.Ctor = function(self)
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 20-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:OnInitModule]
ExpansionPackCoordinatorModul_truncated.OnInitModule = function(self)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      self:AddListeners()
    else
      self:AddListeners()
    end
  end
  self:CheckIfShouldMountAllPaks()
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:OnDestroyModule]
ExpansionPackCoordinatorModul_truncated.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:OnGameFlowChangeLeave]
ExpansionPackCoordinatorModul_truncated.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 71-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:OnLoadingLogin2Frontend]
ExpansionPackCoordinatorModul_truncated.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 87-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:AddListeners]
ExpansionPackCoordinatorModul_truncated.AddListeners = function(self)
  self:AddLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged, self._OnPackStateChanged, self)
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 92-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:CheckIfShouldMountAllPaks]
ExpansionPackCoordinatorModul_truncated.CheckIfShouldMountAllPaks = function(self)
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        if not Module.DFOnlineService:IsSupportLitePackage() then
          Module.WeGameSDK:MountAllExpansionPaks()
        end
      elseif not Module.WeGameSDK:IsSupportLitePackage() then
        Module.WeGameSDK:MountAllExpansionPaks()
      end
    else
      Module.WeGameSDK:MountAllExpansionPaks()
    end
  end
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 113-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:IsSupportLitePackage]
ExpansionPackCoordinatorModul_truncated.IsSupportLitePackage = function(self)
  local isSupport = false
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        isSupport = Module.DFOnlineService:IsSupportLitePackage()
      else
        isSupport = Module.WeGameSDK:IsSupportLitePackage()
      end
    elseif IsInEditor() and not IsHD() then
      isSupport = LiteDownloadManager:IsSupportLitePackage()
    elseif not IsInEditor() then
      isSupport = self:WizardSupportIsSupportLitePackage()
    end
  elseif IsMobile() then
    isSupport = LiteDownloadManager:IsSupportLitePackage()
  end
  return isSupport
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 133-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:IsDownloadedByMapID]
ExpansionPackCoordinatorModul_truncated.IsDownloadedByMapID = function(self, mapID)
  local isDownloaded = true
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
    elseif IsInEditor() and not IsHD() then
      local moduleName = LiteDownloadManager:GetModuleNameByMapId(tostring(mapID))
      isDownloaded = LiteDownloadManager:IsDownloadedByModuleName(moduleName)
    end
  elseif IsMobile() then
    local moduleName = LiteDownloadManager:GetModuleNameByMapId(tostring(mapID))
    isDownloaded = LiteDownloadManager:IsDownloadedByModuleName(moduleName)
  elseif IsConsole() then
    local moduleName = Module.ConsolePackage:GetModuleNameByMapId(tostring(mapID))
    isDownloaded = Module.ConsolePackage:IsDownloadedByModuleName(moduleName)
  end
  return isDownloaded
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 160-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetModuleNameByMapId]
ExpansionPackCoordinatorModul_truncated.GetModuleNameByMapId = function(self, mapID)
  local moduleName = ""
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      moduleName = Module.WeGameSDK:GetModuleNameByMapId(tostring(mapID))
    elseif IsInEditor() and not IsHD() then
      moduleName = LiteDownloadManager:GetModuleNameByMapId(tostring(mapID))
    elseif not IsInEditor() then
      moduleName = self:WizardSupportGetModuleNameByMapId(tostring(mapID))
    end
  elseif IsMobile() then
    moduleName = LiteDownloadManager:GetModuleNameByMapId(tostring(mapID))
  elseif IsConsole() then
    moduleName = Module.ConsolePackage:GetModuleNameByMapId(tostring(mapID))
  end
  return moduleName
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 178-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetQuestNameByMapId]
ExpansionPackCoordinatorModul_truncated.GetQuestNameByMapId = function(self, mapID)
  local questName = ""
  if PLATFORM_WINDOWS then
    questName = Module.WeGameSDK:GetQuestNameByMapId(mapID)
    if IsInEditor() and not IsHD() then
      questName = LiteDownloadManager:GetQuestNameByMapId(mapID)
    end
  elseif IsMobile() then
    questName = LiteDownloadManager:GetQuestNameByMapId(mapID)
  elseif IsConsole() then
    questName = Module.ConsolePackage:GetQuestNameByMapId(mapID)
  end
  return questName
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 200-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetQuestIdByMapId]
ExpansionPackCoordinatorModul_truncated.GetQuestIdByMapId = function(self, mapID)
  local questId
  if PLATFORM_WINDOWS then
    questId = Module.WeGameSDK:GetQuestIdByMapId(mapID)
    if IsInEditor() and not IsHD() then
      questId = LiteDownloadManager:GetQuestIdByMapId(mapID)
    end
  elseif IsMobile() then
    questId = LiteDownloadManager:GetQuestIdByMapId(mapID)
  elseif IsConsole() then
    questId = Module.ConsolePackage:GetQuestIdByMapId(mapID)
  end
  return questId
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 222-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:IsDownloadedByModuleName]
ExpansionPackCoordinatorModul_truncated.IsDownloadedByModuleName = function(self, moduleName)
  if string.isempty(moduleName) or moduleName == "None" then
    return true
  end
  local isDownloaded = true
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        isDownloaded = Module.DFOnlineService:IsExpansionDLCDownloadedByDLCID(Module.WeGameSDK:ConvertModuleNameToSteamDLCID(moduleName))
      else
        isDownloaded = Module.WeGameSDK:IsDownloadedByModuleName(moduleName)
      end
    elseif IsInEditor() and not IsHD() then
      isDownloaded = LiteDownloadManager:IsDownloadedByModuleName(moduleName)
    elseif not IsInEditor() then
      isDownloaded = self:WizardSupportIsDownloadedByModuleName(moduleName)
    end
  elseif IsMobile() then
    isDownloaded = LiteDownloadManager:IsDownloadedByModuleName(moduleName)
  elseif IsConsole() then
    isDownloaded = Module.ConsolePackage:IsDownloadedByModuleName(moduleName)
  end
  return isDownloaded
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 247-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetMapUHDModuleNameByBaseMapModuleName]
ExpansionPackCoordinatorModul_truncated.GetMapUHDModuleNameByBaseMapModuleName = function(self, moduleName)
  if PLATFORM_WINDOWS then
  end
  return nil
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 275-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:IsMapModuleSupportUHD]
ExpansionPackCoordinatorModul_truncated.IsMapModuleSupportUHD = function(self, moduleName)
  if string.isempty(moduleName) or moduleName == "None" then
    return false
  end
  if PLATFORM_WINDOWS then
  end
  return false
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 312-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetModuleStateByModuleName]
ExpansionPackCoordinatorModul_truncated.GetModuleStateByModuleName = function(self, moduleName)
  local moduleState = 1
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      moduleState = self:IsDownloadedByModuleName(moduleName) and 1 or 2
    elseif IsInEditor() and not IsHD() then
      moduleState = LiteDownloadManager:GetModuleStateByModuleName(moduleName)
    elseif not IsInEditor() then
      moduleState = self:IsDownloadedByModuleName(moduleName) and 1 or 2
    end
  elseif IsMobile() then
    moduleState = LiteDownloadManager:GetModuleStateByModuleName(moduleName)
  end
  return moduleState
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 328-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:IsDownloadingByModuleName]
ExpansionPackCoordinatorModul_truncated.IsDownloadingByModuleName = function(self, moduleName)
  if string.isempty(moduleName) or moduleName == "None" then
    return false
  end
  local isDownloading = false
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        isDownloading = Module.DFOnlineService:IsDownloadingByDLCID(Module.WeGameSDK:ConvertModuleNameToSteamDLCID(moduleName))
      else
        isDownloading = Module.WeGameSDK:IsDownloadingByModuleName(moduleName)
      end
    elseif IsInEditor() and not IsHD() then
      isDownloading = LiteDownloadManager:IsDownloadingByModuleName(moduleName)
    end
  elseif IsMobile() then
    isDownloading = LiteDownloadManager:IsDownloadingByModuleName(moduleName)
  elseif IsConsole() then
    isDownloading = Module.ConsolePackage:IsDownloadingByModuleName(moduleName)
  end
  return isDownloading
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 351-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:IsInitiatingInstallByModuleName]
ExpansionPackCoordinatorModul_truncated.IsInitiatingInstallByModuleName = function(self, moduleName)
  local IsInitiatingInstall = false
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        IsInitiatingInstall = Module.DFOnlineService:IsInitiatingInstallExpansionDLCByDLCID(Module.WeGameSDK:ConvertModuleNameToSteamDLCID(moduleName))
      else
      end
    elseif not IsInEditor() or not IsHD() then
    end
  elseif IsMobile() then
  elseif IsConsole() then
  end
  return IsInitiatingInstall
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 371-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:IsWaitingByModuleName]
ExpansionPackCoordinatorModul_truncated.IsWaitingByModuleName = function(self, moduleName)
  if string.isempty(moduleName) or moduleName == "None" then
    return false
  end
  local isWaiting = false
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
      else
        isWaiting = Module.WeGameSDK:IsWaitingByModuleName(moduleName)
      end
    elseif IsInEditor() and not IsHD() then
      isWaiting = LiteDownloadManager:IsWaitingByModuleName(moduleName)
    end
  elseif IsMobile() then
    isWaiting = LiteDownloadManager:IsWaitingByModuleName(moduleName)
  end
  return isWaiting
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 412-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:PauseByModuleName]
ExpansionPackCoordinatorModul_truncated.PauseByModuleName = function(self, moduleName)
  local ret = false
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        Module.DFOnlineService:DownloadExpansionDLCByDLCID(Module.WeGameSDK:ConvertModuleNameToSteamDLCID(moduleName))
      else
        ret = Module.WeGameSDK:PauseByModuleName(moduleName)
      end
    elseif IsInEditor() and not IsHD() then
      LiteDownloadManager:CancelByModuleName(moduleName)
      ret = true
    end
  elseif IsMobile() then
    LiteDownloadManager:CancelByModuleName(moduleName)
    ret = true
  elseif IsConsole() then
    Module.ConsolePackage:PauseByModuleName(moduleName)
    ret = true
  end
  return ret
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 436-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:DownloadByModuleName]
ExpansionPackCoordinatorModul_truncated.DownloadByModuleName = function(self, moduleName)
  local ret = false
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        ret = Module.DFOnlineService:DownloadExpansionDLCByDLCID(Module.WeGameSDK:ConvertModuleNameToSteamDLCID(moduleName))
      else
        ret = Module.WeGameSDK:DownloadByModuleName(moduleName)
      end
    elseif IsInEditor() and not IsHD() then
      LiteDownloadManager:DownloadByModuleName(moduleName)
      ret = true
    elseif not IsInEditor() then
      self:WizardSupportDownloadByModuleName(moduleName)
      ret = true
    end
  elseif IsMobile() then
    LiteDownloadManager:DownloadByModuleName(moduleName)
    ret = true
  elseif IsConsole() then
    Module.ConsolePackage:DownloadByModuleName(moduleName)
    ret = true
  end
  return ret
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 462-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetDownloadProgressInfoByModuleName]
ExpansionPackCoordinatorModul_truncated.GetDownloadProgressInfoByModuleName = function(self, moduleName)
  local info
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        info = Module.DFOnlineService:GetDownloadProgressInfoByDLCID(Module.WeGameSDK:ConvertModuleNameToSteamDLCID(moduleName))
      else
        info = Module.WeGameSDK:GetDownloadProgressInfoByModuleName(moduleName)
      end
    elseif IsInEditor() and not IsHD() then
      info = LiteDownloadManager:GetDownloadProgressInfoByModuleName(moduleName)
    end
  elseif IsMobile() then
    info = LiteDownloadManager:GetDownloadProgressInfoByModuleName(moduleName)
  elseif IsConsole() then
    info = Module.ConsolePackage:GetDownloadProgressInfoByModuleName(moduleName)
  end
  return info
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 482-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetNowSizeByModuleName]
ExpansionPackCoordinatorModul_truncated.GetNowSizeByModuleName = function(self, moduleName)
  local nowSize = 0
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        local info = Module.DFOnlineService:GetDownloadProgressInfoByDLCID(Module.WeGameSDK:ConvertModuleNameToSteamDLCID(moduleName))
        nowSize = info.NowSize
      else
        nowSize = Module.WeGameSDK:GetNowSizeByModuleName(moduleName)
      end
    elseif IsInEditor() and not IsHD() then
      nowSize = LiteDownloadManager:GetNowSizeByModuleName(moduleName)
    end
  elseif IsMobile() then
    nowSize = LiteDownloadManager:GetNowSizeByModuleName(moduleName)
  elseif IsConsole() then
    nowSize = Module.ConsolePackage:GetNowSizeByModuleName(moduleName)
  end
  return nowSize
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 503-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetTotalSizeByModuleName]
ExpansionPackCoordinatorModul_truncated.GetTotalSizeByModuleName = function(self, moduleName)
  local totalSize = 0
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        local info = Module.DFOnlineService:GetDownloadProgressInfoByDLCID(Module.WeGameSDK:ConvertModuleNameToSteamDLCID(moduleName))
        totalSize = info.TotalSize
      else
        totalSize = Module.WeGameSDK:GetTotalSizeByModuleName(moduleName)
      end
    elseif IsInEditor() and not IsHD() then
      totalSize = LiteDownloadManager:GetTotalSizeByModuleName(moduleName)
    end
  elseif IsMobile() then
    totalSize = LiteDownloadManager:GetTotalSizeByModuleName(moduleName)
  elseif IsConsole() then
    totalSize = Module.ConsolePackage:GetTotalSizeByModuleName(moduleName)
  end
  return totalSize
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 524-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetRemainderSizeByModuleName]
ExpansionPackCoordinatorModul_truncated.GetRemainderSizeByModuleName = function(self, moduleName)
  local remainderSize = 0
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        local info = Module.DFOnlineService:GetDownloadProgressInfoByDLCID(Module.WeGameSDK:ConvertModuleNameToSteamDLCID(moduleName))
        if 0 >= info.TotalSize then
          remainderSize = nil
        else
          remainderSize = info.Total2Sub
        end
      else
        remainderSize = Module.WeGameSDK:GetRemainderSizeByModuleName(moduleName)
      end
    elseif IsInEditor() and not IsHD() then
      remainderSize = LiteDownloadManager:GetRemainderSizeByModuleName(moduleName)
    end
  elseif IsMobile() then
    remainderSize = LiteDownloadManager:GetRemainderSizeByModuleName(moduleName)
  elseif IsConsole() then
    remainderSize = Module.ConsolePackage:GetRemainderSizeByModuleName(moduleName)
  end
  return remainderSize
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 549-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:HaveInstallingQuests]
ExpansionPackCoordinatorModul_truncated.HaveInstallingQuests = function(self)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      return Module.DFOnlineService:HaveInstallingQuests()
    else
      return Module.WeGameSDK:HaveInstallingQuests()
    end
  end
  return false
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 562-573.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetInstallingQuestsCount]
ExpansionPackCoordinatorModul_truncated.GetInstallingQuestsCount = function(self)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      return Module.DFOnlineService:GetInstallingQuestsCount()
    else
      return Module.WeGameSDK:GetInstallingQuestsCount()
    end
  end
  return 0
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 575-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetInstallingQuestPackIdByIdx]
ExpansionPackCoordinatorModul_truncated.GetInstallingQuestPackIdByIdx = function(self, index)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      return Module.DFOnlineService:GetInstallingQuestPackIdByIdx(index)
    else
      return Module.WeGameSDK:GetInstallingQuestPackIdByIdx(index)
    end
  end
  return nil
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 588-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetExpansionPackTableDataByQuestID]
ExpansionPackCoordinatorModul_truncated.GetExpansionPackTableDataByQuestID = function(self, questID)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      return Module.WeGameSDK:GetExpansionSteamDLCTableDataByQuestID(questID)
    else
      return Module.WeGameSDK:GetExpansionPackTableDataByQuestID(questID)
    end
  end
  return nil
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 601-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetDownloadConfigByModuleName]
ExpansionPackCoordinatorModul_truncated.GetDownloadConfigByModuleName = function(self, packID, bUseSteamConfig)
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        if bUseSteamConfig then
          return Module.WeGameSDK:GetExpansionSteamDLCTableDataByDLCID(packID)
        else
          return Module.WeGameSDK:GetExpansionPackTableDataByPackID(packID)
        end
      else
        return Module.WeGameSDK:GetExpansionPackTableDataByPackID(packID)
      end
    elseif IsInEditor() and not IsHD() then
      return LiteDownloadManager:GetDownloadConfigByModuleName(packID)
    end
  elseif IsMobile() then
    return LiteDownloadManager:GetDownloadConfigByModuleName(packID)
  end
  return nil
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 623-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:PauseAll]
ExpansionPackCoordinatorModul_truncated.PauseAll = function(self)
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
      else
        Module.WeGameSDK:PauseAll()
      end
    elseif IsInEditor() and not IsHD() then
      LiteDownloadManager:CancelAll()
    end
  elseif IsMobile() then
    LiteDownloadManager:CancelAll()
  elseif IsConsole() then
    Module.ConsolePackage:CancelAll()
  end
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 641-652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetExpansionPackTableDataList]
ExpansionPackCoordinatorModul_truncated.GetExpansionPackTableDataList = function(self)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      return Module.WeGameSDK:GetExpansionSteamDLCTableDataList()
    else
      return Module.WeGameSDK:GetExpansionPackTableDataList()
    end
  end
  return {}
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 654-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetExpansionPackTableDataListCnt]
ExpansionPackCoordinatorModul_truncated.GetExpansionPackTableDataListCnt = function(self)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      return Module.WeGameSDK:GetExpansionSteamDLCTableDataListCnt()
    else
      return Module.WeGameSDK:GetExpansionPackTableDataListCnt()
    end
  end
  return 0
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 667-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetPlatformExpansionPackInfoByPackID]
ExpansionPackCoordinatorModul_truncated.GetPlatformExpansionPackInfoByPackID = function(self, packID)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      return Module.DFOnlineService:GetSteamDLCInfoByDLCID(packID)
    else
      return Module.WeGameSDK:GetWeGameExpansionPackInfoByPackID(packID)
    end
  end
  return nil
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 681-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:AsyncInstallExpansionPack]
ExpansionPackCoordinatorModul_truncated.AsyncInstallExpansionPack = function(self, packID)
  if not (PLATFORM_WINDOWS and IsWeGameEnabled()) or VersionUtil.IsGameChannelSteam() then
  else
    return Module.WeGameSDK:AsyncInstallExpansionPack(packID)
  end
  return false
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 694-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:AsyncPauseInstallExpansionPack]
ExpansionPackCoordinatorModul_truncated.AsyncPauseInstallExpansionPack = function(self, packID)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      return false
    else
      return Module.WeGameSDK:AsyncPauseInstallExpansionPack(packID)
    end
  end
  return false
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 707-718.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:AsyncResumeInstallExpansionPack]
ExpansionPackCoordinatorModul_truncated.AsyncResumeInstallExpansionPack = function(self, packID)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      return false
    else
      return Module.WeGameSDK:AsyncResumeInstallExpansionPack(packID)
    end
  end
  return false
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 720-741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:MakeDownloadProgressInfoByPackInfo]
ExpansionPackCoordinatorModul_truncated.MakeDownloadProgressInfoByPackInfo = function(self, packInfo)
  local downloadInfo = {}
  downloadInfo.FormatSize = "- / -MB"
  downloadInfo.NowSize = 0
  downloadInfo.TotalSize = 0
  downloadInfo.Total2Sub = 0
  downloadInfo.PercentValue = 0.0
  downloadInfo.FormatNowSize = "-MB"
  downloadInfo.FormatTotal2SubSize = "-MB"
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      return Module.DFOnlineService:MakeDownloadProgressInfoByDLCInfo(packInfo)
    else
      return Module.WeGameSDK:MakeDownloadProgressInfoByPackInfo(packInfo)
    end
  end
  return downloadInfo
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 743-752.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:_OnPackStateChanged]
ExpansionPackCoordinatorModul_truncated.OnPackStateChanged = function(self, packId, packState)
  if packState == Module.ExpansionPackCoordinator.Config.PackState.Installed then
    LogAnalysisTool.DoSendLiteDownloadFinishedEventPC(packId, 2)
    if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      self:CheckIfAutoDownloadPacks(1)
    elseif Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
      self:CheckIfAutoDownloadPacks(2)
    end
  end
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 754-767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:_MountPackByPackId]
ExpansionPackCoordinatorModul_truncated.MountPackByPackId = function(self, packId)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      loginfo("do nothing")
    elseif not Module.WeGameSDK:IsPackMounted(packId) then
      Module.WeGameSDK:MountPakFilesByPackId(packId)
    end
  end
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 769-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:IsPackMounted]
ExpansionPackCoordinatorModul_truncated.IsPackMounted = function(self, packID)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      loginfo("do nothing")
    else
      return Module.WeGameSDK:IsPackMounted(packID)
    end
  end
  return false
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 783-830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:CheckIsMapsDownload]
ExpansionPackCoordinatorModul_truncated.CheckIsMapsDownload = function(self, mapList, bFromRoom)
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      logerror("ExpansionPackCoordinatorModule:CheckIsMapsDownload", bFromRoom)
      LogUtil.LogTable(mapList, true, 2)
      if self:IsSupportLitePackage() then
        for key, value in pairs(mapList or {}) do
          local moduleName = self:GetModuleNameByMapId(value)
          local isDownload = self:IsDownloadedByModuleName(moduleName)
          if isDownload then
            return true
          end
        end
        Module.Social:ShowNotDownloadTips(mapList[1], nil, bFromRoom)
        return false
      else
        loginfo("ExpansionPackCoordinatorModule:CheckIsMapsDownload not support litepackage")
        return true
      end
    elseif IsInEditor() and not IsHD() then
      return LiteDownloadManager:CheckIsMapsDownload(mapList, bFromRoom)
    elseif not IsInEditor() then
      logerror("ExpansionPackCoordinatorModule:CheckIsMapsDownload", bFromRoom)
      LogUtil.LogTable(mapList, true, 2)
      if self:IsSupportLitePackage() then
        for key, value in pairs(mapList or {}) do
          local moduleName = self:GetModuleNameByMapId(value)
          local isDownload = self:IsDownloadedByModuleName(moduleName)
          if isDownload then
            return true
          end
        end
        Module.Social:ShowNotDownloadTips(mapList[1], nil, bFromRoom)
        return false
      else
        loginfo("ExpansionPackCoordinatorModule:CheckIsMapsDownload not support litepackage")
        return true
      end
    end
  elseif IsMobile() then
    return LiteDownloadManager:CheckIsMapsDownload(mapList, bFromRoom)
  elseif IsConsole() then
    return Module.ConsolePackage:CheckIsMapsDownload(mapList, bFromRoom)
  end
  return true
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 832-843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetQuestNameByModuleName]
ExpansionPackCoordinatorModul_truncated.GetQuestNameByModuleName = function(self, packID)
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      return Module.WeGameSDK:GetQuestNameByModuleName(packID)
    elseif IsInEditor() and not IsHD() then
      return LiteDownloadManager:GetQuestNameByModuleName(packID)
    end
  elseif IsMobile() then
    return LiteDownloadManager:GetQuestNameByModuleName(packID)
  end
  return ""
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 845-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetWeaponPartItemResDownloaded]
ExpansionPackCoordinatorModul_truncated.GetWeaponPartItemResDownloaded = function(self)
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
      else
      end
    elseif IsInEditor() and not IsHD() then
      return LiteDownloadManager:GetWeaponPartItemResDownloaded()
    end
  elseif IsMobile() then
    return LiteDownloadManager:GetWeaponPartItemResDownloaded()
  end
  return true
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 862-876.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetDownloadCategary]
ExpansionPackCoordinatorModul_truncated.GetDownloadCategary = function(self, ItemID)
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      return Module.WeGameSDK:GetDownloadCategary(ItemID)
    elseif IsInEditor() and not IsHD() then
      return LiteDownloadManager:GetDownloadCategary(ItemID)
    elseif not IsInEditor() then
      return self:WizardSupportGetDownloadCategary(ItemID)
    end
  elseif IsMobile() then
    return LiteDownloadManager:GetDownloadCategary(ItemID)
  end
  return "None"
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 878-891.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:ShowExpansionPackDownloadPanel]
ExpansionPackCoordinatorModul_truncated.ShowExpansionPackDownloadPanel = function(self, FocusModuleName)
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if not string.isempty(FocusModuleName) then
        self:SetDownloadCenterFocusModule(FocusModuleName)
      end
      Module.SystemSetting:ShowSystemSettingMainView(Module.SystemSetting.Config.ESystemSettingHDPanel.DownloadCenter)
    elseif IsInEditor() and not IsHD() then
      Module.LitePackage:ShowMainPanel()
    end
  elseif IsMobile() then
    Module.LitePackage:ShowMainPanel()
  end
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 893-899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:SetDownloadCenterFocusModule]
ExpansionPackCoordinatorModul_truncated.SetDownloadCenterFocusModule = function(self, ModuleName)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    self._DownloadCenterFocusModule = ModuleName
  end
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 901-903.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetDownloadCenterFocusModule]
ExpansionPackCoordinatorModul_truncated.GetDownloadCenterFocusModule = function(self)
  return self._DownloadCenterFocusModule
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 906-920.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:CheckIfAutoDownloadPacks]
ExpansionPackCoordinatorModul_truncated.CheckIfAutoDownloadPacks = function(self, TriggerType)
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
      else
        Module.WeGameSDK:CheckIfAutoDownloadPacks(TriggerType)
      end
    elseif IsInEditor() and not IsHD() then
      Module.LitePackage:CheckWIFIDownloadQuests(TriggerType)
    end
  elseif IsMobile() then
    Module.LitePackage:CheckWIFIDownloadQuests(TriggerType)
  end
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 922-924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:IsMobileOrMobileEditor]
ExpansionPackCoordinatorModul_truncated.IsMobileOrMobileEditor = function(self)
  return Module.LitePackage:IsMobileOrMobileEditor()
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 933-947.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:WizardSupportExtractModuleKey]
ExpansionPackCoordinatorModul_truncated.WizardSupportExtractModuleKey = function(self, filename)
  local name = filename:match("^(.+)%.zip$")
  if not name then
    return nil
  end
  local moduleKey = name:match(".-%-([^%-]+)$")
  if not moduleKey then
    return nil
  end
  if moduleKey:find("_Full") then
    return nil
  end
  if moduleKey:match("^[%d%.]+$") then
    return nil
  end
  return moduleKey
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 949-1026.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:WizardSupportIsSupportLitePackage]
ExpansionPackCoordinatorModul_truncated.WizardSupportIsSupportLitePackage = function(self)
  if self._wizardSupportIsSupportLitePackage ~= nil then
    return self._wizardSupportIsSupportLitePackage
  end
  self._wizardSupportIsSupportLitePackage = false
  local command = string.lower(UKismetSystemLibrary.GetCommandLine())
  local isFromWizard = string.find(command, "-wizardlaunch") ~= nil
  if isFromWizard then
    local isManualQuery = string.find(command, "-wizardlaunch=1") ~= nil
    self._wizardSupportIsManualQuery = isManualQuery
    loginfo("WizardSupport:self._wizardSupportIsManualQuery:" .. tostring(self._wizardSupportIsManualQuery))
    local appVersion = VersionUtil.GetAppProductVersion()
    local mainVersionSeg = self:GetVersionPrefix(appVersion, 4)
    local cachePath = FPaths.ProjectDir() .. "../../../Cache/" .. mainVersionSeg .. "_files_cache.json"
    if not self._wizardSupportIsManualQuery then
      cachePath = FPaths.ProjectDir() .. "../DeltaForceClientWizard/Cache/" .. mainVersionSeg .. "_files_cache.json"
    end
    loginfo("WizardSupport:cachePath:" .. cachePath)
    if ULuaExtension.Ext_FileExists(cachePath) then
      self._wizardSupportFilesCache = JsonConverter.Json2Table(cachePath)
    end
    if isManualQuery then
      if self._wizardSupportFilesCache then
        for i, v in ipairs(self._wizardSupportFilesCache.files) do
          if v.packname == "主包" and (v.state == "installed" or v.state == "installed_and_cleaned") then
            self._wizardSupportIsSupportLitePackage = true
          end
        end
      end
    else
      self._wizardSupportIsSupportLitePackage = true
    end
  end
  if Server.LitePackServer ~= nil and Server.LitePackServer.bValid == true then
    Server.LitePackServer:SetSupportLitePackageOnPC(self._wizardSupportIsSupportLitePackage)
    self:_MakeSureExpansionPackCfgIsloaded()
    if self._wizardSupportFilesCache then
      local LiteDownloadDataTable = Facade.TableManager:GetTable("LitePackageDownload", true)
      if LiteDownloadDataTable then
        for k, v in pairs(LiteDownloadDataTable) do
          if self:_WizardSupportIsDownloadedByModuleName(v.ModuleKey) then
            Server.LitePackServer:AddInstalledExpansionPackQuestID(v.questID)
          elseif v.IsShow == 0 then
            Server.LitePackServer:AddNotShowAndNotDownloadedQuestID(v.questID)
          end
        end
      end
    end
  end
  loginfo("WizardSupport:self._wizardSupportIsSupportLitePackage:" .. tostring(self._wizardSupportIsSupportLitePackage))
  return self._wizardSupportIsSupportLitePackage
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 1028-1043.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:WizardSupportGetModuleNameByMapId]
ExpansionPackCoordinatorModul_truncated.WizardSupportGetModuleNameByMapId = function(self, mapID)
  loginfo("WizardSupport:WizardSupportGetModuleNameByMapId:" .. tostring(mapID))
  self:_MakeSureExpansionPackCfgIsloaded()
  if self._wizardSupportPackCfgData and self._wizardSupportPackCfgData.maps then
    loginfo("WizardSupport:WizardSupportGetModuleNameByMapId 111")
    local mapCategory = self._wizardSupportPackCfgData.maps[tostring(mapID)]
    if not string.isempty(mapCategory) then
      local mapModule = "Map" .. mapCategory .. "Only"
      loginfo("WizardSupport:mapModule:" .. mapModule)
      return mapModule
    end
  end
  loginfo("WizardSupport:WizardSupportGetModuleNameByMapId not found module by map " .. tostring(mapID))
  return ""
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 1045-1059.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:_MakeSureExpansionPackCfgIsloaded]
ExpansionPackCoordinatorModul_truncated.MakeSureExpansionPackCfgIsloaded = function(self)
  if self._wizardSupportPackCfgData == nil then
    local appVersion = VersionUtil.GetAppProductVersion()
    local mainVersionSeg = self:GetVersionPrefix(appVersion, 4)
    local cfgPath = FPaths.ProjectDir() .. "../../../Config/ExpansionPackCfg.json"
    if not self._wizardSupportIsManualQuery then
      cfgPath = FPaths.ProjectDir() .. "../DeltaForceClientWizard/Config/ExpansionPackCfg.json"
    end
    cfgPath = UBlueprintPathsLibrary.ConvertRelativePathToFull(cfgPath, "")
    loginfo("WizardSupport:cfgPath:" .. cfgPath)
    if ULuaExtension.Ext_FileExists(cfgPath) then
      self._wizardSupportPackCfgData = JsonConverter.Json2Table(cfgPath)
    end
  end
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 1061-1067.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:WizardSupportIsDownloadedByModuleName]
ExpansionPackCoordinatorModul_truncated.WizardSupportIsDownloadedByModuleName = function(self, moduleName)
  if not self:WizardSupportIsSupportLitePackage() then
    return true
  end
  return self:_WizardSupportIsDownloadedByModuleName(moduleName)
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 1069-1083.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:_WizardSupportIsDownloadedByModuleName]
ExpansionPackCoordinatorModul_truncated.WizardSupportIsDownloadedByModuleName__L1069_1083 = function(self, moduleName)
  if self._wizardSupportFilesCache then
    local lowerModuleName = string.lower(moduleName)
    for i, v in ipairs(self._wizardSupportFilesCache.files) do
      local lowerName = string.lower(v.zipfile)
      if string.find(lowerName, lowerModuleName) ~= nil then
        local isDownloaded = v.state == "installed" or v.state == "installed_and_cleaned"
        loginfo("WizardSupport:_WizardSupportIsDownloadedByModuleName:" .. tostring(moduleName) .. " isDownloaded:" .. tostring(isDownloaded))
        return isDownloaded
      end
    end
  end
  loginfo("WizardSupport:_WizardSupportIsDownloadedByModuleName:default downloaded," .. tostring(moduleName))
  return true
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 1085-1093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:WizardSupportDownloadByModuleName]
ExpansionPackCoordinatorModul_truncated.WizardSupportDownloadByModuleName = function(self, moduleName)
  loginfo("WizardSupport:WizardSupportDownloadByModuleName:" .. moduleName)
  if self._wizardSupportPackCfgData and self._wizardSupportPackCfgData.packs then
    local packName = self._wizardSupportPackCfgData.packs[tostring(moduleName)]
    if not string.isempty(packName) then
      Module.CommonTips:ShowSimpleTip("请使用DeltaForceClientWizard.exe下载 " .. packName .. ",重启游戏生效！")
    end
  end
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 1095-1130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:WizardSupportGetDownloadCategary]
ExpansionPackCoordinatorModul_truncated.WizardSupportGetDownloadCategary = function(self, iItemID)
  local ret = "None"
  if iItemID == nil then
    return ret
  end
  local tItem = ItemBase:NewIns(iItemID)
  if tItem.itemMainType == EItemType.WeaponSkin or tItem.itemMainType == EItemType.VehicleSkin then
    local pakSelectorTableAllDataTable = Facade.TableManager:GetTable("PakSelectorTable")
    if isinvalid(pakSelectorTableAllDataTable) then
      logerror("[ExpansionPackCoordinatorModule.WizardSupportGetDownloadCategary] PakSelectorTable is nil iItemID:" .. iItemID)
      return ret
    end
    local numberItemID = tonumber(iItemID)
    for _, itemPakInfo in pairs(pakSelectorTableAllDataTable) do
      local id = tonumber(itemPakInfo.Id)
      if id == numberItemID then
        local category = itemPakInfo.CategoryName
        category = string.gsub(category, "Hard", "")
        if category == "VehiclesFashion" then
          category = "VehiclesExtend"
        elseif category == "WeaponSkin" then
          category = "FashionPack"
        else
          category = category .. "Only"
        end
        loginfo("WizardSupport:WizardSupportGetDownloadCategary:" .. category)
        ret = category
        loginfo("[ExpansionPackCoordinatorModule:WizardSupportGetDownloadCategary] iItemID:" .. iItemID .. ", modulename ret:" .. ret)
        return ret
      end
    end
    logerror("[ExpansionPackCoordinatorModule.WizardSupportGetDownloadCategary] PakSelectorTable item not found:" .. iItemID)
  end
  return ret
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 1132-1141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:GetVersionPrefix]
ExpansionPackCoordinatorModul_truncated.GetVersionPrefix = function(self, version, segCount)
  local segments = {}
  for seg in string.gmatch(version, "[^%.]+") do
    table.insert(segments, seg)
    if segCount <= #segments then
      break
    end
  end
  return table.concat(segments, ".")
end

-- Original source @ExpansionPackCoordinatorModule.lua, lines 1143-1146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:IsSameVersion]
ExpansionPackCoordinatorModul_truncated.IsSameVersion = function(self, ver1, ver2, segCount)
  segCount = segCount or 4
  return self:GetVersionPrefix(ver1, segCount) == self:GetVersionPrefix(ver2, segCount)
end

return ExpansionPackCoordinatorModul_truncated
