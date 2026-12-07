-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI
-- Debug sources: @GuideHDPopButtonUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideHDPopButtonUI = {}

-- Original source @GuideHDPopButtonUI.lua, lines 19-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:Ctor]
GuideHDPopButtonUI.Ctor = function(self)
  self._btIcon = self:Wnd("DFImage_BtnIcon", UITextBlock)
  if IsHD() then
    self._wtVisibilityContainer = self:Wnd("DFVisibilityReContainer_0", UIWidgetBase)
    self._btIcon_2 = self:Wnd("DFImage_BtnIcon_2", UITextBlock)
    self._wtCanvasPanel = self:Wnd("CanvasPanel_0", UIWidgetBase)
  end
  self:Reset()
end

-- Original source @GuideHDPopButtonUI.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:Reset]
GuideHDPopButtonUI.Reset = function(self)
  self._showWord = nil
  self._bSelfActive = false
end

-- Original source @GuideHDPopButtonUI.lua, lines 39-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:RecycleSelf]
GuideHDPopButtonUI.RecycleSelf = function(self)
  self:Hide()
  if self._bSelfActive then
    Module.Guide.Field:ReturnCacheSubUI(UIName2ID.GuideHDPopButtonUI, self)
    self._bSelfActive = false
  end
end

-- Original source @GuideHDPopButtonUI.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:OnClose]
GuideHDPopButtonUI.OnClose = function(self)
  self._bClose = true
end

-- Original source @GuideHDPopButtonUI.lua, lines 54-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:SetData]
GuideHDPopButtonUI.SetData = function(self, showData)
  if not showData then
    return
  end
  self._showWord = showData.word
end

-- Original source @GuideHDPopButtonUI.lua, lines 59-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:OnShowBegin]
GuideHDPopButtonUI.OnShowBegin = function(self)
  self._bSelfActive = true
  self:_UpdateShow()
  if self:IsAnimationPlayingExactly(self.Anima_loop_weak) then
    self:StopWidgetAnim(self.Anima_loop_weak)
  end
  self:SetRenderOpacity(Module.Guide:GetGuideUIState(UIName2ID.GuideHDPopButtonUI) and 1 or 0)
  if IsHD() then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._handleInputTypeChanged, self))
  end
  self:_handleInputTypeChanged()
end

-- Original source @GuideHDPopButtonUI.lua, lines 80-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:_handleInputTypeChanged]
GuideHDPopButtonUI.handleInputTypeChanged = function(self, inputType)
  if IsHD() then
    self:_UpdateShow()
  end
end

-- Original source @GuideHDPopButtonUI.lua, lines 91-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:OnHide]
GuideHDPopButtonUI.OnHide = function(self)
  if IsHD() and self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @GuideHDPopButtonUI.lua, lines 102-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:ChangeStrengh]
GuideHDPopButtonUI.ChangeStrengh = function(self, bStrong)
  if bStrong then
    if self:IsAnimationPlayingExactly(self.Anima_loop_weak) then
      self:StopWidgetAnim(self.Anima_loop_weak)
      self:PlayWidgetAnim(self.Anima_loop_strong, 0)
    end
  elseif self:IsAnimationPlayingExactly(self.Anima_loop_strong) then
    self:StopWidgetAnim(self.Anima_loop_strong)
    self:PlayWidgetAnim(self.Anima_loop_weak, 0)
  end
end

-- Original source @GuideHDPopButtonUI.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:OnInitExtraData]
GuideHDPopButtonUI.OnInitExtraData = function(self, showData)
  self:SetData(showData)
end

-- Original source @GuideHDPopButtonUI.lua, lines 120-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:_UpdateShow]
GuideHDPopButtonUI.UpdateShow = function(self)
  if not self._showWord then
    return
  end
  local iconPath
  if self._showWord == "M" then
    iconPath = "/Game/UI_HD/UIAtlas/System/Guide/BakedSprite/Guide_De_20.Guide_De_20"
  elseif self._showWord == "X" then
    iconPath = "/Game/UI_HD/UIAtlas/System/Guide/BakedSprite/Guide_De_21.Guide_De_21"
  end
  local icon2Path
  if IsHD() then
    self._wtCanvasPanel:SelfHitTestInvisible()
    if WidgetUtil.IsGamepad() then
      if WidgetUtil.IsXBoxGamepad() then
        if self._showWord == "M" then
          iconPath = "/Game/UI_HD/UIAtlas/Common_XSX/System/Guide/BakedSprite/Guide_XSX_De_001.Guide_XSX_De_001"
        elseif self._showWord == "X" then
          iconPath = "/Game/UI_HD/UIAtlas/Common_XSX/System/Guide/BakedSprite/Guide_XSX_De_004.Guide_XSX_De_004"
          icon2Path = "/Game/UI_HD/UIAtlas/Common_XSX/System/Guide/BakedSprite/Guide_XSX_De_002.Guide_XSX_De_002"
        end
      elseif self._showWord == "M" then
        iconPath = "/Game/UI_HD/UIAtlas/Common_Sony/System/Guide/BakedSprite/Guide_Sony_De_001.Guide_Sony_De_001"
      elseif self._showWord == "X" then
        self._wtCanvasPanel:Collapsed()
        iconPath = "/Game/UI_HD/UIAtlas/Common_Sony/System/Guide/BakedSprite/Guide_Sony_De_004.Guide_Sony_De_004"
        icon2Path = "/Game/UI_HD/UIAtlas/Common_Sony/System/Guide/BakedSprite/Guide_Sony_De_002.Guide_Sony_De_002"
      end
    end
  end

  local function OnImageLoadFinished(mapPath2ResIns)
    local sprite = mapPath2ResIns[iconPath]
    self._btIcon:SetImage(sprite)
    if IsHD() and WidgetUtil.IsGamepad() and self._showWord == "X" then
      local sprite2 = mapPath2ResIns[icon2Path]
      if sprite2 then
        self._btIcon_2:SetImage(sprite2)
        self._wtVisibilityContainer:Collapsed()
      end
    end
  end

  local paths = {iconPath}
  if IsHD() then
    if WidgetUtil.IsGamepad() and self._showWord == "X" then
      paths = {iconPath, icon2Path}
    else
      self._wtVisibilityContainer:Collapsed()
    end
  end
  Facade.ResourceManager:AsyncLoadResources(nil, paths, OnImageLoadFinished)
end

-- Original source @GuideHDPopButtonUI.lua, lines 186-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:_OnCompletePlayed]
GuideHDPopButtonUI.OnCompletePlayed = function(self)
end

-- Original source @GuideHDPopButtonUI.lua, lines 189-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopButtonUI][string:OnAnimFinished]
GuideHDPopButtonUI.OnAnimFinished = function(self, anim)
  if anim == self.Anima_in then
    self:PlayWidgetAnim(self.Anima_loop_weak, 0)
  end
end

return GuideHDPopButtonUI
