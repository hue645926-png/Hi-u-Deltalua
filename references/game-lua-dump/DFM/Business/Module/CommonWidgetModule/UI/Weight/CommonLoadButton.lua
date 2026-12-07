-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton
-- Debug sources: @CommonLoadButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonLoadButton = {}

-- Original source @CommonLoadButton.lua, lines 18-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:Ctor]
CommonLoadButton.Ctor = function(self)
  self._wtWeightRatioText = self:Wnd("TextBlock_21", UITextBlock)
  self._wtDFTipsAnchor = self:Wnd("wtDFTipsAnchor", UILightWidget)
  self._wtBtn = nil
  if IsHD() then
    self._wtBtn = self:Wnd("wtPCBtn", DFCommonButtonOnly)
    self._wtBtn:Event("OnHovered", self._OnShowInstruction, self)
    self._wtBtn:Event("OnUnhovered", self._OnHideInstruction, self)
  else
    self._wtBtn = self:Wnd("wtMobileBtn", DFCommonCheckButtonOnly)
    self._wtBtn:Event("OnCheckedBoxStateChangedNative", self._OnCheckedBoxStateChangedNative, self)
  end
  self._curWeight = 0
  self._bHasResgiterred = false
end

-- Original source @CommonLoadButton.lua, lines 46-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:OnClose]
CommonLoadButton.OnClose = function(self)
  self:RemoveAllLuaEvent()
  self._curWeight = 0
end

-- Original source @CommonLoadButton.lua, lines 51-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:OnShowBegin]
CommonLoadButton.OnShowBegin = function(self)
  self._bHasResgiterred = true
  self:RegisterDelegate()
  self:AddLuaEvent(Server.InventoryServer.Events.evtAllCarryItemsWeightChanged, self._OnWeightChanged, self)
  self:AddLuaEvent(Server.HeroServer.Events.evtSOLUsedHeroIdChanged, self._OnHeroChanged, self)
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonDownEvent, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtCurSlotGroupIdChanged, self._OnCurSlotGroupIdChanged, self)
  self:AddLuaEvent(Server.HeroServer.Events.evtHeroLoadLvlUpgrade, self.SetWeight, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtPopUIChanged, self._OnPopUIChanged, self)
  self:SetWeight()
end

-- Original source @CommonLoadButton.lua, lines 66-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:OnShow]
CommonLoadButton.OnShow = function(self)
  if not self._bHasResgiterred then
    self:OnShowBegin()
  end
end

-- Original source @CommonLoadButton.lua, lines 72-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:RegisterDelegate]
CommonLoadButton.RegisterDelegate = function(self)
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if not bFrontEnd then
    local character = Facade.GameFlowManager:GetCharacter()
    if character then
      local roleLoadComp = character:GetComponentByClass(URoleLoadComponent)
      if isvalid(roleLoadComp) then
        self._onOverloadValueChangeDeleagteHandle = roleLoadComp.OnOverloadValueChange:Add(CreateCPlusCallBack(self._OnRoleLoadChanged, self))
        self._onSuperOverloadValueChangeHandle = roleLoadComp.OnSuperOverloadValueChange:Add(CreateCPlusCallBack(self._OnRoleLoadChanged, self))
      end
    end
  end
end

-- Original source @CommonLoadButton.lua, lines 87-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:RemoveDelegate]
CommonLoadButton.RemoveDelegate = function(self)
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if not bFrontEnd then
    local character = Facade.GameFlowManager:GetCharacter()
    if character then
      local roleLoadComp = character:GetComponentByClass(URoleLoadComponent)
      if isvalid(roleLoadComp) then
        if isvalid(self._onOverloadValueChangeDeleagteHandle) then
          roleLoadComp.OnOverloadValueChange:Remove(self._onOverloadValueChangeDeleagteHandle)
        end
        self._onOverloadValueChangeDeleagteHandle = nil
        if isvalid(self._onSuperOverloadValueChangeHandle) then
          roleLoadComp.OnSuperOverloadValueChange:Remove(self._onSuperOverloadValueChangeHandle)
        end
        self._onSuperOverloadValueChangeHandle = nil
      end
    end
  end
end

-- Original source @CommonLoadButton.lua, lines 108-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:OnHideBegin]
CommonLoadButton.OnHideBegin = function(self)
  self._bHasResgiterred = false
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self._OnHandleMouseButtonUpEvent, self)
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Remove(self._OnHandleMouseButtonDownEvent, self)
  self:RemoveAllLuaEvent()
  self:RemoveDelegate()
  self:UnClicked()
end

-- Original source @CommonLoadButton.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:OnHide]
CommonLoadButton.OnHide = function(self)
  self._curWeight = 0
end

-- Original source @CommonLoadButton.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:OnInitExtraData]
CommonLoadButton.OnInitExtraData = function(self)
end

-- Original source @CommonLoadButton.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:BindClickCallback]
CommonLoadButton.BindClickCallback = function(self, callBack, caller)
  self._callBack = CreateCallBack(callBack, caller)
end

-- Original source @CommonLoadButton.lua, lines 135-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:UnClicked]
CommonLoadButton.UnClicked = function(self)
  if not IsHD() then
    self._wtBtn:SetIsChecked(false)
  end
  Module.CommonTips:RemoveCommonMessageWithAnchor(self._childHandle, self._wtDFTipsAnchor)
  self._childHandle = nil
  local bTip = Module.CommonWidget:GetItemOperMode() == EItemOperaMode.WeigthMode
  if bTip then
    self:_SetWeightBtn(false)
  end
end

-- Original source @CommonLoadButton.lua, lines 149-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:SetWeight]
CommonLoadButton.SetWeight = function(self)
  local littleWeight, overWeight = Server.HeroServer:GetRoleLoad()
  loginfo("CommonLoadButton Server.HeroServer:GetRoleLoad()", littleWeight, overWeight)
  local curWeight = Server.InventoryServer:GetAllCarryItemsWeight(Server.ArmedForceServer:GetCurSlotGroupId())
  if littleWeight == 0 or overWeight == 0 then
    ensure(false, string.format("CommonLoadButton:GetStateInfo with [%s],[%s],[%s]===>注意，如果测试地图时记得勾上Run Dedicated Server", curWeight, littleWeight, overWeight))
  end
  self:SetStateInfo(curWeight, littleWeight, overWeight)
end

-- Original source @CommonLoadButton.lua, lines 167-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:SetStateInfo]
CommonLoadButton.SetStateInfo = function(self, curWeight, littleWeight, overWeight)
  local curShowWeight = math.ceil(curWeight * 10) / 10
  local temp_curWeight = math.floor(curShowWeight)
  local params = {
    integer = temp_curWeight,
    decimal = tostring(curShowWeight):match("%.(%d+)"),
    overWeight = overWeight
  }
  self._wtWeightRatioText:SetText(StringUtil.Key2StrFormat(Module.CommonWidget.Config.Loc.CommonWeightDecimalStr, params))
  self._curWeight = curWeight
end

-- Original source @CommonLoadButton.lua, lines 184-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:SetPos]
CommonLoadButton.SetPos = function(self, littleWeight, overWeight)
  if self._wtLWPos and self._wtOWPos then
    Timer.DelayCall(0, function()
      local weightBarGeometry = self._wtWeightBar:GetCachedGeometry()
      local weightBarSize = weightBarGeometry:GetLocalSize()
      self._totalLength = weightBarSize.X
      self._startX = weightBarGeometry:GetLocalPositionAtCoordinates(FVector2D(0, 0)).X
      local lWPosPercent = littleWeight / (overWeight + 1.0E-6)
      local lWPosSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtLWPos)
      local lWPos = FVector2D(lWPosPercent * self._totalLength + self._startX, lWPosSlot:GetPosition().Y)
      lWPosSlot:SetPosition(lWPos)
      local lWTxtPosSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtLWTxt)
      local lWTxtPos = FVector2D(lWPosPercent * self._totalLength + self._startX, lWTxtPosSlot:GetPosition().Y)
      lWTxtPosSlot:SetPosition(lWTxtPos)
      self._wtLWTxt:SetText(littleWeight)
      local oWPosSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtOWPos)
      local oWPos = FVector2D(self._totalLength + self._startX, oWPosSlot:GetPosition().Y)
      oWPosSlot:SetPosition(oWPos)
      local oWTxtPosSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtOWTxt)
      local oWTxtPos = FVector2D(self._totalLength + self._startX, oWTxtPosSlot:GetPosition().Y)
      oWTxtPosSlot:SetPosition(oWTxtPos)
      self._wtOWTxt:SetText(overWeight)
    end, self)
  end
end

-- Original source @CommonLoadButton.lua, lines 232-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_OnWeightChanged]
CommonLoadButton.OnWeightChanged = function(self, groupId, curAllItemsWeight, curContainerItemsWeight)
  if ListenWeightSlotGroupMap[groupId] then
    self:SetWeight()
  end
end

-- Original source @CommonLoadButton.lua, lines 239-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_OnCurSlotGroupIdChanged]
CommonLoadButton.OnCurSlotGroupIdChanged = function(self, newSlotGroupId)
  if ListenWeightSlotGroupMap[newSlotGroupId] then
    self:SetWeight()
  end
end

-- Original source @CommonLoadButton.lua, lines 245-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_OnRoleLoadChanged]
CommonLoadButton.OnRoleLoadChanged = function(self)
  self:SetWeight()
end

-- Original source @CommonLoadButton.lua, lines 256-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_OnCheckedBoxStateChangedNative]
CommonLoadButton.OnCheckedBoxStateChangedNative = function(self, bChecked)
  if bChecked then
    self:_OnShowInstruction()
  else
    self:_OnHideInstruction()
  end
  self._wtBtn:SetIsChecked(bChecked, false)
end

-- Original source @CommonLoadButton.lua, lines 265-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_OnFashionCheckedBoxStateChangedNative]
CommonLoadButton.OnFashionCheckedBoxStateChangedNative = function(self, bChecked)
  if bChecked then
    self:_OnShowFashionInstruction()
  else
    self:_OnHideFashionInstruction()
  end
end

-- Original source @CommonLoadButton.lua, lines 273-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_OnShowInstruction]
CommonLoadButton.OnShowInstruction = function(self)
  if not self._childHandle then
    self._childHandle = Module.CommonTips:ShowCommonLoadTipsWithAnchor(self._wtDFTipsAnchor)
    self:_SetWeightBtn(true)
  end
end

-- Original source @CommonLoadButton.lua, lines 281-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_OnHideInstruction]
CommonLoadButton.OnHideInstruction = function(self)
  Module.CommonTips:RemoveCommonMessageWithAnchor(self._childHandle, self._wtDFTipsAnchor)
  self._childHandle = nil
  self:_SetWeightBtn(false)
end

-- Original source @CommonLoadButton.lua, lines 287-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_OnShowFashionInstruction]
CommonLoadButton.OnShowFashionInstruction = function(self)
  local datas = {}
  table.insert(datas, {
    textContent = Module.CommonWidget.Config.Loc.BagFashionBtn,
    styleRowId = "C002",
    fontStyleId = "Body0_20pt"
  })
  self._childHandle1 = Module.CommonTips:ShowCommonMessagesWithAnchor(datas, self._wtDFTipsAnchor1)
end

-- Original source @CommonLoadButton.lua, lines 299-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_OnHideFashionInstruction]
CommonLoadButton.OnHideFashionInstruction = function(self)
  Module.CommonTips:RemoveCommonMessageWithAnchor(self._childHandle1, self._wtDFTipsAnchor1)
  self._childHandle1 = nil
end

-- Original source @CommonLoadButton.lua, lines 304-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_SetWeightBtn]
CommonLoadButton.SetWeightBtn = function(self, bTip)
  Module.CommonWidget:SetItemOperMode(bTip and EItemOperaMode.WeigthMode or EItemOperaMode.Default)
end

-- Original source @CommonLoadButton.lua, lines 309-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:GetChildHandle]
CommonLoadButton.GetChildHandle = function(self)
  return self._childHandle
end

-- Original source @CommonLoadButton.lua, lines 313-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_OnHandleMouseButtonUpEvent]
CommonLoadButton.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  if IsHD() and Module.CommonWidget:GetItemOperMode() == EItemOperaMode.WeigthMode then
    local absolutePoint = mouseEvent:GetScreenSpacePosition()
    local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wtBtn, absolutePoint)
    if not bInside then
      self:_OnHideInstruction()
    end
  end
end

-- Original source @CommonLoadButton.lua, lines 324-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_OnHandleMouseButtonDownEvent]
CommonLoadButton.OnHandleMouseButtonDownEvent = function(self, mouseEvent)
  if self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState() or self:IsRelease() then
    return
  end
  if not IsHD() then
    local bTip = Module.CommonWidget:GetItemOperMode() == EItemOperaMode.WeigthMode
    if bTip and self._wtBtn then
      local absolutePoint = mouseEvent:GetScreenSpacePosition()
      local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wtBtn, absolutePoint)
      if not bInside then
        self:UnClicked()
      end
    end
  end
end

-- Original source @CommonLoadButton.lua, lines 340-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadButton][string:_OnPopUIChanged]
CommonLoadButton.OnPopUIChanged = function(self)
  if Module.CommonWidget:GetItemOperMode() ~= EItemOperaMode.WeigthMode then
    return
  end
  self:UnClicked()
end

return CommonLoadButton
