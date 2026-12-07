-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MarketModule.MarketField
-- Debug sources: @MarketField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MarketField = {}

-- Original source @MarketField.lua, lines 12-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:Ctor]
MarketField.Ctor = function(self)
  self._marketTabInfo = {}
  self._mysticalSkinScreeningInfo = {}
  self._marketRecommendedPageInfo = {}
  self._tabMainStartIndex = 1
  self._tabSubStartIndex = 0
  self._bShowRemoveSkinPop = true
  self._bInPreviewRoom = false
end

-- Original source @MarketField.lua, lines 26-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:SetIsMarketVar]
MarketField.SetIsMarketVar = function(self, bMarketVar)
end

-- Original source @MarketField.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GetIsMarketVar]
MarketField.GetIsMarketVar = function(self)
end

-- Original source @MarketField.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:SetMainPanel]
MarketField.SetMainPanel = function(self, mainPanel)
end

-- Original source @MarketField.lua, lines 61-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GenMarketTabInfo]
MarketField.GenMarketTabInfo = function(self)
  self._marketTabInfo = {}
  local marketTabConfig = MarketConfig.MarketTabConfig
  for id, rowInfo in pairs(marketTabConfig) do
    if rowInfo.bHide ~= 1 then
      declare_if_nil(self._marketTabInfo, rowInfo.MainTabId, {
        mainTabId = rowInfo.MainTabId,
        mainTabName = rowInfo.MainTabName,
        mainTabOrder = rowInfo.MainTabOrder,
        mainTabTypes = rowInfo.MainTabTypes,
        subTabList = {}
      })
      if rowInfo.SubTabId == 0 then
        self._marketTabInfo[rowInfo.MainTabId].mainTabId = rowInfo.MainTabId
        self._marketTabInfo[rowInfo.MainTabId].mainTabName = rowInfo.MainTabName
        self._marketTabInfo[rowInfo.MainTabId].mainTabOrder = rowInfo.MainTabOrder
        self._marketTabInfo[rowInfo.MainTabId].mainTabTypes = rowInfo.MainTabTypes
      else
        declare_if_nil(self._marketTabInfo[rowInfo.MainTabId].subTabList, rowInfo.SubTabId, {
          subTabId = rowInfo.SubTabId,
          subTabName = rowInfo.SubTabName,
          subTabOrder = rowInfo.SubTabOrder,
          subTabTypes = rowInfo.SubTabTypes,
          subTabContentList = {}
        })
        if rowInfo.SubTabContentId == 0 then
          self._marketTabInfo[rowInfo.MainTabId].subTabList[rowInfo.SubTabId].subTabId = rowInfo.SubTabId
          self._marketTabInfo[rowInfo.MainTabId].subTabList[rowInfo.SubTabId].subTabName = rowInfo.SubTabName
          self._marketTabInfo[rowInfo.MainTabId].subTabList[rowInfo.SubTabId].subTabOrder = rowInfo.SubTabOrder
          self._marketTabInfo[rowInfo.MainTabId].subTabList[rowInfo.SubTabId].subTabTypes = rowInfo.SubTabTypes
        else
          declare_if_nil(self._marketTabInfo[rowInfo.MainTabId].subTabList[rowInfo.SubTabId].subTabContentList, rowInfo.SubTabContentId, {
            subTabContentId = rowInfo.SubTabContentId,
            subTabContentName = rowInfo.SubTabContentName,
            subTabContentOrder = rowInfo.SubTabContentOrder,
            subTabContentTypes = rowInfo.SubTabContentTypes
          })
        end
      end
    end
  end

  local function mainCompare(a, b)
    return a.mainTabOrder < b.mainTabOrder
  end

  self._marketTabInfo = table.tolist(self._marketTabInfo)
  table.sort(self._marketTabInfo, mainCompare)

  local function subCompare(a, b)
    return a.subTabOrder < b.subTabOrder
  end

  for mainTab, info in pairs(self._marketTabInfo) do
    info.subTabList = table.tolist(info.subTabList)
    table.sort(info.subTabList, subCompare)
  end

  local function subContentCompare(a, b)
    return a.subTabContentOrder < b.subTabContentOrder
  end

  for mainTab, info in pairs(self._marketTabInfo) do
    for subTab, subInfo in pairs(info.subTabList) do
      subInfo.subTabContentList = table.tolist(subInfo.subTabContentList)
      table.sort(subInfo.subTabContentList, subContentCompare)
    end
  end
end

-- Original source @MarketField.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GetMarketTabInfo]
MarketField.GetMarketTabInfo = function(self)
  return self._marketTabInfo
end

-- Original source @MarketField.lua, lines 131-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GenMysticalSkinScreeningInfo]
MarketField.GenMysticalSkinScreeningInfo = function(self)
  self._mysticalSkinScreeningInfo = {}
  local mysticalSkinScreeningConfig = MarketConfig.MysticalSkinScreeningConfig
  if not mysticalSkinScreeningConfig then
    return
  end
  for idx, rowInfo in pairs(mysticalSkinScreeningConfig) do
    if rowInfo and rowInfo.SkinId and rowInfo.TypeId and rowInfo.Number and rowInfo.Name then
      if not self._mysticalSkinScreeningInfo[rowInfo.SkinId] then
        self._mysticalSkinScreeningInfo[rowInfo.SkinId] = {
          [rowInfo.TypeId] = {
            [rowInfo.Number] = rowInfo.Name
          }
        }
      elseif not self._mysticalSkinScreeningInfo[rowInfo.SkinId][rowInfo.TypeId] then
        self._mysticalSkinScreeningInfo[rowInfo.SkinId][rowInfo.TypeId] = {
          [rowInfo.Number] = rowInfo.Name
        }
      else
        self._mysticalSkinScreeningInfo[rowInfo.SkinId][rowInfo.TypeId][rowInfo.Number] = rowInfo.Name
      end
    end
  end
end

-- Original source @MarketField.lua, lines 158-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GetMysticalSkinScreeningInfo]
MarketField.GetMysticalSkinScreeningInfo = function(self)
  return self._mysticalSkinScreeningInfo
end

-- Original source @MarketField.lua, lines 169-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GenMarketRecommendedPageInfo]
MarketField.GenMarketRecommendedPageInfo = function(self)
  self._marketRecommendedPageInfo = {}
  local marketRecommendedPageConfig = MarketConfig.MarketRecommendedPageConfig
  if not marketRecommendedPageConfig then
    return
  end
  for idx, rowInfo in pairs(marketRecommendedPageConfig) do
    if rowInfo and rowInfo.EnableShow == 1 and rowInfo.SkinId and rowInfo.ShowOrder then
      local skinId = rowInfo.SkinId
      local showOrder = rowInfo.ShowOrder
      local pureRow = {
        SerialNumber = rowInfo.SerialNumber,
        SkinId = rowInfo.SkinId,
        Season = rowInfo.Season,
        MysticalId = rowInfo.MysticalId,
        Seed = rowInfo.Seed,
        ShowOrder = rowInfo.ShowOrder,
        ShowStartTime = rowInfo.ShowStartTime,
        ShowEndTime = rowInfo.ShowEndTime,
        EnableShow = rowInfo.EnableShow,
        RecommenderId = rowInfo.RecommenderId,
        Script = rowInfo.Script,
        IsDefault = rowInfo.IsDefault
      }
      if not self._marketRecommendedPageInfo[skinId] then
        self._marketRecommendedPageInfo[skinId] = {}
      end
      if not self._marketRecommendedPageInfo[skinId][showOrder] then
        self._marketRecommendedPageInfo[skinId][showOrder] = {}
      end
      table.insert(self._marketRecommendedPageInfo[skinId][showOrder], pureRow)
    end
  end
  for _, orderMap in pairs(self._marketRecommendedPageInfo) do
    for _, rowList in pairs(orderMap) do
      local n = #rowList
      for i = n, 2, -1 do
        local j = math.random(i)
        rowList[i], rowList[j] = rowList[j], rowList[i]
      end
    end
  end
end

-- Original source @MarketField.lua, lines 221-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GetRecommendedPageInfo]
MarketField.GetRecommendedPageInfo = function(self)
  return self._marketRecommendedPageInfo
end

-- Original source @MarketField.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GetRecommendedPageInfoBySkinId]
MarketField.GetRecommendedPageInfoBySkinId = function(self, skinId)
  return self._marketRecommendedPageInfo[skinId]
end

-- Original source @MarketField.lua, lines 231-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GetRecommendedPageRowList]
MarketField.GetRecommendedPageRowList = function(self, skinId, showOrder)
  local orderMap = self._marketRecommendedPageInfo[skinId]
  if not orderMap then
    return nil
  end
  return orderMap[showOrder]
end

-- Original source @MarketField.lua, lines 240-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GetRecommendedPageRandomRow]
MarketField.GetRecommendedPageRandomRow = function(self, skinId, showOrder)
  local rowList = self:GetRecommendedPageRowList(skinId, showOrder)
  if not rowList or #rowList <= 0 then
    return nil
  end
  return rowList[1]
end

-- Original source @MarketField.lua, lines 248-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GetMainTabStartIndex]
MarketField.GetMainTabStartIndex = function(self)
  return self._tabMainStartIndex
end

-- Original source @MarketField.lua, lines 252-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:SetMainTabStartIndex]
MarketField.SetMainTabStartIndex = function(self, tabMainStartIndex)
  self._tabMainStartIndex = tabMainStartIndex
end

-- Original source @MarketField.lua, lines 256-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GetSubTabStartIndex]
MarketField.GetSubTabStartIndex = function(self)
  return self._tabSubStartIndex
end

-- Original source @MarketField.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:SetSubTabStartIndex]
MarketField.SetSubTabStartIndex = function(self, tabSubStartIndex)
  self._tabSubStartIndex = tabSubStartIndex
end

-- Original source @MarketField.lua, lines 264-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:ResetTabStartIndex]
MarketField.ResetTabStartIndex = function(self)
  self._tabMainStartIndex = 3
  self._tabSubStartIndex = 0
end

-- Original source @MarketField.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GetbShowRemoveSkinPop]
MarketField.GetbShowRemoveSkinPop = function(self)
  return self._bShowRemoveSkinPop
end

-- Original source @MarketField.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:SetbShowRemoveSkinPop]
MarketField.SetbShowRemoveSkinPop = function(self, bShowRemoveSkinPop)
  self._bShowRemoveSkinPop = bShowRemoveSkinPop
end

-- Original source @MarketField.lua, lines 277-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:GetbInPreviewRoom]
MarketField.GetbInPreviewRoom = function(self)
  return self._bInPreviewRoom
end

-- Original source @MarketField.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketField][string:SetbInPreviewRoom]
MarketField.SetbInPreviewRoom = function(self, bInPreviewRoom)
  self._bInPreviewRoom = bInPreviewRoom
end

return MarketField
