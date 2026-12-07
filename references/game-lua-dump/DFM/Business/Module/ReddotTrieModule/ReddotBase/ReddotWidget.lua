-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget
-- Debug sources: @ReddotWidget.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotWidget = {}

-- Original source @ReddotWidget.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:New]
ReddotWidget.New = function(self)
  return self:__PrivateUse_Reset()
end

-- Original source @ReddotWidget.lua, lines 20-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_Reset]
ReddotWidget.PrivateUse_Reset = function(self)
  local obj = {}
  setmetatable(obj, self)
  self.__index = self
  obj._targetWidget = nil
  obj._reddotInst = nil
  obj._bEmbedded = false
  obj._placeOffset = FVector2D(0, 0)
  obj._customSize = FVector2D(0, 0)
  obj._contentText = ""
  obj._isValid = true
  obj._reddotType = EReddotType.None
  obj._placeMode = EReddotPlaceMode.Unknown
  obj._sizeMode = EReddotSizeMode.Unknown
  obj._fPlaceOperation = nil
  obj._zOrder = 20
  obj.__posDirtyFlag = false
  obj.__sizeDirtyFlag = false
  obj.__contentDirtyFlag = false
  obj.__dirtyFlagSwitch = true
  obj._handle = nil
  return obj
end

-- Original source @ReddotWidget.lua, lines 47-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetReddotVisible]
ReddotWidget.SetReddotVisible = function(self, isVisible, reddotType)
  local visibility = ReddotWidget.__PrivateUse_GetVisibility(isVisible)
  if isVisible then
    if self:IsReddotValid() and self:IsDirtyFlagEnable() then
      self._reddotInst:SetVisibility(ESlateVisibility.Collapsed)
      ReddotTrieViewLogic.ReturnReddotIns(self._reddotInst)
      self._reddotInst = nil
    end
    if self:IsReddotValid() then
      self._reddotInst:SetVisibility(visibility)
    elseif not self.isCreating then
      self.isCreating = true
      local reddotParams = self:__PrivateUse_PackReddotParams()
      
      function reddotParams.onFetchReddot(newReddot)
        if not self or not self.isCreating then
          ReddotTrieViewLogic.ReturnReddotIns(newReddot)
          if self:IsReddotValid() then
            self._reddotInst:SetVisibility(ESlateVisibility.Collapsed)
          end
          return
        end
        self._reddotInst = newReddot
        ReddotTrieViewLogic.PlaceReddot(self:GetTargetWidget(), self:GetReddot(), self:GetPlaceMode(), self:GetPlaceOffset(), self:IsEmbedded(), self:GetPlaceFunc())
        if self._sizeMode == EReddotSizeMode.Custom then
          ReddotTrieViewLogic.ResizeReddot(self._reddotInst, self._customSize)
          self:__PrivateUse_ReplaceReddot()
        end
        self:__PrivateUse_ReSetZorder()
        self:RefreshOnInvalidation()
        if self._fSetStyleCallback ~= nil then
          self._fSetStyleCallback(makeweak(self._reddotInst))
        end
        if self:IsReddotValid() and self._reddotInst.SetVisibility then
          self._reddotInst:SetVisibility(visibility)
        end
        self.isCreating = false
        if self.fOnCreateReddot then
          self.fOnCreateReddot()
        end
      end
      
      function reddotParams.onFetchReddotFailed()
        self.isCreating = false
      end
      
      reddotParams.reddotType = reddotType or reddotParams.reddotType
      ReddotTrieViewLogic.CreateReddot(reddotParams, makeweak(self))
      loginfo("ReddotWidget:SetReddotVisible CreateReddot reddotParams.reddotType=", reddotParams.reddotType)
    end
    self:DisableDirtyFlag()
  elseif self:IsReddotValid() then
    if self._reddotType == EReddotType.Number then
      self:FreshReddotContent()
    end
    if self:IsReddotValid() and self._reddotInst.SetVisibility then
      self._reddotInst:SetVisibility(visibility)
    end
  elseif self.isCreating then
    function self.fOnCreateReddot()
      self:SetReddotVisible(isVisible, reddotType)
    end
  elseif self._reddotInst and self._reddotInst.SetVisibility then
    self._reddotInst:SetVisibility(visibility)
  elseif self._reddotInst and not self._reddotInst.SetVisibility then
    self:DestroyReddotWidget()
    loginfo("ReddotWidget:SetReddotVisible self._reddotInst not valid, destroy")
  end
end

-- Original source @ReddotWidget.lua, lines 138-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_PackReddotParams]
ReddotWidget.PrivateUse_PackReddotParams = function(self)
  local reddotParams = {}
  reddotParams.targetWidget = self._targetWidget
  reddotParams.bEmbedded = self._bEmbedded
  reddotParams.placeOffset = self._placeOffset
  reddotParams.customSize = self._customSize
  reddotParams.reddotType = self._reddotType
  reddotParams.placeMode = self._placeMode
  reddotParams.sizeMode = self._sizeMode
  reddotParams.playInAnim = self._playInAnim
  reddotParams.inAnimDelay = self._inAnimDelay
  reddotParams.contentText = self._contentText

  function reddotParams.onFetchReddot()
  end

  return reddotParams
end

-- Original source @ReddotWidget.lua, lines 157-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:ReplaceReddot]
ReddotWidget.ReplaceReddot = function(self)
  if not self:IsDirtyFlagEnable() then
    return
  end
  self:__PrivateUse_MakePosDirty()
  if self:IsPosDirty() then
    self:__PrivateUse_ReplaceReddot()
  end
  self:__PrivateUse_CleanPosDirtyFlag()
end

-- Original source @ReddotWidget.lua, lines 168-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_ReplaceReddot]
ReddotWidget.PrivateUse_ReplaceReddot = function(self)
  if not self:IsReddotValid() then
    return
  end
  ReddotTrieViewLogic.PlaceReddot(self:GetTargetWidget(), self:GetReddot(), self:GetPlaceMode(), self:GetPlaceOffset(), self:IsEmbedded(), self:GetPlaceFunc())
end

-- Original source @ReddotWidget.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_MakePosDirty]
ReddotWidget.PrivateUse_MakePosDirty = function(self)
  self.__posDirtyFlag = true
end

-- Original source @ReddotWidget.lua, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_CleanPosDirtyFlag]
ReddotWidget.PrivateUse_CleanPosDirtyFlag = function(self)
  self.__posDirtyFlag = false
end

-- Original source @ReddotWidget.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:IsPosDirty]
ReddotWidget.IsPosDirty = function(self)
  return self.__posDirtyFlag
end

-- Original source @ReddotWidget.lua, lines 195-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_ReSetZorder]
ReddotWidget.PrivateUse_ReSetZorder = function(self)
  if not self:IsReddotValid() then
    return
  end
  ReddotTrieViewLogic.SetZOrder(self._reddotInst, self._zOrder)
end

-- Original source @ReddotWidget.lua, lines 208-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:FreshReddotContent]
ReddotWidget.FreshReddotContent = function(self)
  self:__PrivateUse_MakeContentTextDirty()
  if self:IsContentTextDirty() then
    self:__PrivateUse_FreshReddotContent()
  end
  self:__PrivateUse_CleanContentTextDirtyFlag()
end

-- Original source @ReddotWidget.lua, lines 217-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_FreshReddotContent]
ReddotWidget.PrivateUse_FreshReddotContent = function(self)
  if not self:IsDirtyFlagEnable() then
    return
  end
  if not self:IsReddotValid() then
    return
  end
  local newContent = self._contentText
  if self._reddotInst and self._reddotInst.SetContentText then
    self._reddotInst:SetContentText(newContent)
  end
end

-- Original source @ReddotWidget.lua, lines 237-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_MakeContentTextDirty]
ReddotWidget.PrivateUse_MakeContentTextDirty = function(self)
  self.__contentDirtyFlag = true
end

-- Original source @ReddotWidget.lua, lines 240-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_CleanContentTextDirtyFlag]
ReddotWidget.PrivateUse_CleanContentTextDirtyFlag = function(self)
  self.__contentDirtyFlag = false
end

-- Original source @ReddotWidget.lua, lines 243-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:IsContentTextDirty]
ReddotWidget.IsContentTextDirty = function(self)
  return self.__contentDirtyFlag
end

-- Original source @ReddotWidget.lua, lines 254-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:ResizeReddot]
ReddotWidget.ResizeReddot = function(self)
  if not self:IsDirtyFlagEnable() then
    return
  end
  self:__PrivateUse_MakeSizeDirty()
  if self:_IsSizeDirty() then
    self:__PrivateUse_ResizeReddot()
  end
  self:__PrivateUse_CleanSizeDirtyFlag()
end

-- Original source @ReddotWidget.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_MakeSizeDirty]
ReddotWidget.PrivateUse_MakeSizeDirty = function(self)
  self.__sizeDirtyFlag = true
end

-- Original source @ReddotWidget.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_CleanSizeDirtyFlag]
ReddotWidget.PrivateUse_CleanSizeDirtyFlag = function(self)
  self.__sizeDirtyFlag = false
end

-- Original source @ReddotWidget.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:_IsSizeDirty]
ReddotWidget.IsSizeDirty = function(self)
  return self.__sizeDirtyFlag
end

-- Original source @ReddotWidget.lua, lines 277-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_ResizeReddot]
ReddotWidget.PrivateUse_ResizeReddot = function(self)
  if not self:IsReddotValid() then
    return
  end
  if self._sizeMode == EReddotSizeMode.Custom then
    ReddotTrieViewLogic.ResizeReddot(self._reddotInst, self._customSize)
    self:__PrivateUse_ReplaceReddot()
  end
end

-- Original source @ReddotWidget.lua, lines 291-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetWidgetStyle]
ReddotWidget.SetWidgetStyle = function(self)
  self:SetEmbedded()
  self:SetReddotType()
  self:SetContentText()
  self:SetPlaceMode()
  self:SetPlaceOffset()
  self:SetSizeMode()
  self:SetCustomSize()
  self:SetZOrder()
end

-- Original source @ReddotWidget.lua, lines 302-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:RefreshOnInvalidation]
ReddotWidget.RefreshOnInvalidation = function(self)
  local targetWidget = getfromweak(self._targetWidget)
  if not targetWidget or not self._reddotInst then
    return
  end
end

-- Original source @ReddotWidget.lua, lines 309-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:IsReddotValid]
ReddotWidget.IsReddotValid = function(self)
  if self._reddotInst then
    return not hasdestroy(self._reddotInst) and isvalid(self._reddotInst)
  end
  return false
end

-- Original source @ReddotWidget.lua, lines 317-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:IsDirtyFlagEnable]
ReddotWidget.IsDirtyFlagEnable = function(self)
  return self.__dirtyFlagSwitch
end

-- Original source @ReddotWidget.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:DisableDirtyFlag]
ReddotWidget.DisableDirtyFlag = function(self)
  self.__dirtyFlagSwitch = false
end

-- Original source @ReddotWidget.lua, lines 323-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:EnableDirtyFlag]
ReddotWidget.EnableDirtyFlag = function(self)
  self.__dirtyFlagSwitch = true
end

-- Original source @ReddotWidget.lua, lines 327-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:__PrivateUse_GetVisibility]
ReddotWidget.PrivateUse_GetVisibility = function(bVisible)
  return bVisible and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed
end

-- Original source @ReddotWidget.lua, lines 336-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetTargetWidget]
ReddotWidget.SetTargetWidget = function(self, targetWidget)
  self._targetWidget = makeweak(targetWidget)
  self:ReplaceReddot()
end

-- Original source @ReddotWidget.lua, lines 340-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:GetTargetWidget]
ReddotWidget.GetTargetWidget = function(self)
  return self._targetWidget
end

-- Original source @ReddotWidget.lua, lines 346-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetEmbedded]
ReddotWidget.SetEmbedded = function(self, bEmbedded)
  bEmbedded = setdefault(bEmbedded, false)
  if bEmbedded ~= self._bEmbedded then
    self:EnableDirtyFlag()
    self._bEmbedded = bEmbedded
    self:ReplaceReddot()
  end
end

-- Original source @ReddotWidget.lua, lines 355-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:IsEmbedded]
ReddotWidget.IsEmbedded = function(self)
  return self._bEmbedded
end

-- Original source @ReddotWidget.lua, lines 361-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetReddotType]
ReddotWidget.SetReddotType = function(self, reddotType)
  reddotType = setdefault(reddotType, EReddotType.Normal)
  if reddotType ~= self._reddotType then
    self:EnableDirtyFlag()
    self._reddotType = reddotType
  end
end

-- Original source @ReddotWidget.lua, lines 369-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:GetReddotType]
ReddotWidget.GetReddotType = function(self)
  return self._reddotType
end

-- Original source @ReddotWidget.lua, lines 376-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetContentText]
ReddotWidget.SetContentText = function(self, contextText)
  contextText = setdefault(contextText, "")
  if contextText ~= self._contentText then
    self:EnableDirtyFlag()
    self._contentText = contextText
    self:FreshReddotContent()
  end
end

-- Original source @ReddotWidget.lua, lines 384-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:GetContentText]
ReddotWidget.GetContentText = function(self)
  return self._contentText
end

-- Original source @ReddotWidget.lua, lines 388-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetPlaceMode]
ReddotWidget.SetPlaceMode = function(self, placeMode, fPlaceOperation)
  placeMode = setdefault(placeMode, EReddotPlaceMode.Unknown)
  if placeMode ~= self._placeMode then
    self:EnableDirtyFlag()
    self._placeMode = placeMode
    self._fPlaceOperation = fPlaceOperation
    self:ReplaceReddot()
  end
end

-- Original source @ReddotWidget.lua, lines 398-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:GetPlaceMode]
ReddotWidget.GetPlaceMode = function(self)
  return self._placeMode
end

-- Original source @ReddotWidget.lua, lines 402-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:GetPlaceFunc]
ReddotWidget.GetPlaceFunc = function(self)
  return self._fPlaceOperation
end

-- Original source @ReddotWidget.lua, lines 408-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetPlaceOffset]
ReddotWidget.SetPlaceOffset = function(self, placeOffset)
  placeOffset = setdefault(placeOffset, nil)
  if placeOffset ~= self._placeOffset then
    self:EnableDirtyFlag()
    self._placeOffset = placeOffset
    self:ReplaceReddot()
  end
end

-- Original source @ReddotWidget.lua, lines 416-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:GetPlaceOffset]
ReddotWidget.GetPlaceOffset = function(self)
  return self._placeOffset
end

-- Original source @ReddotWidget.lua, lines 422-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetSizeMode]
ReddotWidget.SetSizeMode = function(self, sizeMode)
  sizeMode = setdefault(sizeMode, EReddotSizeMode.Unknown)
  if sizeMode ~= self._sizeMode then
    self:EnableDirtyFlag()
    self._sizeMode = sizeMode
    self:ResizeReddot()
  end
end

-- Original source @ReddotWidget.lua, lines 430-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:GetSizeMode]
ReddotWidget.GetSizeMode = function(self)
  return self._sizeMode
end

-- Original source @ReddotWidget.lua, lines 437-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetCustomSize]
ReddotWidget.SetCustomSize = function(self, customSize)
  customSize = setdefault(customSize, FVector2D(0, 0))
  if customSize ~= self._customSize then
    self:EnableDirtyFlag()
    self._customSize = customSize
    self:ResizeReddot()
  end
end

-- Original source @ReddotWidget.lua, lines 447-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetZOrder]
ReddotWidget.SetZOrder = function(self, zorder)
  zorder = setdefault(zorder, 20)
  if zorder ~= self._zOrder then
    self:EnableDirtyFlag()
    self._zOrder = zorder
    self:__PrivateUse_ReSetZorder()
  end
end

-- Original source @ReddotWidget.lua, lines 455-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:GetZorder]
ReddotWidget.GetZorder = function(self)
  return self._zOrder or 20
end

-- Original source @ReddotWidget.lua, lines 459-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:GetCustomSize]
ReddotWidget.GetCustomSize = function(self)
  return self._customSize
end

-- Original source @ReddotWidget.lua, lines 464-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetPlayInAnim]
ReddotWidget.SetPlayInAnim = function(self, playInAnim)
  playInAnim = setdefault(playInAnim, true)
  self._playInAnim = playInAnim
end

-- Original source @ReddotWidget.lua, lines 470-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetInAnimDelay]
ReddotWidget.SetInAnimDelay = function(self, inDelay)
  self._inAnimDelay = inDelay
end

-- Original source @ReddotWidget.lua, lines 475-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetReddotIns]
ReddotWidget.SetReddotIns = function(self, reddotIns)
  if reddotIns ~= nil then
    self._reddotInst = reddotIns
    self:DisableDirtyFlag()
  end
end

-- Original source @ReddotWidget.lua, lines 482-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:SetCallbackFunc]
ReddotWidget.SetCallbackFunc = function(self, fSetStyleCallback)
  if fSetStyleCallback ~= self._fSetStyleCallback then
    self:EnableDirtyFlag()
    self._fSetStyleCallback = fSetStyleCallback
  end
end

-- Original source @ReddotWidget.lua, lines 489-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:GetReddot]
ReddotWidget.GetReddot = function(self)
  return self._reddotInst
end

-- Original source @ReddotWidget.lua, lines 493-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:GetIsValid]
ReddotWidget.GetIsValid = function(self)
  return self._isValid
end

-- Original source @ReddotWidget.lua, lines 500-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotWidget][string:DestroyReddotWidget]
ReddotWidget.DestroyReddotWidget = function(self)
  if self:IsReddotValid() then
    if self._reddotInst.SetVisibility then
      self._reddotInst:SetVisibility(ESlateVisibility.Collapsed)
    end
    ReddotTrieViewLogic.ReturnReddotIns(self._reddotInst)
  end
  self._reddotInst = nil
  self.isCreating = false
  self._targetWidget = nil
  self._isValid = false
end

return ReddotWidget
