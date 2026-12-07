-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.GrowthRoadServer
-- Debug sources: @GrowthRoadServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GrowthRoadServer = {}

-- Original source @GrowthRoadServer.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:Ctor]
GrowthRoadServer.Ctor = function(self)
end

-- Original source @GrowthRoadServer.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:OnInitServer]
GrowthRoadServer.OnInitServer = function(self)
  self:_AddLoadTable(true)
  self:_AddListener(true)
  Facade.ProtoManager:AddNtfListener("CSMPDepositDataChangeNtf", self._OnCSMPDepositChangeNtf, self)
end

-- Original source @GrowthRoadServer.lua, lines 22-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:_OnCSMPDepositChangeNtf]
GrowthRoadServer.OnCSMPDepositChangeNtf = function(self, ntf)
  if self._weaponsstar == nil then
    self._weaponsstar = {}
  end
  if ntf then
    local change = ntf.mpdeposit_change
    if change then
      local weapon_changes = change.weapon_changes
      for _, weaponChange in ipairs(weapon_changes or {}) do
        local weaponId = weaponChange.ID
        if weaponId then
          self._weaponsstar[weaponId] = {
            star_num = weaponChange.star_num,
            cur_kill_count = weaponChange.cur_kill_count,
            old_star_num = weaponChange.old_star_num,
            old_kill_count = weaponChange.old_kill_count
          }
        end
      end
    end
  end
end

-- Original source @GrowthRoadServer.lua, lines 45-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:GetWeaponStar]
GrowthRoadServer.GetWeaponStar = function(self, weaponId, name)
  if self._weaponsstar == nil then
    return 0
  end
  if weaponId and name then
    local itemData = self._weaponsstar[weaponId]
    if itemData then
      return itemData[name] or 0
    end
  end
  return 0
end

-- Original source @GrowthRoadServer.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:OnLoadingGame2Frontend]
GrowthRoadServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  self:_AddLoadTable(true)
end

-- Original source @GrowthRoadServer.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:OnLoadingFrontend2Game]
GrowthRoadServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  self:_AddLoadTable()
end

-- Original source @GrowthRoadServer.lua, lines 74-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:Destroy]
GrowthRoadServer.Destroy = function(self)
  self:_AddLoadTable()
  self:_AddListener()
end

-- Original source @GrowthRoadServer.lua, lines 80-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:_AddLoadTable]
GrowthRoadServer.AddLoadTable = function(self, isBool)
  if isBool then
    self._isInGame = false
  else
    self._isInGame = true
  end
end

-- Original source @GrowthRoadServer.lua, lines 89-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:_AddListener]
GrowthRoadServer.AddListener = function(self, isBool)
  if isBool then
    Server.RoleInfoServer.Events.evtSeasonLevelUpdate:AddListener(self._OnTestDataTbaleLoading, self)
    Server.RoleInfoServer.Events.evtAccountLevelUpdate:AddListener(self._OnTestDataTbaleLoading, self)
    Server.WeaponAssemblyServer.Events.evtOnMPWeaponPartDataUpdated:AddListener(self._UpdataWeaponData, self)
  else
    Server.RoleInfoServer.Events.evtSeasonLevelUpdate:RemoveListener(self._OnTestDataTbaleLoading, self)
    Server.RoleInfoServer.Events.evtAccountLevelUpdate:RemoveListener(self._OnTestDataTbaleLoading, self)
    Server.WeaponAssemblyServer.Events.evtOnMPWeaponPartDataUpdated:RemoveListener(self._UpdataWeaponData, self)
  end
end

-- Original source @GrowthRoadServer.lua, lines 101-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:_UpdataWeaponData]
GrowthRoadServer.UpdataWeaponData = function(self)
  local list = Server.WeaponAssemblyServer:GetAllWeaponData()
  self._weapons = {}
  self._firstLevelParts = {}
  self._weaponParts = {}
  for id, weapon in pairs(list or {}) do
    self._weapons[id] = {}
    self._weaponParts[id] = {}
    for _, parts in pairs(weapon or {}) do
      if parts and parts.UnlockParts and #parts.UnlockParts > 0 then
        if parts.Level == 1 then
          self._firstLevelParts[id] = parts.UnlockParts
          table.insert(self._weapons[id], {
            Level = parts.Level,
            UnlockParts = {
              [1] = id
            }
          })
        else
          table.insert(self._weapons[id], parts)
        end
        table.insert(self._weaponParts[id], parts)
      end
    end
    table.sort(self._weapons[id], function(a, b)
      if a and b and a.Level and b.Level then
        return a.Level < b.Level
      end
      return false
    end)
    table.sort(self._weaponParts[id], function(a, b)
      if a and b and a.Level and b.Level then
        return a.Level < b.Level
      end
      return false
    end)
  end
  if self._pages == nil then
    self._pages = {}
    for key, value in pairs(Facade.TableManager:GetTable("AuctionPage") or {}) do
      if value and value.MainPageOrder == 4 then
        self._pages[value.PageSubId] = value
      end
    end
  end
  if self._parts == nil then
    self._parts = {}
    for key, value in pairs(Facade.TableManager:GetTable("PropSlotSubConfig") or {}) do
      if value and self._pages then
        local partInfo = self._pages[value.PageSubId]
        if partInfo and value.PagePropTypes then
          local name = partInfo.LabelNo2Name
          local partType = partInfo.SubPageOrder
          local parts = string.split(value.PagePropTypes, ",")
          for index, part in ipairs(parts or {}) do
            if part and 0 < string.len(part) then
              self._parts[tonumber(part)] = {name = name, type = partType}
            end
          end
        end
      end
    end
  end
  if self._parts == nil then
    return
  end
  self._unLocks = {}
  for id, weapon in pairs(self._weaponParts or {}) do
    self._unLocks[id] = {}
    for index, level in ipairs(weapon or {}) do
      local sum = {}
      for _, part in ipairs(level.UnlockParts or {}) do
        local info = self._parts[tonumber(part)]
        if info and info.type then
          if sum[info.type] == nil then
            sum[info.type] = {
              level = level.Level,
              type = info.type,
              name = info.name,
              num = 0
            }
          end
          if sum[info.type] and sum[info.type].num then
            sum[info.type].num = sum[info.type].num + 1
          end
        end
      end
      table.insert(self._unLocks[id], sum)
    end
  end
end

-- Original source @GrowthRoadServer.lua, lines 199-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:GetWeaponDataById]
GrowthRoadServer.GetWeaponDataById = function(self, id)
  if self._weapons == nil then
    self:_UpdataWeaponData()
  end
  if self._weapons and id then
    local weapon = self._weapons[id]
    if weapon then
      local parts = {}
      if self._firstLevelParts and self._firstLevelParts[id] then
        parts = self._firstLevelParts[id]
      end
      return weapon, parts
    end
  end
end

-- Original source @GrowthRoadServer.lua, lines 215-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:GetUnLockPartById]
GrowthRoadServer.GetUnLockPartById = function(self, id, level)
  if self._weapons == nil then
    self:_UpdataWeaponData()
  end
  if self._unLocks == nil or id == nil then
    return {}
  end
  level = level or 1
  local list = {}
  for index, value in ipairs(self._unLocks[id] or {}) do
    for key, progress in pairs(value or {}) do
      if progress then
        if list[progress.type] == nil then
          list[progress.type] = {
            name = progress.name,
            unLock = 0,
            all = 0
          }
        end
        if list[progress.type] then
          if level >= progress.level then
            list[progress.type].unLock = list[progress.type].unLock + progress.num
          end
          list[progress.type].all = list[progress.type].all + progress.num
        end
      end
    end
  end
  return list
end

-- Original source @GrowthRoadServer.lua, lines 246-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:_OnTestDataTbaleLoading]
GrowthRoadServer.OnTestDataTbaleLoading = function(self)
  if self._isInGame then
    logerror("ssy is in game loading datatable tips ..........")
  end
end

-- Original source @GrowthRoadServer.lua, lines 254-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:_GetSkinDescription]
GrowthRoadServer.GetSkinDescription = function(self, itemData)
  if self._WeaponSkinDataTable == nil then
    self._WeaponSkinDataTable = Facade.TableManager:GetTable("WeaponSkin/WeaponSkinDataTable")
  end
  if self._VehicleSkin == nil then
    self._VehicleSkin = Facade.TableManager:GetTable("Vehicle/VehicleSkin")
  end
  if itemData and itemData.id and self._VehicleSkin and self._WeaponSkinDataTable then
    if itemData.itemMainType == EItemType.WeaponSkin then
      local weapon = self._WeaponSkinDataTable[itemData.id]
      if weapon then
        return weapon.SkinDescription
      end
    elseif itemData.itemMainType == EItemType.VehicleSkin then
      local vehicle = self._VehicleSkin[itemData.id]
      if vehicle then
        return vehicle.SkinDescription
      end
    end
  end
  return nil
end

-- Original source @GrowthRoadServer.lua, lines 279-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:GetMPDataByLevel]
GrowthRoadServer.GetMPDataByLevel = function(self, level)
  local data = self:GetMPData()
  local maxLevel = self:GetMpMaxLevel()
  if data and maxLevel and level and level <= maxLevel then
    for i = level, maxLevel do
      if data[i] and data[i][1] and not data[i][1].isEmpty then
        return {
          Level = i,
          itemInfo = data[i]
        }
      end
    end
  end
  return {}
end

-- Original source @GrowthRoadServer.lua, lines 296-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:GetSOLNextLevelExp]
GrowthRoadServer.GetSOLNextLevelExp = function(self, curLevel)
  if self._SeasonLevel == nil then
    self._SeasonLevel = Facade.TableManager:GetTable("SeasonLevel")
  end
  for key, value in pairs(self._SeasonLevel or {}) do
    if value and value.Level == curLevel then
      return tonumber(value.Experience or 0)
    end
  end
  return 0
end

-- Original source @GrowthRoadServer.lua, lines 309-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:GetSOLDataByLevel]
GrowthRoadServer.GetSOLDataByLevel = function(self, level)
  local data = self:GetSOLData()
  local maxLevel = self:GetSolMaxLevel()
  if data and maxLevel and level and level <= maxLevel then
    for i = level, maxLevel do
      if data[i] and data[i][1] and not data[i][1].isEmpty then
        return {
          Level = i,
          itemInfo = data[i]
        }
      end
    end
  end
  return {}
end

-- Original source @GrowthRoadServer.lua, lines 327-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:GetMPData]
GrowthRoadServer.GetMPData = function(self)
  local AccountRewards = Facade.TableManager:GetTable("AccountRewards")
  local GrowthProp = Facade.TableManager:GetTable("GrowthProp")
  local MPMaxLevel = Server.RoleInfoServer:GetAccountMaxLevel()
  local list = {}
  for key, value in pairs(GrowthProp or {}) do
    if value then
      list[value.Id] = value
    end
  end
  local data = {}
  for key, value in pairs(AccountRewards or {}) do
    if value then
      data[value.AccountLevel] = {}
      local props = Server.RoleInfoServer:GetAccountUnlockItemsByLevel(value.AccountLevel)
      for index, itemData in ipairs(props or {}) do
        if itemData then
          local item = self:_GetItemByData({
            Mode = 2,
            IsIcon = 2,
            Info = itemData.id,
            IsReward = itemData.reward_type,
            IsBind = itemData.isBind
          })
          if item then
            table.insert(data[value.AccountLevel], item)
          end
        end
      end
      for index, ID in ipairs(value.PropArray or {}) do
        local item = list[ID] or {}
        local arry = string.split(item.Prop or "", ":")
        if arry and #arry == 2 then
          local itemData = self:_GetItemByData({
            Mode = 2,
            Num = item.Num,
            Title = item.PropType,
            Name = item.PropName,
            Desc = item.PropDesc,
            Info = arry[2] or "",
            IsIcon = string.find(arry[1], "prop") ~= nil and 2 or 1,
            IsMap = string.find(arry[1], "map") ~= nil and 1 or 0,
            IsBind = item.IsBind,
            IsReward = item.IsReward
          })
          table.insert(data[value.AccountLevel], itemData)
        end
      end
      if #data[value.AccountLevel] == 0 then
        local item = self:_GetItemByData({
          Mode = 2,
          IsEmpty = true,
          IsIcon = 1
        })
        if item and data[value.AccountLevel] then
          table.insert(data[value.AccountLevel], item)
        end
      end
    end
  end
  for i = 1, MPMaxLevel do
    if data[i] == nil then
      data[i] = {}
      local item = self:_GetItemByData({
        Mode = 2,
        IsEmpty = true,
        IsIcon = 1
      })
      if item and data[i] then
        table.insert(data[i], item)
      end
    end
  end
  return data
end

-- Original source @GrowthRoadServer.lua, lines 401-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:GetSOLData]
GrowthRoadServer.GetSOLData = function(self)
  local BeaconfireRewards = Facade.TableManager:GetTable("BeaconfireRewards")
  local GrowthProp = Facade.TableManager:GetTable("GrowthProp")
  local SeasonLevel = Facade.TableManager:GetTable("SeasonLevel")
  local SOLMaxLevel = self:TableCount(SeasonLevel)
  local list = {}
  for key, value in pairs(GrowthProp or {}) do
    if value then
      list[value.Id] = value
    end
  end
  local data = {}
  for key, value in pairs(BeaconfireRewards or {}) do
    if value then
      data[value.ActionLevel] = {}
      for index, ID in ipairs(value.PropArray or {}) do
        local item = list[ID] or {}
        local arry = string.split(item.Prop or "", ":")
        if arry and #arry == 2 then
          local itemData = self:_GetItemByData({
            Mode = 1,
            Num = item.Num,
            Title = item.PropType,
            Name = item.PropName,
            Desc = item.PropDesc,
            Info = arry[2] or "",
            IsIcon = string.find(arry[1], "prop") ~= nil and 2 or 1,
            IsMap = string.find(arry[1], "map") ~= nil and 1 or 0,
            IsBind = item.IsBind,
            IsReward = item.IsReward
          })
          table.insert(data[value.ActionLevel], itemData)
        end
      end
      if #data[value.ActionLevel] == 0 then
        local item = self:_GetItemByData({
          Mode = 1,
          IsEmpty = true,
          IsIcon = 1
        })
        if item and data[value.ActionLevel] then
          table.insert(data[value.ActionLevel], item)
        end
      end
    end
  end
  for i = 1, SOLMaxLevel do
    if data[i] == nil then
      data[i] = {}
      local item = self:_GetItemByData({
        Mode = 1,
        IsEmpty = true,
        IsIcon = 1
      })
      if item and data[i] then
        table.insert(data[i], item)
      end
    end
  end
  return data
end

-- Original source @GrowthRoadServer.lua, lines 459-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:TableCount]
GrowthRoadServer.TableCount = function(self, datatable)
  local count = 0
  for key, value in pairs(datatable or {}) do
    count = count + 1
  end
  return count
end

-- Original source @GrowthRoadServer.lua, lines 467-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:_GetItemByData]
GrowthRoadServer.GetItemByData = function(self, data)
  if data then
    local itemData
    if data.IsIcon == 2 then
      itemData = self:_GetItemDataById(data.Info, data.Num)
    end
    local title = data.Title
    local name = data.Name
    local description = data.Desc
    if itemData then
      if name == nil or string.len(name) == 0 then
        name = itemData.name
      end
      if title == nil or string.len(title) == 0 then
        if 0 < string.len(itemData.subName or "") then
          title = itemData.subName
        else
          title = itemData.itemSubTagName
        end
      end
      local desc = self:_GetSkinDescription(itemData)
      if description == nil or string.len(description) == 0 then
        if desc and string.len(desc) > 0 then
          description = desc
        else
          description = itemData.description
        end
      end
      itemData.reward_type = data.IsReward
    end
    return {
      battleType = data.Mode or 1,
      isEmpty = data.IsEmpty or false,
      isReward = data.IsReward == 1,
      itemType = title or "",
      itemName = name or "",
      itemDesc = description or "",
      iconType = data.IsIcon or 1,
      iconPath = data.Info or "",
      itemData = itemData,
      itemNum = data.Num or 0,
      isMap = data.IsMap or 0,
      isBind = data.IsBind or 0
    }
  end
end

-- Original source @GrowthRoadServer.lua, lines 518-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:_GetItemDataById]
GrowthRoadServer.GetItemDataById = function(self, id, num, gid)
  if id == nil then
    return
  end
  local prop = {
    id = tonumber(id),
    num = num or 1,
    gid = gid or 0,
    components = {}
  }
  local itemData = ItemBase:New(prop.id, prop.num, prop.gid)
  if itemData == nil then
    return
  end
  itemData.bindType = PropBindingType.BindingNotBind
  itemData.exceedPercent = prop.exceed_percent or 0
  if itemData.SetRawPropInfo and itemData.GetFeature then
    local weapon = itemData:GetFeature(EFeatureType.Weapon)
    if weapon and weapon.IsWeapon and weapon:IsWeapon() then
      local itemPresetId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(prop.id, EArmedForceMode.SOL)
      if itemPresetId then
        local rawPropInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(itemPresetId)
        if rawPropInfo then
          itemData:SetRawPropInfo(rawPropInfo)
        end
      end
    else
      itemData:SetRawPropInfo(prop)
    end
  end
  return itemData
end

-- Original source @GrowthRoadServer.lua, lines 556-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:GetSolMaxLevel]
GrowthRoadServer.GetSolMaxLevel = function(self)
  if self._solMax then
    return self._solMax
  end
  self._solMax = 0
  for key, data in pairs(Facade.TableManager:GetTable("SeasonLevel") or {}) do
    if data and tonumber(data.Experience) == 0 then
      self._solMax = data.Level
    end
  end
  return self._solMax
end

-- Original source @GrowthRoadServer.lua, lines 569-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GrowthRoadServer][string:GetMpMaxLevel]
GrowthRoadServer.GetMpMaxLevel = function(self)
  if self._mpMax then
    return self._mpMax
  end
  self._mpMax = 0
  self._mpMax = Server.RoleInfoServer:GetAccountMaxLevel()
  for key, data in pairs(Facade.TableManager:GetTable("AccountRewards") or {}) do
    if data and tonumber(data.AccountLevel) > self._mpMax then
      self._mpMax = data.AccountLevel
    end
  end
  return self._mpMax
end

return GrowthRoadServer
