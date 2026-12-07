-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem
-- Debug sources: @ItemsAvailableItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemsAvailableItem = {}

-- Original source @ItemsAvailableItem.lua, lines 19-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:Ctor]
ItemsAvailableItem.Ctor = function(self)
  self._wtCurNumText = self:Wnd("wCurNumText", UITextBlock)
  self._wtSubmissionTipsText = self:Wnd("wSubmissionTipsText", UITextBlock)
  self._wtItemViewWeapon = self:Wnd("WBP_CommonItemTemplate", IVCommonItemTemplate)
  self._wtItemView = self:Wnd("WBP_ShopItemTemplate", IVShopItemTemplate)
  self._wtNumSelector = self:Wnd("WBP_AddDecSlider", DFCommonAddDecSlider)
  if self._wtNumSelector then
    self._wtNumSelector:Event("OnAddDecSliderCurNumChanged", self._OnAddDecSliderCurNumChanged, self)
  end
  self._wtWeaponComponentTxt = self:Wnd("wWeaponComponentText", UITextBlock)
  self._wtComponentBox = self:Wnd("wWeaponComponentBox", UIScrollBox)
  self._wtSubmitCommonBtn = self:Wnd("wSubmitCommonButton", DFCommonButtonOnly)
  self._wtSubmitCommonBtn:Event("OnClicked", self._OnBtnSubmitItemClick, self)
  self._wtSubmitCommonBtn:Event("OnDeClicked", self._OnBtnSubmitItemClick, self)
  self._wtAssemblyCommonBtn = self:Wnd("wAssemblyCommonButton", DFCommonButtonOnly)
  if self._wtAssemblyCommonBtn then
    self._wtAssemblyCommonBtn:Event("OnClicked", self._OnBtnAssembleWeaponClick, self)
  end
  self._wtComplexWeaponDataItem = self:Wnd("wComplexWeaponDataItem", UIWidgetBase)
  self._wtAllAttributeDataTerm = self:Wnd("wAllAttributeDataTerm", UIWidgetBase)
  self._wtAllSubAttributeDataTerm = self:Wnd("wAllSubAttributeDataTerm", UIWidgetBase)
  self._wtAllComponentDataTerm = self:Wnd("wAllComponentDataTerm", UIWidgetBase)
  self._itemStruct = nil
  self._matchSubmitItemData = nil
  self._commonSubmitBtnActionType = -1
  self._curNum = 1
  self._submitPropInfoList = {}
  self._bHasEquippedItem = false
  if IsHD() then
    self._rootWidget = self:Wnd("DFButton_92", UIButton)
    self._navWidget = nil
    if self._rootWidget then
      self._rootWidget:Event("OnFocusReceivedEvent", self._InitGamepadInputs, self)
      self._rootWidget:Event("OnFocusLostEvent", self._DisableGamepadInputs, self)
    end
  end
end

-- Original source @ItemsAvailableItem.lua, lines 66-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:OnInitExtraData]
ItemsAvailableItem.OnInitExtraData = function(self, itemData, matchSubmitItemData, fSubmitFunc)
  self._itemStruct = itemData
  self._matchSubmitItemData = matchSubmitItemData
  self._fSubmitFunc = fSubmitFunc
end

-- Original source @ItemsAvailableItem.lua, lines 72-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:OnOpen]
ItemsAvailableItem.OnOpen = function(self)
  self:_RefreshAvailableItem()
  self:_AddEventListener()
  if self._navWidget then
    InventoryConfig.Events.evtItemSubmitPanelNavigationUpdate:Invoke(self._navWidget)
  end
end

-- Original source @ItemsAvailableItem.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:OnClose]
ItemsAvailableItem.OnClose = function(self)
  self:_RemoveEventListener()
end

-- Original source @ItemsAvailableItem.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_AddEventListener]
ItemsAvailableItem.AddEventListener = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnSelfItemChange, self)
end

-- Original source @ItemsAvailableItem.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_RemoveEventListener]
ItemsAvailableItem.RemoveEventListener = function(self)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData)
end

-- Original source @ItemsAvailableItem.lua, lines 96-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_RefreshAvailableItem]
ItemsAvailableItem.RefreshAvailableItem = function(self)
  local itemFeature = self._itemStruct:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  local itemWidget
  if self._wtItemView then
    itemWidget = self._wtItemView
    itemWidget:EnableComponent(EComp.TopLeftIconText, false)
    
    local function detailCallback()
      local function fPanelLoadCallback(uiIns)
        uiIns:UpdateDetailViewPosition(self)
        
        uiIns:SetAdapterTipsShowButtonState(false)
      end
      
      Module.ItemDetail:OpenItemDetailPanel(self._itemStruct, self, nil, nil, nil, nil, fPanelLoadCallback, nil, nil, nil, nil, nil, nil, false)
    end
    
    itemWidget:BindDetailCallback(detailCallback)
  end
  if self._wtItemViewWeapon then
    itemWidget = self._wtItemViewWeapon
  end
  itemWidget:Visible()
  if featureType == EFeatureType.Equipment and self._matchSubmitItemData then
    local equipmentFeature = itemFeature
    if equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate() then
      local bottomRightComp = itemWidget:GetComponent(Module.CommonWidget.Config.EIVWarehouseTempComponent.BottomRightIconText)
      if bottomRightComp then
        bottomRightComp:SetComponentPos(EIVSlotPos.BottomRight)
        bottomRightComp:SetStyle(Module.CommonWidget.Config.EIVIconTextStyle.Durability)
      end
    end
  end
  itemWidget:InitItem(self._itemStruct)
  if self._itemStruct.bindType >= 0 then
    itemWidget:ShowBindingComp(self._itemStruct.bindType ~= PropBindingType.BindingNotBind)
  end
  self._submitPropInfoList = {}
  self._commonSubmitBtnActionType = -1
  if not self._matchSubmitItemData then
    self._wtSubmitCommonBtn:SetIsEnabledStyle(false)
    self._wtSubmitCommonBtn:SetMainTitle(Module.Inventory.Config.Loc.ItemSubmit)
    self._navWidget = nil
    self._commonSubmitBtnActionType = 2
    if self._wtNumSelector then
      self._wtNumSelector:Collapsed()
      self._wtCurNumText:Collapsed()
      self._wtSubmissionTipsText:HitTestInvisible()
      self._wtSubmissionTipsText:SetText(Module.Inventory.Config.Loc.SubmitItemZero)
    end
  elseif featureType == EFeatureType.Weapon and itemFeature:IsWeapon() then
    for _, submitObjectiveInfo in ipairs(Server.QuestServer:GetQuestInfoById(Module.Quest:GetCurrentSubmitQuestId()):GetSubmitObjectives()) do
      if submitObjectiveInfo.id == self._matchSubmitItemData.submitObjId then
        self._wtComplexWeaponDataItem:SelfHitTestInvisible()
        self._wtComplexWeaponDataItem:SetWeaponDataTerm(submitObjectiveInfo, self._itemStruct)
        break
      end
    end
    if not self._wtComplexWeaponDataItem:GetAllSatisfiedState() then
      self._wtSubmitCommonBtn:Collapsed()
      self._wtAssemblyCommonBtn:Visible()
      self._wtAssemblyCommonBtn:SetMainTitle(Module.Inventory.Config.Loc.GoToWeaponAssembly)
      self._navWidget = self._wtAssemblyCommonBtn
    else
      self._wtSubmitCommonBtn:Visible()
      self._wtSubmitCommonBtn:SetMainTitle(Module.Inventory.Config.Loc.ItemSubmit)
      self._wtAssemblyCommonBtn:Collapsed()
      self._navWidget = self._wtSubmitCommonBtn
      self._commonSubmitBtnActionType = 0
      self._wtAllAttributeDataTerm:SetQuestObjSubmitWeaponInfo(2, nil, Module.Inventory.Config.Loc.AllRequirmentsMeet, nil, nil)
      table.insert(self._submitPropInfoList, {
        id = self._itemStruct.id,
        gid = self._itemStruct.gid,
        num = self._itemStruct.num,
        bindType = self._itemStruct.bindType
      })
      if self._itemStruct:IsEquipped() then
        self._bHasEquippedItem = true
      end
    end
  else
    if self._matchSubmitItemData.bindType == -1 or self._matchSubmitItemData.bindType == self._itemStruct.bindType then
      self._wtSubmitCommonBtn:SetIsEnabledStyle(true)
      self._navWidget = self._rootWidget
      self._commonSubmitBtnActionType = 0
      self._wtSubmissionTipsText:Collapsed()
      if itemFeature.maxDurability and 0 < itemFeature.maxDurability then
        self._wtCurNumText:Collapsed()
        if self._wtNumSelector then
          self._wtNumSelector:Collapsed()
        end
        table.insert(self._submitPropInfoList, {
          id = self._itemStruct.id,
          gid = self._itemStruct.gid,
          num = self._itemStruct.num,
          bindType = self._itemStruct.bindType
        })
        if self._itemStruct:IsEquipped() then
          self._bHasEquippedItem = true
        end
      else
        self:_UpdateNumDescSlider()
        self:_UpdateSubmitNum()
      end
    else
      self._wtSubmitCommonBtn:SetIsEnabledStyle(false)
      self._navWidget = nil
      self._commonSubmitBtnActionType = 1
      self._wtSubmissionTipsText:HitTestInvisible()
      self._wtSubmissionTipsText:SetText(Module.Inventory.Config.Loc.SubmitItemFail)
      if self._wtNumSelector then
        self._wtNumSelector:Collapsed()
      end
      self._wtCurNumText:Collapsed()
    end
    self._wtSubmitCommonBtn:SetMainTitle(Module.Inventory.Config.Loc.ItemSubmit)
  end
end

-- Original source @ItemsAvailableItem.lua, lines 284-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_OnSelfItemChange]
ItemsAvailableItem.OnSelfItemChange = function(self, changeData)
  if self._itemStruct:GetFeature():GetFeatureType() == EFeatureType.Weapon then
    return
  end
  for _, changedProp in ipairs(changeData.prop_changes) do
    if changedProp.prop.gid == self._itemStruct.gid then
      self:_RefreshAvailableItem()
      break
    end
  end
end

-- Original source @ItemsAvailableItem.lua, lines 296-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_OnBtnSubmitItemClick]
ItemsAvailableItem.OnBtnSubmitItemClick = function(self)
  if self._commonSubmitBtnActionType == 0 then
    if 0 >= self._curNum then
      Module.CommonTips:ShowSimpleTip(Module.Quest.Config.Loc.NeedSelectSubCount)
      return
    end
    if self._curNum > self._matchSubmitItemData.numNeeded - self._matchSubmitItemData.numSubmited then
      Module.CommonTips:ShowSimpleTip(Module.Quest.Config.Loc.SubmitFailed)
    else
      self._fSubmitFunc(self._submitPropInfoList, self._matchSubmitItemData, self._itemStruct.name, self._curNum, self._bHasEquippedItem)
    end
  elseif self._commonSubmitBtnActionType == 1 then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.SubmitItemFail)
  else
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.SubmitItemUnAvailable)
  end
end

-- Original source @ItemsAvailableItem.lua, lines 323-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_OnBtnAssembleWeaponClick]
ItemsAvailableItem.OnBtnAssembleWeaponClick = function(self)
  local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
  local uiParam = GunsmithUIParam.SetFromItemBase(self._itemStruct, ESlotGroup.Player)
  uiParam:SetMissionID(Module.Quest:GetSubmitQuestId())
  Module.Gunsmith:OpenGunsmithMainUI(uiParam)
  Facade.UIManager:CloseAllPopUI()
end

-- Original source @ItemsAvailableItem.lua, lines 332-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_SelectTargetItemsFromInventory]
ItemsAvailableItem.SelectTargetItemsFromInventory = function(self, item)
  if item.id == self._itemStruct.id and item.bindType == self._itemStruct.bindType then
    return true
  else
    return false
  end
end

-- Original source @ItemsAvailableItem.lua, lines 342-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_UpdateNumDescSlider]
ItemsAvailableItem.UpdateNumDescSlider = function(self)
  if self._wtNumSelector then
    self._wtNumSelector:SelfHitTestInvisible()
  end
  local thisItemNumInInventory = Server.InventoryServer:GetItemNumByCondition(CreateCallBack(self._SelectTargetItemsFromInventory, self))
  self._maxNum = thisItemNumInInventory > self._matchSubmitItemData.numNeeded - self._matchSubmitItemData.numSubmited and self._matchSubmitItemData.numNeeded - self._matchSubmitItemData.numSubmited or thisItemNumInInventory
  self._curNum = Module.Inventory.Field:GetSubmitPropNum(self._itemStruct.id, self._itemStruct.bindType)
  self._wtNumSelector:SetBandMinValue(1, true)
  self._wtNumSelector:InitNum(self._curNum, 1, 0, self._maxNum)
  if self._curNum <= 1 then
    self._wtNumSelector:SetDecButtonSytle(false)
  else
    self._wtNumSelector:SetDecButtonSytle(true)
  end
end

-- Original source @ItemsAvailableItem.lua, lines 363-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_UpdateSubmitNum]
ItemsAvailableItem.UpdateSubmitNum = function(self)
  self._wtCurNumText:SelfHitTestInvisible()
  self._wtCurNumText:SetText(string.format(Module.Inventory.Config.Loc.SubmitItemNumber, self._curNum, self._maxNum))
end

-- Original source @ItemsAvailableItem.lua, lines 368-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_OnAddDecSliderCurNumChanged]
ItemsAvailableItem.OnAddDecSliderCurNumChanged = function(self, curNum)
  self._curNum = curNum
  Module.Inventory.Field:SetSubmitPropNum(self._itemStruct.id, self._curNum, self._itemStruct.bindType)
  if self._curNum <= 1 then
    self._wtNumSelector:SetDecButtonSytle(false)
  else
    self._wtNumSelector:SetDecButtonSytle(true)
  end
  self:_UpdateSubmitNum()
  self:_UpdateSubmitPropInfoList()
end

-- Original source @ItemsAvailableItem.lua, lines 380-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_UpdateSubmitPropInfoList]
ItemsAvailableItem.UpdateSubmitPropInfoList = function(self)
  local availableItems = Server.InventoryServer:GetItemsByCondition(function(item)
    return self:_SelectTargetItemsFromInventory(item)
  end)
  local toBeSubmittedNum = self._curNum
  self._submitPropInfoList = {}
  for _, selectedItem in pairs(availableItems) do
    if toBeSubmittedNum <= 0 then
      break
    end
    local optNum = math.min(toBeSubmittedNum, selectedItem.num)
    toBeSubmittedNum = toBeSubmittedNum - optNum
    table.insert(self._submitPropInfoList, {
      id = selectedItem.id,
      gid = selectedItem.gid,
      num = optNum,
      bindType = selectedItem.bindType
    })
    if selectedItem:IsEquipped() then
      self._bHasEquippedItem = true
    end
  end
end

-- Original source @ItemsAvailableItem.lua, lines 399-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_InitGamepadInputs]
ItemsAvailableItem.InitGamepadInputs = function(self)
  if self._wtNumSelector then
    self._PressSliderLeft = self:AddInputActionBinding("Inventory_SliderLeft_Gamepad", EInputEvent.IE_Pressed, self._SliderLeftPressed, self, EDisplayInputActionPriority.UI_Pop)
    self._PressSliderRight = self:AddInputActionBinding("Inventory_SliderRight_Gamepad", EInputEvent.IE_Pressed, self._SliderRightPressed, self, EDisplayInputActionPriority.UI_Pop)
  end
  self._PressSubmitCommonBtn = self:AddInputActionBinding("Inventory_ItemSubmit_Gamepad", EInputEvent.IE_Pressed, self._OnBtnSubmitItemClick, self, EDisplayInputActionPriority.UI_Pop)
  local wtKeyIconBox = self._wtSubmitCommonBtn.wtKeyIconBox
  if wtKeyIconBox then
    wtKeyIconBox:Visible()
    wtKeyIconBox:SetOnlyDisplayOnGamepad(true)
    wtKeyIconBox:InitByDisplayInputActionName("Inventory_ItemSubmit_Gamepad", true, 0.0, false)
  end
  self._wtNumSelector:InitDecAddInputActionName("Inventory_SliderLeft_Gamepad", "Inventory_SliderRight_Gamepad")
end

-- Original source @ItemsAvailableItem.lua, lines 420-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_SliderLeftPressed]
ItemsAvailableItem.SliderLeftPressed = function(self)
  local cur = self._wtNumSelector:GetCurNum()
  if cur == 1 then
    return
  end
  self._wtNumSelector:ChangeCurNum(cur - 1)
end

-- Original source @ItemsAvailableItem.lua, lines 428-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_SliderRightPressed]
ItemsAvailableItem.SliderRightPressed = function(self)
  local cur = self._wtNumSelector:GetCurNum()
  self._wtNumSelector:ChangeCurNum(cur + 1)
end

-- Original source @ItemsAvailableItem.lua, lines 433-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsAvailableItem][string:_DisableGamepadInputs]
ItemsAvailableItem.DisableGamepadInputs = function(self)
  if self._wtNumSelector then
    self:RemoveInputActionBinding(self._PressSliderLeft)
    self:RemoveInputActionBinding(self._PressSliderRight)
  end
  self:RemoveInputActionBinding(self._PressSubmitCommonBtn)
  local wtKeyIconBox = self._wtSubmitCommonBtn.wtKeyIconBox
  if wtKeyIconBox then
    wtKeyIconBox:Collapsed()
  end
  self._wtNumSelector:DisableDecAddInputAction()
  self._PressSubmitCommonBtn = nil
  self._PressSliderLeft = nil
  self._PressSliderRight = nil
end

return ItemsAvailableItem
