-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MarketModule.MarketModule
-- Debug sources: @MarketModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MarketModule = {}

-- Original source @MarketModule.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:Ctor]
MarketModule.Ctor = function(self)
end

-- Original source @MarketModule.lua, lines 20-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:OnInitModule]
MarketModule.OnInitModule = function(self)
  Module.Market.Field:GenMarketTabInfo()
  Module.Market.Field:GenMysticalSkinScreeningInfo()
  Module.Market.Field:GenMarketRecommendedPageInfo()
end

-- Original source @MarketModule.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:OnDestroyModule]
MarketModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @MarketModule.lua, lines 46-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:OnGameFlowChangeLeave]
MarketModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @MarketModule.lua, lines 65-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:OnLoadingLogin2Frontend]
MarketModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @MarketModule.lua, lines 79-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:ShowMainPanel]
MarketModule.ShowMainPanel = function(self, subPageType)
  subPageType = setdefault(subPageType, EMarketSubPageType.MandelBrick)
  return MarketLogic.ShowMainPanelProcess(subPageType)
end

-- Original source @MarketModule.lua, lines 91-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:ShowBuyMain]
MarketModule.ShowBuyMain = function(self, shape, mainSubPageType, subPageType, itemId, fetchParams)
  shape = setdefault(shape, EMysticalSkinBuyMainShape.OnSaleWithRecommend)
  mainSubPageType = setdefault(mainSubPageType, EMysticalSkinBuyMainSubPageType.OnSale)
  return MarketLogic.ShowBuyMainProcess(shape, mainSubPageType, subPageType, itemId, fetchParams)
end

-- Original source @MarketModule.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:CloseMainPanel]
MarketModule.CloseMainPanel = function(self)
  return MarketLogic.CloseMainPanelProcess()
end

-- Original source @MarketModule.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:DoSomeThing]
MarketModule.DoSomeThing = function(self, ...)
  return MarketLogic.DoSomeThingProcess(...)
end

-- Original source @MarketModule.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:JumpToMandelBrickBuyPage]
MarketModule.JumpToMandelBrickBuyPage = function(self, itemId)
  return MarketLogic.ShowBuyMandelBrickPopProcess(itemId)
end

-- Original source @MarketModule.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:JumpToMandelBrickSellPage]
MarketModule.JumpToMandelBrickSellPage = function(self, itemId)
  return MarketLogic.ShowSellMandelBrickPopProcess(itemId)
end

-- Original source @MarketModule.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:JumpToMysticalSkinBuyPage]
MarketModule.JumpToMysticalSkinBuyPage = function(self, subPageType, itemId, fetchParams)
  return MarketLogic.ShowBuyMysticalSkinPopProcess(subPageType, itemId, fetchParams)
end

-- Original source @MarketModule.lua, lines 150-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:JumpToMysticalSkinBuyMainPage]
MarketModule.JumpToMysticalSkinBuyMainPage = function(self, mainSubPageType, subPageType, itemId, fetchParams)
  mainSubPageType = setdefault(mainSubPageType, EMysticalSkinBuyMainSubPageType.OnSale)
  local weakBuyMainIns = Facade.UIManager:GetStackUIByUINavId(UIName2ID.MysticalSkinBuyMain)
  local buyMainIns = weakBuyMainIns and getfromweak(weakBuyMainIns) or nil
  local bCanReuse = buyMainIns and buyMainIns.SwitchToSubPage and buyMainIns.GetShape and buyMainIns:GetShape() == EMysticalSkinBuyMainShape.OnSaleWithRecommend
  if bCanReuse then
    return buyMainIns:SwitchToSubPage(mainSubPageType, subPageType, itemId, fetchParams)
  end
  return self:ShowBuyMain(EMysticalSkinBuyMainShape.OnSaleWithRecommend, mainSubPageType, subPageType, itemId, fetchParams)
end

-- Original source @MarketModule.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:JumpToMysticalSkinSellPage]
MarketModule.JumpToMysticalSkinSellPage = function(self, itemId)
  return MarketLogic.ShowSellMysticalSkinSellPageProcess(itemId)
end

-- Original source @MarketModule.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:JumpToMysticalSkinSellPopWindow]
MarketModule.JumpToMysticalSkinSellPopWindow = function(self, mysticalSkinInsItem)
  return MarketLogic.ShowSellMysticalSkinPopProcess(mysticalSkinInsItem)
end

-- Original source @MarketModule.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:dataPointsProcessing]
MarketModule.dataPointsProcessing = function(self, dataPoints, intervalNum, bFrontAdapt, bBackAdapt)
  return MarketLogic.dataPointsProcessing(dataPoints, intervalNum, bFrontAdapt, bBackAdapt)
end

-- Original source @MarketModule.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:SetbInPreviewRoom]
MarketModule.SetbInPreviewRoom = function(self, bInPreviewRoom)
  Module.Market.Field:SetbInPreviewRoom(bInPreviewRoom)
end

-- Original source @MarketModule.lua, lines 201-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:GetbInPreviewRoom]
MarketModule.GetbInPreviewRoom = function(self)
  return Module.Market.Field:GetbInPreviewRoom()
end

-- Original source @MarketModule.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:GetMysticalSkinFeatureDesc]
MarketModule.GetMysticalSkinFeatureDesc = function(self, mysticalSkinId, typeId, value)
  return MarketLogic.GetMysticalSkinFeatureDesc(mysticalSkinId, typeId, value)
end

-- Original source @MarketModule.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.MarketModule][string:SearchSimilarMysticalSkin]
MarketModule.SearchSimilarMysticalSkin = function(self, mysticalSkinItem)
  return MarketLogic.SearchSimilarMysticalSkin(mysticalSkinItem)
end

return MarketModule
