-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GameletModule.GameletField
-- Debug sources: @GameletField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameletField = {}

-- Original source @GameletField.lua, lines 12-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:Ctor]
GameletField.Ctor = function(self)
  self._bPandoraOpen = true
  self._bInit = false
  self._AllAppInfo = {}
  self._UIReadyAppTable = {}
  self._tActivityAppTable = {}
  self._iGameletFps = 40
  self._tActivityAppWheelBanAreaTable = {}
  self._bSdkStatus = 0
  self._tAppParentTable = {}
  self._tDeviceSafeZone = nil
end

-- Original source @GameletField.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:SetPandoraOpen]
GameletField.SetPandoraOpen = function(self, bOpen)
  self._bPandoraOpen = bOpen
end

-- Original source @GameletField.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:IsPandoraOpen]
GameletField.IsPandoraOpen = function(self)
  return self._bPandoraOpen
end

-- Original source @GameletField.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:AddActiveApp]
GameletField.AddActiveApp = function(self, sAppID, appInfo)
  Server.GameletServer:AddActiveApp(sAppID, appInfo)
end

-- Original source @GameletField.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:RemoveActiveApp]
GameletField.RemoveActiveApp = function(self, sAppID)
  Server.GameletServer:RemoveActiveApp(sAppID)
end

-- Original source @GameletField.lua, lines 43-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:GetActiveApp]
GameletField.GetActiveApp = function(self, sAppID)
  Module.Gamelet:PrintAppLog()
  return Server.GameletServer:GetActiveApp(sAppID)
end

-- Original source @GameletField.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:ClearActiveAppList]
GameletField.ClearActiveAppList = function(self)
  Server.GameletServer:ClearActiveAppList()
end

-- Original source @GameletField.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:SetEntranceUIins]
GameletField.SetEntranceUIins = function(self, UIins)
  self._EntranceUIins = UIins
end

-- Original source @GameletField.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:GetEntranceUIins]
GameletField.GetEntranceUIins = function(self)
  return self._EntranceUIins
end

-- Original source @GameletField.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:SetIsInit]
GameletField.SetIsInit = function(self, bInit)
  self._bInit = bInit
end

-- Original source @GameletField.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:GetIsInit]
GameletField.GetIsInit = function(self)
  return self._bInit
end

-- Original source @GameletField.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:SetSdkStatus]
GameletField.SetSdkStatus = function(self, status)
  self._bSdkStatus = status
end

-- Original source @GameletField.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:GetSdkStatus]
GameletField.GetSdkStatus = function(self)
  return self._bSdkStatus
end

-- Original source @GameletField.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:AddAppInfo]
GameletField.AddAppInfo = function(self, appId, appInfo)
  self._AllAppInfo[appId] = appInfo
end

-- Original source @GameletField.lua, lines 80-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:RemoveAppInfo]
GameletField.RemoveAppInfo = function(self, appId)
  if appId and self._AllAppInfo[appId] then
    self._AllAppInfo[appId] = nil
  end
end

-- Original source @GameletField.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:GetAppInfo]
GameletField.GetAppInfo = function(self, appId)
  return self._AllAppInfo[appId]
end

-- Original source @GameletField.lua, lines 93-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:OnDeclareField]
GameletField.OnDeclareField = function(self)
end

-- Original source @GameletField.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:OnDestroyField]
GameletField.OnDestroyField = function(self)
  self._AllAppInfo = {}
end

-- Original source @GameletField.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:AddAppIDRedDot]
GameletField.AddAppIDRedDot = function(self, AppID)
  Server.GameletServer:AddAppIDRedDot(AppID)
end

-- Original source @GameletField.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:DelAppIDRedDot]
GameletField.DelAppIDRedDot = function(self, AppID)
  Server.GameletServer:DelAppIDRedDot(AppID)
end

-- Original source @GameletField.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:IsAppIDRedDot]
GameletField.IsAppIDRedDot = function(self, AppID)
  return Server.GameletServer:IsAppIDRedDot(AppID)
end

-- Original source @GameletField.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:AddAppIDTaskFinish]
GameletField.AddAppIDTaskFinish = function(self, AppID)
  Server.GameletServer:AddAppIDTaskFinish(AppID)
end

-- Original source @GameletField.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:DelAppIDTaskFinish]
GameletField.DelAppIDTaskFinish = function(self, AppID)
  Server.GameletServer:DelAppIDTaskFinish(AppID)
end

-- Original source @GameletField.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:IsAppIDTaskFinish]
GameletField.IsAppIDTaskFinish = function(self, AppID)
  return Server.GameletServer:IsAppIDTaskFinish(AppID)
end

-- Original source @GameletField.lua, lines 133-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:AddUIReadyAppTable]
GameletField.AddUIReadyAppTable = function(self, AppID)
  logerror("GameletField:AddUIReadyAppTable", AppID)
  self._UIReadyAppTable[AppID] = true
  self:SetGameletFps(40)
  loginfo("GameletField:AddUIReadyAppTable SetGameletFps(60)")
end

-- Original source @GameletField.lua, lines 140-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:DelUIReadyAppTable]
GameletField.DelUIReadyAppTable = function(self, AppID)
  if AppID == nil or self._UIReadyAppTable[AppID] == nil then
    return
  end
  self._UIReadyAppTable[AppID] = nil
  logerror("GameletField:DelUIReadyAppTable", AppID)
  local bNil = true
  for k, v in pairs(self._UIReadyAppTable) do
    if v ~= nil then
      bNil = false
    end
  end
  if bNil then
    loginfo("GameletField:DelUIReadyAppTable SetGameletFps(10)")
    self:SetGameletFps(40)
  end
end

-- Original source @GameletField.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:IsUIReadyAppTable]
GameletField.IsUIReadyAppTable = function(self, AppID)
  return self._UIReadyAppTable[AppID] ~= nil
end

-- Original source @GameletField.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:GetUIReadAppTable]
GameletField.GetUIReadAppTable = function(self)
  return self._UIReadyAppTable
end

-- Original source @GameletField.lua, lines 168-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:AddActivityAppTable]
GameletField.AddActivityAppTable = function(self, AppID, info)
  self._tActivityAppTable[AppID] = info
end

-- Original source @GameletField.lua, lines 172-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:DelActivityAppTable]
GameletField.DelActivityAppTable = function(self, AppID)
  self._tActivityAppTable[AppID] = nil
end

-- Original source @GameletField.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:IsActivityAppTable]
GameletField.IsActivityAppTable = function(self, AppID)
  return self._tActivityAppTable[AppID] ~= nil
end

-- Original source @GameletField.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:GetActivityAppTable]
GameletField.GetActivityAppTable = function(self, AppID)
  return self._tActivityAppTable[AppID]
end

-- Original source @GameletField.lua, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:SetGameletFps]
GameletField.SetGameletFps = function(self, iFps)
  self._iGameletFps = iFps
end

-- Original source @GameletField.lua, lines 188-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:GetGameletFps]
GameletField.GetGameletFps = function(self)
  return self._iGameletFps
end

-- Original source @GameletField.lua, lines 192-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:SetActivityAppWheelBanArea]
GameletField.SetActivityAppWheelBanArea = function(self, iAppID, tArea)
  self._tActivityAppWheelBanAreaTable[iAppID] = tArea
end

-- Original source @GameletField.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:GetActivityAppWheelBanArea]
GameletField.GetActivityAppWheelBanArea = function(self, iAppID)
  return self._tActivityAppWheelBanAreaTable[iAppID]
end

-- Original source @GameletField.lua, lines 200-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:addAppParent]
GameletField.addAppParent = function(self, appID, parent, parentType)
  if type(appID) ~= "string" or type(parent) ~= "string" or type(parentType) ~= "string" then
    logerror("GameletField:addAppPage appID 和 parent 和 parentType 必须为字符串")
    return
  end
  if not self._tAppParentTable then
    self._tAppParentTable = {}
  end
  local parents = self._tAppParentTable[appID]
  if not parents then
    parents = {}
    self._tAppParentTable[appID] = parents
  end
  for _, p in ipairs(parents) do
    if p.name == parent then
      logerror("GameletField:addAppPage parent 已存在 ", parent, "appid ", appID)
      return
    end
  end
  table.insert(parents, {name = parent, type = parentType})
  logerror("GameletField:addAppPage add parent ", parent, "appid ", appID, "type ", parentType)
end

-- Original source @GameletField.lua, lines 227-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:removeAppParent]
GameletField.removeAppParent = function(self, appID, parent)
  if type(appID) ~= "string" or type(parent) ~= "string" then
    logerror("GameletField:removeAppPage appID 和 parent 必须为字符串")
    return
  end
  if not self._tAppParentTable then
    logerror("GameletField:removeAppPage 没有 app parent table")
    return
  end
  local parents = self._tAppParentTable[appID]
  if not parents then
    logerror("GameletField:removeAppPage 该 appID 不存在 ", appID)
    return
  end
  for i = #parents, 1, -1 do
    if parents[i].name == parent then
      logerror("GameletField:removeAppPage found parent ", parent, "appid ", appID, "type ", parents[i].type, "remove it")
      table.remove(parents, i)
      if #parents == 0 then
        self._tAppParentTable[appID] = nil
        GameletLogic.CloseApp(appID)
        Module.Gamelet.Field:RemoveAppInfo(appID)
        Module.Gamelet.Field:DelUIReadyAppTable(appID)
        Module.Gamelet:RefreshTick()
        logerror("GameletField:removeAppPage remove parent , parent empty, close app", parent)
      else
        logerror("GameletField:removeAppPage remove parent ", parent)
      end
      return
    end
  end
  logerror("GameletField:removeAppPage parent not exist", parent)
end

-- Original source @GameletField.lua, lines 268-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:getAppParent]
GameletField.getAppParent = function(self, appID)
  if type(appID) ~= "string" then
    logerror("GameletField:getAppPages appID 必须为字符串")
    return
  end
  if not self._tAppParentTable then
    logerror("GameletField:getAppPages 没有 app parent table", appID)
    return
  end
  logerror("GameletField:getAppPages appID ", appID)
  return self._tAppParentTable[appID]
end

-- Original source @GameletField.lua, lines 284-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:getAppParentType]
GameletField.getAppParentType = function(self, appID, parent)
  if type(appID) ~= "string" then
    logerror("GameletField:getAppPages appID 必须为字符串")
    return
  end
  if not self._tAppParentTable then
    logerror("GameletField:getAppPages 没有 app parent table", appID)
    return
  end
  logerror("GameletField:getAppPages appID ", appID)
  local parents = self._tAppParentTable[appID]
  if not parents then
    logerror("GameletField:getAppPages 该 appID 不存在 ", appID)
    return
  end
  for _, p in ipairs(parents) do
    if p.name == parent then
      logerror("GameletField:getAppPages found parent ", parent, "appid ", appID, "type ", p.type)
      return p.type
    end
  end
  return nil
end

-- Original source @GameletField.lua, lines 313-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:IsAppParentExist]
GameletField.IsAppParentExist = function(self, appID, parent)
  if type(appID) ~= "string" or type(parent) ~= "string" then
    logerror("GameletField:IsAppParentExist appID 和 parent 必须为字符串")
    return
  end
  logerror("GameletField:IsAppParentExist appID 和 parent ", appID, parent)
  if not self._tAppParentTable then
    logerror("GameletField:IsAppParentExist 没有 app parent table", appID, parent)
    return false
  end
  local parents = self._tAppParentTable[appID]
  if not parents then
    logerror("GameletField:IsAppParentExist 该 appID 不存在 ", appID, parent)
    return false
  end
  if parent == "Default" then
    logerror("GameletField:IsAppParentExist parent 为 Default, return true", appID, parent)
    return true
  end
  for _, p in ipairs(parents) do
    if p.name == parent then
      logerror("GameletField:IsAppParentExist parent 存在 ", parent)
      return true
    end
  end
  logerror("GameletField:IsAppParentExist parent 未找到 ", parent)
  return false
end

-- Original source @GameletField.lua, lines 349-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:GetDeviceName]
GameletField.GetDeviceName = function(self)
  local LitePackageWrapper = import("LitePackageWrapper")
  if not LitePackageWrapper then
    logerror("[GameletField] GetDeviceName LitePackageWrapper is nil")
    return
  end
  local litePackageMgr = LitePackageWrapper.GetInstance(GetGameInstance())
  if litePackageMgr then
    local deviceModel = litePackageMgr:GetDeviceName()
    logerror("[GameletField] GetDeviceName deviceModel", deviceModel)
    return deviceModel
  end
end

-- Original source @GameletField.lua, lines 363-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletField][string:GetDeviceSafeZone]
GameletField.GetDeviceSafeZone = function(self)
  if self._tDeviceSafeZone == nil then
    local deviceModel = self:GetDeviceName()
    logerror("[GameletField] GetDeviceSafeZone deviceModel", deviceModel)
    local ConfigTable = Facade.TableManager:GetTable("DeviceAdapterTable")
    if ConfigTable then
      for k, v in pairs(ConfigTable) do
        if v.DeviceModel == deviceModel then
          self._tDeviceSafeZone = {
            left = v.LeftOffset,
            right = v.RightOffset,
            top = v.TopOffset,
            bottom = v.BottomOffset
          }
          logerror("[GameletField] GetDeviceSafeZone found safe zone ", " left:", self._tDeviceSafeZone.left, " right:", self._tDeviceSafeZone.right, " top:", self._tDeviceSafeZone.top, " bottom:", self._tDeviceSafeZone.bottom)
          return self._tDeviceSafeZone
        end
      end
    end
  else
    logerror("[GameletField] GetDeviceSafeZone return safe zone", " left:", self._tDeviceSafeZone.left, " right:", self._tDeviceSafeZone.right, " top:", self._tDeviceSafeZone.top, " bottom:", self._tDeviceSafeZone.bottom)
    return self._tDeviceSafeZone
  end
end

return GameletField
