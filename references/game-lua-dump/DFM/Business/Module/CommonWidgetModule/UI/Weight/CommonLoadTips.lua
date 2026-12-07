-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips
-- Debug sources: @CommonLoadTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonLoadTips = {}

-- Original source @CommonLoadTips.lua, lines 16-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:Ctor]
CommonLoadTips.Ctor = function(self)
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtDetails = self:Wnd("wtDetails", UITextBlock)
  self._wtWeightBar = self:Wnd("DFProgressBar_92", UIProgressBar)
  self._wtLWTxt = self:Wnd("wtLWTxt", UITextBlock)
  self._wtOWTxt = self:Wnd("wtOWTxt", UITextBlock)
  self._wtLWPosRoot = self:Wnd("wtLWPosRoot", UIWidgetBase)
  self._wtOWPosRoot = self:Wnd("wtOWPosRoot", UIWidgetBase)
  self._bHasResgiterred = false
end

-- Original source @CommonLoadTips.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:OnClose]
CommonLoadTips.OnClose = function(self)
end

-- Original source @CommonLoadTips.lua, lines 36-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:OnShow]
CommonLoadTips.OnShow = function(self)
  if not self._bHasResgiterred then
    self:OnShowBegin()
  end
end

-- Original source @CommonLoadTips.lua, lines 41-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:OnShowBegin]
CommonLoadTips.OnShowBegin = function(self)
  self._bHasResgiterred = true
  self:RegisterDelegate()
  self:AddLuaEvent(Server.InventoryServer.Events.evtAllCarryItemsWeightChanged, self._OnWeightChanged, self)
  self:AddLuaEvent(Server.HeroServer.Events.evtSOLUsedHeroIdChanged, self._OnHeroChanged, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtCurSlotGroupIdChanged, self._OnCurSlotGroupIdChanged, self)
  self:AddLuaEvent(Server.HeroServer.Events.evtHeroLoadLvlUpgrade, self.SetWeight, self)
  local littleWeight, overWeight = Server.HeroServer:GetRoleLoad()
  self:SetPos(littleWeight, overWeight)
  self:SetWeight()
end

-- Original source @CommonLoadTips.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:OnHide]
CommonLoadTips.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @CommonLoadTips.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:OnHideBegin]
CommonLoadTips.OnHideBegin = function(self)
  self._bHasResgiterred = false
  self:RemoveAllLuaEvent()
  self:RemoveDelegate()
end

-- Original source @CommonLoadTips.lua, lines 71-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:SetWeight]
CommonLoadTips.SetWeight = function(self, curWeight)
  local littleWeight, overWeight = Server.HeroServer:GetRoleLoad()
  loginfo("CommonLoadTips Server.HeroServer:GetRoleLoad()", littleWeight, overWeight)
  curWeight = curWeight or Server.InventoryServer:GetAllCarryItemsWeight(Server.ArmedForceServer:GetCurSlotGroupId())
  if littleWeight == 0 or overWeight == 0 then
    ensure(false, string.format("CommonLoadTips:GetStateInfo with [%s],[%s],[%s]===>注意，如果测试地图时记得勾上Run Dedicated Server", curWeight, littleWeight, overWeight))
  end
  self:SetStateInfo(curWeight, littleWeight, overWeight)
end

-- Original source @CommonLoadTips.lua, lines 87-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:SetStateInfo]
CommonLoadTips.SetStateInfo = function(self, curWeight, littleWeight, overWeight)
  local loadState = ELoadState.Normal
  if overWeight < curWeight then
    loadState = ELoadState.SuperOverLoad
  elseif littleWeight < curWeight then
    loadState = ELoadState.OverLoad
  end
  self._wtTitle:SetText(string.format(Module.CommonWidget.Config.Loc.loadTitleStr, Module.CommonWidget.Config.Loc.LoadState[loadState]))
  self._wtDetails:SetText(Module.CommonWidget.Config.Loc.LoadStateDetails[loadState])
  self._curWeight = curWeight
  local curPercent = curWeight / (overWeight + 1.0E-6)
  self._wtWeightBar:SetPercent(curPercent)
end

-- Original source @CommonLoadTips.lua, lines 110-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:_OnWeightChanged]
CommonLoadTips.OnWeightChanged = function(self, groupId, curAllItemsWeight, curContainerItemsWeight)
  if groupId == ESlotGroup.Player or groupId == ESlotGroup.OutFit or groupId == ESlotGroup.MainRental then
    self:SetWeight(curAllItemsWeight)
  end
end

-- Original source @CommonLoadTips.lua, lines 117-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:_OnCurSlotGroupIdChanged]
CommonLoadTips.OnCurSlotGroupIdChanged = function(self, newSlotGroupId)
  if newSlotGroupId == ESlotGroup.Player or newSlotGroupId == ESlotGroup.OutFit or newSlotGroupId == ESlotGroup.MainRental then
    self:SetWeight()
  end
end

-- Original source @CommonLoadTips.lua, lines 123-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:_OnRoleLoadChanged]
CommonLoadTips.OnRoleLoadChanged = function(self)
  self:SetWeight()
  local littleWeight, overWeight = Server.HeroServer:GetRoleLoad()
  self:SetPos(littleWeight, overWeight)
end

-- Original source @CommonLoadTips.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:_OnHeroChanged]
CommonLoadTips.OnHeroChanged = function(self)
  self:SetWeight()
end

-- Original source @CommonLoadTips.lua, lines 134-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:RegisterDelegate]
CommonLoadTips.RegisterDelegate = function(self)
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

-- Original source @CommonLoadTips.lua, lines 149-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:RemoveDelegate]
CommonLoadTips.RemoveDelegate = function(self)
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if not bFrontEnd then
    local character = Facade.GameFlowManager:GetCharacter()
    if character then
      local roleLoadComp = character:GetComponentByClass(URoleLoadComponent)
      if isvalid(roleLoadComp) then
        if self._onOverloadValueChangeDeleagteHandle then
          roleLoadComp.OnOverloadValueChange:Remove(self._onOverloadValueChangeDeleagteHandle)
        end
        if self._onSuperOverloadValueChangeHandle then
          roleLoadComp.OnSuperOverloadValueChange:Remove(self._onSuperOverloadValueChangeHandle)
        end
      end
    end
  end
end

-- Original source @CommonLoadTips.lua, lines 169-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.CommonLoadTips][string:SetPos]
CommonLoadTips.SetPos = function(self, littleWeight, overWeight)
  if self._wtLWPosRoot and self._wtOWPosRoot then
    Timer.DelayCall(0, function()
      local weightBarGeometry = self._wtWeightBar:GetCachedGeometry()
      local weightBarSize = weightBarGeometry:GetLocalSize()
      self._totalLength = weightBarSize.X
      self._startX = weightBarGeometry:GetLocalPositionAtCoordinates(FVector2D(0, 0)).X
      self._wtLWTxt:SetText(littleWeight)
      local lWPosRootPercent = littleWeight / (overWeight + 1.0E-6)
      local lWPosRootSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtLWPosRoot)
      local lWPos = FVector2D(lWPosRootPercent * self._totalLength + self._startX, lWPosRootSlot:GetPosition().Y)
      lWPosRootSlot:SetPosition(lWPos)
      self._wtOWTxt:SetText(overWeight)
      local oWPosRootSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtOWPosRoot)
      local oWPos = FVector2D(self._totalLength + self._startX, oWPosRootSlot:GetPosition().Y)
      oWPosRootSlot:SetPosition(oWPos)
    end, self)
  end
end

return CommonLoadTips
