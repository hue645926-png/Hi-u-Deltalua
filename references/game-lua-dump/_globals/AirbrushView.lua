-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @AirbrushView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AirbrushView = {}

-- Original source @AirbrushView.lua, lines 68-71.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:Ctor]
AirbrushView.AirbrushView_Attributeri_Ctor = function(self, UIWidgetBase)
  self.m_Airbrush = UIWidgetBase
  self:InitAirbrush()
end

-- Original source @AirbrushView.lua, lines 73-121.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:InitAirbrush]
AirbrushView.AirbrushView_Attributeri_InitAirbrush = function(self)
  self.m_Switcher = self.m_Airbrush:Wnd("WidgetSwitcher_0", UIWidgetBase)
  local Image11 = self.m_Airbrush:Wnd("Image_94", UIImage)
  local Text11 = self.m_Airbrush:Wnd("RichTextBlock_102", UIWidgetBase)
  local Image12 = self.m_Airbrush:Wnd("Image", UIImage)
  local Text12 = self.m_Airbrush:Wnd("RichTextBlock", UIWidgetBase)
  local Image21 = self.m_Airbrush:Wnd("Image_1", UIImage)
  local Text21 = self.m_Airbrush:Wnd("RichTextBlock_1", UIWidgetBase)
  local Image22 = self.m_Airbrush:Wnd("Image_2", UIImage)
  local Text22 = self.m_Airbrush:Wnd("RichTextBlock_2", UIWidgetBase)
  self.m_PotWidgets = {
    {
      {
        ToggleVisibleWidgets = {Image11, Text11},
        Text = Text11,
        Icon = Image11,
        Name = nil
      },
      {
        ToggleVisibleWidgets = {Image12, Text12},
        Text = Text12,
        Icon = Image12,
        Name = nil
      }
    },
    {
      {
        ToggleVisibleWidgets = {Image21, Text21},
        Text = Text21,
        Icon = Image21,
        Name = nil
      },
      {
        ToggleVisibleWidgets = {Image22, Text22},
        Text = Text22,
        Icon = Image22,
        Name = nil
      }
    }
  }
end

-- Original source @AirbrushView.lua, lines 123-132.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:UpdateAirbrush]
AirbrushView.AirbrushView_Attributeri_UpdateAirbrush = function(self, bIsHorizontal, PotInfo)
  local Index = 0
  if not bIsHorizontal then
    Index = 1
  end
  self.m_Switcher:SetActiveWidgetIndex(Index)
  local PotWidgets = self.m_PotWidgets[Index + 1]
  AirbrushView.UpdatePotWidgets(PotWidgets, PotInfo, true)
end

-- Original source @AirbrushView.lua, lines 134-136.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:HitTestInvisible]
AirbrushView.AirbrushView_Attributeri_HitTestInvisible = function(self)
  self.m_Airbrush:HitTestInvisible()
end

-- Original source @AirbrushView.lua, lines 138-140.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:Hidden]
AirbrushView.AirbrushView_Attributeri_Hidden = function(self)
  self.m_Airbrush:Hidden()
end

return AirbrushView
