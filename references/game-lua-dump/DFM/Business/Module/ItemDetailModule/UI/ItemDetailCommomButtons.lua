-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons
-- Debug sources: @ItemDetailCommomButtons.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailCommomButtons = {}

-- Original source @ItemDetailCommomButtons.lua, lines 10-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:Ctor]
ItemDetailCommomButtons.Ctor = function(self)
  self._wtBtn0 = self:Wnd("wBtn0", UIButton)
  self._BGImg = self:Wnd("DFImage_BG", UIImage)
  self._wtBtn2Panel = self:Wnd("DFCanvasPanel_0", UIPanel)
  self._wtBtn2 = self:Wnd("WBP_DFCommonButtonV1S2", DFCommonButtonOnly)
  self._wtBtn2:Event("OnClicked", self._OnBtn2Clicked, self)
  self._wtBtn2:Event("OnDeClicked", self._OnBtn2DeClicked, self)
  self._btnChanged = nil
  self._btnRecChanged = nil
  if IsHD() then
    self._wtBtn1 = self:Wnd("wtBtn1", DFCommonButtonOnly)
    self._wtBtn1:SetCanbeFocusable(false)
  end
end

-- Original source @ItemDetailCommomButtons.lua, lines 28-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:OnInitExtraData]
ItemDetailCommomButtons.OnInitExtraData = function(self, itemStruct, btnTypeList, addtionPanelSlot)
  if not itemStruct or not btnTypeList then
    return
  end
  if addtionPanelSlot then
    self._wtAddtionPanelSlot = addtionPanelSlot
  else
    self._wtAddtionPanelSlot = self.addtionPanelSlot
  end
  self._btnTypeList = btnTypeList
  self._itemStruct = itemStruct
  self:InitCommonBtns(self._itemStruct, self._btnTypeList)
end

-- Original source @ItemDetailCommomButtons.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:OnShowBegin]
ItemDetailCommomButtons.OnShowBegin = function(self)
  if IsHD() then
    self:_InitGamepadInputs()
  end
end

-- Original source @ItemDetailCommomButtons.lua, lines 49-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:OnHideBegin]
ItemDetailCommomButtons.OnHideBegin = function(self)
  if IsHD() then
    self:_DisableGamepadInputs()
  end
end

-- Original source @ItemDetailCommomButtons.lua, lines 56-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:OnOpen]
ItemDetailCommomButtons.OnOpen = function(self)
  self:_GetRecNumByList()
  self:InitCommonBtns(self._itemStruct, self._btnTypeList)
end

-- Original source @ItemDetailCommomButtons.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:OnClose]
ItemDetailCommomButtons.OnClose = function(self)
  self:_ResetBtnPosition()
end

-- Original source @ItemDetailCommomButtons.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:ReInit]
ItemDetailCommomButtons.ReInit = function(self, itemStruct, btnTypeList, addtionPanelSlot)
  self:OnInitExtraData(itemStruct, btnTypeList, addtionPanelSlot)
end

-- Original source @ItemDetailCommomButtons.lua, lines 69-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:InitCommonBtns]
ItemDetailCommomButtons.InitCommonBtns = function(self, itemStruct, btnTypeList)
  self._itemStruct = itemStruct
  local btnNum = #btnTypeList
  local bShowSpecBtn = false
  if self.wtBtn0 then
    self.wtBtn0:Collapsed()
  end
  for idx, btnType in ipairs(btnTypeList) do
    local btn = self["wtBtn" .. idx]
    if btn == nil then
      return
    end
    btn:Visible()
    if bShowSpecBtn and btnNum == 2 and idx == btnNum then
      btn:Collapsed()
      btn = self.wtBtn3
      btn:Visible()
    end
    local btnText = ""
    if type(btnType.txt) == GlobalStr.FUNCTION then
      btnText = btnType.txt(self._itemStruct)
      if btnType.txtStyle then
        btnText = string.format(btnType.txtStyle, btnText)
      end
      if btn.SetMainTitle then
        btn:SetMainTitle(btnText)
      else
        btn:SetText(btnText)
      end
    elseif btnType.txt and btnType.txt ~= "" then
      local btnText = btnType.txt
      if btnType.txtStyle then
        btnText = string.format(btnType.txtStyle, btnText)
      end
      if btn.SetMainTitle then
        btn:SetMainTitle(btnText)
      else
        btn:SetText(btnText)
      end
    elseif idx == 1 then
      bShowSpecBtn = true
      btn:Collapsed()
      btn = self.wtBtn0
      btn:Visible()
    end
    local bEnable = true
    if btnType.bEnable == false or type(btnType.bEnable) == GlobalStr.FUNCTION and not btnType.bEnable(self._itemStruct) then
      bEnable = false
    end
    if btn.SetIsEnabled then
      btn:SetIsEnabled(bEnable)
    end
    if btnType.bBtnGrey then
      if btn.SetDisadled then
        btn:SetCppValue("Disabled", true)
        btn:SetDisadled()
      end
      btn.wtCommonBtn:SetIsEnabledStyle(false)
    else
      if btn.SetDisadled then
        btn:SetCppValue("Disabled", false)
        btn:SetDisadled()
      end
      btn.wtCommonBtn:SetIsEnabledStyle(bEnable)
    end
    if btnType.styleIndex then
      if btn.DFCommonButton then
        btn.DFCommonButton:SetIsEnabledStyle(btnType.styleIndex == 0)
      elseif btn.SetBtnStyle then
        btn:SetBtnStyle(btnType.styleIndex)
      end
    elseif btn.SetBtnStyle then
      btn:SetBtnStyle(0)
    end
    if btnType.fOnClick then
      local OnBtnClicked = self._wtAddtionPanelSlot == nil and btnType.fOnClick or function()
        LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_DetailPanel)
        btnType.fOnClick(self._itemStruct, self, self._wtAddtionPanelSlot)
      end
      if btnType.moduleID then
        local moduleData = {
          moduleID = btnType.moduleID,
          fOnClickCallback = OnBtnClicked,
          caller = self,
          bGrey = btnType.bGrey,
          bShowUnlockTips = btnType.bShowUnlockTips,
          bShowUnlockBtnTxt = btnType.bShowUnlockBtnTxt,
          bIntercept = btnType.bIntercept,
          originalEnable = bEnable,
          originalBtnTxt = btnText
        }
        Module.ModuleUnlock:SetButtonModuleUnlock(btn, moduleData)
      else
        btn:RemoveEvent("OnClicked")
        btn:RemoveEvent("OnDeClicked")
        btn:Event("OnClicked", OnBtnClicked, self)
        btn:Event("OnDeClicked", OnBtnClicked, self)
      end
    end
    if self._BGImg then
      if btnType.hideBG then
        self._BGImg:SetVisibility(ESlateVisibility.Collapsed)
      else
        self._BGImg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      end
    end
    Timer.DelayCall(0, function()
      if btnType.PressedSoundNameAudioRes and btn.SetPressedSoundName then
        btn:SetPressedSoundName(btnType.PressedSoundNameAudioRes)
      end
      if btnType.HoveredSoundNameAudioRes and btn.SetHoveredSoundName then
        btn:SetHoveredSoundName(btnType.HoveredSoundNameAudioRes)
      end
    end, self)
  end
end

-- Original source @ItemDetailCommomButtons.lua, lines 196-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:InitBtn2Content]
ItemDetailCommomButtons.InitBtn2Content = function(self, bShow, bEnableStyle, btnText, clickedCallback, deClickedCallback)
  if self._wtBtn2Panel then
    if bShow then
      self._wtBtn2Panel:SelfHitTestInvisible()
    else
      self._wtBtn2Panel:Collapsed()
    end
  end
  if self._wtBtn2 then
    self._wtBtn2:SetIsEnabledStyle(bEnableStyle)
    if btnText then
      self._wtBtn2:SetMainTitle(btnText)
    end
  end
  self._btn2ClickedCallback = clickedCallback
  self._btn2DeClickedCallback = deClickedCallback
end

-- Original source @ItemDetailCommomButtons.lua, lines 214-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:_GetRecNumByList]
ItemDetailCommomButtons.GetRecNumByList = function(self)
  for index, btnType in ipairs(self._btnTypeList) do
    if btnType.isRec then
      self:_RefreshBtnPosition(index)
      return
    end
  end
end

-- Original source @ItemDetailCommomButtons.lua, lines 223-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:_RefreshBtnPosition]
ItemDetailCommomButtons.RefreshBtnPosition = function(self, num)
  if num >= #self._btnTypeList then
    return
  end
  local tmp = self._btnTypeList[num]
  self._btnTypeList[num] = self._btnTypeList[#self._btnTypeList]
  self._btnTypeList[#self._btnTypeList] = tmp
  local btn = self["wtBtn" .. #self._btnTypeList]
  local recBtn = self["wtBtn" .. num]
  local canvasSlot1 = UWidgetLayoutLibrary.SlotAsCanvasSlot(btn)
  local canvasSlot2 = UWidgetLayoutLibrary.SlotAsCanvasSlot(recBtn)
  local pos1 = canvasSlot1:GetPosition()
  local pos2 = canvasSlot2:GetPosition()
  local anchors1 = canvasSlot1:GetAnchors()
  local anchors2 = canvasSlot2:GetAnchors()
  local alignment1 = canvasSlot1:GetAlignment()
  local alignment2 = canvasSlot2:GetAlignment()
  canvasSlot1:SetPosition(pos2)
  canvasSlot2:SetPosition(pos1)
  canvasSlot1:SetAnchors(anchors2)
  canvasSlot2:SetAnchors(anchors1)
  canvasSlot1:SetAlignment(alignment2)
  canvasSlot2:SetAlignment(alignment1)
  self._btnChanged = btn
  self._btnRecChanged = recBtn
end

-- Original source @ItemDetailCommomButtons.lua, lines 250-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:_ResetBtnPosition]
ItemDetailCommomButtons.ResetBtnPosition = function(self)
  if self._btnChanged and self._btnRecChanged then
    local canvasSlot1 = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._btnChanged)
    local canvasSlot2 = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._btnRecChanged)
    if canvasSlot1 and canvasSlot2 then
      local pos1 = canvasSlot1:GetPosition()
      local pos2 = canvasSlot2:GetPosition()
      local anchors1 = canvasSlot1:GetAnchors()
      local anchors2 = canvasSlot2:GetAnchors()
      local alignment1 = canvasSlot1:GetAlignment()
      local alignment2 = canvasSlot2:GetAlignment()
      canvasSlot1:SetPosition(pos2)
      canvasSlot2:SetPosition(pos1)
      canvasSlot1:SetAnchors(anchors2)
      canvasSlot2:SetAnchors(anchors1)
      canvasSlot1:SetAlignment(alignment2)
      canvasSlot2:SetAlignment(alignment1)
    end
    self._btnChanged = nil
    self._btnRecChanged = nil
  end
end

-- Original source @ItemDetailCommomButtons.lua, lines 273-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:_OnBtn2Clicked]
ItemDetailCommomButtons.OnBtn2Clicked = function(self)
  if self._btn2ClickedCallback then
    self._btn2ClickedCallback()
  end
end

-- Original source @ItemDetailCommomButtons.lua, lines 279-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:_OnBtn2DeClicked]
ItemDetailCommomButtons.OnBtn2DeClicked = function(self)
  if self._btn2DeClickedCallback then
    self._btn2DeClickedCallback()
  end
end

-- Original source @ItemDetailCommomButtons.lua, lines 286-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:_InitGamepadInputs]
ItemDetailCommomButtons.InitGamepadInputs = function(self)
  if self._btnTypeList and self._btnTypeList[1] and self._btnTypeList[1].bDisabledBtnGamepad then
    return
  end
  if not self._gamepadHandle then
    local actionName = "Comfirm_LongPressLeft_Gamepad"
    local keyEvent = EInputEvent.IE_Pressed
    local actionPriority = EDisplayInputActionPriority.UI_Pop
    if self._btnTypeList and self._btnTypeList[1] and self._btnTypeList[1].GamepadActionName and self._btnTypeList[1].GamepadkeyEvent then
      actionName = self._btnTypeList[1].GamepadActionName
      keyEvent = self._btnTypeList[1].GamepadkeyEvent
      actionPriority = self._btnTypeList[1].GamepadActionPriority
    end
    self._gamepadHandle = self:AddInputActionBinding(actionName, keyEvent, self._wtBtn1.ButtonClick, self._wtBtn1, actionPriority)
    if self._btnTypeList and self._btnTypeList[1] and self._btnTypeList[1].GamepadActionNoLongPress then
      self._wtBtn1:SetDisplayInputAction(actionName, false, nil, true)
    else
      self._wtBtn1:SetDisplayInputActionWithLongPress(self._gamepadHandle, self, actionName, true, nil, true)
    end
  end
end

-- Original source @ItemDetailCommomButtons.lua, lines 309-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:_DisableGamepadInputs]
ItemDetailCommomButtons.DisableGamepadInputs = function(self)
  if self._gamepadHandle then
    self:RemoveInputActionBinding(self._gamepadHandle)
    self._gamepadHandle = nil
  end
end

-- Original source @ItemDetailCommomButtons.lua, lines 316-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommomButtons][string:SetDisplayInputAction]
ItemDetailCommomButtons.SetDisplayInputAction = function(self, ...)
  if not IsHD() then
    return
  end
  if self._wtBtn2 then
    self._wtBtn2:SetDisplayInputAction(...)
  end
end

return ItemDetailCommomButtons
