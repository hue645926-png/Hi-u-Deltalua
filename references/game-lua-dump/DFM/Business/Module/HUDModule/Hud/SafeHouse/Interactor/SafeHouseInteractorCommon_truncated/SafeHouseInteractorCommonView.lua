-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>
-- Debug sources: @SafeHouseInteractorCommonView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeHouseInteractorCommon_truncated = {}

-- Original source @SafeHouseInteractorCommonView.lua, lines 24-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:Ctor]
SafeHouseInteractorCommon_truncated.Ctor = function(self)
  self._wtMainPanel = self:Wnd("wtMainPanel", UIWidgetBase)
  self._wtMobileInteratPanel = self:Wnd("wtMobileInteratPanel", UIWidgetBase)
  self._wtMobileInteratPanel:Collapsed()
  self._wtMobileInteractBtn = self:Wnd("wtMobileInteractBtn", UIWidgetBase)
  self._wtMobileInteractBtn:Event("OnClicked", self._StartInteract, self)
  self._wtInteractionText = self:Wnd("wtInteractionText", UITextBlock)
  self._wtIconImg = self:Wnd("wtIconImg", UIImage)
  self._wtIconImg:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/SaferoomHUD/BakedSprite/SaferoomHUD_Icon_0303.SaferoomHUD_Icon_0303'")
  if IsHD() then
    self._wtPCInteractTip = self:Wnd("Pan1", UIWidgetBase)
    self._wtPCInteractTxt = self:Wnd("ZoomText1", UITextBlock)
    self._wtKeyIconBox = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
    self.bIsOpenGamepadInteractTip = false
    UDFMGameplayDelegates.Get(GetGameInstance()):TryCallSafeHouseInteractTipsShow(false)
    self._wtPCInteractTip:Collapsed()
  end
  Module.IrisSafeHouse.Field:SetSafeHouseInteractor(self)
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:_ShouldBlockInPreviewRoom]
SafeHouseInteractorCommon_truncated.ShouldBlockInPreviewRoom = function(self)
  return Facade.GameFlowManager:GetCurrentSubStage() == ESubStage.PreviewRoom
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 55-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:_ApplyPreviewRoomBlock]
SafeHouseInteractorCommon_truncated.ApplyPreviewRoomBlock = function(self)
  if IsHD() then
    if not hasdestroy(self._wtPCInteractTip) then
      self._wtPCInteractTip:Collapsed()
    end
    UDFMGameplayDelegates.Get(GetGameInstance()).SafeHouseInteractTip:Clear()
    UDFMGameplayDelegates.Get(GetGameInstance()):TryCallSafeHouseInteractTipsShow(false)
    self.bIsOpenGamepadInteractTip = false
  elseif not hasdestroy(self._wtMobileInteratPanel) then
    self._wtMobileInteratPanel:Collapsed()
  end
  Module.IrisSafeHouse.Field:SetOperatingOperator(nil)
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 71-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:OnOpen]
SafeHouseInteractorCommon_truncated.OnOpen = function(self)
  Module.IrisSafeHouse.Field:ClearAllOperators()
  Module.IrisSafeHouse.Field:SetOperatingOperator(nil)
  self:AddLuaEvent(Module.IrisSafeHouse.Config.evtSafeHouseHUDOpenAnimStart, self._ResetOperators, self)
  self:AddLuaEvent(Module.IrisSafeHouse.Config.evtUpdateInteractor, self._UpdateOperate, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtAssemblySquadPickOpenFinish, self._OnAssemblySquadPickOpen, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtAssemblySquadPickClose, self._OnAssemblySquadPickClose, self)
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 80-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:OnClose]
SafeHouseInteractorCommon_truncated.OnClose = function(self)
  self:RemoveAllLuaEvent()
  Module.IrisSafeHouse.Field:ClearAllOperators()
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 85-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:OnShow]
SafeHouseInteractorCommon_truncated.OnShow = function(self)
  logerror("[v_dzhanshen] SafeHouseInteractorCommonView:OnShow")
  if self:_ShouldBlockInPreviewRoom() then
    self:_ApplyPreviewRoomBlock()
    return
  end
  if not self._OnNotifyInputTypeChangedHandle then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
  if not hasdestroy(self._wtKeyIconBox) then
    self._wtKeyIconBox:InitAllKeyIcons()
  end
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 107-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:OnHide]
SafeHouseInteractorCommon_truncated.OnHide = function(self)
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 118-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:OnAnimFinished]
SafeHouseInteractorCommon_truncated.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Interact_SafeHouse_2_out then
    self._wtMobileInteratPanel:Collapsed()
    logerror("[v_dzhanshen] SafeHouseInteractorCommonView:OnAnimFinished")
  end
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 125-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:GetInjectionList]
SafeHouseInteractorCommon_truncated.GetInjectionList = function(self)
  local list = LuaUIHUDBaseView.GetInjectionList(self)
  table.append(list, {})
  return list
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 147-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:_UpdateOperate]
SafeHouseInteractorCommon_truncated.UpdateOperate = function(self)
  if self:_ShouldBlockInPreviewRoom() then
    self:_ApplyPreviewRoomBlock()
    return
  end
  if not iscppvalid(self) then
    return
  end
  local operators = Module.IrisSafeHouse.Field:GetOperators()
  local targetOperator, minCenterDistance, customTitle
  for operator, info in pairs(operators) do
    if minCenterDistance == nil then
      minCenterDistance = info.distanceToScreenCenter
      customTitle = info.customTitle
      targetOperator = operator
    elseif minCenterDistance > info.distanceToScreenCenter then
      minCenterDistance = info.distanceToScreenCenter
      customTitle = info.customTitle
      targetOperator = operator
    end
  end
  if targetOperator ~= nil then
    local operatingOperator = Module.IrisSafeHouse.Field:GetOperatingOperator()
    if operatingOperator ~= targetOperator then
      Module.IrisSafeHouse.Field:SetOperatingOperator(targetOperator)
      local operatorType = operators[targetOperator].type
      logerror("[v_dzhanshen] SafeHouseInteractorCommonView:_UpdateOperate update with targetOperator")
      if IsHD() then
        if customTitle then
          self._wtPCInteractTxt:SetText(customTitle)
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.Device then
          self._wtPCInteractTxt:SetText(Module.IrisSafeHouse.Config.Loc.Open)
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.RangeEntrance then
          if Server.IrisSafeHouseServer.bIsInRange then
            self._wtPCInteractTxt:SetText(Module.Range.Config.Loc.LeaveRange)
          else
            self._wtPCInteractTxt:SetText(Module.Range.Config.Loc.EnterRange)
          end
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.RangeTargetMonitor then
          self._wtPCInteractTxt:SetText(Module.Range.Config.Loc.RangeTargetSetting)
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.RangeAssembleEntrace then
          self._wtPCInteractTxt:SetText(Module.Range.Config.Loc.RangeAssembleEntrace)
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.RangeShowEquipView then
          self._wtPCInteractTxt:SetText(Module.Range.Config.Loc.RangeShowEquipView)
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.CollectionRoomExit then
          self._wtPCInteractTxt:SetText(Module.CollectionRoom.Config.Loc.LeaveCollectionRoom)
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.CollectionRoomManage then
          self._wtPCInteractTxt:SetText(Module.CollectionRoom.Config.Loc.ManageCollection)
        else
          self._wtPCInteractTxt:SetText(Module.IrisSafeHouse.Config.Loc.Trade)
        end
        self._wtPCInteractTip:SelfHitTestInvisible()
        UDFMGameplayDelegates.Get(GetGameInstance()).SafeHouseInteractTip:Clear()
        UDFMGameplayDelegates.Get(GetGameInstance()).SafeHouseInteractTip:Add(self._StartInteract, self)
        if WidgetUtil.IsGamepad() then
          self.bIsOpenGamepadInteractTip = true
          UDFMGameplayDelegates.Get(GetGameInstance()):TryCallSafeHouseInteractTipsShow(true)
          if not hasdestroy(self._wtKeyIconBox) then
            self._wtKeyIconBox:InitAllKeyIcons()
          end
        end
      else
        if customTitle then
          self._wtIconImg:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/SaferoomHUD/BakedSprite/SaferoomHUD_Icon_0304.SaferoomHUD_Icon_0304'")
          self._wtInteractionText:SetText(customTitle)
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.Device then
          self._wtIconImg:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/SaferoomHUD/BakedSprite/SaferoomHUD_Icon_0304.SaferoomHUD_Icon_0304'")
          self._wtInteractionText:SetText(Module.IrisSafeHouse.Config.Loc.Open)
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.RangeEntrance then
          self._wtIconImg:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/GunStand/BakedSprite/GunStand_Btn_24.GunStand_Btn_24'")
          if Server.IrisSafeHouseServer.bIsInRange then
            self._wtInteractionText:SetText(Module.Range.Config.Loc.LeaveRange)
          else
            self._wtInteractionText:SetText(Module.Range.Config.Loc.EnterRange)
          end
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.RangeTargetMonitor then
          self._wtIconImg:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/GunStand/BakedSprite/GunStand_Btn_24.GunStand_Btn_24'")
          self._wtInteractionText:SetText(Module.Range.Config.Loc.RangeTargetSetting)
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.RangeAssembleEntrace then
          self._wtIconImg:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_SafeRoom3D_Icon_0003.CommonHall_SafeRoom3D_Icon_0003'", false)
          self._wtInteractionText:SetText(Module.Range.Config.Loc.RangeAssembleEntrace)
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.RangeShowEquipView then
          self._wtIconImg:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/HUD/BakedSprite/HUD_SpecialButton_Icon_0031.HUD_SpecialButton_Icon_0031'")
          self._wtInteractionText:SetText(Module.Range.Config.Loc.RangeShowEquipView)
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.CollectionRoomExit then
          self._wtIconImg:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/SaferoomHUD/BakedSprite/SaferoomHUD_Icon_0304.SaferoomHUD_Icon_0304'")
          self._wtInteractionText:SetText(Module.CollectionRoom.Config.Loc.LeaveCollectionRoom)
        elseif operatorType == Module.IrisSafeHouse.Config.EInteractorType.CollectionRoomManage then
          self._wtIconImg:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_CollectionRoom_Icon_0001.CommonHall_CollectionRoom_Icon_0001'")
          self._wtInteractionText:SetText(Module.CollectionRoom.Config.Loc.ManageCollection)
        else
          self._wtIconImg:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/SaferoomHUD/BakedSprite/SaferoomHUD_Icon_0303.SaferoomHUD_Icon_0303'")
          self._wtInteractionText:SetText(Module.IrisSafeHouse.Config.Loc.Trade)
        end
        self:StopAllAnimations()
        self._wtMobileInteratPanel:SelfHitTestInvisible()
        self:PlayAnimation(self.WBP_Interact_SafeHouse_2_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
      end
    end
  else
    if IsHD() then
      self._wtPCInteractTip:Collapsed()
      UDFMGameplayDelegates.Get(GetGameInstance()).SafeHouseInteractTip:Clear()
      UDFMGameplayDelegates.Get(GetGameInstance()):TryCallSafeHouseInteractTipsShow(false)
      self.bIsOpenGamepadInteractTip = false
    else
      self:StopAllAnimations()
      self._wtMobileInteratPanel:SelfHitTestInvisible()
      self:PlayAnimation(self.WBP_Interact_SafeHouse_2_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
    Module.IrisSafeHouse.Field:SetOperatingOperator(nil)
  end
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 272-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:_OnAssemblySquadPickOpen]
SafeHouseInteractorCommon_truncated.OnAssemblySquadPickOpen = function(self)
  logerror("[v_dzhanshen] SafeHouseInteractorCommonView:_OnAssemblySquadPickOpen")
  self._wtMainPanel:Collapsed()
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 278-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:_OnAssemblySquadPickClose]
SafeHouseInteractorCommon_truncated.OnAssemblySquadPickClose = function(self)
  logerror("[v_dzhanshen] SafeHouseInteractorCommonView:_OnAssemblySquadPickClose")
  self._wtMainPanel:SelfHitTestInvisible()
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 284-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:_OnInputTypeChanged]
SafeHouseInteractorCommon_truncated.OnInputTypeChanged = function(self, inputType)
  if not hasdestroy(self._wtKeyIconBox) then
    self._wtKeyIconBox:InitAllKeyIcons()
  end
end

-- Original source @SafeHouseInteractorCommonView.lua, lines 291-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorCommon<truncated>][string:_ResetOperators]
SafeHouseInteractorCommon_truncated.ResetOperators = function(self)
  Module.IrisSafeHouse.Field:ClearAllOperators()
  Module.IrisSafeHouse.Field:SetOperatingOperator(nil)
end

return SafeHouseInteractorCommon_truncated
