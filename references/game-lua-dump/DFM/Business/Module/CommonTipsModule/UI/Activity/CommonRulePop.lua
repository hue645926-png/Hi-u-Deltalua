-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop
-- Debug sources: @CommonRulePop.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonRulePop = {}

-- Original source @CommonRulePop.lua, lines 35-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:Ctor]
CommonRulePop.Ctor = function(self)
  self._wtTextBox = self:Wnd("DFScrollBox", UIWidgetBase)
  self._wtTextContent = self:Wnd("DFCommonRichTextBlock", UITextBlock)
  self._scrollHelper1 = AnalogScrollHelper.New(self, self._wtTextBox)
  self._wtCardBox = self:Wnd("DFScrollBox_46", UIWidgetBase)
  self._wtCardTextSlot = self:Wnd("DFNamedSlot_314", UINamedSlot)
  self._scrollHelper2 = AnalogScrollHelper.New(self, self._wtCardBox)
  self._wtCard1 = self:Wnd("WBP_CommonInstructionPop_Illustration", CommonRuleCard)
  self._wtCard2 = self:Wnd("WBP_CommonInstructionPop_Illustration_1", CommonRuleCard)
  self._wtCard3 = self:Wnd("WBP_CommonInstructionPop_Illustration_2", CommonRuleCard)
  self._wtCard4 = self:Wnd("WBP_CommonInstructionPop_Illustration_3", CommonRuleCard)
  self._wtCardList = {
    [1] = self._wtCard1,
    [2] = self._wtCard2,
    [3] = self._wtCard3,
    [4] = self._wtCard4
  }
  self._wtCommonPopWin = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  self._wtCommonPopWin:BindCloseCallBack(CreateCallBack(self.OnCloseBtnClicked, self))
  self._wtCommonPopWin:SetBackgroudClickable(true)
  self._wtTitleTabGroup = UIUtil.WndTabGroupBox(self, "wtDFTabV3GroupBoxClass3Dynamic", self._OnGroupBoxCount, self._OnGroupBoxWidget, self._OnGroupBoxIndexChanged)
  if IsHD() and self._wtTitleTabGroup then
    self._wtTabKeyIconLeft = self._wtTitleTabGroup:Wnd("WBP_GamepadKeyIconBox_Left", HDKeyIconBox)
    self._wtTabKeyIconRight = self._wtTitleTabGroup:Wnd("WBP_GamepadKeyIconBox_Right", HDKeyIconBox)
  end
end

-- Original source @CommonRulePop.lua, lines 78-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:OnInitExtraData]
CommonRulePop.OnInitExtraData = function(self, tabInfos, title)
  if not tabInfos then
    return
  end
  if tabInfos.content or tabInfos.cardInfos then
    self.tabInfos = {tabInfos}
  else
    self.tabInfos = tabInfos or {}
  end
  self.title = title or Module.Activity.Config.Loc.ArkRuleText[1]
  self.curTabIndex = 1
  self.bHasTab = #self.tabInfos > 1
  local sizeTable = {
    [1] = FVector2D(2214.0, 88.0),
    [2] = FVector2D(1107.0, 88.0),
    [3] = FVector2D(738.0, 88.0),
    [4] = FVector2D(553.5, 88.0)
  }
  self._wtTitleTabGroup:SetItemOptionSize(sizeTable[self.bHasTab and #self.tabInfos or 1])
  self:SetIllustration(self.bHasTab and 0 or 1)
end

-- Original source @CommonRulePop.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:OnOpen]
CommonRulePop.OnOpen = function(self)
  self:SetAllText()
end

-- Original source @CommonRulePop.lua, lines 109-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:OnShowBegin]
CommonRulePop.OnShowBegin = function(self)
  self:InitGamepad()
  self:RefreshUI()
  self._scrollHelper1:OnShowBegin()
  self._scrollHelper2:OnShowBegin()
end

-- Original source @CommonRulePop.lua, lines 116-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:OnShow]
CommonRulePop.OnShow = function(self)
  if type(self._wtCommonPopWin.SetTitle) ~= "function" then
    return
  end
  self._wtCommonPopWin:SetTitle(self:LocalizeText(self.title))
end

-- Original source @CommonRulePop.lua, lines 121-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:OnHideBegin]
CommonRulePop.OnHideBegin = function(self)
  self:DisableGamepad()
  self._scrollHelper1:OnHideBegin()
  self._scrollHelper2:OnHideBegin()
end

-- Original source @CommonRulePop.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:_OnGroupBoxCount]
CommonRulePop.OnGroupBoxCount = function(self)
  return self.bHasTab and #self.tabInfos or 1
end

-- Original source @CommonRulePop.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:_OnGroupBoxWidget]
CommonRulePop.OnGroupBoxWidget = function(self, position, itemWidget)
  itemWidget:SetMainTitle(self.tabInfos[position + 1].title)
end

-- Original source @CommonRulePop.lua, lines 141-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:_OnGroupBoxIndexChanged]
CommonRulePop.OnGroupBoxIndexChanged = function(self, position)
  self.curTabIndex = position + 1
  self:RefreshUI()
end

-- Original source @CommonRulePop.lua, lines 146-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:RefreshUI]
CommonRulePop.RefreshUI = function(self)
  self._wtTextBox:Collapsed()
  self._wtCardBox:Collapsed()
  local tabInfo = self.tabInfos[self.curTabIndex]
  local bIsCard = tabInfo and tabInfo.cardInfos and #tabInfo.cardInfos > 0
  if bIsCard then
    self._wtCardBox:Visible()
    for i = 1, 4 do
      if tabInfo.cardInfos and tabInfo.cardInfos[i] then
        self._wtCardList[i]:Visible()
        self._wtCardList[i]:RefreshInfo(tabInfo.cardInfos[i])
      else
        self._wtCardList[i]:Collapsed()
      end
    end
    self:AddTextSubUI(tabInfo)
  else
    self._wtTextBox:Visible()
    self._wtTextContent:Visible()
    self._wtTextContent:SetText(tabInfo.content)
  end
end

-- Original source @CommonRulePop.lua, lines 176-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:AddTextSubUI]
CommonRulePop.AddTextSubUI = function(self, tabInfo)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtCardTextSlot)
  local assembledList = {}
  if tabInfo.contentTitle then
    assembledList = {
      id = UIName2ID.Assembled_CommonMessageTips_V6,
      data = {
        name = tabInfo.contentTitle,
        nameStyleRowId = "C001",
        nameFontStyleId = "Header4_32pt",
        desc = tabInfo.content,
        descStyleRowId = "C000",
        descFontStyleId = "Body4_28pt",
        IsHide = true
      }
    }
  elseif tabInfo.content then
    assembledList = {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = tabInfo.content,
        styleRowId = "C000",
        fontStyleId = "Body4_28pt"
      }
    }
  else
    self._wtCardTextSlot:Collapsed()
    return
  end
  self._wtCardTextSlot:SelfHitTestInvisible()
  Facade.UIManager:AddSubUI(self, assembledList.id, self._wtCardTextSlot, 0, assembledList.data)
end

-- Original source @CommonRulePop.lua, lines 211-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:SetAllText]
CommonRulePop.SetAllText = function(self)
end

-- Original source @CommonRulePop.lua, lines 214-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:LocalizeText]
CommonRulePop.LocalizeText = function(self, txt)
  if txt and type(txt) == "string" and string.starts_with(txt, "LOC_") then
    return LocalizeTool.GetTransStr(txt)
  end
  return txt or ""
end

-- Original source @CommonRulePop.lua, lines 223-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:OnNavBack]
CommonRulePop.OnNavBack = function(self)
  self:OnCloseBtnClicked()
  return true
end

-- Original source @CommonRulePop.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:OnCloseBtnClicked]
CommonRulePop.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonRulePop.lua, lines 232-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:InitGamepad]
CommonRulePop.InitGamepad = function(self)
  if not IsHD() or not self.bHasTab then
    return
  end
  self:DisableGamepad()
  if not self._switchTabHandlers then
    self._switchTabHandlers = {
      self:AddInputActionBinding("Common_SwitchToPrevTab_Trigger", EInputEvent.IE_Pressed, self._wtTitleTabGroup.OnPrev, self._wtTitleTabGroup, EDisplayInputActionPriority.UI_Pop),
      self:AddInputActionBinding("Common_SwitchToNextTab_Trigger", EInputEvent.IE_Pressed, self._wtTitleTabGroup.OnNext, self._wtTitleTabGroup, EDisplayInputActionPriority.UI_Pop)
    }
  end
  if self._wtTabKeyIconLeft then
    self._wtTabKeyIconLeft:SelfHitTestInvisible()
    self._wtTabKeyIconLeft:SetOnlyDisplayOnGamepad(true)
    self._wtTabKeyIconLeft:InitByDisplayInputActionName("Common_SwitchToPrevTab_Trigger", true, 0, false)
  end
  if self._wtTabKeyIconRight then
    self._wtTabKeyIconRight:SelfHitTestInvisible()
    self._wtTabKeyIconRight:SetOnlyDisplayOnGamepad(true)
    self._wtTabKeyIconRight:InitByDisplayInputActionName("Common_SwitchToNextTab_Trigger", true, 0, false)
  end
end

-- Original source @CommonRulePop.lua, lines 257-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRulePop][string:DisableGamepad]
CommonRulePop.DisableGamepad = function(self)
  if not IsHD() or not self.bHasTab then
    return
  end
  if self._switchTabHandlers then
    for key, value in pairs(self._switchTabHandlers) do
      self:RemoveInputActionBinding(value)
    end
    self._switchTabHandlers = nil
  end
end

return CommonRulePop
