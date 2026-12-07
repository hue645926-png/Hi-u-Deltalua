-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD
-- Debug sources: @SOLHealthPartBtn3_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthPartBtn3_HD = {}

-- Original source @SOLHealthPartBtn3_HD.lua, lines 15-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:Ctor]
SOLHealthPartBtn3_HD.Ctor = function(self, cppIns, wtlineWidget, characterPart, BPBuffItemClass)
  self._cppIns = cppIns
  self._wtBtn = cppIns.wtButton
  self._wtBtn.OnClicked:Add(CreateCallBack(self.OnClickEvent, self))
  self._wtHealingImg = cppIns.wtHealingImg
  self._wtNameTxt = cppIns.wtNameTxt
  self._wtBuffContent = cppIns.wtBuffContent
  self._wtLineWidget = wtlineWidget
  self.healthPart = characterPart
  self.buffDatas = {}
  self._wtBuffLists = {}
  self._wtBuffItemClass = BPBuffItemClass
  self.OnClickFun = nil
  self.buffNeedUpdate = true
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:OnShow]
SOLHealthPartBtn3_HD.OnShow = function(self)
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 41-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:OnClickEvent]
SOLHealthPartBtn3_HD.OnClickEvent = function(self)
  self._bCheck = not self._bCheck
  if self.OnClickFun then
    self.OnClickFun(self, self.healthPart)
  end
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 48-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:BindDataFromOtherWidget]
SOLHealthPartBtn3_HD.BindDataFromOtherWidget = function(self, existWidget)
  self:BindData(existWidget.listenBuffId)
  self:SetHealthState(existWidget.healthState)
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 52-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:BindData]
SOLHealthPartBtn3_HD.BindData = function(self, listenBuffId)
  self:RefershBuffWidget()
  self.buffNeedUpdate = false
  self._wtNameTxt:SetText(Module.SOLHealthSystem.Config.CharacterPartText[self.healthPart])
  self:MarkBuffDirty()
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 60-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:SetProtected]
SOLHealthPartBtn3_HD.SetProtected = function(self, bProtectPart)
  if bProtectPart then
    self._cppIns.DFImage_Bg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._cppIns.DFImage_Icon:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._cppIns.DFImage_Icon:SetVisibility(ESlateVisibility.Collapsed)
    self._cppIns.DFImage_Bg:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 69-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:Update]
SOLHealthPartBtn3_HD.Update = function(self, t)
  if self.buffNeedUpdate then
    self.buffNeedUpdate = false
    self:RefershBuffWidget()
  end
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 78-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:SetHealthState]
SOLHealthPartBtn3_HD.SetHealthState = function(self, healthState)
  if healthState ~= ECharacterPartHealthState.Fine then
    self._cppIns:BP_Set_Type(0)
  else
    self._cppIns:BP_Set_Type(1)
  end
  self:SetLineWidgetHealthState(healthState)
  self.healthState = healthState
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 88-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:SetLineWidgetHealthState]
SOLHealthPartBtn3_HD.SetLineWidgetHealthState = function(self, healthState)
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:MarkBuffDirty]
SOLHealthPartBtn3_HD.MarkBuffDirty = function(self)
  self.buffNeedUpdate = true
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 108-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:OnCharacterBuffAdd]
SOLHealthPartBtn3_HD.OnCharacterBuffAdd = function(self, buffId, clientBuff)
  if clientBuff.CharacterPart == self.healthPart then
    self:MarkBuffDirty()
  end
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 114-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:OnCharacterBuffRemove]
SOLHealthPartBtn3_HD.OnCharacterBuffRemove = function(self, buffId, bPause, characterPart)
  if characterPart == self.healthPart then
    self:MarkBuffDirty()
  end
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 121-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:SetSelect]
SOLHealthPartBtn3_HD.SetSelect = function(self, bSelect)
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 146-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:RefershBuffWidget]
SOLHealthPartBtn3_HD.RefershBuffWidget = function(self)
  local function AddNewWidget()
    local widget = UWidgetBlueprintLibrary.Create(self._cppIns, self._wtBuffItemClass, nil)
    
    widget.BoxSize = FVector2D(64, 64)
    self._wtBuffContent:AddChild(widget)
    local luaWidget = CharacterBuffItemPC:NewIns(widget)
    luaWidget:GetUWidget().OnClickEvent:Add(CreateCPlusCallBack(self.OnPressBuffItem, self))
    luaWidget:GetUWidget().HoverdEvent:Add(CreateCPlusCallBack(self.OnHoverBuffItem, self))
    luaWidget:GetUWidget().UnHoverdEvent:Add(CreateCPlusCallBack(self.OnUnHoverBuffItem, self))
    table.insert(self._wtBuffLists, luaWidget)
    return luaWidget
  end

  local lastIndex = 0
  local buffDataArray = SOLHealthSystemLogic.GetLastestBuffs(Module.SOLHealthSystem.Field.character, 3, self.healthPart)
  self.buffDatas = buffDataArray
  if buffDataArray then
    for index, buffData in ipairs(buffDataArray) do
      local widget
      if index <= #self._wtBuffLists then
        widget = self._wtBuffLists[index]
      else
        widget = AddNewWidget()
      end
      widget:BindBuffData(buffData.data, buffData.num)
      lastIndex = index
    end
    for i = lastIndex + 1, #self._wtBuffLists do
      if self._wtBuffLists[i] then
        self._wtBuffLists[i]:Hide()
      end
    end
  end
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 184-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:OnHoverBuffItem]
SOLHealthPartBtn3_HD.OnHoverBuffItem = function(self, CppBuffItemView)
  local buffId = CppBuffItemView.Data.BuffId
  local MedItemsMap = Module.SOLHealthSystem.Field.MedItemsMap
  local buffRow = ItemConfigTool.GetBuffById(buffId)
  local bHasOperationKits = false
  if MedItemsMap[EItemHealthSubType.OperationKits] and #MedItemsMap[EItemHealthSubType.OperationKits] > 0 then
    bHasOperationKits = true
  end
  local tempSummaryList
  if not self._testTipsHandle then
    if bHasOperationKits then
      local itemActionName = "UseItem"
      if MedItemsMap[EItemHealthSubType.OperationKits][1].id == 14030000001 then
        itemActionName = "UseItem_OperationKit01"
      elseif MedItemsMap[EItemHealthSubType.OperationKits][1].id == 14030000002 then
        itemActionName = "UseItem_OperationKit02"
      elseif MedItemsMap[EItemHealthSubType.OperationKits][1].id == 14030000003 then
        itemActionName = "UseItem_OperationKit03"
      end
      self._testTipsHandle = Module.CommonTips:ShowAssembledTips({
        {
          id = UIName2ID.Assembled_CommonMessageTips_V2,
          data = {
            textContent = buffRow.Description
          }
        },
        {
          id = UIName2ID.Assembled_CommonKeyTips_V2,
          data = {
            summaryList = {
              {actionName = itemActionName}
            }
          }
        }
      })
    else
      self._testTipsHandle = Module.CommonTips:ShowAssembledTips({
        {
          id = UIName2ID.Assembled_CommonMessageTips_V2,
          data = {
            textContent = buffRow.Description
          }
        },
        {
          id = UIName2ID.Assembled_CommonKeyTips_V2,
          data = {
            smallTipList = {
              smallTip = Module.SOLHealthSystem.Config.Loc.NeedOperationKits,
              styleRowId = "C004"
            }
          }
        }
      })
    end
  end
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 234-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:OnUnHoverBuffItem]
SOLHealthPartBtn3_HD.OnUnHoverBuffItem = function(self, buffItemView)
  if self._testTipsHandle then
    Module.CommonTips:RemoveAssembledTips(self._testTipsHandle)
    self._testTipsHandle = nil
  end
end

-- Original source @SOLHealthPartBtn3_HD.lua, lines 240-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthPartBtn3_HD][string:OnPressBuffItem]
SOLHealthPartBtn3_HD.OnPressBuffItem = function(self, bPress, buffItemView)
  if not bPress then
    return
  end
  local MedItemsMap = Module.SOLHealthSystem.Field.MedItemsMap
  if MedItemsMap[EItemHealthSubType.OperationKits] and #MedItemsMap[EItemHealthSubType.OperationKits] > 0 then
    local item = MedItemsMap[EItemHealthSubType.OperationKits][1]
    Module.SOLHealthSystem.Field.curWantUsePart = self.healthPart
    SOLHealthSystemLogic.UseItem(item)
  end
end

return SOLHealthPartBtn3_HD
