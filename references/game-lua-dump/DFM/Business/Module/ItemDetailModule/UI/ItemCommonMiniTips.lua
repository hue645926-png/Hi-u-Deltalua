-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips
-- Debug sources: @ItemCommonMiniTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemCommonMiniTips = {}

-- Original source @ItemCommonMiniTips.lua, lines 12-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:Ctor]
ItemCommonMiniTips.Ctor = function(self)
  self._wtTouchBgImage = self:Wnd("wTouchBgImage", UIImage)
  self._wtTitleBp = self:Wnd("wTitleBp", UIWidgetBase)
  self._wtTitleIconParent = self._wtTitleBp:Wnd("wIconScaleBox", UIWidgetBase)
  self._wtTitleIcon = self._wtTitleBp:Wnd("wIconImage", UIImage)
  self._wtTitleText = self._wtTitleBp:Wnd("wTitleText", UITextBlock)
  self._wtDescBox = self:Wnd("wDescBox", UIWidgetBase)
  self._wItembindTips = self:Wnd("wItembindTips", UIWidgetBase)
  self._bKeepParentClickState = false
  self._parentWidget = nil
  self._onCloseCallback = nil
  self.bNotAutoClose = true
  self._layerLevel = nil
end

-- Original source @ItemCommonMiniTips.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:OnShowBegin]
ItemCommonMiniTips.OnShowBegin = function(self)
  self:_AddEventListener()
end

-- Original source @ItemCommonMiniTips.lua, lines 34-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:OnHideBegin]
ItemCommonMiniTips.OnHideBegin = function(self)
  Module.ItemDetail.Config.evtItemDetailTipsClose:Invoke(false)
  if self._parentWidget and self._bKeepParentClickState then
    if self._parentWidget.SetIsChecked then
      self._parentWidget:SetIsChecked(false, false)
    end
    if self._parentWidget.SetSelectState then
      self._parentWidget:SetSelectState(false)
    end
    if self._parentWidget:Wnd("DFCheckBox_Icon", UICheckBox) then
      self._parentWidget:Wnd("DFCheckBox_Icon", UICheckBox):SetCheckedState(ECheckBoxState.Unchecked)
    end
  end
  if self._parentWidget then
    Module.ItemDetail:DeleteHandle(self._parentWidget)
  end
  self:_RemoveEventListener()
  if self._onCloseCallback then
    self._onCloseCallback()
  end
end

-- Original source @ItemCommonMiniTips.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:OnHide]
ItemCommonMiniTips.OnHide = function(self)
end

-- Original source @ItemCommonMiniTips.lua, lines 60-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:_AddEventListener]
ItemCommonMiniTips.AddEventListener = function(self)
  local gameInst = GetGameInstance()
  self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self.OnMouseButtonUp, self)
  self._buttonDownHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self.OnMouseButtonDown, self)
end

-- Original source @ItemCommonMiniTips.lua, lines 66-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:_RemoveEventListener]
ItemCommonMiniTips.RemoveEventListener = function(self)
  local gameInst = GetGameInstance()
  if self._buttonUpHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
  end
  if self._buttonDownHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._buttonDownHandle)
  end
end

-- Original source @ItemCommonMiniTips.lua, lines 76-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:OnMouseButtonUp]
ItemCommonMiniTips.OnMouseButtonUp = function(self, MouseEvent)
  if not self:IsVisible() then
    return
  end
  local sceenPos = MouseEvent:GetScreenSpacePosition()
  local isUnder = self:IsHit(sceenPos)
  if not isUnder and Module.ItemDetail:CanItemDetailPanelClose(self._layerLevel, sceenPos, true) then
    if not Module.ItemDetail.Field:GetMainPanelHandle() then
      Facade.UIManager:CloseUI(self)
    else
      Module.ItemDetail:CloseItemDetailPanel(self._layerLevel, true)
    end
  end
end

-- Original source @ItemCommonMiniTips.lua, lines 98-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:OnMouseButtonDown]
ItemCommonMiniTips.OnMouseButtonDown = function(self, MouseEvent)
  if not self:IsVisible() then
    return
  end
  Module.ItemDetail:SetIsLastClosed(false)
end

-- Original source @ItemCommonMiniTips.lua, lines 106-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:OnInitExtraData]
ItemCommonMiniTips.OnInitExtraData = function(self, parentWidget, alignWidget, title, titleIcon, tipsData, bKeepParentClickState, deltaSpacing, bAlignDown)
  self._title = setdefault(title, "")
  if bKeepParentClickState then
    self._bKeepParentClickState = bKeepParentClickState
    self._parentWidget = parentWidget
    if parentWidget and self._parentWidget.SetSelectState then
      self._parentWidget:SetSelectState(true)
    end
  end
  self._titleIcon = titleIcon
  self._tipsData = tipsData
  self._alignWidget = alignWidget
  self._deltaSpacing = deltaSpacing
  self._bAlignDown = bAlignDown
end

-- Original source @ItemCommonMiniTips.lua, lines 123-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:OnOpen]
ItemCommonMiniTips.OnOpen = function(self)
  if DFHD_LUA == 1 then
    self._wItembindTips:SetRenderScale(FVector2D(PC_SCALE, PC_SCALE))
  end
  self._wtTitleText:SetText(self._title)
  if self._titleIcon then
    if type(self._titleIcon) ~= "string" then
      self._titleIcon = FLuaHelper.SoftObjectPtrToString(self._titleIcon)
    end
    local softPath = FSoftObjectPath()
    softPath:SetPath(self._titleIcon)
    self._wtTitleBp:SetCppValue("BpIcon", softPath)
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtDescBox)
  for _, contentInfo in ipairs(self._tipsData) do
    if contentInfo.contentType == ETipsContentType.OnlyText then
      local desc = contentInfo.desc
      local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.CommonMiniTipsItemV1, self._wtDescBox, nil, desc)
      if weakUiIns and getfromweak(weakUiIns) then
      else
        logerror("ItemCommonMiniTips:OnInitExtraData:UIManager:AddSubUI: weakUiIns is nil!")
      end
    elseif contentInfo.contentType == ETipsContentType.TextAndNum then
      local desc = contentInfo.desc
      local numDesc = contentInfo.numDesc
      local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.CommonMiniTipsItemV2, self._wtDescBox, nil, desc, numDesc)
      if weakUiIns and getfromweak(weakUiIns) then
      else
        logerror("ItemCommonMiniTips:OnInitExtraData:UIManager:AddSubUI: weakUiIns is nil!")
      end
    elseif contentInfo.contentType == ETipsContentType.SubUI then
      local uiNavId = contentInfo.uiNavId
      local createSubUICallback = contentInfo.createSubUICallback
      
      local function fLoadFinCallback(mapPath2ResIns)
        local weakUiIns = Facade.UIManager:AddSubUI(self, uiNavId, self._wtDescBox, nil)
        if weakUiIns and getfromweak(weakUiIns) then
          local subView = getfromweak(weakUiIns)
          if subView and contentInfo.createSubUICallback ~= nil then
            safecall(contentInfo.createSubUICallback, subView, contentInfo.callbackParams)
          end
        else
          logerror("ItemCommonMiniTips:OnInitExtraData:UIManager:AddSubUI: weakUiIns is nil!")
        end
      end
      
      if Facade.UIManager:CheckUIHasBeenLoaded(uiNavId) then
        local weakUiIns = Facade.UIManager:AddSubUI(self, uiNavId, self._wtDescBox, nil)
        if weakUiIns and getfromweak(weakUiIns) then
          local subView = getfromweak(weakUiIns)
          if subView and contentInfo.createSubUICallback ~= nil then
            safecall(contentInfo.createSubUICallback, subView, contentInfo.callbackParams)
          end
        else
          logerror("ItemCommonMiniTips:OnInitExtraData:UIManager:AddSubUI: weakUiIns is nil!")
        end
      else
        Facade.UIManager:AsyncLoadUIResOnly(uiNavId, fLoadFinCallback, nil)
      end
    end
  end
  self:_UpdateTipsPos(self._alignWidget, self._deltaSpacing, self._bAlignDown)
end

-- Original source @ItemCommonMiniTips.lua, lines 194-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:SimpleUpdateUI]
ItemCommonMiniTips.SimpleUpdateUI = function(self, title, tipsData)
  title = setdefault(title, "")
  self._wtTitleText:SetText(title)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtDescBox)
  for _, contentInfo in ipairs(tipsData) do
    if contentInfo.contentType == ETipsContentType.OnlyText then
      local desc = contentInfo.desc
      local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.CommonMiniTipsItemV1, self._wtDescBox, nil, desc)
      if weakUiIns and getfromweak(weakUiIns) then
      else
        logerror("ItemCommonMiniTips:OnInitExtraData:UIManager:AddSubUI: weakUiIns is nil!")
      end
    elseif contentInfo.contentType == ETipsContentType.TextAndNum then
      local desc = contentInfo.desc
      local numDesc = contentInfo.numDesc
      local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.CommonMiniTipsItemV2, self._wtDescBox, nil, desc, numDesc)
      if weakUiIns and getfromweak(weakUiIns) then
      else
        logerror("ItemCommonMiniTips:OnInitExtraData:UIManager:AddSubUI: weakUiIns is nil!")
      end
    elseif contentInfo.contentType == ETipsContentType.SubUI then
      local uiNavId = contentInfo.uiNavId
      local createSubUICallback = contentInfo.createSubUICallback
      
      local function fLoadFinCallback(mapPath2ResIns)
        local weakUiIns = Facade.UIManager:AddSubUI(self, uiNavId, self._wtDescBox, nil)
        if weakUiIns and getfromweak(weakUiIns) then
          local subView = getfromweak(weakUiIns)
          if subView and contentInfo.createSubUICallback ~= nil then
            safecall(contentInfo.createSubUICallback, subView, contentInfo.callbackParams)
          end
        else
          logerror("ItemCommonMiniTips:OnInitExtraData:UIManager:AddSubUI: weakUiIns is nil!")
        end
      end
      
      if Facade.UIManager:CheckUIHasBeenLoaded(uiNavId) then
        local weakUiIns = Facade.UIManager:AddSubUI(self, uiNavId, self._wtDescBox, nil)
        if weakUiIns and getfromweak(weakUiIns) then
          local subView = getfromweak(weakUiIns)
          if subView and contentInfo.createSubUICallback ~= nil then
            safecall(contentInfo.createSubUICallback, subView, contentInfo.callbackParams)
          end
        else
          logerror("ItemCommonMiniTips:OnInitExtraData:UIManager:AddSubUI: weakUiIns is nil!")
        end
      else
        Facade.UIManager:AsyncLoadUIResOnly(uiNavId, fLoadFinCallback, nil)
      end
    end
  end
end

-- Original source @ItemCommonMiniTips.lua, lines 252-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:_UpdateTipsPos]
ItemCommonMiniTips.UpdateTipsPos = function(self, alignWidget, deltaSpacing, bAlignDown)
  if alignWidget == nil then
    return
  end
  local tipPos, detailViewAlignment, height, bLeftLimit, bRightLimit
  local adjustScale = 1
  if IsHD() then
    adjustScale = PC_SCALE
  end
  if not bAlignDown then
    tipPos, detailViewAlignment, height, bLeftLimit, bRightLimit = Module.ItemDetail:GetNewTipsPos(self, self._wItembindTips, alignWidget, nil, nil, nil, deltaSpacing, nil, adjustScale)
  else
    tipPos, detailViewAlignment, height, bLeftLimit, bRightLimit = Module.ItemDetail:GetNewTipsPosType2(self, self._wItembindTips, alignWidget, nil, nil, deltaSpacing, adjustScale)
  end
  self._wItembindTips.Slot:SetAlignment(detailViewAlignment)
  self._wItembindTips:SetRenderTransformPivot(detailViewAlignment)
  local alignAttachAlignment
  local uISetting = self:GetUISettings()
  if detailViewAlignment.X == 0 then
    alignAttachAlignment = FVector2D(1, 0)
    if DFHD_LUA == 1 then
      uISetting.Anim = {
        FlowInAni = "WBP_CommonDescriptionMiniTip_in_pc",
        FlowOutAni = "WBP_CommonDescriptionMiniTip_out_pc"
      }
    else
      uISetting.Anim = {
        FlowInAni = "WBP_CommonDescriptionMiniTip_in",
        FlowOutAni = "WBP_CommonDescriptionMiniTip_out"
      }
    end
  else
    alignAttachAlignment = FVector2D(0, 0)
    if DFHD_LUA == 1 then
      uISetting.Anim = {
        FlowInAni = "WBP_CommonDescriptionMiniTip_in_right_pc",
        FlowOutAni = "WBP_CommonDescriptionMiniTip_out_right_pc"
      }
    else
      uISetting.Anim = {
        FlowInAni = "WBP_CommonDescriptionMiniTip_in_right",
        FlowOutAni = "WBP_CommonDescriptionMiniTip_out_right"
      }
    end
  end
  self._wItembindTips.Slot:SetPosition(tipPos)
  self._wItembindTips:SetRenderOpacity(1)
end

-- Original source @ItemCommonMiniTips.lua, lines 304-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:UpdateTipsPos]
ItemCommonMiniTips.UpdateTipsPos__L304_311 = function(self, alignWidget, adjustAttachAlignment, alignAttachAlignment, deltaSpacing)
  if alignWidget == nil then
    return
  end
  self._wItembindTips.Slot:SetAlignment(LuaGlobalConst.TOP_RIGHT_VECTOR)
  UIUtil.AttachWidgetTo(self, self._wItembindTips, alignWidget, deltaSpacing, adjustAttachAlignment, alignAttachAlignment)
end

-- Original source @ItemCommonMiniTips.lua, lines 313-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:_OnCloseBtnClicked]
ItemCommonMiniTips.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
  return {}
end

-- Original source @ItemCommonMiniTips.lua, lines 318-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:IsHit]
ItemCommonMiniTips.IsHit = function(self, absolutePoint)
  if not self._wItembindTips then
    loginfo("vvcc:", debug.traceback())
    return
  end
  if self._isClosing then
    return false
  end
  local geometry = self._wItembindTips:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, absolutePoint)
  if self._parentWidget and self._bKeepParentClickState and self._parentWidget.GetCachedGeometry then
    geometry = self._parentWidget:GetCachedGeometry()
    if geometry and not isUnder then
      isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, absolutePoint)
    end
  end
  return isUnder
end

-- Original source @ItemCommonMiniTips.lua, lines 337-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:SetTipsLayerLevel]
ItemCommonMiniTips.SetTipsLayerLevel = function(self, layerLevel)
  self._layerLevel = layerLevel
end

-- Original source @ItemCommonMiniTips.lua, lines 341-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:SetCloseCallback]
ItemCommonMiniTips.SetCloseCallback = function(self, cb)
  self._onCloseCallback = cb
end

-- Original source @ItemCommonMiniTips.lua, lines 345-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTips][string:OnClose]
ItemCommonMiniTips.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtDescBox)
end

return ItemCommonMiniTips
