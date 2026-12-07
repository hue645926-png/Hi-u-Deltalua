-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.PayStruct.PayRechargeItemStruct
-- Debug source: @PayRechargeItemStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/PayStruct/PayRechargeItemStruct.lua
-- Native chunk: module_bytecode/000092_PayRechargeItemStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local PayRechargeItemStruct = class("PayRechargeItemStruct", LuaObject)

function PayRechargeItemStruct:Ctor(serverInfo)
  self:RefreshServerInfo(serverInfo)
end

function PayRechargeItemStruct:RefreshServerInfo(serverInfo)
  if serverInfo == nil then
    logerror("PayRechargeItemStruct:RefreshServerInfo serverInfo is nil")
    return
  end
  self.gear = serverInfo.gear
  self.balance = serverInfo.balance
  if not self.present_balance then
    self.present_balance = 0
  end
  self.first_present = serverInfo.first_present
  self.product_id = serverInfo.product_id
  self.apple_item_id = serverInfo.apple_item_id
  self.google_item_id = serverInfo.google_item_id
  self.pc_item_id = serverInfo.pc_item_id
  self.discount = 0
  self.present_rule = serverInfo.present_rule
  if IsBuildRegionGA() and DFHD_LUA then
    self.present_balance = serverInfo.present_num
  end
end

function PayRechargeItemStruct:ParsePresent(present_rule, allRechargeItemNum)
  if present_rule == nil or table.isempty(present_rule) then
    logerror("PayRechargeItemStruct:ParsePresent present_rule is nil")
    return
  end
  if allRechargeItemNum == nil then
    logerror("PayRechargeItemStruct:ParsePresent allRechargeItemNum is nil")
    return
  end
  local num = 0
  local time = TimeUtil.GetCurrentTime()
  for ri, rv in ipairs(present_rule) do
    if rv.item_list then
      for pi, pv in ipairs(rv.item_list) do
        local itemNum = 10
        num = num + pv.num * itemNum
        self.discount = pv.discount
      end
    end
  end
  self.present_balance = math.ceil(num)
end

function PayRechargeItemStruct:RefreshProductInfo(productInfo)
  if productInfo == nil then
    logwarning("PayRechargeItemStruct:RefreshProductInfo productInfo is nil")
    return
  end
  self.platform_product_id = productInfo.platform_product_id
  self.product_name = productInfo.product_name
  self.region_code = productInfo.region_code
  self.currency_code = productInfo.currency_code
  self.original_price = productInfo.original_price
  self.current_price = productInfo.current_price
  if PLATFORM_IOS then
    self.decimal_point = productInfo.decimal_point
  elseif PLATFORM_ANDROID or Server.PayServer:IsGoogleEnable() then
    self.decimal_point = 6
  end
  self.display_price = productInfo.display_price
  if Server.PayServer:GetPayChannel() == "os_samsung" then
    self.display_price = productInfo.price
    self.original_price = productInfo.current_price
  end
end

function PayRechargeItemStruct:RefreshGAProductInfo(productInfo)
  if productInfo == nil then
    logwarning("PayRechargeItemStruct:RefreshProductInfo productInfo is nil")
    return
  end
  if PLATFORM_IOS then
    self.platform_product_id = productInfo.item_id
    self.product_name = productInfo.name
    self.currency_code = productInfo.currency
    self.original_price = productInfo.currency_amount
    self.current_price = productInfo.price
    self.display_price = productInfo.price
    self.decimal_point = 0
    if productInfo.is_promo then
      self.present_balance = productInfo.promo_amount
    else
      self.present_balance = 0
    end
  else
    self.platform_product_id = productInfo.id
    self.product_name = productInfo.name
    self.currency_code = productInfo.priceCode
    self.original_price = productInfo.originalMicroPrice
    self.current_price = productInfo.price
    self.display_price = productInfo.price
    self.decimal_point = 6
    if PLATFORM_ANDROID then
      if productInfo.isPromo then
        self.present_balance = productInfo.promoPoints
      else
        self.present_balance = 0
      end
    end
  end
  logerror("PayRechargeItemStruct GA id present", self.platform_product_id, self.present_balance)
end

function PayRechargeItemStruct:GetProductId()
  if IsBuildRegionGA() then
    if PLATFORM_IOS then
      return self.apple_item_id
    elseif PLATFORM_ANDROID then
      return self.google_item_id
    elseif PLATFORM_OPENHARMONY then
      return self.google_item_id
    else
      return self.pc_item_id
    end
  end
  return self.product_id
end

return PayRechargeItemStruct
