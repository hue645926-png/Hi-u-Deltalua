-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SetUpPopWindowThrowMode
-- Debug sources: @SetUpPopWindowThrowMode.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SetUpPopWindowThrowMode = {}

-- Original source @SetUpPopWindowThrowMode.lua, lines 17-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SetUpPopWindowThrowMode][string:Ctor]
SetUpPopWindowThrowMode.Ctor = function(self)
  self._wtCommonPopWindows = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWindows:BindCloseCallBack(fCallbackIns)
  self._wtGroupTab = self:Wnd("wtDFTabV3GroupBoxClass3StaticText", UIWidgetBase)
  self._wtGroupTab:Event("OnTabIndexChanged", self._GroupClick, self)
  self._wtScrollBox = UIUtil.WndScrollBox(self, "DFScrollBox_140", self._OnGetItemCount, self._OnProcessItemWidget)
  self._clientBaseSetting = ClientBaseSetting.Get(GetWorld())
end

-- Original source @SetUpPopWindowThrowMode.lua, lines 27-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SetUpPopWindowThrowMode][string:OnShowBegin]
SetUpPopWindowThrowMode.OnShowBegin = function(self)
  self._itemList1 = {}
  self._itemList2 = {}
  self._itemListMP = {}
  self._presentList = self._itemList1
  local itemDetailTable = Facade.TableManager:GetTable("SkillDataConfig")
  for key, itemDetail in pairs(itemDetailTable) do
    if itemDetail.CanShowInThrowText then
      if itemDetail.Slot == ESkillUISlot.UIState_SupportSkill then
        table.insert(self._itemList1, {
          itemName = itemDetail.SkillDisplayName,
          DefaultVal = itemDetail.DefaultThrowMode,
          Val = self._clientBaseSetting.SkillWeaponThrowMode_support,
          bCanChange = itemDetail.CanChangeFastThrow
        })
      elseif itemDetail.Slot == ESkillUISlot.UIState_ActiveSkill then
        table.insert(self._itemList2, {
          itemName = itemDetail.SkillDisplayName,
          DefaultVal = itemDetail.DefaultThrowMode,
          Val = self._clientBaseSetting.SkillWeaponThrowMode_active,
          bCanChange = itemDetail.CanChangeFastThrow
        })
      elseif itemDetail.Slot == ESkillUISlot.UIState_BattleFieldPropSkill then
        table.insert(self._itemListMP, {
          itemName = itemDetail.SkillDisplayName,
          DefaultVal = itemDetail.DefaultThrowMode,
          Val = self._clientBaseSetting.SkillWeaponThrowMode_BattleField,
          bCanChange = itemDetail.CanChangeFastThrow
        })
      end
    end
  end
  self._wtScrollBox:RefreshAllItems()
end

-- Original source @SetUpPopWindowThrowMode.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SetUpPopWindowThrowMode][string:_OnGetItemCount]
SetUpPopWindowThrowMode.OnGetItemCount = function(self)
  return #self._presentList
end

-- Original source @SetUpPopWindowThrowMode.lua, lines 51-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SetUpPopWindowThrowMode][string:_OnProcessItemWidget]
SetUpPopWindowThrowMode.OnProcessItemWidget = function(self, index, widget)
  local info = self._presentList[index + 1]
  widget:SetInfo(info)
end

-- Original source @SetUpPopWindowThrowMode.lua, lines 56-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SetUpPopWindowThrowMode][string:_OnCloseBtnClicked]
SetUpPopWindowThrowMode.OnCloseBtnClicked = function(self)
  self:Collapsed()
  Facade.UIManager:CloseUI(self)
end

-- Original source @SetUpPopWindowThrowMode.lua, lines 61-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SetUpPopWindowThrowMode][string:_GroupClick]
SetUpPopWindowThrowMode.GroupClick = function(self, index)
  if index == TabsIndex.item1 then
    self._presentList = self._itemList1
  elseif index == TabsIndex.item2 then
    self._presentList = self._itemList2
  elseif index == TabsIndex.itemMP then
    self._presentList = self._itemListMP
  end
  self._wtScrollBox:RefreshAllItems()
end

return SetUpPopWindowThrowMode
