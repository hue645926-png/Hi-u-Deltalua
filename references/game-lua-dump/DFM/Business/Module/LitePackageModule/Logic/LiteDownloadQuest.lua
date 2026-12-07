-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest
-- Debug sources: @LiteDownloadQuest.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LiteDownloadQuest = {}

-- Original source @LiteDownloadQuest.lua, lines 16-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:Ctor]
LiteDownloadQuest.Ctor = function(self, liteDownloadmanager, ModuleName)
  self.BaseModule = "ShaderLibExt"
  self.liteDownloadmanager = liteDownloadmanager
  self.ModuleName = ModuleName
  self.OpenCombine = false
  self.errorCode = 0
  self.NowSize = 0
  self.TotalSize = 0
  self.NowSizeFirst = 0
  self.NowSizeNeedClear = 0
  self.PakNumToChangeTaskParam = 100
  local bIsShipping = UGameVersionUtils.IsShipping()
  self.pufferPath = gameSDKManager:GetSavedPath(bIsShipping, "Puffer")
  self.allVersionPaks = litePackageMgr:GetAllPakNames()
  self.CombinePakWithPatchPakPathAsyncQueue = {}
  self.DownloadTrigger = EDownloadTrigger.None
  self.DownloadStyle = EDownloadStyle.Manual
  self.WaitCombinePakIndex = {}
  self.needFlushPakCheckMD5 = false
  self:AddEvent()
end

-- Original source @LiteDownloadQuest.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:SetDownloadMgr]
LiteDownloadQuest.SetDownloadMgr = function(self, liteDownloadmanager)
  self.liteDownloadmanager = liteDownloadmanager
end

-- Original source @LiteDownloadQuest.lua, lines 50-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:SetQuestCombine]
LiteDownloadQuest.SetQuestCombine = function(self, bOpen)
  if PLATFORM_IOS then
    self.OpenCombineToggle = bOpen
  else
    self.OpenCombineToggle = bOpen
  end
end

-- Original source @LiteDownloadQuest.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:SetQuestPakNames]
LiteDownloadQuest.SetQuestPakNames = function(self, PakNames)
  self.PakNames = PakNames
end

-- Original source @LiteDownloadQuest.lua, lines 63-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:RevertModule]
LiteDownloadQuest.RevertModule = function(self)
  local bNotSpecial = self.liteDownloadmanager:CheckModuleNameNotRumtimeSpecial(self.ModuleName)
  if bNotSpecial then
    litePackageMgr:RegisterRuntimeMultiModule(self.ModuleName, self.PakNames, true)
    litePackageMgr:CheckModuleState(self.ModuleName)
    logerror("[LiteDownloadQuest] RevertModule check, moduleName:" .. self.ModuleName)
    if string.find(self.ModuleName, "HDRuntime") then
      for index, pakName in ipairs(self.PakNames) do
        loginfo("[LiteDownloadQuest] RevertModule self.PakNames pak:" .. pakName)
      end
    end
  else
    logerror("[LiteDownloadQuest] RevertModule not check, moduleName:" .. self.ModuleName)
  end
end

-- Original source @LiteDownloadQuest.lua, lines 81-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:MoveNext]
LiteDownloadQuest.MoveNext = function(self)
  if self.StopFlag == true then
    self:RevertModule()
    return 0
  end
  if self.nowNeedDownloadPakName ~= nil then
    local nowSize, totalSize = litePackageMgr:GetFileSize(self.nowNeedDownloadPakName)
    self.NowSizeFirst = nowSize
    self.NowSizeNeedClear = nowSize
    return 1
  end
  self:CalcQuestFilesSizeAndState()
  if self.PakNames ~= nil and 0 < #self.PakNames then
    if self.OpenCombine == true then
      if self.PakNamesToDownloadQueue ~= nil and 0 < #self.PakNamesToDownloadQueue then
        self.nowNeedDownloadPakName = self.PakNamesToDownloadQueue[1]
        local nowSize, totalSize = litePackageMgr:GetFileSize(self.nowNeedDownloadPakName)
        self.NowSizeFirst = nowSize
        self.NowSizeNeedClear = nowSize
        table.remove(self.PakNamesToDownloadQueue, 1)
        litePackageMgr:RegisterRuntimeMultiModule(self.ModuleName, {
          self.nowNeedDownloadPakName
        }, true)
        loginfo(string.format("[LiteDownloadQuest] MoveNext ModuleName:%s, nowNeedDownloadPakName:%s", self.ModuleName, self.nowNeedDownloadPakName))
        return 1
      end
      loginfo(string.format("[LiteDownloadQuest] MoveNext ModuleName:%s, #self.PakNamesToDownloadQueue:%s", self.ModuleName, tostring(#self.PakNamesToDownloadQueue)))
    else
      loginfo(string.format("[LiteDownloadQuest] MoveNext ModuleName:%s, self.downloadRet:%s", self.ModuleName, tostring(self.downloadRet)))
      if self.downloadRet then
        self:RevertModule()
        return 0
      else
        return 1
      end
    end
  else
    return 0
  end
  self:RevertModule()
  return 0
end

-- Original source @LiteDownloadQuest.lua, lines 131-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:GetPakIndexByPakName]
LiteDownloadQuest.GetPakIndexByPakName = function(self, pakName)
  if self.liteDownloadmanager ~= nil then
    local cachRet = self.liteDownloadmanager:GetToCombinePakIndexByPakName(pakName)
    if cachRet ~= nil then
      return cachRet
    end
  end
  if string.find(pakName, "%.pak$") then
    local ret = pakName:match("%-([Pp]akchunk[^]-]-optional[^]-]-)%-") or pakName:match("%-([Pp]akchunk[^]-]-)%-")
    logerror("[LiteDownloadQuest] GetPakIndexByPakName pakName:" .. pakName .. " pakIndex:" .. ret)
    return ret
  end
  return nil
end

-- Original source @LiteDownloadQuest.lua, lines 148-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:CheckNeedUseRuntimeSpecialModule]
LiteDownloadQuest.CheckNeedUseRuntimeSpecialModule = function(self, moduleName)
  local found = string.find(self.ModuleName, "Runtime") or string.find(self.ModuleName, "HDRuntime") or string.find(self.ModuleName, "Map") or string.find(self.ModuleName, "MPOnly") or string.find(self.ModuleName, "SOLOnly") or string.find(self.ModuleName, "SafeHouseOnly") or string.find(self.ModuleName, "ShaderLibExt") or string.find(self.ModuleName, "ShaderLib_SOL") or string.find(self.ModuleName, "ShaderLib_MP")
  return found
end

-- Original source @LiteDownloadQuest.lua, lines 157-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:CheckPakNames]
LiteDownloadQuest.CheckPakNames = function(self)
  if self.PakNames == nil then
    self.CombinePath = self.liteDownloadmanager:GetCombinePath()
    self.dickCombineMainfestPaks = self.liteDownloadmanager:GetAllCombineMainfestPaks()
    self.quickPatchMainfestPak = {}
    if self.dickCombineMainfestPaks ~= nil and #self.dickCombineMainfestPaks > 0 then
      for index, pakName in ipairs(self.dickCombineMainfestPaks) do
        local pakIndex = self:GetPakIndexByPakName(pakName)
        self.quickPatchMainfestPak[pakIndex] = pakName
      end
    end
    self.allCachedMainfestPaks = self.liteDownloadmanager:GetAllCombineCachedMainfestPaks()
    self.quickCachedMainfestPak = {}
    if self.allCachedMainfestPaks ~= nil and 0 < #self.allCachedMainfestPaks then
      for index, pakName in ipairs(self.allCachedMainfestPaks) do
        local pakIndex = self:GetPakIndexByPakName(pakName)
        self.quickCachedMainfestPak[pakIndex] = pakName
      end
    end
    self.OpenCombine = false
    local found = self:CheckNeedUseRuntimeSpecialModule(self.ModuleName)
    if found then
      self.PakNames = litePackageMgr:GetPakNamesByModuleName(self.ModuleName, true)
      logerror("[LiteDownloadQuest] CheckPakNames use Runtime or HDRuntime or Map")
    else
      self.PakNames = litePackageMgr:GetPakNamesByModuleName(self.ModuleName, false)
      logerror("[LiteDownloadQuest] CheckPakNames use config")
    end
    self.PakNamesToDownloadQueue = {}
    if self.PakNames ~= nil then
      local bNeedChangeTaskToTinyParams = #self.PakNames > self.PakNumToChangeTaskParam
      if bNeedChangeTaskToTinyParams then
        LiteDownloadManager:SetImmDLMaxTask(6)
        LiteDownloadManager:SetImmDLMaxDownloadsPerTask(1)
        logerror("allardwang SetImmDLMaxTask SetImmDLMaxDownloadsPerTask 6,1")
      else
        LiteDownloadManager:SetImmDLMaxTask(4)
        LiteDownloadManager:SetImmDLMaxDownloadsPerTask(3)
        logerror("allardwang SetImmDLMaxTask SetImmDLMaxDownloadsPerTask 4,3")
      end
      local bIsShipping = UGameVersionUtils.IsShipping()
      local pufferPath = gameSDKManager:GetSavedPath(bIsShipping, "Puffer")
      for index, pakName in ipairs(self.PakNames) do
        if self.OpenCombineToggle == false then
          local nowSize, totalSize = litePackageMgr:GetFileSize(pakName)
          local bisInCombined = self:CheckPakNameIsInCombined(pakName)
          if 0 < totalSize and nowSize < totalSize and bisInCombined == false then
            table.insert(self.PakNamesToDownloadQueue, pakName)
          end
        else
          local pakIndex = self:GetPakIndexByPakName(pakName)
          local oldPakName = self:GetOldVersionPakNameByPakIndex(pakIndex)
          if oldPakName == nil then
            local nowSize, totalSize = litePackageMgr:GetFileSize(pakName)
            local bisInCombined = self:CheckPakNameIsInCombined(pakName)
            if 0 < totalSize and nowSize < totalSize and bisInCombined == false then
              table.insert(self.PakNamesToDownloadQueue, pakName)
            end
            logerror("[LiteDownloadQuest] UpdatePakRecombinePaks has no oldPakName pak, pakName:" .. pakName)
          else
            local patchPakName = self.quickPatchMainfestPak[pakIndex]
            local cachedPakName = self.quickCachedMainfestPak[pakIndex]
            local bNowAddToCombineQueue = false
            if patchPakName == nil and cachedPakName == nil then
              logerror("[LiteDownloadQuest] UpdatePakRecombinePaks has no patch and cached pak, pakName:" .. pakName)
              table.insert(self.PakNamesToDownloadQueue, pakName)
            elseif patchPakName == nil and cachedPakName ~= nil then
              self.OpenCombine = true
              logerror("[LiteDownloadQuest] UpdatePakRecombinePaks has only cached pak, pakName:" .. pakName)
              local cachedPakPath = self.CombinePath .. "/cached/" .. cachedPakName
              local cachedFullPath = pufferPath .. "/" .. cachedPakPath
              local bCachedExists = ULuaExtension.Ext_FileExists(cachedFullPath)
              if bCachedExists == false then
                table.insert(self.PakNamesToDownloadQueue, cachedPakPath)
                logerror("[LiteDownloadQuest] UpdatePakRecombinePaks cached pak bCachedExists == false, cachedPakName:" .. cachedPakName)
              else
                local targetPakName = self.liteDownloadmanager:GetNowVersionPakNameByPakIndex(pakIndex)
                local targetPakPath = pufferPath .. "/" .. targetPakName
                local ret = self.liteDownloadmanager:CombineSingleFile(cachedFullPath, targetPakPath)
                logerror("[LiteDownloadQuest] UpdatePakRecombinePaks cached pak bCachedExists == false, CombineSingleFile:" .. targetPakName)
                if ret == true then
                  logerror("[LiteDownloadQuest] CheckAndCombineSpecialPaks CombineSingleFile success:" .. tostring(targetPakName))
                  self.liteDownloadmanager:AddPakToCombined(targetPakName)
                  self.liteDownloadmanager:FlushPakCombined()
                else
                end
              end
            elseif patchPakName ~= nil and cachedPakName == nil then
              self.OpenCombine = true
              logerror("[LiteDownloadQuest] UpdatePakRecombinePaks has only patch pak, pakName:" .. pakName)
              local patchPakPath = self.CombinePath .. "/patch/" .. patchPakName
              table.insert(self.PakNamesToDownloadQueue, patchPakPath)
            else
              self.OpenCombine = true
              logerror("[LitePackageModule] UpdatePakRecombinePaks has patch and cached pak, pakName:" .. pakName)
              local patchPakPath = self.CombinePath .. "/patch/" .. patchPakName
              table.insert(self.PakNamesToDownloadQueue, patchPakPath)
              local cachedPakPath = self.CombinePath .. "/cached/" .. cachedPakName
              local cachedFullPath = pufferPath .. "/" .. cachedPakPath
              local bCachedExists = ULuaExtension.Ext_FileExists(cachedFullPath)
              if bCachedExists == false then
                table.insert(self.PakNamesToDownloadQueue, cachedPakPath)
              end
            end
          end
        end
      end
      local bNotSpecial = self.liteDownloadmanager:CheckModuleNameNotRumtimeSpecial(self.ModuleName)
      if bNotSpecial == true then
        local modulestate = self.liteDownloadmanager:GetModuleStateByModuleName(self.BaseModule)
        if modulestate ~= 1 then
          local basePaks = litePackageMgr:GetPakNamesByModuleName(self.BaseModule, true)
          for index, basePakName in ipairs(basePaks) do
            table.insert(self.PakNamesToDownloadQueue, basePakName)
            if self.OpenCombine == false then
              if 0 < self.PakNames:Num() then
                self.PakNames:Insert(0, basePakName)
              end
              litePackageMgr:RegisterRuntimeMultiModule(self.ModuleName, self.PakNames, true)
            end
            loginfo("[LiteDownloadQuest] CheckPakNames add basePakName:" .. basePakName)
          end
        end
      end
    end
  end
end

-- Original source @LiteDownloadQuest.lua, lines 319-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:CheckAndSetPakToCombineQueue]
LiteDownloadQuest.CheckAndSetPakToCombineQueue = function(self, CheckCachedPakName)
  if self.WaitToCombineWhenDownload == nil then
    self.WaitToCombineWhenDownload = {}
  end
  local pakNeedCombineIndex = self:GetPakIndexByPakName(CheckCachedPakName)
  local oldVersionPak = self:GetOldVersionPakNameByPakIndex(pakNeedCombineIndex)
  if oldVersionPak ~= nil then
    local versionPakPath = self.pufferPath .. "/" .. oldVersionPak
    local bExists = ULuaExtension.Ext_FileExists(versionPakPath)
    local patchPakName = ""
    local cachedPakName = ""
    local patchPakFullPath = ""
    local cachedPakFullPath = ""
    local findQuickPatchPak = self.quickPatchMainfestPak[pakNeedCombineIndex]
    if findQuickPatchPak ~= nil then
      patchPakName = findQuickPatchPak
      patchPakFullPath = self.pufferPath .. "/" .. self.CombinePath .. "/patch/" .. patchPakName
    end
    local findQuickCachedPak = self.quickCachedMainfestPak[pakNeedCombineIndex]
    if findQuickCachedPak ~= nil then
      cachedPakName = findQuickCachedPak
      cachedPakFullPath = self.pufferPath .. "/" .. self.CombinePath .. "/cached/" .. cachedPakName
    end
    if patchPakFullPath ~= "" then
      local bPatchExists = ULuaExtension.Ext_FileExists(patchPakFullPath)
      if bPatchExists == false then
        patchAndCachedCheckd = false
      end
    end
    if cachedPakFullPath ~= "" then
      local bCachedExists = ULuaExtension.Ext_FileExists(cachedPakFullPath)
      if bCachedExists == false then
        patchAndCachedCheckd = false
      end
    end
    logerror("[LiteDownloadQuest] CheckAndSetPakToCombineQueue patchPakFullPath:" .. patchPakFullPath .. ", cachedPakFullPath:" .. cachedPakFullPath)
    if bExists == true and patchAndCachedCheckd then
      local allVersionPaks = self.liteDownloadmanager:GetAllPakNames()
      local outPakPath = ""
      local outPakName = ""
      if allVersionPaks ~= nil and 0 < #allVersionPaks then
        for k, nowVersionPakname in pairs(allVersionPaks) do
          local nowVersionPakIndex = self:GetPakIndexByPakName(nowVersionPakname)
          if pakNeedCombineIndex == nowVersionPakIndex then
            outPakPath = self.pufferPath .. "/" .. nowVersionPakname
            outPakName = nowVersionPakname
          end
        end
      end
      local combineInfo = {}
      table.insert(combineInfo, versionPakPath)
      table.insert(combineInfo, patchPakFullPath)
      table.insert(combineInfo, cachedPakFullPath)
      table.insert(combineInfo, outPakPath)
      table.insert(combineInfo, oldVersionPak)
      table.insert(combineInfo, patchPakName)
      table.insert(combineInfo, cachedPakName)
      table.insert(combineInfo, outPakName)
      local hasBeenCombineIndex = -1
      for checkIndex, hasBeenCombinePak in ipairs(self.CombinePakWithPatchPakPathAsyncQueue) do
        if hasBeenCombinePak == outPakName then
          hasBeenCombineIndex = checkIndex
        end
      end
      if hasBeenCombineIndex < 0 then
        table.insert(self.WaitToCombineWhenDownload, combineInfo)
        logerror("[LiteDownloadQuest] CheckAndSetPakToCombineQueue WaitToCombineWhenDownload add out pak:" .. outPakPath)
        table.insert(self.CombinePakWithPatchPakPathAsyncQueue, outPakName)
      end
    end
  end
end

-- Original source @LiteDownloadQuest.lua, lines 406-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:StartWaitToCombineWhenDownload]
LiteDownloadQuest.StartWaitToCombineWhenDownload = function(self)
  logerror("[LiteDownloadQuest] StartWaitToCombineWhenDownload ")
  if self.WaitToCombineWhenDownload == nil then
    return
  end
  for key, combineInfo in pairs(self.WaitToCombineWhenDownload) do
    self.liteDownloadmanager:CheckAndSetCombineInfoToQueue(combineInfo)
    local outPakPath = combineInfo[4]
    logerror("[LiteDownloadQuest] StartWaitToCombineWhenDownload CheckAndSetCombineInfoToQueue:" .. outPakPath)
  end
end

-- Original source @LiteDownloadQuest.lua, lines 420-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:CheckPakNameIsInCombined]
LiteDownloadQuest.CheckPakNameIsInCombined = function(self, PakName)
  local bisInCombined = false
  bisInCombined = self.liteDownloadmanager:CheckPakNameIsInCombined(PakName)
  return bisInCombined
end

-- Original source @LiteDownloadQuest.lua, lines 428-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:CheckPakHasOldVersionAndPatch]
LiteDownloadQuest.CheckPakHasOldVersionAndPatch = function(self, PakName)
  local pakIndex = self:GetPakIndexByPakName(PakName)
  loginfo("[LiteDownloadQuest] CheckPakHasOldVersionAndPatch pakIndex:" .. tostring(pakIndex))
  local oldPakName = self:GetOldVersionPakNameByPakIndex(pakIndex)
  local patchPakName = self:GetPatchPakNameByPakIndex(pakIndex)
  if oldPakName == nil or patchPakName == nil then
    if self.allVersionPaks ~= nil then
      local newestPakSet = {}
      for _, newestPakName in pairs(self.allVersionPaks) do
        if string.find(newestPakName, "%.pak$") then
          newestPakSet[newestPakName] = true
        end
      end
      if oldPakName ~= nil then
        local versionPakPath = self.pufferPath .. "/" .. oldPakName
        local bExists = ULuaExtension.Ext_FileExists(versionPakPath)
        if bExists and newestPakSet[oldPakName] ~= true then
          self.liteDownloadmanager:DeleteFileByPakName(oldPakName)
          loginfo("[LiteDownloadQuest] CheckPakHasOldVersionAndPatch os.remove(versionPakPath):" .. versionPakPath)
        end
      end
    end
    return nil
  end
  local counter = self.liteDownloadmanager:GetPakCombinedCount(oldPakName)
  if 2 <= counter then
    return nil
  end
  return patchPakName
end

-- Original source @LiteDownloadQuest.lua, lines 473-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:GetOldVersionPakNameByPakIndex]
LiteDownloadQuest.GetOldVersionPakNameByPakIndex = function(self, PakIndex)
  local ret
  if self.OldVersionPakNames == nil then
    self.OldVersionPakNames = self.liteDownloadmanager:GetLastVersionAllPaks()
  end
  if self.OldVersionPakNames ~= nil then
    for indexNeedCombine, pakNameNeedCombine in pairs(self.OldVersionPakNames) do
      local pakNeedCombineIndex = self:GetPakIndexByPakName(pakNameNeedCombine)
      if PakIndex == pakNeedCombineIndex then
        local versionPakPath = self.pufferPath .. "/" .. pakNameNeedCombine
        local bFileExist = ULuaExtension.Ext_FileExists(versionPakPath)
        if bFileExist then
          ret = pakNameNeedCombine
          loginfo("[LiteDownloadQuest] GetOldVersionPakNameByPakIndex pakname:" .. pakNameNeedCombine .. " bFileExist: true")
          break
        end
        loginfo("[LiteDownloadQuest] GetOldVersionPakNameByPakIndex pakname:" .. pakNameNeedCombine .. " bFileExist: false")
        break
      end
    end
  end
  return ret
end

-- Original source @LiteDownloadQuest.lua, lines 502-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:GetPatchPakNameByPakIndex]
LiteDownloadQuest.GetPatchPakNameByPakIndex = function(self, PakIndex)
  local ret
  ret = LiteDownloadManager:GetPatchPakNameByPakIndex(PakIndex)
  return ret
end

-- Original source @LiteDownloadQuest.lua, lines 510-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:GetPatchPakNameNotHasCombinePathByPakIndex]
LiteDownloadQuest.GetPatchPakNameNotHasCombinePathByPakIndex = function(self, PakIndex)
  local ret
  if self.PatchPakNames ~= nil then
    for indexNeedCombine, pakNameNeedCombine in pairs(self.PatchPakNames) do
      local pakNeedCombineIndex = self:GetPakIndexByPakName(pakNameNeedCombine)
      if PakIndex == pakNeedCombineIndex then
        loginfo("[LiteDownloadQuest] GetPatchPakNameNotHasCombinePathByPakIndex pakname:" .. pakNameNeedCombine)
        ret = pakNameNeedCombine
        break
      end
    end
  end
  return ret
end

-- Original source @LiteDownloadQuest.lua, lines 527-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:SetOldVersionPakNames]
LiteDownloadQuest.SetOldVersionPakNames = function(self, OldVersionPakNames)
  self.OldVersionPakNames = OldVersionPakNames
end

-- Original source @LiteDownloadQuest.lua, lines 531-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:SetPatchPakNames]
LiteDownloadQuest.SetPatchPakNames = function(self, PatchPakNames)
  self.PatchPakNames = PatchPakNames
end

-- Original source @LiteDownloadQuest.lua, lines 535-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:SetCombinePath]
LiteDownloadQuest.SetCombinePath = function(self, CombinePath)
  self.CombinePath = CombinePath
end

-- Original source @LiteDownloadQuest.lua, lines 539-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:CalcQuestFilesSizeAndState]
LiteDownloadQuest.CalcQuestFilesSizeAndState = function(self)
  self:CheckPakNames()
  self.NowSize = 0
  self.TotalSize = 0
  if self.PakNames ~= nil then
  end
end

-- Original source @LiteDownloadQuest.lua, lines 563-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:SetDownloadStyle]
LiteDownloadQuest.SetDownloadStyle = function(self, Style)
  self.DownloadStyle = Style
end

-- Original source @LiteDownloadQuest.lua, lines 567-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:SetDownloadTriggle]
LiteDownloadQuest.SetDownloadTriggle = function(self, Triggle)
  self.DownloadTrigger = Triggle
end

-- Original source @LiteDownloadQuest.lua, lines 571-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:SetDownloadProgress]
LiteDownloadQuest.SetDownloadProgress = function(self, moduleName, nowSize, totalSize)
  self:CalcQuestFilesSizeAndState()
end

-- Original source @LiteDownloadQuest.lua, lines 581-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:SetDownloadResult]
LiteDownloadQuest.SetDownloadResult = function(self, moduleName, bSuccess, errorCode)
  local info = string.format("[LiteDownloadQuest] SetDownloadResult DownloadPakName:%s, moduleName:%s, bSuccess:%s, errorCode:%s", self.nowNeedDownloadPakName, moduleName, bSuccess, errorCode)
  logerror(info)
  if self.nowNeedDownloadPakName ~= nil then
    local nowSize, totalSize = litePackageMgr:GetFileSize(self.nowNeedDownloadPakName)
    self.NowSizeFirst = nowSize
    self.NowSizeNeedClear = nowSize
  end
  self.errorCode = errorCode
  if self.OpenCombine == false then
    self.downloadRet = true
    if bSuccess then
      self.nowNeedDownloadPakName = nil
    end
    self:BeginCheckAllPaksMD5()
  elseif bSuccess then
    local patchAndCachedCheckd = true
    if self.OpenCombine == true and self.nowNeedDownloadPakName ~= nil and self.CombinePath ~= nil then
      local found = string.find(self.nowNeedDownloadPakName, self.CombinePath)
      if found then
        local pakNeedCombineIndex = self:GetPakIndexByPakName(self.nowNeedDownloadPakName)
        local oldVersionPak = self:GetOldVersionPakNameByPakIndex(pakNeedCombineIndex)
        if oldVersionPak ~= nil then
          local versionPakPath = self.pufferPath .. "/" .. oldVersionPak
          local bExists = ULuaExtension.Ext_FileExists(versionPakPath)
          local patchPakName = ""
          local cachedPakName = ""
          local patchPakFullPath = ""
          local cachedPakFullPath = ""
          local findQuickPatchPak = self.quickPatchMainfestPak[pakNeedCombineIndex]
          if findQuickPatchPak ~= nil then
            patchPakName = findQuickPatchPak
            patchPakFullPath = self.pufferPath .. "/" .. self.CombinePath .. "/patch/" .. patchPakName
          end
          local findQuickCachedPak = self.quickCachedMainfestPak[pakNeedCombineIndex]
          if findQuickCachedPak ~= nil then
            cachedPakName = findQuickCachedPak
            cachedPakFullPath = self.pufferPath .. "/" .. self.CombinePath .. "/cached/" .. cachedPakName
          end
          if patchPakFullPath ~= "" then
            local bPatchExists = ULuaExtension.Ext_FileExists(patchPakFullPath)
            if bPatchExists == false then
              patchAndCachedCheckd = false
            end
          end
          if cachedPakFullPath ~= "" then
            local bCachedExists = ULuaExtension.Ext_FileExists(cachedPakFullPath)
            if bCachedExists == false then
              patchAndCachedCheckd = false
            end
          end
          logerror("[LiteDownloadQuest] CombinePakWithPatchPakPathAsync patchPakFullPath:" .. patchPakFullPath .. ", cachedPakFullPath:" .. cachedPakFullPath)
          if bExists == true and patchAndCachedCheckd then
            local allVersionPaks = self.liteDownloadmanager:GetAllPakNames()
            local outPakPath = ""
            local outPakName = ""
            if allVersionPaks ~= nil and 0 < #allVersionPaks then
              for k, nowVersionPakname in pairs(allVersionPaks) do
                local nowVersionPakIndex = self:GetPakIndexByPakName(nowVersionPakname)
                if pakNeedCombineIndex == nowVersionPakIndex then
                  outPakPath = self.pufferPath .. "/" .. nowVersionPakname
                  outPakName = nowVersionPakname
                end
              end
            end
            local combineInfo = {}
            table.insert(combineInfo, versionPakPath)
            table.insert(combineInfo, patchPakFullPath)
            table.insert(combineInfo, cachedPakFullPath)
            table.insert(combineInfo, outPakPath)
            table.insert(combineInfo, oldVersionPak)
            table.insert(combineInfo, patchPakName)
            table.insert(combineInfo, cachedPakName)
            table.insert(combineInfo, outPakName)
            local hasBeenCombineIndex = -1
            for checkIndex, hasBeenCombinePak in ipairs(self.CombinePakWithPatchPakPathAsyncQueue) do
              if hasBeenCombinePak == outPakName then
                hasBeenCombineIndex = checkIndex
              end
            end
            if hasBeenCombineIndex < 0 then
              self.liteDownloadmanager:CheckAndSetCombineInfoToQueue(combineInfo)
              logerror("[LiteDownloadQuest] CombinePakWithPatchPakPathAsync outPakPath:" .. outPakPath)
              table.insert(self.CombinePakWithPatchPakPathAsyncQueue, outPakName)
              self.NowBeginCombine = true
            end
          end
        else
          self:CheckCombineSpecial(pakNeedCombineIndex)
        end
      end
    end
    self.nowNeedDownloadPakName = nil
    if patchAndCachedCheckd == true then
      self:CheckQuestShouldBeFinish()
    end
  end
end

-- Original source @LiteDownloadQuest.lua, lines 707-824.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:CheckCombineSpecial]
LiteDownloadQuest.CheckCombineSpecial = function(self, pakIndex)
  if pakIndex == nil then
    logerror("[LiteDownloadQuest] CheckCombineSpecial pakIndex == nil, ignore")
    return
  end
  local oldPakName = self.liteDownloadmanager:GetLastVersionPakByPakIndex(pakIndex)
  if oldPakName ~= nil then
    logerror("[LiteDownloadQuest] CheckCombineSpecial has oldPakName ignore:" .. oldPakName)
    return
  end
  local patchPakName = self.quickPatchMainfestPak[pakIndex]
  local cachedPakName = self.quickCachedMainfestPak[pakIndex]
  if patchPakName ~= nil and cachedPakName ~= nil then
    logerror("[LiteDownloadQuest] CheckCombineSpecial [no old check] add patch+move.pak, patchPakName and cachedPakName:" .. patchPakName .. ", " .. cachedPakName)
    local patchPakFullPath = self.pufferPath .. "/" .. self.CombinePath .. "/patch/" .. patchPakName
    local cachedPakFullPath = self.pufferPath .. "/" .. self.CombinePath .. "/cached/" .. cachedPakName
    logerror("[LiteDownloadQuest] CheckCombineSpecial [no old check] add patch+move.pak, patchPakFullPath and cachedPakFullPath:" .. patchPakFullPath .. ", " .. cachedPakFullPath)
    local bPatchExists = ULuaExtension.Ext_FileExists(patchPakFullPath)
    local bCachedExists = ULuaExtension.Ext_FileExists(cachedPakFullPath)
    loginfo("[LiteDownloadQuest] CheckCombineSpecial [no old check] add patch+move.pak bPatchExists:" .. tostring(bPatchExists))
    loginfo("[LiteDownloadQuest] CheckCombineSpecial [no old check] add patch+move.pak bCachedExists:" .. tostring(bCachedExists))
    if bPatchExists == true and bCachedExists == true then
      local outPakName = self.liteDownloadmanager:GetNowVersionPakNameByPakIndex(pakIndex)
      local outPakPath = self.pufferPath .. "/" .. outPakName
      loginfo("[LiteDownloadQuest] CheckCombineSpecial [no old check] add patch+move.pak outPakPath:" .. outPakPath)
      local combineInfo = {}
      table.insert(combineInfo, "")
      table.insert(combineInfo, patchPakFullPath)
      table.insert(combineInfo, cachedPakFullPath)
      table.insert(combineInfo, outPakPath)
      table.insert(combineInfo, "")
      table.insert(combineInfo, patchPakName)
      table.insert(combineInfo, cachedPakName)
      table.insert(combineInfo, outPakName)
      local hasBeenCombineIndex = -1
      for checkIndex, hasBeenCombinePak in ipairs(self.CombinePakWithPatchPakPathAsyncQueue) do
        if hasBeenCombinePak == outPakName then
          hasBeenCombineIndex = checkIndex
        end
      end
      if hasBeenCombineIndex < 0 then
        self.liteDownloadmanager:CheckAndSetCombineInfoToQueue(combineInfo)
        logerror("[LiteDownloadQuest] [LiteDownloadQuest] CheckCombineSpecial [no old check] outPakPath:" .. outPakPath)
        table.insert(self.CombinePakWithPatchPakPathAsyncQueue, outPakName)
        self.NowBeginCombine = true
      end
    end
  elseif patchPakName ~= nil and cachedPakName == nil then
    local patchPakFullPath = self.pufferPath .. "/" .. self.CombinePath .. "/patch/" .. patchPakName
    local bPatchExists = ULuaExtension.Ext_FileExists(patchPakFullPath)
    if bPatchExists then
      local localMD5 = ULuaExtension.CalcFileMD5(patchPakFullPath)
      local patchMd5 = self.liteDownloadmanager:GetPathPakCorrectlyMD5(patchPakName)
      if localMD5 == patchMd5 then
        logerror("[LiteDownloadQuest] CheckCombineSpecial [no old check] patch == new, localMD5 == patchMd5")
        local targetPakName = self.liteDownloadmanager:GetNowVersionPakNameByPakIndex(pakIndex)
        local targetPakPath = self.pufferPath .. "/" .. targetPakName
        local ret = self.liteDownloadmanager:CombineSingleFile(patchPakFullPath, targetPakPath)
        if ret == true then
          logerror("[LiteDownloadQuest] CheckAndCombineSpecialPaks CombineSingleFile success:" .. tostring(targetPakName))
          self.liteDownloadmanager:AddPakToCombined(targetPakName)
          self.liteDownloadmanager:FlushPakCombined()
        else
        end
      else
        if localMD5 == nil then
          localMD5 = ""
        end
        logerror("[LiteDownloadQuest] CheckCombineSpecial [no old check] patch == new , patchMd5:" .. tostring(patchMd5) .. ", localMD5:" .. tostring(localMD5))
      end
    end
  elseif patchPakName == nil and cachedPakName ~= nil then
    local cachedPakFullPath = self.pufferPath .. "/" .. self.CombinePath .. "/cached/" .. cachedPakName
    local bCachedExists = ULuaExtension.Ext_FileExists(cachedPakFullPath)
    if bCachedExists then
      local localMD5 = ULuaExtension.CalcFileMD5(cachedPakFullPath)
      local cachedMd5 = self.liteDownloadmanager:GetCachedPakCorrectlyMD5(patchPakName)
      if localMD5 == cachedMd5 then
        logerror("[LiteDownloadQuest] CheckCombineSpecial [no old check] cached == new, localMD5 == patchMd5")
        local targetPakName = self.liteDownloadmanager:GetNowVersionPakNameByPakIndex(pakIndex)
        local targetPakPath = self.pufferPath .. "/" .. targetPakName
        local ret = self.liteDownloadmanager:CombineSingleFile(cachedPakFullPath, targetPakPath)
        if ret == true then
          logerror("[LiteDownloadQuest] CheckCombineSpecial CombineSingleFile success:" .. tostring(targetPakName))
          self.liteDownloadmanager:AddPakToCombined(targetPakName)
          self.liteDownloadmanager:FlushPakCombined()
        else
        end
      else
        if localMD5 == nil then
          localMD5 = ""
        end
        logerror("[LiteDownloadQuest] CheckCombineSpecial [no old check] cached == new , cachedMd5:" .. tostring(cachedMd5) .. ", localMD5:" .. tostring(localMD5))
      end
    end
  end
end

-- Original source @LiteDownloadQuest.lua, lines 829-839.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:GetFixedNowSize]
LiteDownloadQuest.GetFixedNowSize = function(self)
  if self.OpenCombine == true then
    local ret = self.NowSize - self.NowSizeFirst + self.NowSizeNeedClear
    if ret >= self.TotalSize then
      self:CalcQuestFilesSizeAndState()
    end
    return ret
  else
    return self.NowSize
  end
end

-- Original source @LiteDownloadQuest.lua, lines 841-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:GetFiexdDownloadedRet]
LiteDownloadQuest.GetFiexdDownloadedRet = function(self)
  self:CalcQuestFilesSizeAndState()
  if self.NowSize >= self.TotalSize then
    return true
  else
    return false
  end
end

-- Original source @LiteDownloadQuest.lua, lines 850-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:CheckQuestAllPakReady]
LiteDownloadQuest.CheckQuestAllPakReady = function(self)
  local ret = true
  if self.nowCombineOutPak ~= nil or self.CombinePakWithPatchPakPathAsyncQueue ~= nil and #self.CombinePakWithPatchPakPathAsyncQueue > 0 then
    ret = false
  end
  if self.nowNeedDownloadPakName ~= nil or self.PakNamesToDownloadQueue ~= nil and 0 < #self.PakNamesToDownloadQueue then
    ret = false
  end
  local isAllFileReady = self:CalcIsAllFileReady()
  if isAllFileReady == false then
    ret = false
  end
  loginfo("[LiteDownloadQuest] CheckQuestAllPakReady ret:" .. tostring(ret))
  return ret
end

-- Original source @LiteDownloadQuest.lua, lines 869-871.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:ClearStopFlag]
LiteDownloadQuest.ClearStopFlag = function(self)
  self.StopFlag = false
end

-- Original source @LiteDownloadQuest.lua, lines 873-883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:SetStop]
LiteDownloadQuest.SetStop = function(self)
  if self.nowNeedDownloadPakName ~= nil then
    local nowSize, totalSize = litePackageMgr:GetFileSize(self.nowNeedDownloadPakName)
    self.NowSizeFirst = nowSize
    self.NowSizeNeedClear = nowSize
  end
  self.StopFlag = true
  self:RevertModule()
end

-- Original source @LiteDownloadQuest.lua, lines 885-923.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:BeginCheckAllPaksMD5]
LiteDownloadQuest.BeginCheckAllPaksMD5 = function(self)
  self.checkMD5QueueAsync = {}
  if self.PakNames ~= nil and #self.PakNames > 0 then
    local bNotSpecial = self.liteDownloadmanager:CheckModuleNameNotRumtimeSpecial(self.ModuleName)
    for index = 1, #self.PakNames do
      local pakName = self.PakNames[index]
      local found
      if self.CombinePath ~= nil then
        found = string.find(pakName, self.CombinePath)
      end
      if found == nil and string.find(pakName, "%.pak$") and bNotSpecial then
        local bisInCombined = self:CheckPakNameIsInCombined(pakName)
        if bisInCombined == false and self.liteDownloadmanager:GetPakHasBeenCheckMD5(pakName) == false then
          local needCheckPakFilePath = self.pufferPath .. "/" .. pakName
          local bFileExist = ULuaExtension.Ext_FileExists(needCheckPakFilePath)
          if bFileExist then
            table.insert(self.checkMD5QueueAsync, needCheckPakFilePath)
            logerror("[LiteDownloadQuest] BeginCheckAllPaksMD5 add pakName: " .. pakName)
          end
        end
      end
    end
    if #self.checkMD5QueueAsync > 0 then
      self.NowBeginCheckMD5 = true
      for index, needCheckPakFilePath in ipairs(self.checkMD5QueueAsync) do
        UHashCalculator.AsyncCalculateFileXxHash64(needCheckPakFilePath, slua.createDelegate(CreateCPlusCallBack(self.OnAsyncCalculateFileMD5, self)))
      end
    else
      self:AfterCheckMD5()
    end
  else
    self:AfterCheckMD5()
  end
end

-- Original source @LiteDownloadQuest.lua, lines 925-951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:CalcIsAllFileReady]
LiteDownloadQuest.CalcIsAllFileReady = function(self)
  self:CheckPakNames()
  self.AllFileIsReady = true
  self.NowSize = 0
  self.TotalSize = 0
  if self.PakNames ~= nil then
    for index = 1, #self.PakNames do
      local pakName = self.PakNames[index]
      local bfileReady, nowSize, totalSize = litePackageMgr:GetFileStateAndSize(pakName)
      self.TotalSize = self.TotalSize + totalSize
      local bisInCombined = self:CheckPakNameIsInCombined(pakName)
      if bisInCombined == true then
        self.NowSize = self.NowSize + totalSize
      else
        self.NowSize = self.NowSize + nowSize
      end
      if bfileReady ~= true and bisInCombined ~= true then
        self.AllFileIsReady = false
      end
    end
  end
  return self.AllFileIsReady
end

-- Original source @LiteDownloadQuest.lua, lines 953-980.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:GetQuestStateSize]
LiteDownloadQuest.GetQuestStateSize = function(self)
  self:CheckPakNames()
  self.AllFileIsReady = true
  self.NowSize = 0
  self.TotalSize = 0
  if self.PakNames ~= nil then
    for index = 1, #self.PakNames do
      local pakName = self.PakNames[index]
      local bfileReady, nowSize, totalSize = litePackageMgr:GetFileStateAndSize(pakName)
      self.TotalSize = self.TotalSize + totalSize
      local bisInCombined = self:CheckPakNameIsInCombined(pakName)
      if bisInCombined == true then
        self.NowSize = self.NowSize + totalSize
      else
        self.NowSize = self.NowSize + nowSize
      end
      if bfileReady ~= true and bisInCombined ~= true then
        self.AllFileIsReady = false
      end
    end
  end
  return self.AllFileIsReady, self.NowSize, self.TotalSize
end

-- Original source @LiteDownloadQuest.lua, lines 982-988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:CheckMD5Legal]
LiteDownloadQuest.CheckMD5Legal = function(self, MD5)
  if MD5 ~= nil and MD5 ~= "" then
    return true
  end
  return false
end

-- Original source @LiteDownloadQuest.lua, lines 990-1030.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:OnAsyncCalculateFileMD5]
LiteDownloadQuest.OnAsyncCalculateFileMD5 = function(self, EHashType, FilePath, OutputFileHash)
  if OutputFileHash ~= nil then
    local pakName = FilePath:match("([^/\\]+)$")
    local correctlyMD5 = self.liteDownloadmanager:GetPakFileCorrectlyMD5(pakName)
    local md5Info = string.format("[LiteDownloadQuest] OnAsyncCalculateFileMD5 ULuaExtension.CalcFileMD5 pakName:%s, md5:%s, correctlyMD5:%s", pakName, OutputFileHash, correctlyMD5)
    loginfo(md5Info)
    if self:CheckMD5Legal(correctlyMD5) and self:CheckMD5Legal(OutputFileHash) then
      if correctlyMD5 ~= OutputFileHash then
        local reportInfo = pakName .. "," .. correctlyMD5
        self.liteDownloadmanager:ReportPakDownloadMD5ToCrashSight(reportInfo, "DownloadPak MD5 Not Match")
        local needFixPaks = self.liteDownloadmanager:GetNeedFixPaks()
        if needFixPaks == nil then
          needFixPaks = {}
        end
        table.insert(needFixPaks, FilePath)
        self.liteDownloadmanager:SetNeedFixPak(needFixPaks)
        self.liteDownloadmanager:SetLaunchFixPak()
        logerror("[LiteDownloadQuest] OnAsyncCalculateFileMD5 ReportPakDownloadMD5ToCrashSight reportInfo:" .. reportInfo)
      else
        self.needFlushPakCheckMD5 = true
        self.liteDownloadmanager:AddPakCheckMD5Temp(pakName)
      end
    else
    end
  end
  if table.contains(self.checkMD5QueueAsync, FilePath) then
    table.removebyvalue(self.checkMD5QueueAsync, FilePath)
  end
  self:AfterCheckMD5()
end

-- Original source @LiteDownloadQuest.lua, lines 1032-1084.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:AfterCheckMD5]
LiteDownloadQuest.AfterCheckMD5 = function(self)
  if #self.checkMD5QueueAsync > 0 then
    logerror("[LiteDownloadQuest] SetModuleDownloaded #self.checkMD5QueueAsync > 0:" .. tostring(#self.checkMD5QueueAsync))
    return
  end
  if self.needFlushPakCheckMD5 == true then
    self.liteDownloadmanager:FlushCheckMD5TempToIni()
  end
  self.AllFileIsReady = true
  if self.PakNames ~= nil then
    loginfo("[LiteDownloadQuest] AfterCheckMD5 modulename:" .. self.ModuleName .. ", pak count:" .. tostring(#self.PakNames))
    for index = 1, #self.PakNames do
      local pakName = self.PakNames[index]
      local bfileReady, nowSize, totalSize = litePackageMgr:GetFileStateAndSize(pakName)
      self.TotalSize = self.TotalSize + totalSize
      local bisInCombined = self:CheckPakNameIsInCombined(pakName)
      if bisInCombined == true then
        self.NowSize = self.NowSize + totalSize
      else
        self.NowSize = self.NowSize + nowSize
      end
      if string.find(pakName, "%.pak$") and self.liteDownloadmanager:GetPakHasBeenCheckMD5(pakName) == false then
        bfileReady = false
        logerror("[LiteDownloadQuest] SetModuleDownloaded GetPakHasBeenCheckMD5 == false. pakName:" .. pakName)
      end
      if bfileReady ~= true and bisInCombined ~= true then
        self.AllFileIsReady = false
        local info = string.format("[LiteDownloadQuest] SetModuleDownloaded pakName:%s, bfileReady:%s bisInCombined:%s", pakName, bfileReady, bisInCombined)
        logerror(info)
      end
    end
  end
  self.NowBeginCheckMD5 = false
  self.NowBeginCombine = false
  self:RevertModule()
  self.liteDownloadmanager:SetModuleDownloaded(self.ModuleName, self.AllFileIsReady, self.errorCode)
  Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult:Invoke(self.ModuleName, self.AllFileIsReady, self.errorCode)
  if self.AllFileIsReady == true then
    self:RemoveEvent()
    logerror("[LiteDownloadQuest] AfterCheckMD5 remove event")
  else
    logerror("[LiteDownloadQuest] AfterCheckMD5 not remove event")
  end
end

-- Original source @LiteDownloadQuest.lua, lines 1086-1096.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:OnPakCombineResult]
LiteDownloadQuest.OnPakCombineResult = function(self, ErrCode, OutPakName)
  logerror("[LiteDownloadQuest] OnPakCombineResult:" .. OutPakName)
  if table.contains(self.CombinePakWithPatchPakPathAsyncQueue, OutPakName) then
    table.removebyvalue(self.CombinePakWithPatchPakPathAsyncQueue, OutPakName, true)
    logerror("[LiteDownloadQuest] OnPakCombineResult table.removebyvalue")
  end
  self:CheckQuestShouldBeFinish()
end

-- Original source @LiteDownloadQuest.lua, lines 1098-1125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:CheckQuestShouldBeFinish]
LiteDownloadQuest.CheckQuestShouldBeFinish = function(self)
  self:CheckPakNames()
  loginfo("[LiteDownloadQuest] CheckQuestShouldBeFinish. self.moduleName:" .. self.ModuleName)
  local bNoPakNeedDownload = true
  if self.nowNeedDownloadPakName ~= nil then
    bNoPakNeedDownload = false
    loginfo("[LiteDownloadQuest] CheckQuestShouldBeFinish self.nowNeedDownloadPakName:" .. self.nowNeedDownloadPakName)
  end
  if self.PakNamesToDownloadQueue ~= nil and #self.PakNamesToDownloadQueue > 0 then
    bNoPakNeedDownload = false
    loginfo("[LiteDownloadQuest] CheckQuestShouldBeFinish self.PakNamesToDownloadQueue > 0")
  end
  local waitCombineCount = #self.CombinePakWithPatchPakPathAsyncQueue
  if 0 < waitCombineCount then
    bNoPakNeedDownload = false
    loginfo("[LiteDownloadQuest] CheckQuestShouldBeFinish waitCombineCount > 0, waitCombineCount:" .. tostring(waitCombineCount))
  end
  if bNoPakNeedDownload then
    logerror("[LiteDownloadQuest] CheckQuestShouldBeFinish bNoPakNeedDownload = true")
    self:BeginCheckAllPaksMD5()
  else
    logerror("[LiteDownloadQuest] CheckQuestShouldBeFinish bNoPakNeedDownload = false")
  end
end

-- Original source @LiteDownloadQuest.lua, lines 1127-1129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:AddEvent]
LiteDownloadQuest.AddEvent = function(self)
  self:AddLuaEvent(Module.LitePackage.Config.evtOnPakCombineResult, self.OnPakCombineResult, self)
end

-- Original source @LiteDownloadQuest.lua, lines 1131-1133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LiteDownloadQuest][string:RemoveEvent]
LiteDownloadQuest.RemoveEvent = function(self)
  self:RemoveLuaEvent(Module.LitePackage.Config.evtOnPakCombineResult)
end

return LiteDownloadQuest
