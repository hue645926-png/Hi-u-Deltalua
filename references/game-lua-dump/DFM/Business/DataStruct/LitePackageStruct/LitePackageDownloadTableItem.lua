-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.LitePackageStruct.LitePackageDownloadTableItem
-- Debug source: @LitePackageDownloadTableItem.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/LitePackageStruct/LitePackageDownloadTableItem.lua
-- Native chunk: module_bytecode/000091_LitePackageDownloadTableItem.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local LitePackageDownloadTableItem = class("LitePackageDownloadTableItem", LuaObject)

function LitePackageDownloadTableItem:Ctor(data)
  self:InitClientInfo(data)
end

function LitePackageDownloadTableItem:InitClientInfo(data)
  if data == nil then
    return
  end
  self.QuestID = data.QuestID
  self.ModuleKey = data.ModuleKey
  self.QuestName = data.QuestName
  self.QuestDesc = data.QuestDesc
  self.PostName = data.PostName
  self.Category = data.Category
  self.TriggerStyle = data.TriggerStyle
  self.Priority = data.Priority
  self.PriorityInMP = data.PriorityInMP
  self.MapOrModeDownload = data.MapOrModeDownload
  self.MapOrModeParams = data.MapOrModeParams
  self.IsDeletable = data.IsDeletable
  self.QuestPlatform = data.QuestPlatform
  self.AutoDownloadSpace = data.AutoDownloadSpace
  self.AutoDownloadTrigger = data.AutoDownloadTrigger
  self.HDStyle = data.HDStyle
  self.ShowCategory = data.ShowCategory
  self.IsShow = data.IsShow
  self.RelatedHDQuest = data.RelatedHDQuest
  self.bShowReddot = data.bShowReddot
end

return LitePackageDownloadTableItem
