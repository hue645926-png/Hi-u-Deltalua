-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopItem.CommonPo<truncated>
-- Debug sources: @CommonPopItemSingleDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonPo_truncated = {}

-- Original source @CommonPopItemSingleDesc.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopItem.CommonPo<truncated>][string:Ctor]
CommonPo_truncated.Ctor = function(self)
  self._wtTbDesc = self:Wnd("DFTextBlock_ItemDesc", UITextBlock)
end

-- Original source @CommonPopItemSingleDesc.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopItem.CommonPo<truncated>][string:SetData]
CommonPo_truncated.SetData = function(self, richTextStr)
  self._wtTbDesc:SetText(richTextStr or "")
end

-- Original source @CommonPopItemSingleDesc.lua, lines 19-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopItem.CommonPo<truncated>][string:OnOpen]
CommonPo_truncated.OnOpen = function(self)
  if isvalid(self._wtTbDesc) and self.BpTextBlockDecorator then
    local decoratorIns = self._wtTbDesc:GetDecoratorByClass(self.BpTextBlockDecorator)
    if decoratorIns then
      decoratorIns.OnClicked:Add(self._OnRichTextClicked, self)
    end
  end
end

-- Original source @CommonPopItemSingleDesc.lua, lines 29-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopItem.CommonPo<truncated>][string:_OnRichTextClicked]
CommonPo_truncated.OnRichTextClicked = function(self, metadataStruct)
  for key, value in pairs(metadataStruct.Metadata) do
    if key == "link" then
      loginfo("link address " .. value)
      if PLATFORM_WINDOWS then
        Module.GCloudSDK:LaunchURL(value)
      else
        Module.GCloudSDK:OpenUrl(value, 3, false, false, "", false)
      end
    end
  end
end

return CommonPo_truncated
