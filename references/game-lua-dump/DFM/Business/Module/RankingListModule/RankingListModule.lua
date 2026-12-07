-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RankingListModule.RankingListModule
-- Debug sources: @RankingListModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankingListModule = {}

-- Original source @RankingListModule.lua, lines 26-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:Ctor]
RankingListModule.Ctor = function(self)
  self._areaData = {}
  self._hashAreaData = {}
  self._boardRegionData = {}
end

-- Original source @RankingListModule.lua, lines 32-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:OnInitModule]
RankingListModule.OnInitModule = function(self)
  if IsBuildRegionCN() then
    self:InitAreaData()
    self:InitBoradRegionData()
  end
  self:AddLuaEvent(Module.RoleInfo.Config.Event.evtRoleMainPanelOpen, self.RefreshMainPanelOpen, self)
end

-- Original source @RankingListModule.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:OnDestroyModule]
RankingListModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @RankingListModule.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:RefreshMainPanelOpen]
RankingListModule.RefreshMainPanelOpen = function(self)
  RankingListLogic:RefreshMainPanelOpen()
end

-- Original source @RankingListModule.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:OnLoadModule]
RankingListModule.OnLoadModule = function(self)
end

-- Original source @RankingListModule.lua, lines 54-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:InitBoradRegionData]
RankingListModule.InitBoradRegionData = function(self)
  self._boardRegionData = {}
  if not RankBoardRegionConfig then
    return
  end
  for index, regionData in pairs(RankBoardRegionConfig) do
    table.insert(self._boardRegionData, {
      RegionName = regionData.RegionName,
      ProvinceTitleID = regionData.ProvinceHeroTitleViewID,
      CityTitleID = regionData.CityHeroTitleViewID,
      CityIcon = regionData.CityIcon,
      bookId = regionData.RegionID,
      Adcode = regionData.Adcode,
      index = tonumber(index),
      RegionRankType = regionData.RegionRankType,
      RegionDes = regionData.RegionDes,
      RegionTitle = regionData.RegionTitle
    })
  end

  local function fsortfunc(a, b)
    local id_a = a.index
    local id_b = b.index
    return id_a < id_b
  end

  table.sort(self._boardRegionData, fsortfunc)
end

-- Original source @RankingListModule.lua, lines 81-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:InitAreaData]
RankingListModule.InitAreaData = function(self)
  self._areaData = {}
  self._hashAreaData = {}
  if not RankAreaConfig then
    return
  end
  for index, areaInfo in pairs(RankAreaConfig) do
    if areaInfo.OpenRankType ~= 0 then
      local ProvinceId = tonumber(string.sub(index, 1, 2))
      if not self._hashAreaData[ProvinceId] then
        self._hashAreaData[ProvinceId] = {}
        self._hashAreaData[ProvinceId].Province = areaInfo.Province
        self._hashAreaData[ProvinceId].CityTable = {}
        self._hashAreaData[ProvinceId].orderId = tonumber(ProvinceId)
      end
      table.insert(self._hashAreaData[ProvinceId].CityTable, {
        City = areaInfo.City ~= "" and areaInfo.City or areaInfo.Province,
        AreaId = index,
        Name = areaInfo.Name
      })
    end
  end
  for key, value in pairs(self._hashAreaData) do
    local function fsortfunc(a, b)
      local id_a = a.AreaId
      
      local id_b = b.AreaId
      return id_a < id_b
    end
    
    table.sort(value.CityTable, fsortfunc)
    table.insert(self._areaData, value)
  end

  local function areaSortFunc(a, b)
    local id_a = a.orderId
    local id_b = b.orderId
    return id_a < id_b
  end

  table.sort(self._areaData, areaSortFunc)
end

-- Original source @RankingListModule.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:GetAreaData]
RankingListModule.GetAreaData = function(self)
  return self._areaData
end

-- Original source @RankingListModule.lua, lines 125-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:GetProvinceTextTbl]
RankingListModule.GetProvinceTextTbl = function(self)
  local ProvinceText = {}
  for i, info in ipairs(self._areaData) do
    table.insert(ProvinceText, info.Province)
  end
  return ProvinceText
end

-- Original source @RankingListModule.lua, lines 133-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:GetCityTextTbl]
RankingListModule.GetCityTextTbl = function(self, provinceId)
  local CityText = {}
  for i, info in ipairs(self._hashAreaData[provinceId].CityTable) do
    table.insert(CityText, info.City)
  end
  CityText[1] = Module.RankingList.Config.Loc.AllCityArea
  return CityText
end

-- Original source @RankingListModule.lua, lines 142-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:GetCityTextNoAllTbl]
RankingListModule.GetCityTextNoAllTbl = function(self, provinceId)
  local CityText = {}
  local bCityOnly = #self._hashAreaData[provinceId].CityTable <= 1
  for i, info in ipairs(self._hashAreaData[provinceId].CityTable) do
    if bCityOnly or 1 < i then
      table.insert(CityText, info.City)
    end
  end
  return CityText
end

-- Original source @RankingListModule.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:GetAreaIDByIndex]
RankingListModule.GetAreaIDByIndex = function(self, provinceId, cityId)
  return self._areaData[provinceId].CityTable[cityId].AreaId
end

-- Original source @RankingListModule.lua, lines 158-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:GetAreaIDByIndexNoAll]
RankingListModule.GetAreaIDByIndexNoAll = function(self, provinceId, cityId)
  if #self._areaData[provinceId].CityTable == 1 and cityId == 1 then
    return self._areaData[provinceId].CityTable[cityId].AreaId
  end
  return self._areaData[provinceId].CityTable[cityId + 1].AreaId
end

-- Original source @RankingListModule.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:GetProvinceInfoByIndex]
RankingListModule.GetProvinceInfoByIndex = function(self, index)
  return self._areaData[index]
end

-- Original source @RankingListModule.lua, lines 169-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:ShowRankListMainPanel]
RankingListModule.ShowRankListMainPanel = function(self)
  if self:CheckRankingListOpen() then
    if Server.RankingListServer:GetIsStopPeriod() then
      logwarning("RankingListModule:ShowRankListMainPanel IsStopPeriod")
      Module.CommonTips:ShowSimpleTip(Module.RankingList.Config.Loc.StopPeriod)
      return
    end
    if IsBuildRegionCN() then
      local selfAdCode = Server.RankingListServer:GetAdcode()
      if selfAdCode == nil then
        Module.CommonTips:ShowSimpleTip(Module.RankingList.Config.Loc.StopPeriod)
        logerror("RankingListModule:ShowRankListMainPanel GetAdCode is nil")
        return
      end
    end
    Facade.UIManager:AsyncShowUI(UIName2ID.RankingListMainPanel)
    Module.RoleInfo:OpenTitleUnlockPop(false)
  end
end

-- Original source @RankingListModule.lua, lines 190-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:CheckRankingListOpen]
RankingListModule.CheckRankingListOpen = function(self)
  local checkResult = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemRankingList)
  local bIsRankingListOpen = checkResult == EFirstLockResult.Open
  return bIsRankingListOpen
end

-- Original source @RankingListModule.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:GetChallengingList]
RankingListModule.GetChallengingList = function(self)
  return self._boardRegionData
end

-- Original source @RankingListModule.lua, lines 202-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:GetCityProvinceIndexByAreaId]
RankingListModule.GetCityProvinceIndexByAreaId = function(self, areaId, isOne)
  local ProvinceId = tonumber(string.sub(areaId, 1, 2))
  local ProvinceIndex = 1
  local CityIndex = 1
  local isOnCity = true
  for i, provinceInfo in ipairs(self._areaData) do
    if ProvinceId == provinceInfo.orderId then
      ProvinceIndex = i
      isOnCity = #provinceInfo.CityTable == 1
      for j, cityInfo in ipairs(provinceInfo.CityTable) do
        if tonumber(areaId) == tonumber(cityInfo.AreaId) then
          CityIndex = j
          break
        end
      end
      break
    end
  end
  if isOne then
    return ProvinceIndex, CityIndex
  elseif isOnCity then
    return ProvinceIndex, 1
  else
    return ProvinceIndex, CityIndex - 1
  end
end

-- Original source @RankingListModule.lua, lines 232-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:GetCityProvinceTextByAreaId]
RankingListModule.GetCityProvinceTextByAreaId = function(self, areaId)
  local ProvinceId = tonumber(string.sub(areaId, 1, 2))
  local ProvinceText = ""
  local CityText = ""
  local isOnCity = true
  for i, provinceInfo in ipairs(self._areaData) do
    if ProvinceId == provinceInfo.orderId then
      for j, cityInfo in ipairs(provinceInfo.CityTable) do
        if tonumber(areaId) == tonumber(cityInfo.AreaId) then
          CityIndex = j
          ProvinceText = provinceInfo.Province
          CityText = cityInfo.City
          return ProvinceText, CityText
        end
      end
    end
  end
end

-- Original source @RankingListModule.lua, lines 251-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:GetAreaImageById]
RankingListModule.GetAreaImageById = function(self, areaId)
  local rowData = RankAreaConfig[areaId]
  if rowData then
    return rowData.AreaImagePath
  end
  return ""
end

-- Original source @RankingListModule.lua, lines 259-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:GetTitleId]
RankingListModule.GetTitleId = function(self, dataType, adCode, bIsOnlyProvince)
  if dataType == nil or adCode == nil then
    return
  end
  local titleId = 0
  if adCode == 0 then
    titleId = self._boardRegionData[1].ProvinceTitleID + RankDataTypeIncrement[dataType]
    return titleId
  end
  local ProvinceIndex, CityIndex = self:GetCityProvinceIndexByAreaId(adCode)
  ProvinceIndex = ProvinceIndex + 1
  if self._boardRegionData ~= nil and 0 < #self._boardRegionData then
    local provinceAdCode = self._boardRegionData[ProvinceIndex].Adcode
    if bIsOnlyProvince or provinceAdCode == adCode then
      titleId = tonumber(self._boardRegionData[ProvinceIndex].ProvinceTitleID)
    else
      titleId = tonumber(self._boardRegionData[ProvinceIndex].CityTitleID)
    end
    titleId = titleId + RankDataTypeIncrement[dataType]
  end
  return titleId
end

-- Original source @RankingListModule.lua, lines 282-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListModule][string:IsMunicipality]
RankingListModule.IsMunicipality = function(self, adCode)
  if not adCode or adCode == 0 then
    return false
  end
  local ProvinceIndex, CityIndex = self:GetCityProvinceIndexByAreaId(adCode)
  ProvinceIndex = ProvinceIndex + 1
  if self._boardRegionData[ProvinceIndex] then
    local provinceAdCode = tonumber(self._boardRegionData[ProvinceIndex].Adcode)
    return self._boardRegionData[ProvinceIndex].RegionRankType == 1 and provinceAdCode ~= 710000
  end
  return false
end

return RankingListModule
