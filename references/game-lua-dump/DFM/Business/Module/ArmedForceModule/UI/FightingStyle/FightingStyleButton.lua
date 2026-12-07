-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.FightingStyle.FightingStyleButton
-- Debug source: @FightingStyleButton.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/FightingStyle/FightingStyleButton.lua
-- Native chunk: module_bytecode/000224_FightingStyleButton.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local FightingStyleButton = ui("FightingStyleButton")
local ArmedForceConfig = Module.ArmedForce.Config

function FightingStyleButton:Ctor()
  self._wtBtn = self:Wnd("DFMButton_0", UIButton)
  self._wtTitleTxt = self:Wnd("TextBlock_128", UITextBlock)
  self._wtContentTxt = self:Wnd("TextBlock_239", UITextBlock)
  self._wtIcon = self:Wnd("Image_382", UIImage)
end

function FightingStyleButton:SetPlanLevel(planLevel)
  self._PlanLevel = planLevel
  local styleInfo = ArmedForceConfig.armForcePresetTable[tostring(planLevel)]
  if styleInfo then
    local titleText = string.format("%d %s", planLevel, styleInfo.StyleName)
    local iconPath = ArmedForceConfig.FightingStyleIconResList[planLevel]
    self._wtTitleTxt:SetText(titleText)
    self._wtContentTxt:SetText(styleInfo.Desc)
    self._wtIcon:AsyncSetImagePath(iconPath, true)
  else
    error("表中没有这个战斗风格!")
  end
  self:SetSelected(false)
end

function FightingStyleButton:BindClick(fClickFunc, clickInvoker)
  self._fClickFunc = fClickFunc
  self._clickInvoker = clickInvoker
  self._wtBtn:Event("OnClicked", self._OnClicked, self)
end

function FightingStyleButton:_OnClicked()
  ensure(self._fClickFunc and self._clickInvoker, "没有绑定点击函数!")
  if self._fClickFunc then
    self._fClickFunc(self._clickInvoker, self, self._PlanLevel)
  end
end

function FightingStyleButton:OnClose()
  self:RemoveAllLuaEvent()
end

return FightingStyleButton
