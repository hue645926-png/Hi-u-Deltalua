-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.Logic.ShopViewLogic
-- Debug sources: @ShopViewLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopViewLogic = {}

-- Original source @ShopViewLogic.lua, lines 11-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopViewLogic][string:ShowChooseMerchantPanelProcess]
ShopViewLogic.ShowChooseMerchantPanelProcess = function()
  if DFHD_LUA == 1 then
    Facade.UIManager:AsyncShowUI(UIName2ID.ShopChooseMerchantView)
  else
    ShopViewLogic.ShowChooseDepartmentView(Module.Shop.Config.EDepartmentType.Shop)
  end
end

-- Original source @ShopViewLogic.lua, lines 19-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopViewLogic][string:ShowMainPanelProcess]
ShopViewLogic.ShowMainPanelProcess = function(merchantId, bForceFresh, fCallback)
  bForceFresh = setdefault(bForceFresh, false)
  local isUnlocked = MerchantLogic.GetIsMerchantUnlocked(merchantId)
  if isUnlocked == nil or isUnlocked == true then
    Module.Shop.Field:SetIsMerchantUnlockNew(merchantId, false)
    return Facade.UIManager:AsyncShowUI(UIName2ID.ShopMainPanel, fCallback, nil, merchantId, bForceFresh)
  else
    Module.CommonTips:ShowSimpleTip(MerchantLogic.GetMerchantUnlockTipsByMId(merchantId))
    logerror("ShopViewLogic.ShowMainPanelProcess merchantId", merchantId, "对应的SwitchModuleID不存在")
    return nil
  end
end

-- Original source @ShopViewLogic.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopViewLogic][string:ShowMainPanelByFlitFuncProcess]
ShopViewLogic.ShowMainPanelByFlitFuncProcess = function(fShopItemFilterFunc, fCallback)
  Module.Shop.Field:SetShopItemFliterFunc(fShopItemFilterFunc)
  return Facade.UIManager:AsyncShowUI(UIName2ID.ShopMainPanel, fCallback, nil, nil)
end

-- Original source @ShopViewLogic.lua, lines 37-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopViewLogic][string:ShowMainPanelByExchangeIdProcess]
ShopViewLogic.ShowMainPanelByExchangeIdProcess = function(exchangeId, bForceSelect, fCallback)
  local shopItem = Server.ShopServer:GetShopItemByExchangeId(exchangeId)
  if shopItem and shopItem.merchantId then
    local isUnlocked = MerchantLogic.GetIsMerchantUnlocked(shopItem.merchantId)
    if isUnlocked == nil or isUnlocked == true then
      Module.Shop.Field:SetTargetExchangeId(exchangeId, bForceSelect)
      return Facade.UIManager:AsyncShowUI(UIName2ID.ShopMainPanel, fCallback, nil, shopItem.merchantId), 0
    else
      Module.CommonTips:ShowSimpleTip(MerchantLogic.GetMerchantUnlockTipsByMId(shopItem.merchantId))
      logerror("ShopViewLogic.ShowMainPanelProcess merchantId", shopItem.merchantId, "对应的SwitchModuleID不存在")
      return nil
    end
  else
    return Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.ShopItemNil), -1
  end
end

-- Original source @ShopViewLogic.lua, lines 54-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopViewLogic][string:ShowPrestigeUsagePanelProcess]
ShopViewLogic.ShowPrestigeUsagePanelProcess = function(merchantId, needGoBtn)
  local preHandle = Module.Shop.Field:GetPrestigeUsagePanelHandle()
  if preHandle then
    Facade.UIManager:CloseUIByHandle(preHandle)
    Module.Shop.Field:SetPrestigeUsagePanelHandle(nil)
  end
  local usagePanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.PrestigeUsagePanel, nil, nil, merchantId, needGoBtn)
  Module.Shop.Field:SetPrestigeUsagePanelHandle(usagePanelHandle)
end

-- Original source @ShopViewLogic.lua, lines 64-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopViewLogic][string:ClosePrestigePopPanelForJump]
ShopViewLogic.ClosePrestigePopPanelForJump = function()
  local preHandle1 = Module.Shop.Field:GetPrestigeUsagePanelHandle()
  if preHandle1 then
    Facade.UIManager:CloseUIByHandle(preHandle1)
    Module.Shop.Field:SetPrestigeUsagePanelHandle(nil)
  end
end

-- Original source @ShopViewLogic.lua, lines 72-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopViewLogic][string:ShowChooseDepartmentView]
ShopViewLogic.ShowChooseDepartmentView = function(departmentType, questType)
  Facade.UIManager:AsyncShowUI(UIName2ID.ShopChooseDepartmentView, nil, nil, departmentType, questType)
end

-- Original source @ShopViewLogic.lua, lines 79-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopViewLogic][string:SetScrollGridBoxFixedSize]
ShopViewLogic.SetScrollGridBoxFixedSize = function(scrollGridBox, itemViewHeightOverrideHD, itemViewHeightOverrideMobile)
  if scrollGridBox then
    local ScrollGridBoxGeometry = scrollGridBox:GetCachedGeometry()
    local ScrollGridBoxSize = ScrollGridBoxGeometry:GetLocalSize()
    if ScrollGridBoxSize.X == 0 then
      return false
    elseif ScrollGridBoxSize.X ~= 0 then
      local column = scrollGridBox.Column
      local itemSpacing = scrollGridBox.ItemSpacing
      local itemViewWidth = (ScrollGridBoxSize.X - (column - 1) * itemSpacing.X) / column
      if IsHD() then
        if itemViewHeightOverrideHD then
          scrollGridBox:SetItemFixedSize(FVector2D(itemViewWidth, itemViewHeightOverrideHD))
        end
      elseif itemViewHeightOverrideMobile then
        scrollGridBox:SetItemFixedSize(FVector2D(itemViewWidth, itemViewHeightOverrideMobile))
      end
      return true
    end
  end
  return false
end

-- Original source @ShopViewLogic.lua, lines 104-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopViewLogic][string:ShowShopPopWindow]
ShopViewLogic.ShowShopPopWindow = function(itemDataList, fExchangeFinished, entranceType)
  local preHandle = Module.Shop.Field:GetShopPopWindowHandle()
  if preHandle then
    Facade.UIManager:CloseUIByHandle(preHandle)
    Module.Shop.Field:SetShopPopWindowHandle(nil)
  end
  local shopPopWindowHandle = Facade.UIManager:AsyncShowUI(UIName2ID.ShopPopWindow, nil, nil, itemDataList, fExchangeFinished, entranceType)
  Module.Shop.Field:SetShopPopWindowHandle(shopPopWindowHandle)
end

-- Original source @ShopViewLogic.lua, lines 114-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopViewLogic][string:CloseShopPopWindow]
ShopViewLogic.CloseShopPopWindow = function()
  local preHandle = Module.Shop.Field:GetShopPopWindowHandle()
  if preHandle then
    Facade.UIManager:CloseUIByHandle(preHandle)
    Module.Shop.Field:SetShopPopWindowHandle(nil)
  end
end

-- Original source @ShopViewLogic.lua, lines 122-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopViewLogic][string:SetAnchorIfOverFlow]
ShopViewLogic.SetAnchorIfOverFlow = function(itemWidget)
  local function fCheckHasGeometry()
    if itemWidget and itemWidget.GetCachedGeometry and itemWidget:GetCachedGeometry() and itemWidget:GetCachedGeometry():GetLocalSize().X ~= 0 then
      itemWidget:SetAnchorIfOverFlow()
    elseif itemWidget.GetCachedGeometry then
      Facade.LuaFramingManager:RegisterFrameTask(fCheckHasGeometry, itemWidget)
    else
      logerror("ShopViewLogic.SetAnchorIfOverFlow itemWidget 没有GetCachedGeometry方法")
    end
  end

  Facade.LuaFramingManager:CancelAllFrameTasks(itemWidget)
  Facade.LuaFramingManager:RegisterFrameTask(fCheckHasGeometry, itemWidget)
end

-- Original source @ShopViewLogic.lua, lines 138-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopViewLogic][string:PopShopMainPanel]
ShopViewLogic.PopShopMainPanel = function()
  local stackUIController = Facade.UIManager:GetLayerControllerByType(EUILayer.Stack)
  if stackUIController then
    local topStackUINavid = stackUIController:GetCurrentViewId()
    if topStackUINavid and topStackUINavid == UIName2ID.ShopMainPanel then
      stackUIController:PopUI()
    end
  end
end

return ShopViewLogic
