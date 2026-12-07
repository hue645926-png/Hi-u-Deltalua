-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn
-- Debug sources: @SettingBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingBtn = {}

-- Original source @SettingBtn.lua, lines 10-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:Ctor]
SettingBtn.Ctor = function(self)
  self._checkTxtTbl = {}
  self._clickFunc = {}
  self._dragClickFunc = nil
  self._specialBtnClickFunc = nil
  self._wtBtnTabs = UIGroupBox:NewOn(self:Wnd("wtGroupBox"))
  self._wndWidgets.wtGroupBox = self._wtBtnTabs
  self._wtTitle = self:Wnd("TextBlock", UITextBlock)
  self._tabCount = 0
  for index = 1, 4 do
    local tabWidget = self:Wnd("wtSettingTxt_" .. index, UITextBlock)
    if tabWidget then
      self._checkTxtTbl[index] = tabWidget
      self._tabCount = self._tabCount + 1
    end
  end
  self:_SetBtnTxt(1)
  self._wtDescBtn = self:Wnd("wtDescBtn", UIButton)
  if self._wtDescBtn then
    self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_58", self.ShowTips, self.CloseTips)
    self._wtDescBtn:Collapsed()
  end
  if self._tabCount == 3 then
    self._isDrag = false
    self._isDragOpen = false
    self._wtDragBtn = self:Wnd("wtDragBtn", UIImage)
    self._wtDragImage = self:Wnd("wtDragImage", UIImage)
    self._wtDragImage:Collapsed()
  end
  if self._tabCount == 2 and self.SetWhether then
    self:SetWhether()
  end
  self._index = 1
  self.btnIcon = self:Wnd("DFImage_108", UIImage)
  self._wtSpecialBtn = self:Wnd("DFButton_71", UIButton)
end

-- Original source @SettingBtn.lua, lines 52-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:OnOpen]
SettingBtn.OnOpen = function(self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtCloseTips, self._OnTipUnShow, self)
  self:_SetBtnTxt(self._index)
end

-- Original source @SettingBtn.lua, lines 57-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:OnShow]
SettingBtn.OnShow = function(self)
end

-- Original source @SettingBtn.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:OnClose]
SettingBtn.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @SettingBtn.lua, lines 67-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:Destroy]
SettingBtn.Destroy = function(self)
  self._checkTxtTbl = {}
  self._clickFunc = {}
  self._dragClickFunc = nil
  self._specialBtnClickFunc = nil
  releaseobject(self._wtBtnTabs)
  self._wtBtnTabs = nil
end

-- Original source @SettingBtn.lua, lines 76-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:_OnBtnCheck]
SettingBtn.OnBtnCheck = function(self, index)
  self._index = index
  self:_SetBtnTxt(index)
  if self._clickFunc[index] then
    self._clickFunc[index]()
    Module.SystemSetting.Config.Event.evtSettingBtnClick:Invoke()
  end
end

-- Original source @SettingBtn.lua, lines 85-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:_SetBtnTxt]
SettingBtn.SetBtnTxt = function(self, index)
  if self._isDrag then
    if index == 3 then
      self._wtDragBtn:Visible()
      self._wtDragImage:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Button_Black"))
    else
      self._wtDragBtn:Collapsed()
      self._wtDragImage:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
    end
  end
  for i = 1, 4 do
    if not self._checkTxtTbl[i] then
      return
    end
    if i == index then
      self._checkTxtTbl[i]:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Button_Black"))
    else
      self._checkTxtTbl[i]:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White(30%)"))
    end
  end
end

-- Original source @SettingBtn.lua, lines 106-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:_SetBtnEnableTxt]
SettingBtn.SetBtnEnableTxt = function(self, index)
  for i = 1, 4 do
    if not self._checkTxtTbl[i] then
      return
    end
    if i == index then
      self._checkTxtTbl[i]:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Button_Black"))
      self._checkTxtTbl[i]:SetOpacity(0.7)
    else
      self._checkTxtTbl[i]:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White(30%)"))
      self._checkTxtTbl[i]:SetOpacity(0.3)
    end
  end
end

-- Original source @SettingBtn.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:SetBtnClickByIndex]
SettingBtn.SetBtnClickByIndex = function(self, index, openCallBack, caller, ...)
  self._clickFunc[index] = SafeCallBack(openCallBack, caller, ...)
end

-- Original source @SettingBtn.lua, lines 123-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:SetDragBtnClick]
SettingBtn.SetDragBtnClick = function(self, CallBack)
  self._isDrag = true
  self._wtDragBtn:Event("OnClicked", self._OnDragBtnClick, self)
  self._dragClickFunc = CallBack
end

-- Original source @SettingBtn.lua, lines 129-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:SetSpecialBtnClick]
SettingBtn.SetSpecialBtnClick = function(self, CallBack)
  if self._wtSpecialBtn ~= nil then
    self._wtSpecialBtn:Event("OnClicked", self._OnSpecialClick, self)
    self._specialBtnClickFunc = CallBack
  end
end

-- Original source @SettingBtn.lua, lines 137-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:_OnDragBtnClick]
SettingBtn.OnDragBtnClick = function(self)
  self:SetIsDragOpen(not self._isDragOpen)
  if self._dragClickFunc then
    self._dragClickFunc(self._isDragOpen)
  end
end

-- Original source @SettingBtn.lua, lines 144-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:_OnSpecialClick]
SettingBtn.OnSpecialClick = function(self)
  if self._specialBtnClickFunc then
    self._specialBtnClickFunc()
  end
end

-- Original source @SettingBtn.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:GetIsDragOpen]
SettingBtn.GetIsDragOpen = function(self)
  return self._isDragOpen
end

-- Original source @SettingBtn.lua, lines 154-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:SetIsDragOpen]
SettingBtn.SetIsDragOpen = function(self, isOpen)
  self._isDragOpen = isOpen
  if self._isDragOpen then
    self._wtDragImage:SetRenderScale(FVector2D(1.0, -1.0))
  else
    self._wtDragImage:SetRenderScale(FVector2D(1.0, 1.0))
  end
end

-- Original source @SettingBtn.lua, lines 163-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:InitSettingBtnByBool]
SettingBtn.InitSettingBtnByBool = function(self, isOpen, bTriggerCallback)
  bTriggerCallback = setdefault(bTriggerCallback, false)
  if isOpen then
    self._wtBtnTabs:InitGroup(self._OnBtnCheck, self, 1, bTriggerCallback)
    self:_SetBtnTxt(1)
    self._index = 1
  else
    self._wtBtnTabs:InitGroup(self._OnBtnCheck, self, 2, bTriggerCallback)
    self:_SetBtnTxt(2)
    self._index = 2
  end
end

-- Original source @SettingBtn.lua, lines 176-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:InitSettingBtnByEume]
SettingBtn.InitSettingBtnByEume = function(self, mode, bTriggerCallback)
  bTriggerCallback = setdefault(bTriggerCallback, false)
  self._wtBtnTabs:InitGroup(self._OnBtnCheck, self, mode + 1, bTriggerCallback)
  self:_SetBtnTxt(mode + 1)
  self._index = mode + 1
end

-- Original source @SettingBtn.lua, lines 183-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:SetDragImage]
SettingBtn.SetDragImage = function(self)
  if self._wtDragImage then
    self._wtDragImage:Visible()
  end
end

-- Original source @SettingBtn.lua, lines 189-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:SetIsEnabled]
SettingBtn.SetIsEnabled = function(self, isEnable, txt)
  self._wtBtnTabs:SetCanBeCheck(isEnable, txt)
  self:SetDisable(not isEnable)
  if isEnable then
    self:_SetBtnTxt(self._wtBtnTabs:GetCurActiveIndex())
  else
    self:_SetBtnEnableTxt(self._wtBtnTabs:GetCurActiveIndex())
  end
end

-- Original source @SettingBtn.lua, lines 199-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:SetSettingDesByName]
SettingBtn.SetSettingDesByName = function(self)
  if self.DescStr and self.DescStr ~= "" then
    self._desc = Module.SystemSetting.Field:GetDetailDesc(tostring(self.DescStr))
    if self._desc then
    else
    end
  end
end

-- Original source @SettingBtn.lua, lines 212-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:SetBtnIsEnabled]
SettingBtn.SetBtnIsEnabled = function(self, index, isEnable)
  local tabWidget = self._wtBtnTabs:GetBoxByIndex(index)
  if tabWidget then
    tabWidget:SetIsEnabled(isEnable)
  end
end

-- Original source @SettingBtn.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:OnHideBegin]
SettingBtn.OnHideBegin = function(self)
  self._OnMouseButtonDownEventHandle = nil
end

-- Original source @SettingBtn.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:OnHide]
SettingBtn.OnHide = function(self)
  self:_OnTipUnShow()
end

-- Original source @SettingBtn.lua, lines 229-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:_OnTipUnShow]
SettingBtn.OnTipUnShow = function(self)
  if self._tipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtDFTipsAnchor)
    self._tipHandle = nil
  end
end

-- Original source @SettingBtn.lua, lines 237-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:_OnCheckStateChanged]
SettingBtn.OnCheckStateChanged = function(self, bChecked)
  if not bChecked then
    self:_OnTipUnShow()
    return
  end
  if self.DescStr and self.DescStr ~= "" then
    self._desc = Module.SystemSetting.Field:GetDetailDesc(tostring(self.DescStr))
  end
  local datas = {}
  if self._desc.Desc ~= "" then
    table.insert(datas, {
      textContent = self._desc
    })
  end
  self._tipHandle = Module.CommonTips:ShowCommonMessageWithAnchor(self._desc.Desc, self._wtDFTipsAnchor)
end

-- Original source @SettingBtn.lua, lines 254-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:ShowTips]
SettingBtn.ShowTips = function(self)
  if self.DescStr and self.DescStr ~= "" then
    self._desc = Module.SystemSetting.Field:GetDetailDesc(tostring(self.DescStr))
  end
  if not self._desc then
    return
  end
  local datas = {}
  if self._desc.Desc ~= "" then
    table.insert(datas, {
      textContent = self._desc
    })
  end
  self._tipHandle = Module.CommonTips:ShowCommonMessageWithAnchor(self._desc.Desc, self._wtDFTipsAnchor)
end

-- Original source @SettingBtn.lua, lines 278-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:SetBtnTxt]
SettingBtn.SetBtnTxt__L278_280 = function(self, index, txt)
  self._checkTxtTbl[index]:SetText(txt)
end

-- Original source @SettingBtn.lua, lines 282-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:SetBtnRefImageIcon]
SettingBtn.SetBtnRefImageIcon = function(self, index)
  if self.btnIcon ~= nil then
    if index == -1 then
      self.btnIcon:Collapsed()
    else
      self.btnIcon:Visible()
      self:SerType(index)
    end
  end
end

-- Original source @SettingBtn.lua, lines 293-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:SetSpecialBtnVisiable]
SettingBtn.SetSpecialBtnVisiable = function(self, bShow)
  if self._wtSpecialBtn ~= nil then
    if bShow then
      self._wtSpecialBtn:Visible()
    else
      self._wtSpecialBtn:Collapsed()
    end
  end
end

-- Original source @SettingBtn.lua, lines 303-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingBtn][string:InitBtnDynamic]
SettingBtn.InitBtnDynamic = function(self, displayName, btn1Txt, btn2Txt, bIsOpen)
  self._wtTitle:SetText(displayName)
  self:SetBtnTxt(1, btn1Txt)
  self:SetBtnTxt(2, btn2Txt)
  self:InitSettingBtnByBool(bIsOpen)
end

return SettingBtn
