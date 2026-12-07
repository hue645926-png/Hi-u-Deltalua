-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.Contract.SOLContractRewardPropsView
-- Debug sources: @SOLContractRewardPropsView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLContractRewardPropsView = {}

-- Original source @SOLContractRewardPropsView.lua, lines 12-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Contract.SOLContractRewardPropsView][string:Ctor]
SOLContractRewardPropsView.Ctor = function(self)
  self._contractProps = {}
  self._wtWaterFallList = UIUtil.WndWaterfallScrollBox(self, "wtWaterFallList", self._OnGetItemCount, self._OnProcessItemWidget)
  self._fOnRefreshData = CreateCPlusCallBack(self._OnRefreshData, self)
  self._OnRefreshHandler = UDFMGameplayDelegates.Get(GetWorld()).ClientNtfContractReward:Add(self._fOnRefreshData)
end

-- Original source @SOLContractRewardPropsView.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Contract.SOLContractRewardPropsView][string:_OnGetItemCount]
SOLContractRewardPropsView.OnGetItemCount = function(self)
  return self._contractProps and #self._contractProps or 0
end

-- Original source @SOLContractRewardPropsView.lua, lines 26-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Contract.SOLContractRewardPropsView][string:_OnProcessItemWidget]
SOLContractRewardPropsView.OnProcessItemWidget = function(self, position, itemWidget)
  local PropID = self._contractProps[position]
  if PropID then
    itemWidget:Visible()
    local item = ItemBase:NewIns(PropID, 0, 0)
    itemWidget:InitItem(item)
  else
    itemWidget:Collapsed()
  end
end

-- Original source @SOLContractRewardPropsView.lua, lines 38-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Contract.SOLContractRewardPropsView][string:_OnRefreshData]
SOLContractRewardPropsView.OnRefreshData = function(self, ContractReward)
  self._contractProps = {}
  for i = 0, table.nums(ContractReward.ContractProps) - 1 do
    table.insert(self._contractProps, ContractReward.ContractProps:Get(i))
  end
  self._wtWaterFallList:RefreshAllItems()
end

-- Original source @SOLContractRewardPropsView.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Contract.SOLContractRewardPropsView][string:OnClose]
SOLContractRewardPropsView.OnClose = function(self)
  UDFMGameplayDelegates.Get(GetWorld()).ClientNtfContractReward:Remove(self._OnRefreshHandler)
end

return SOLContractRewardPropsView
