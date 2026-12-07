-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel
-- Debug sources: @LootPickupTitlePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootPickupTitlePanel = {}

-- Original source @LootPickupTitlePanel.lua, lines 37-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:Ctor]
LootPickupTitlePanel.Ctor = function(self)
  self.bpTypeIndex = -1
  self.deadbody = nil
  self._wtLootMarkBtn = self:Wnd("wtLootMarkBtn", DFCommonButtonOnly)
  if IsHD() then
    self._wtLootMarkBtn:Collapsed()
  else
    self._wtLootMarkBtn:Visible()
    self._wtLootMarkBtn:Event("OnClicked", self._OnLootMarkBtnClicked, self)
  end
  self._wtMainText = self:Wnd("wtMainText", UITextBlock)
  self._wtDFHorizontalBox = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
  self._wtMainText_1 = self:Wnd("wtMainText_1", UITextBlock)
  self._wtImage = self:Wnd("DFImage_83", UIImage)
  self._wtDFCanvasPanel_0 = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  self._wtDFImage_SendGift = self:Wnd("DFImage_77", UIImage)
  self._wtDFImage_Fallout = self:Wnd("DFImage_51", UIImage)
  self._wtCommonCheckInstruction = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  if IsHD() then
    self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_180", self._OnHovered, self._OnUnhovered, nil)
  else
    self._wtDFTipsAnchor = self:Wnd("DFTipsAnchor_180", UIWidgetBase)
    self._wtCommonCheckInstruction:SetCallback(self._OnCheckStateChanged, self)
  end
end

-- Original source @LootPickupTitlePanel.lua, lines 65-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:OnShowBegin]
LootPickupTitlePanel.OnShowBegin = function(self)
  if not IsHD() then
    if ItemOperaTool.bIsInCollectionRoom or Facade.GameFlowManager:IsInOBMode() then
      self._wtLootMarkBtn:Collapsed()
    else
      self._wtLootMarkBtn:Visible()
    end
    if Facade.GameFlowManager:IsInOBMode() then
      self._wtDFCanvasPanel_0:Collapsed()
    else
      self._wtDFCanvasPanel_0:SelfHitTestInvisible()
    end
  end
  local box = Server.LootingServer:GetCurrentInteractingBox()
  if box and box.GetPickupBoxType and box:GetPickupBoxType() == EPickupBoxType.EPickupBoxType_SendGiftBox then
    self._wtDFImage_SendGift:SelfHitTestInvisible()
    self._wtCommonCheckInstruction:SelfHitTestInvisible()
  else
    self._wtDFImage_SendGift:Collapsed()
    self._wtCommonCheckInstruction:Collapsed()
  end
end

-- Original source @LootPickupTitlePanel.lua, lines 88-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:OnShow]
LootPickupTitlePanel.OnShow = function(self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootObjHasUnSearchedItemStateChange, self._OnLootObjHasUnSearchedItemStateChange, self)
  self:AddLuaEvent(LootingConfig.Events.evtAutoLootStateChange, self._OnAutoLootStateChange, self)
  self:RefreshAnimPlayState()
end

-- Original source @LootPickupTitlePanel.lua, lines 94-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:OnHide]
LootPickupTitlePanel.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self:SwitchToAnimPlayState(EAnimPlayState.Stop)
  self:_OnHideDescriptionTip()
  if isvalid(self.deadbody) then
    self.deadbody.OnCurrentSearchingPlayerChange:Clear()
    self.deadbody = nil
  end
end

-- Original source @LootPickupTitlePanel.lua, lines 104-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:InitPanel]
LootPickupTitlePanel.InitPanel = function(self, type, interactors)
  local bpTypeIndex = 0
  local bDropContainer = false
  local mainTxt, subTxt
  if type == EGamePickupType.NearbyPickups then
    bpTypeIndex = LootPickupTitlePanel.TypeIndex.NearbyPickups
    mainTxt = LootingConfig.Loc.LootPickupTitle_NearbyPickups
  elseif type == EGamePickupType.SceneBox then
    bpTypeIndex = LootPickupTitlePanel.TypeIndex.OpenBox
    local box = interactors[1]
    mainTxt = box:GetItemName()
    local hasFallout = false
    if isvalid(box) then
      local radiationComp = box:GetComponentByClass(URadiationSourceComponent)
      if isvalid(radiationComp) then
        hasFallout = true
      end
    end
    if hasFallout then
      if self._wtDFImage_Fallout then
        self._wtDFImage_Fallout:SelfHitTestInvisible()
      end
    elseif self._wtDFImage_Fallout then
      self._wtDFImage_Fallout:Collapsed()
    end
  elseif type == EGamePickupType.DropContainer then
    bpTypeIndex = LootPickupTitlePanel.TypeIndex.DropContainer
    bDropContainer = true
    local box = interactors[1]
    mainTxt = box:GetItemName()
  elseif type == EGamePickupType.NearbyDeadBody then
    local deadbody = interactors[1]
    mainTxt = LootingConfig.Loc.LootPickupTitle_Loot
    self.deadbody = deadbody
    if deadbody:IsNormalAIDeadbody() then
      bpTypeIndex = LootPickupTitlePanel.TypeIndex.DeadbodyAI
    else
      bpTypeIndex = LootPickupTitlePanel.TypeIndex.DeadbodyPlayer
    end
  end
  self.bpTypeIndex = bpTypeIndex
  self:SetCppValue("Type", bpTypeIndex)
  self:SetStyle()
  if mainTxt then
    self._wtMainText:SetText(mainTxt)
  end
  if self.bpTypeIndex == LootPickupTitlePanel.TypeIndex.DeadbodyPlayer then
    self:_OnCurrentSearchingPlayerChange()
  end
  self:RefreshAnimPlayState()
end

-- Original source @LootPickupTitlePanel.lua, lines 170-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:CheckSearchState]
LootPickupTitlePanel.CheckSearchState = function(self)
  self:PlayWidgetAnim(self.WBP_LootingPickAvaTar_Pc_Search)
end

-- Original source @LootPickupTitlePanel.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:PlaySearchDoneAnim]
LootPickupTitlePanel.PlaySearchDoneAnim = function(self)
end

-- Original source @LootPickupTitlePanel.lua, lines 182-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:_PlayerIconUrlCallback]
LootPickupTitlePanel.PlayerIconUrlCallback = function(self, profileImg)
end

-- Original source @LootPickupTitlePanel.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:_OnLootMarkBtnClicked]
LootPickupTitlePanel.OnLootMarkBtnClicked = function(self)
  LootingMarkItemLogic.EnterMarkSelectionMode()
end

-- Original source @LootPickupTitlePanel.lua, lines 193-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:_OnCurrentSearchingPlayerChange]
LootPickupTitlePanel.OnCurrentSearchingPlayerChange = function(self)
  if isvalid(self.deadbody) then
    local playerUin = Facade.GameFlowManager:GetPlayerUin()
    if self.deadbody.CurrentSearchingPlayerUin == playerUin then
    end
  end
end

-- Original source @LootPickupTitlePanel.lua, lines 202-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:_GetDeadbodyCurrencyTxt]
LootPickupTitlePanel.GetDeadbodyCurrencyTxt = function(self)
  local currencyIconTxt = "<dfmrichtext type=\"img\" width=\"36\" height=\"36\" id=\"allBankNote\"/>"
  local currency = math.round(ShopStationLogic.GetDeadbodyCurrency())
  return string.format("%s %d", currencyIconTxt, currency)
end

-- Original source @LootPickupTitlePanel.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:_OnLootObjHasUnSearchedItemStateChange]
LootPickupTitlePanel.OnLootObjHasUnSearchedItemStateChange = function(self)
  self:RefreshAnimPlayState()
end

-- Original source @LootPickupTitlePanel.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:_OnAutoLootStateChange]
LootPickupTitlePanel.OnAutoLootStateChange = function(self, bInAutoLootState)
  self:RefreshAnimPlayState()
end

-- Original source @LootPickupTitlePanel.lua, lines 216-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:RefreshAnimPlayState]
LootPickupTitlePanel.RefreshAnimPlayState = function(self)
  if Module.Looting:IsInAutoLootState() then
    self:SwitchToAnimPlayState(EAnimPlayState.AutoLoot)
  else
    local animPlayState = self:GetAnimPlayState()
    if Server.LootingServer:CheckLootObjHasUnSearchedItem() then
      if animPlayState == EAnimPlayState.Out or animPlayState == EAnimPlayState.Stop or animPlayState == EAnimPlayState.AutoLoot then
        self:SwitchToAnimPlayState(EAnimPlayState.In)
      end
    elseif animPlayState == EAnimPlayState.In or animPlayState == EAnimPlayState.Loop then
      self:SwitchToAnimPlayState(EAnimPlayState.Out)
    else
      self:SwitchToAnimPlayState(EAnimPlayState.Stop)
    end
  end
end

-- Original source @LootPickupTitlePanel.lua, lines 235-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:OnAnimFinished]
LootPickupTitlePanel.OnAnimFinished = function(self, anim)
  if Module.Looting:IsInAutoLootState() then
    self:SwitchToAnimPlayState(EAnimPlayState.AutoLoot)
    return
  end
  if anim == self.WBP_LootingPickAvaTar_in then
    self:SwitchToAnimPlayState(EAnimPlayState.Loop)
  end
  if anim == self.WBP_LootingPickAvaTar_out then
    self:SwitchToAnimPlayState(EAnimPlayState.Stop)
  end
end

-- Original source @LootPickupTitlePanel.lua, lines 248-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:GetAnimPlayState]
LootPickupTitlePanel.GetAnimPlayState = function(self)
  if self:IsAnimationPlayingExactly(self.WBP_LootingPickAvaTar_in) then
    return EAnimPlayState.In
  end
  if self:IsAnimationPlayingExactly(self.WBP_LootingPickAvaTar_loop) then
    return EAnimPlayState.Loop
  end
  if self:IsAnimationPlayingExactly(self.WBP_LootingPickAvaTar_out) then
    return EAnimPlayState.Out
  end
  if self:IsAnimationPlayingExactly(self.WBP_LootingPickAvaTar_loop_01) then
    return EAnimPlayState.AutoLoot
  end
  return EAnimPlayState.Stop
end

-- Original source @LootPickupTitlePanel.lua, lines 264-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:SwitchToAnimPlayState]
LootPickupTitlePanel.SwitchToAnimPlayState = function(self, animPlayState)
  if animPlayState == EAnimPlayState.Stop then
    self:StopAllAnimations()
    self._wtMainText:SelfHitTestInvisible()
    self._wtDFHorizontalBox:Collapsed()
    return
  end
  if self:GetAnimPlayState() == animPlayState then
    return
  end
  self:StopAllAnimations()
  if animPlayState == EAnimPlayState.AutoLoot then
    self._wtMainText:Collapsed()
    self._wtDFHorizontalBox:SelfHitTestInvisible()
    self._wtDFHorizontalBox:SetRenderOpacity(1)
    self:SetImageTransformToZero()
    self._wtImage:AsyncSetImagePath(LootingConfig.InAutoLootIcon, false)
    self._wtMainText_1:SetText(LootingConfig.Loc.InAutoLoot)
    self:PlayWidgetAnim(self.WBP_LootingPickAvaTar_loop_01, 0)
    return
  end
  self._wtMainText:Collapsed()
  self._wtDFHorizontalBox:SelfHitTestInvisible()
  self._wtImage:AsyncSetImagePath(LootingConfig.InSearchingIcon, false)
  self._wtMainText_1:SetText(LootingConfig.Loc.InSearching)
  if animPlayState == EAnimPlayState.In then
    self:PlayWidgetAnim(self.WBP_LootingPickAvaTar_in)
  end
  if animPlayState == EAnimPlayState.Loop then
    self:PlayWidgetAnim(self.WBP_LootingPickAvaTar_loop, 0)
  end
  if animPlayState == EAnimPlayState.Out then
    self:PlayWidgetAnim(self.WBP_LootingPickAvaTar_out)
  end
end

-- Original source @LootPickupTitlePanel.lua, lines 300-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:_OnHovered]
LootPickupTitlePanel.OnHovered = function(self)
  self:_OnShowDescriptionTip()
end

-- Original source @LootPickupTitlePanel.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:_OnUnhovered]
LootPickupTitlePanel.OnUnhovered = function(self)
  self:_OnHideDescriptionTip()
end

-- Original source @LootPickupTitlePanel.lua, lines 308-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:_OnCheckStateChanged]
LootPickupTitlePanel.OnCheckStateChanged = function(self, bChecked)
  if bChecked then
    self:_OnShowDescriptionTip()
  else
    self:_OnHideDescriptionTip()
  end
end

-- Original source @LootPickupTitlePanel.lua, lines 316-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:_OnShowDescriptionTip]
LootPickupTitlePanel.OnShowDescriptionTip = function(self)
  self:_OnHideDescriptionTip()
  local contents = {
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = LootingConfig.Loc.SendGiftOpenBoxTips
      }
    }
  }
  self.hoverHandle = Module.CommonTips:ShowAssembledTips(contents, self._wtDFTipsAnchor)
end

-- Original source @LootPickupTitlePanel.lua, lines 329-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupTitlePanel][string:_OnHideDescriptionTip]
LootPickupTitlePanel.OnHideDescriptionTip = function(self)
  if self.hoverHandle then
    self._wtCommonCheckInstruction:SetIsChecked(false, false)
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
end

return LootPickupTitlePanel
