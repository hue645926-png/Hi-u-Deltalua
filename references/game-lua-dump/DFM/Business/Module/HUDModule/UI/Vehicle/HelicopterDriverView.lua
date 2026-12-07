-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.Vehicle.HelicopterDriverView
-- Debug sources: @HelicopterDriverView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HelicopterDriverView = {}

-- Original source @HelicopterDriverView.lua, lines 11-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.HelicopterDriverView][string:Ctor]
HelicopterDriverView.Ctor = function(self)
  self.Joystick = self:Wnd("Joystick", UIWidgetBase)
  self.UpDownBtn = self:Wnd("UpDownBtn", UIWidgetBase)
  if self.UpDownBtn ~= nil then
    local UpBtn = self.UpDownBtn:Wnd("UpBtn", UIButton)
    if UpBtn ~= nil then
      self.UpBtnType = self.UpDownBtn:Wnd("UpBtnType", UIWidgetBase)
      UpBtn:Event("OnPressed", self.OnBtnUpPressed, self)
      UpBtn:Event("OnReleased", self.OnBtnUpReleased, self)
    end
    local DownBtn = self.UpDownBtn:Wnd("DownBtn", UIButton)
    if DownBtn ~= nil then
      self.DownBtnType = self.UpDownBtn:Wnd("DownBtnType", UIWidgetBase)
      DownBtn:Event("OnPressed", self.OnBtnDownPressed, self)
      DownBtn:Event("OnReleased", self.OnBtnDownReleased, self)
    end
  end
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("LeftAngleTxt0", UIWidgetBase):Wnd("Text", UITextBlock):SetText("45")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("LeftAngleTxt1", UIWidgetBase):Wnd("Text", UITextBlock):SetText("30")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("LeftAngleTxt2", UIWidgetBase):Wnd("Text", UITextBlock):SetText("15")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("LeftAngleTxt3", UIWidgetBase):Wnd("Text", UITextBlock):SetText("0")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("LeftAngleTxt4", UIWidgetBase):Wnd("Text", UITextBlock):SetText("-15")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("LeftAngleTxt5", UIWidgetBase):Wnd("Text", UITextBlock):SetText("-30")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("LeftAngleTxt6", UIWidgetBase):Wnd("Text", UITextBlock):SetText("-45")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("LeftAngleTxt7", UIWidgetBase):Wnd("Text", UITextBlock):SetText("-60")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("LeftAngleTxt8", UIWidgetBase):Wnd("Text", UITextBlock):SetText("-75")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("LeftAngleTxt9", UIWidgetBase):Wnd("Text", UITextBlock):SetText("-90")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("RightAngleTxt0", UIWidgetBase):Wnd("Text", UITextBlock):SetText("45")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("RightAngleTxt1", UIWidgetBase):Wnd("Text", UITextBlock):SetText("30")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("RightAngleTxt2", UIWidgetBase):Wnd("Text", UITextBlock):SetText("15")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("RightAngleTxt3", UIWidgetBase):Wnd("Text", UITextBlock):SetText("0")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("RightAngleTxt4", UIWidgetBase):Wnd("Text", UITextBlock):SetText("-15")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("RightAngleTxt5", UIWidgetBase):Wnd("Text", UITextBlock):SetText("-30")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("RightAngleTxt6", UIWidgetBase):Wnd("Text", UITextBlock):SetText("-45")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("RightAngleTxt7", UIWidgetBase):Wnd("Text", UITextBlock):SetText("-60")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("RightAngleTxt8", UIWidgetBase):Wnd("Text", UITextBlock):SetText("-75")
  self:Wnd("FPPRoot", UIWidgetBase):Wnd("RightAngleTxt9", UIWidgetBase):Wnd("Text", UITextBlock):SetText("-90")
end

-- Original source @HelicopterDriverView.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.HelicopterDriverView][string:Destroy]
HelicopterDriverView.Destroy = function(self)
  loginfo("corgizhou HelicopterDriverView Destroy ")
end

-- Original source @HelicopterDriverView.lua, lines 55-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.HelicopterDriverView][string:OnShow]
HelicopterDriverView.OnShow = function(self)
  loginfo("corgizhou HelicopterDriverView OnShow ")
  self.__cppinst:OnShow_Implementation()
end

-- Original source @HelicopterDriverView.lua, lines 60-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.HelicopterDriverView][string:OnHide]
HelicopterDriverView.OnHide = function(self)
  loginfo("corgizhou HelicopterDriverView OnHide ")
  self.__cppinst:OnHide_Implementation()
end

-- Original source @HelicopterDriverView.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.HelicopterDriverView][string:OnClose]
HelicopterDriverView.OnClose = function(self)
  loginfo("corgizhou HelicopterDriverView OnClose ")
  self.__cppinst:OnHide_Implementation()
end

-- Original source @HelicopterDriverView.lua, lines 70-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.HelicopterDriverView][string:OnBtnUpPressed]
HelicopterDriverView.OnBtnUpPressed = function(self)
  self:SetCppValue("bUpValue", true)
  if isvalid(self.UpBtnType) then
    self.UpBtnType:SetIsPressed(true)
  end
end

-- Original source @HelicopterDriverView.lua, lines 77-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.HelicopterDriverView][string:OnBtnUpReleased]
HelicopterDriverView.OnBtnUpReleased = function(self)
  self:SetCppValue("bUpValue", false)
  if isvalid(self.UpBtnType) then
    self.UpBtnType:SetIsPressed(false)
  end
end

-- Original source @HelicopterDriverView.lua, lines 84-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.HelicopterDriverView][string:OnBtnDownPressed]
HelicopterDriverView.OnBtnDownPressed = function(self)
  self:SetCppValue("bDownValue", true)
  if isvalid(self.DownBtnType) then
    self.DownBtnType:SetIsPressed(true)
  end
end

-- Original source @HelicopterDriverView.lua, lines 91-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.HelicopterDriverView][string:OnBtnDownReleased]
HelicopterDriverView.OnBtnDownReleased = function(self)
  self:SetCppValue("bDownValue", false)
  if isvalid(self.DownBtnType) then
    self.DownBtnType:SetIsPressed(false)
  end
end

return HelicopterDriverView
