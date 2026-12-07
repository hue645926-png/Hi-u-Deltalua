-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Container.ContainerPresetView
-- Debug source: @ContainerPresetView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Container/ContainerPresetView.lua
-- Native chunk: module_bytecode/000216_ContainerPresetView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ContainerPresetView = ui("ContainerPresetView")

function ContainerPresetView:Ctor()
  self._wtMainSwitcher = self:Wnd("WidgetSwitcher_0", UIWidgetSwitcher)
  self._wtTabScrollBox = self:Wnd("TabScrollBox", UIScrollBox)
  self._curPresetItems = {}
  self._curSelectedIndex = 1
end

function ContainerPresetView:OnOpen()
  self:InitScrollGridBox()
  self:InitTabList(false)
end

function ContainerPresetView:InitScrollGridBox()
  self._wtScrollGridBox = UIUtil.WndScrollGridBox(self, "ScrollGridBox", self.OnGetItemCount, self.OnProcessItemWidget)
end

function ContainerPresetView:OnGetItemCount()
  loginfo("ContainerPresetView:OnGetItemCount")
  local count = #self._curPresetItems
  return count
end

function ContainerPresetView:OnProcessItemWidget(position, itemWidget)
  loginfo("ContainerPresetView:OnProcessItemWidget", position, itemWidget)
  local itemData = self._curPresetItems[position + 1]
  if itemData then
    local function OnWidgetClicked()
      if self._curSelectedIndex ~= position then
        local LastIndex = self._curSelectedIndex
        
        self._curSelectedIndex = position
        self._wtScrollGridBox:RefreshItem(LastIndex)
        self._wtScrollGridBox:RefreshItem(self._curSelectedIndex)
        self._curSelectedItem = itemData
        self:OnItemClicked(itemData, itemWidget)
      end
    end
    
    itemWidget:InitByItem(itemData)
    itemWidget:SetCppValue("bHandleClick", true)
    itemWidget:SetCppValue("bSwallowClick", false)
    itemWidget.OnClicked = OnWidgetClicked
    itemWidget:SetSelected(position == self._curSelectedIndex)
  else
    error("Missing type info for position", position)
  end
end

function ContainerPresetView:OnItemClicked(item, itemWidget)
  Module.ArmedForce:ShowPresetItemDetail(item, itemWidget)
end

local function OnDisabledTabClicked()
  Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.NoFilterItems)
end

function ContainerPresetView:InitTabList(bCheckValidOnly)
  if not bCheckValidOnly then
    self._wtFilterTabs = self._wtTabScrollBox:MultiWnd("FilterTab", UIWidgetBase)
    local defaultMainIdx = 5
    local tabComponentParams = {
      mainTabList = self._wtFilterTabs,
      subTabList = {},
      tabStartIndex = defaultMainIdx,
      fMainTabCallback = self.OnFilterTabClicked,
      fSubTabCallback = nil,
      caller = self,
      bAllowClickOnSameTab = false
    }
    self._wtTabComponent = Module.CommonWidget:CreateTabComponent(tabComponentParams)
  end
  if not self._wtTabComponent then
    return
  end
  for filterMode = eDepositSortClass.none, eDepositSortClass.others do
    local fFilterFunc = Module.Inventory:GetFilterFunctionBySortClassId(filterMode)
    local allFilteredItems = self:GetPresetItemsByCondition(fFilterFunc)
    self._wtTabComponent:SetTabEnabled(filterMode + 1, 0 < #allFilteredItems, OnDisabledTabClicked)
  end
end

function ContainerPresetView:GetPresetItemsByCondition(fConditionFunc)
  local targetGroup = ESlotGroup.Preset
  local ret = {}
  local curShopItems = Server.ShopServer:GetShopItems()
  for _, shopItem in pairs(curShopItems) do
    local item = shopItem.item
    if fConditionFunc(item) then
      table.insert(ret, item)
    end
  end
  return ret
end

function ContainerPresetView:OnFilterTabClicked(mainIndex, subIndex, component)
  loginfo("ContainerPresetView:OnFilterTabClicked", mainIndex, subIndex, component)
  self._curFilterMode = mainIndex - 1
  local allFilteredItems
  if self._curFilterMode == 0 then
    local mediFilter = Module.Inventory.Config.EItemFilter.Consumable
    local fFilterFunc = Module.Inventory.Config.FilterFuncs[mediFilter]
    allFilteredItems = self:GetPresetItemsByCondition(fFilterFunc)
  else
    local fFilterFunc = Module.Inventory.Config.FilterFuncs[self._curFilterMode]
    allFilteredItems = self:GetPresetItemsByCondition(fFilterFunc)
  end
  self._curPresetItems = allFilteredItems
  local count = #self._curPresetItems
  if 0 < count then
    self._wtMainSwitcher:SetActiveWidgetIndex(0)
  else
    self._wtMainSwitcher:SetActiveWidgetIndex(1)
  end
  Module.CommonWidget:CancelItemSingleSelect()
  self._wtScrollGridBox:RefreshAllItems()
end

return ContainerPresetView
