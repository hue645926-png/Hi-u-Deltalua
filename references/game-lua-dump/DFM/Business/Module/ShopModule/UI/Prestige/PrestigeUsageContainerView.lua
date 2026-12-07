-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageContainerView
-- Debug sources: @PrestigeUsageContainerView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PrestigeUsageContainerView = {}

-- Original source @PrestigeUsageContainerView.lua, lines 9-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageContainerView][string:Ctor]
PrestigeUsageContainerView.Ctor = function(self)
  self._wtTbTitle = self:Wnd("wtTextBlock_Title", UITextBlock)
  self._wtVbUsage = self:Wnd("wtVerticalBoxUsage", UIWidgetBase)
  self._usageDataList = {}
end

-- Original source @PrestigeUsageContainerView.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageContainerView][string:SetTitle]
PrestigeUsageContainerView.SetTitle = function(self, titleStr)
  self._wtTbTitle:SetText(titleStr)
end

-- Original source @PrestigeUsageContainerView.lua, lines 20-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageContainerView][string:FreshUsageDataList]
PrestigeUsageContainerView.FreshUsageDataList = function(self, usageDataList)
  self._usageDataList = usageDataList
  if usageDataList then
    local usageDataCount = #usageDataList
    local subCount = self._wtVbUsage:GetChildrenCount()
    for idx = 0, subCount - 1 do
      local singleView = self._wtVbUsage:GetChildAt(idx)
      if singleView then
        if idx <= usageDataCount - 1 then
          singleView:FreshUsageView(usageDataList[idx + 1])
          singleView:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
        elseif singleView.instanceID then
          Facade.UIManager:RemoveSubUI(self, UIName2ID.PrestigeUsageSingleView, singleView.instanceID)
        else
          singleView:SetVisibility(ESlateVisibility.Collapsed)
        end
      end
    end
    if usageDataCount > subCount then
      for idx = subCount + 1, usageDataCount do
        local singleView, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.PrestigeUsageSingleView, self._wtVbUsage)
        singleView = getfromweak(singleView)
        if singleView then
          singleView:FreshUsageView(usageDataList[idx], instanceID)
        end
      end
    end
  end
end

-- Original source @PrestigeUsageContainerView.lua, lines 57-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageContainerView][string:OnOpen]
PrestigeUsageContainerView.OnOpen = function(self)
end

-- Original source @PrestigeUsageContainerView.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageContainerView][string:OnClose]
PrestigeUsageContainerView.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtVbUsage)
end

return PrestigeUsageContainerView
