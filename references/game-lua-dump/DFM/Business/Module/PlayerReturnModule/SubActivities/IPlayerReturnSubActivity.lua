-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity
-- Debug sources: @IPlayerReturnSubActivity.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IPlayerReturnSubActivity = {}

-- Original source @IPlayerReturnSubActivity.lua, lines 14-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:Get]
IPlayerReturnSubActivity.Get = function(activityType, armedForceMode)
  if not RegisteredInterfaces[activityType] then
    return
  end
  if armedForceMode == nil then
    armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  end
  local obj = setmetatable({}, {
    __index = RegisteredInterfaces[activityType]
  })
  obj:SetArmedForceMode(armedForceMode)
  return obj
end

-- Original source @IPlayerReturnSubActivity.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:SetArmedForceMode]
IPlayerReturnSubActivity.SetArmedForceMode = function(self, armedForceMode)
  self.armedForceMode = armedForceMode
end

-- Original source @IPlayerReturnSubActivity.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:GetArmedForceMode]
IPlayerReturnSubActivity.GetArmedForceMode = function(self)
  return self.armedForceMode
end

-- Original source @IPlayerReturnSubActivity.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:GetRegisteredTypes]
IPlayerReturnSubActivity.GetRegisteredTypes = function()
  return RegisteredInterfaces
end

-- Original source @IPlayerReturnSubActivity.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:GetInterfaceByArmedForceMode]
IPlayerReturnSubActivity.GetInterfaceByArmedForceMode = function(self, armedForceMode)
  assert(false)
end

-- Original source @IPlayerReturnSubActivity.lua, lines 57-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:GetSubPanelNavID]
IPlayerReturnSubActivity.GetSubPanelNavID = function(self)
  assert(false)
end

-- Original source @IPlayerReturnSubActivity.lua, lines 62-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:GetRedDotKey]
IPlayerReturnSubActivity.GetRedDotKey = function(self)
  assert(self.armedForceMode)
  return "Mode" .. tostring(self.armedForceMode) .. "/SubActivity" .. tostring(self:GetType())
end

-- Original source @IPlayerReturnSubActivity.lua, lines 68-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:GetActivityInfo]
IPlayerReturnSubActivity.GetActivityInfo = function(self)
  for _, activityInfo in pairs(Server.ActivityServer.AllActivityInfos) do
    if activityInfo.return_info and activityInfo.return_info.type == self:GetType() and activityInfo.mode_tag == self.armedForceMode then
      return activityInfo
    end
  end
end

-- Original source @IPlayerReturnSubActivity.lua, lines 77-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:GetName]
IPlayerReturnSubActivity.GetName = function(self)
  local activityInfo = self:GetActivityInfo()
  if activityInfo then
    return activityInfo.name
  end
  return ""
end

-- Original source @IPlayerReturnSubActivity.lua, lines 86-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:GetDesc]
IPlayerReturnSubActivity.GetDesc = function(self)
  local activityInfo = self:GetActivityInfo()
  if activityInfo then
    return activityInfo.desc
  end
  return ""
end

-- Original source @IPlayerReturnSubActivity.lua, lines 95-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:GetRedDotState]
IPlayerReturnSubActivity.GetRedDotState = function(self)
  return false
end

-- Original source @IPlayerReturnSubActivity.lua, lines 101-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:GetDisplayedProgress]
IPlayerReturnSubActivity.GetDisplayedProgress = function(self)
  return 0, 0
end

-- Original source @IPlayerReturnSubActivity.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:Register]
IPlayerReturnSubActivity.Register = function(self)
  RegisteredInterfaces[self:GetType()] = self
end

-- Original source @IPlayerReturnSubActivity.lua, lines 110-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:IsFinished]
IPlayerReturnSubActivity.IsFinished = function(self)
  return true
end

-- Original source @IPlayerReturnSubActivity.lua, lines 126-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:_InitJsonStorageIfNotPresent]
IPlayerReturnSubActivity.InitJsonStorageIfNotPresent = function(self)
  local storageID = Server.TipsRecordServer.keys.PlayerReturnLastDayLobbyPopupShown
  local str = Server.TipsRecordServer:GetString(storageID)
  if type(str) ~= "string" or not str:starts_with("{") then
    local data = Json.encode({
      LobbyPopupLastShownDate = {_notArray = true},
      PlayerReturnVOPlayed = {_notArray = true},
      PlayerReturnClickEntrance = {_notArray = true},
      DailyMatchLastPopupTime = {_notArray = true},
      DailyMatchMPBuffReceiveExpireTime = 0
    }, {numberAsKey = true})
    Server.TipsRecordServer:SetString(storageID, data)
  end
end

-- Original source @IPlayerReturnSubActivity.lua, lines 152-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:GetJsonStorage]
IPlayerReturnSubActivity.GetJsonStorage = function(self)
  self:_InitJsonStorageIfNotPresent()
  local storageID = Server.TipsRecordServer.keys.PlayerReturnLastDayLobbyPopupShown
  local strData = Server.TipsRecordServer:GetString(storageID)
  return Json.decode(strData, nil, {numberAsKey = true})
end

-- Original source @IPlayerReturnSubActivity.lua, lines 161-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:SetJsonStorage]
IPlayerReturnSubActivity.SetJsonStorage = function(self, data)
  self:_InitJsonStorageIfNotPresent()
  local storageID = Server.TipsRecordServer.keys.PlayerReturnLastDayLobbyPopupShown
  local strData = Json.encode(data, {numberAsKey = true})
  Server.TipsRecordServer:SetString(storageID, strData)
end

-- Original source @IPlayerReturnSubActivity.lua, lines 170-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:InitRedDotStructure]
IPlayerReturnSubActivity.InitRedDotStructure = function(self, RedDotAgent)
  local node = RedDotAgent:CreateNode(self:GetRedDotKey())
  node:Update(self:GetRedDotState())
  return node
end

-- Original source @IPlayerReturnSubActivity.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:UpdateRedDot]
IPlayerReturnSubActivity.UpdateRedDot = function(self, RedDotAgent)
  self:InitRedDotStructure(RedDotAgent)
end

-- Original source @IPlayerReturnSubActivity.lua, lines 181-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.IPlayerReturnSubActivity][string:UpdateMainPageButton]
IPlayerReturnSubActivity.UpdateMainPageButton = function(self, wtMainPanel)
  local textDoubleExp = wtMainPanel:Wnd("DFTextBlock_3", UITextBlock)
  local textDoubleMerits = wtMainPanel:Wnd("DFTextBlock_4", UITextBlock)
  if self:GetArmedForceMode() == EArmedForceMode.MP then
    textDoubleExp:SetText(PlayerReturnConfig.Localization.DoubleExperience)
    textDoubleMerits:SetText(PlayerReturnConfig.Localization.DoubleMerits)
  else
    textDoubleExp:Collapsed()
    textDoubleMerits:Collapsed()
  end
end

return IPlayerReturnSubActivity
