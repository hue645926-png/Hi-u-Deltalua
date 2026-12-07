-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.AirbrushView
-- Debug sources: @AirbrushView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AirbrushView = {}

-- Original source @AirbrushView.lua, lines 23-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.AirbrushView][string:UpdatePotWidgets]
AirbrushView.UpdatePotWidgets = function(PotWidgets, PotInfo, bRichText)
  local function GetPotText(UseCnt, MaxUseCnt)
    if bRichText then
      if UseCnt <= 0 then
        return string.format("<ItemView_Red>%d/%d</>", UseCnt, MaxUseCnt)
      else
        return string.format("<ItemView_Default>%d/%d</>", UseCnt, MaxUseCnt)
      end
    else
      return string.format("%d/%d", UseCnt, MaxUseCnt)
    end
  end

  local function GetPotUseCntIcon(bIsBurnningPot)
    local IconPath = "/Game/UI/UIAtlas/Global/G_Common/G_Common/BakedSprite/G_Common_Public_Icon_61.G_Common_Public_Icon_61"
    if bIsBurnningPot then
      IconPath = "/Game/UI/UIAtlas/Global/G_Common/G_Common/BakedSprite/G_Common_Public_Icon_60.G_Common_Public_Icon_60"
    end
    return IconPath
  end

  for i = 1, 2 do
    local bVisible = i <= #PotInfo
    local Widgets = PotWidgets[i]
    for j = 1, #Widgets.ToggleVisibleWidgets do
      if bVisible then
        Widgets.ToggleVisibleWidgets[j]:HitTestInvisible()
      else
        Widgets.ToggleVisibleWidgets[j]:Collapsed()
      end
    end
    if bVisible then
      Widgets.Text:SetText(GetPotText(PotInfo[i].UseCnt, PotInfo[i].MaxUseCnt))
      Widgets.Icon:AsyncSetImagePath(GetPotUseCntIcon(PotInfo[i].IsBurnningPot), true)
      if Widgets.Name then
        Widgets.Name:SetText(PotInfo[i].Name)
      end
    end
  end
end

return AirbrushView
