-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthUseItemR<truncated>
-- Debug sources: @SOLHealthUseItemRow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthUseItemR_truncated = {}

-- Original source @SOLHealthUseItemRow.lua, lines 21-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthUseItemR<truncated>][string:Ctor]
SOLHealthUseItemR_truncated.Ctor = function(self, cppIns)
  self._cppIns = cppIns
  self._wtCommonItem = cppIns.WBP_CommonItemTemplate
  self.wtButton = cppIns.WBP_CommonButtonV3S1.DFCommonButton.ButtonInternal
  self._useButtonTxt = cppIns.WBP_CommonButtonV3S1
  self.bPlayAnim = false
  self._wtImage_Line = cppIns.Image_Line
  self._bShowImageLine = nil
  self._ItemViewUseAnimClass = cppIns.UseAnimCompClass
  self._healthMainView = nil
end

-- Original source @SOLHealthUseItemRow.lua, lines 42-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthUseItemR<truncated>][string:CreateItemViewUseAnim]
SOLHealthUseItemR_truncated.CreateItemViewUseAnim = function(self, dynamicWidgets)
  if self._ItemViewUseAnim == nil and #dynamicWidgets == 0 then
    local widget = self._healthMainView:OnAddItemViewUseAnim(self._cppIns.UseAnimSlot)
    local slot = self._cppIns.UseAnimSlot:AddChild(widget)
    local commonAnchor = FAnchors()
    commonAnchor.Minimum = FVector2D(0, 0)
    commonAnchor.Maximum = FVector2D(1, 1)
    slot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
    slot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
    widget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._ItemViewUseAnim = widget
    table.insert(dynamicWidgets, widget)
  else
    self._ItemViewUseAnim = dynamicWidgets[1]
  end
end

-- Original source @SOLHealthUseItemRow.lua, lines 62-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthUseItemR<truncated>][string:UpdateWidget]
SOLHealthUseItemR_truncated.UpdateWidget = function(self, itemBase, preUseItemInfo, bShowImageLine, dynamicWidgets)
  local itemConfig = ItemConfigTool.GetItemConfigById(itemBase.id)
  local itemHealthTable = Facade.TableManager:GetTable("ItemHealth")
  local itemHealthRow = itemHealthTable[tostring(itemBase.id)]
  if itemConfig then
    self._cppIns.wtItemName:SetText(itemConfig.Name)
    if itemHealthRow then
      self._cppIns.ItemDetail:SetText(itemHealthRow.FunctionDes)
    end
    if self._wtCommonItem then
      self._wtCommonItem:InitItem(itemBase)
    else
      logerror("SOLHealth _wtCommonItem == nil")
    end
  end
  local UseItemState = preUseItemInfo.UseItemState
  if preUseItemInfo.PreUseItemGID == 0 or preUseItemInfo.PreUseItemGID ~= itemBase.gid then
    self.bUsing = false
  elseif UseItemState == ERepUseItemState.Using then
    self.bUsing = true
  else
    self.bUsing = false
  end
  if 0 < #dynamicWidgets then
    self._ItemViewUseAnim = dynamicWidgets[1]
  end
  if self.bUsing then
    self:CreateItemViewUseAnim(dynamicWidgets)
    if self._ItemViewUseAnim then
      self._ItemViewUseAnim:BindItem(itemBase)
    end
    if self._useButtonTxt.BP_SetMainTitle then
      self._useButtonTxt:BP_SetMainTitle(Module.SOLHealthSystem.Config.Loc.ItemCancelBtn)
    end
    if self._ItemViewUseAnim then
      self._ItemViewUseAnim:EnableComponent(true)
    end
  else
    if self._useButtonTxt.BP_SetMainTitle then
      self._useButtonTxt:BP_SetMainTitle(Module.SOLHealthSystem.Config.Loc.ItemCanUseBtn)
    end
    if self._ItemViewUseAnim then
      self._ItemViewUseAnim:EnableComponent(false)
    end
  end
  if bShowImageLine ~= self._bShowImageLine then
    self._bShowImageLine = bShowImageLine
    if self._bShowImageLine then
      self._wtImage_Line:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wtImage_Line:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  self.itemBase = itemBase
end

-- Original source @SOLHealthUseItemRow.lua, lines 133-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthUseItemR<truncated>][string:BindDelegate]
SOLHealthUseItemR_truncated.BindDelegate = function(self, onClickFun)
  self.OnClickFun = onClickFun
  self.wtButton.OnClicked:Clear()
  self.wtButton.OnClicked:Add(onClickFun)
end

-- Original source @SOLHealthUseItemRow.lua, lines 139-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthUseItemR<truncated>][string:ShowAnim]
SOLHealthUseItemR_truncated.ShowAnim = function(self)
  self._cppIns:PlayAnimation(self._cppIns.WBP_Healthy_BoxS2_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self.bPlayAnim = true
end

return SOLHealthUseItemR_truncated
