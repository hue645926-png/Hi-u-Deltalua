-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FastEquipModule.UI.FastEquipContainterBase
-- Debug sources: @FastEquipContainterBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FastEquipContainterBase = {}

-- Original source @FastEquipContainterBase.lua, lines 11-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainterBase][string:Ctor]
FastEquipContainterBase.Ctor = function(self)
  self._wtWrapBox = self:Wnd("ItemScrollBox", UIWidgetBase)
end

-- Original source @FastEquipContainterBase.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainterBase][string:OnOpen]
FastEquipContainterBase.OnOpen = function(self)
end

-- Original source @FastEquipContainterBase.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainterBase][string:OnClose]
FastEquipContainterBase.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @FastEquipContainterBase.lua, lines 24-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainterBase][string:RefreshView]
FastEquipContainterBase.RefreshView = function(self, gunItem)
  self._gunItem = gunItem
  self:BuildSocketItem()
  self:RefreshSocketView()
end

-- Original source @FastEquipContainterBase.lua, lines 29-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainterBase][string:BuildSocketItem]
FastEquipContainterBase.BuildSocketItem = function(self)
  self._wtSocketItems = {}
  self._allWeaponPartNodes = {}
  self._wtCurSelectSocketItem = nil
  self._wtWrapBox:ClearChildren()
  if self._gunItem == nil then
    return
  end
  self._itemDesc = WeaponAssemblyTool.PropInfo_To_Desc(self._gunItem:GetRawPropInfo())
  self._allNodeTree = UAssembleWeaponDataLibrary.GetAssemblePartNodesFromeDesc(self._itemDesc)
  self._allWeaponPartNodes = self._allNodeTree.AllNodes
  self._subSocketMap = {}
  for key, node in pairs(self._allWeaponPartNodes) do
    if node.NodeType == EModularPartNodeType.Adpater and node.AllSocketList:Num() > 0 then
      if not self._subSocketMap[key] then
        self._subSocketMap[key] = {}
      end
      for socket_key, socket in pairs(node.AllSocketList) do
        local luaSocket = PartSocket:Create(socket, self._allWeaponPartNodes)
        local bShow = true
        if luaSocket:HasAttachItem() then
          local attachPartIndex = luaSocket:GetAttachPartIndex()
          local attachNode = self._allWeaponPartNodes:Get(attachPartIndex)
          if attachNode.NodeType ~= EModularPartNodeType.Adpater then
            bShow = false
          end
        end
        if bShow then
          table.insert(self._subSocketMap[key], luaSocket)
        end
      end
    end
  end
end

-- Original source @FastEquipContainterBase.lua, lines 64-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainterBase][string:RefreshSocketView]
FastEquipContainterBase.RefreshSocketView = function(self)
  local weaponSocketList = self._subSocketMap[0]
  if weaponSocketList then
    for index, socket in ipairs(weaponSocketList) do
      if socket.PartIndex == 0 then
        local parentNode = self._allWeaponPartNodes:Get(socket.PartIndex)
        local fastEquipItemView = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.FastEquipItemView)
        self:AddLuaEvent(fastEquipItemView.evtOnFastEquipItemViewClick, self.OnFastEquipItemSelected, self)
        self:AddLuaEvent(fastEquipItemView.evtOnFastEquipItemFlagClick, self.OnFastEquipFlagClick, self)
        local bShowSubArrow = self._subSocketMap[socket.AttachPartIndex] ~= nil and 0 < table.nums(self._subSocketMap[socket.AttachPartIndex])
        fastEquipItemView:SetSubSocketFlag(bShowSubArrow)
        fastEquipItemView:SetDraggable(self.bCanFastEquip)
        fastEquipItemView:SetSocketInfo(socket, parentNode, self._gunItem)
        table.insert(self._wtSocketItems, fastEquipItemView)
        self._wtWrapBox:AddChild(fastEquipItemView)
      end
    end
  end
  self._wtSubSocketView = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.FastEquipSubView)
  self._wtWrapBox:AddChild(self._wtSubSocketView)
  self._wtSubSocketView:Collapsed()
end

-- Original source @FastEquipContainterBase.lua, lines 89-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainterBase][string:OnFastEquipItemSelected]
FastEquipContainterBase.OnFastEquipItemSelected = function(self, wtUISocketItem, bShowSubItem)
  if not wtUISocketItem or not wtUISocketItem:GetSocketInfo() then
    return
  end
  self._wtCurSelectSocketItem = wtUISocketItem
  self:RefreshAllSocketSelectState()
end

-- Original source @FastEquipContainterBase.lua, lines 97-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainterBase][string:OnFastEquipFlagClick]
FastEquipContainterBase.OnFastEquipFlagClick = function(self, wtUISocketItem, bOpen)
  if not wtUISocketItem.bSubItemView then
    if self._wtOpenSubSocketView == wtUISocketItem and not bOpen then
      self._wtOpenSubSocketView = nil
    else
      self._wtOpenSubSocketView = wtUISocketItem
      local SubSockets = self._subSocketMap[self._wtOpenSubSocketView:GetSocketInfo().AttachPartIndex]
      if SubSockets ~= nil then
        self._wtWrapBox:RemoveChild(self._wtSubSocketView)
        local PanelIndex = self._wtWrapBox:GetChildIndex(self._wtOpenSubSocketView) + 1
        local LuaPanelIndex = PanelIndex + PanelIndex % 2
        self._wtWrapBox:ClearChildren()
        for index, _wtSocketItem in ipairs(self._wtSocketItems) do
          _wtSocketItem:Show()
          self._wtWrapBox:AddChild(_wtSocketItem)
          if index == LuaPanelIndex then
            self._wtWrapBox:AddChild(self._wtSubSocketView)
          end
        end
        local ParentNode = self._allWeaponPartNodes:Get(self._wtOpenSubSocketView:GetSocketInfo().AttachPartIndex)
        self._wtSubSocketView:SetSocketInfos(SubSockets, ParentNode, self._gunItem, self.bCanFastEquip)
      end
    end
  end
  if bOpen then
    self._wtSubSocketView:SelfHitTestInvisible()
  else
    self._wtSubSocketView:Collapsed()
  end
end

-- Original source @FastEquipContainterBase.lua, lines 137-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainterBase][string:RefreshAllSocketSelectState]
FastEquipContainterBase.RefreshAllSocketSelectState = function(self)
  for index, value in ipairs(self._wtSocketItems) do
    if value == self._wtCurSelectSocketItem then
      value:SetSelect(true)
    else
      value:SetSelect(false)
    end
  end
end

return FastEquipContainterBase
