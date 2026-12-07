-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.CurrencyStruct.CurrencyClientStruct
-- Debug source: @CurrencyClientStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/CurrencyStruct/CurrencyClientStruct.lua
-- Native chunk: module_bytecode/000044_CurrencyClientStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local CurrencyClientStruct = class("CurrencyClientStruct", LuaObject)

function CurrencyClientStruct:Ctor(config)
  if config == nil then
    logerror("[Currency] ClientStruct Ctor config is nil")
    return
  end
  self.CurrencyId = config.CurrencyId or 0
  self.CurrencyName = config.CurrencyName or ""
  self.CurrencyDesc = config.CurrencyDesc or ""
  self.BindType = config.BindType or 0
  self.ItemId = config.ItemId or 0
  self.UnbindCurrencyId = config.UnbindCurrencyId or 0
  self.BindCurrencyId = config.BindCurrencyId or 0
  self.TransactionDesc = config.TransactionDesc or ""
  self.CurrencyType = config.CurrencyType or 0
  self.ImgPath = config.ImgPath or ""
  self.RichTxtImgId = config.RichTxtImgId or ""
  self.StoreBuyItemId = config.StoreBuyItemId or 0
end

return CurrencyClientStruct
