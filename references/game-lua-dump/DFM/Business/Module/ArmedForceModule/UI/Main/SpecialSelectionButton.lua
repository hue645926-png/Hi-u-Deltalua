-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Main.SpecialSelectionButton
-- Debug source: @SpecialSelectionButton.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Main/SpecialSelectionButton.lua
-- Native chunk: module_bytecode/000231_SpecialSelectionButton.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceConfig = Module.ArmedForce.Config
local SpecialSelectionButton = ui("SpecialSelectionButton")

function SpecialSelectionButton:Ctor()
  self._wtButtonClick = self:Wnd("Button_0", UIButton)
  self._wtItemIcon = self:Wnd("WBP_Itemview_Image", UIWidgetBase):Wnd("ItemIcon", UIImage)
  self._wtIsUsing = self:Wnd("WBP_Itemview_IsUsing", UIWidgetBase)
  self._wtLock = self:Wnd("WBP_ItemView_Lock", UIWidgetBase)
  self._wtUnLockTxt = self:Wnd("WBP_ItemView_Lock", UIWidgetBase):Wnd("TextBlock_153", UITextBlock)
  self._wtItemDesc = self:Wnd("TextBlock_424", UITextBlock)
  self._wtItemName = self:Wnd("TextBlock_320", UITextBlock)
  self._wtBgImg = self:Wnd("Image_549", UIImage)
end

function SpecialSelectionButton:OnOpen()
  self._wtIsUsing:Collapsed()
  self._wtLock:Collapsed()
end

function SpecialSelectionButton:InitFromAbility(abilityId)
  self._wtItemName:SetText("abilityId=" .. abilityId)
  local row = ArmedForceConfig.armAbilityTable[tostring(abilityId)]
  local iconPath = row.Icon
  local desc = row.Desc
  local name = row.Name
  self._wtItemName:SetText(name)
  self._wtItemDesc:SetText(desc)
  self._wtItemIcon:AsyncSetImagePath(iconPath, true)
end

function SpecialSelectionButton:InitFromItem(item)
  self._wtItemName:SetText(item.name)
  self._wtItemDesc:SetText(item.description)
  RuntimeIconTool.SetItemIcon(item, self._wtItemIcon)
  self._bIsLock = false
  if self._bIsLock then
    self._wtLock:SelfHitTestInvisible()
    self._wtUnLockTxt:SetText(item:GetUnlockLvText(true))
  end
end

function SpecialSelectionButton:SetSelected(bSelected)
  self._bSelected = bSelected
  if bSelected then
    self._wtItemDesc:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White(80%)"))
    self._wtItemName:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
    local iconPath = "Texture2D'/Game/UI/UIAtlas/System/Equipment/SourceTexture/Equimpent_Container_bg_06.Equimpent_Container_bg_06'"
    self._wtBgImg:AsyncSetImagePath(iconPath, true)
    self._wtIsUsing:SelfHitTestInvisible()
  else
    self._wtItemDesc:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Button_Black"))
    self._wtItemName:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Button_Black"))
    local iconPath = "Texture2D'/Game/UI/UIAtlas/System/Equipment/SourceTexture/Equimpent_Container_bg_05.Equimpent_Container_bg_05'"
    self._wtBgImg:AsyncSetImagePath(iconPath, true)
    self._wtIsUsing:Collapsed()
  end
end

function SpecialSelectionButton:GetSelectState()
  return self._bSelected
end

function SpecialSelectionButton:BindClickCallback(callback, caller, ...)
  self._wtButtonClick:Event("OnClicked", callback, caller, ...)
end

return SpecialSelectionButton
