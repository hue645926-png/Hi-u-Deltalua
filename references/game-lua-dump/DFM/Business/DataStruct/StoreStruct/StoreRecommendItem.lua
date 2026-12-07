-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.StoreStruct.StoreRecommendItem
-- Debug source: @StoreRecommendItem.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/StoreStruct/StoreRecommendItem.lua
-- Native chunk: module_bytecode/000114_StoreRecommendItem.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local StoreRecommendItem = class("StoreRecommendItem", LuaObject)

function StoreRecommendItem:Ctor(serverInfo, clientInfo)
  self:RefreshServerInfo(serverInfo)
  self:InitClientInfo(clientInfo)
end

function StoreRecommendItem:InitClientInfo(clientInfo)
  if clientInfo == nil then
    return
  end
  self.BannerName = clientInfo.BannerName
  self.BundleItem = clientInfo.BundleItem
  self.IamgeSourceSmall = clientInfo.IamgeSourceSmall
  self.IamgeSourceBig = clientInfo.IamgeSourceBig
  self.Movies = clientInfo.MoviesRowName
  self.ItemsSortIndex = clientInfo.ItemsSortIndex
  self.MoviesAuto = clientInfo.MoviesAuto
  self.ImageSourceLogo = clientInfo.ImageSourceLogo
  self.GainThemeBundle = clientInfo.GainThemeBundle
  self.GainBundleDelayTime = clientInfo.GainBundleDelayTime
  self.WbpPath = clientInfo.WbpPath
  self.ImageSourceSmall_CDN_Mobile = clientInfo.IamgeSourceSmall_CDN_Mobile
  self.ImageSourceBig_CDN_Mobile = clientInfo.IamgeSourceBig_CDN_Mobile
  self.ImageSourceLogo_CDN_CN_Mobile = clientInfo.ImageSourceLogo_CDN_CN_Mobile
  self.ImageSourceLogo_CDN_EN_Mobile = clientInfo.ImageSourceLogo_CDN_EN_Mobile
  self.WbpImagePath_CDN = clientInfo.WbpImagePath_CDN
end

function StoreRecommendItem:RefreshServerInfo(serverInfo)
  if serverInfo == nil then
    logerror("[StoreRecommendItem] RefreshServerInfo serverInfo is nil")
    return
  end
  self.TabId = serverInfo.tab_id
  self.BannerType = serverInfo.banner_type
  self.OnlineTime = serverInfo.online_time
  self.OfflineTime = serverInfo.offline_time
  self.BundleCurrencyType = serverInfo.bundle_currency_type
  self.DisBundlePrice = serverInfo.disbundle_price
  self.BundlePrice = serverInfo.bundle_price
  self.BundleItems = serverInfo.bundle_item_list
  self.RedDotType = serverInfo.red_dot_type
  self.RedDotKey = serverInfo.red_dot_key
  self.SortIndex = serverInfo.SortIndex
  self.IsDisplayCountdown = serverInfo.IsDisplayCountdown
  self.IsDiscountIntensity = serverInfo.IsDiscountIntensity
  self.IsCollaboration = serverInfo.IsCollaboration
  self.JumpTo = serverInfo.jump_to
  self.ImageSourceSmall_CDN = serverInfo.IamgeSourceSmall_CDN
  self.ImageSourceBig_CDN = serverInfo.IamgeSourceBig_CDN
  self.ImageSourceLogo_CDN_CN = serverInfo.ImageSourceLogo_CDN_CN
  self.ImageSourceLogo_CDN_EN = serverInfo.ImageSourceLogo_CDN_EN
  self.IsDisplayActive = serverInfo.IsDisplayActive
  self.Jump = serverInfo.Jump
  self.TextName = serverInfo.TextName
  if self.ImageSourceSmall_CDN_Mobile == nil or self.ImageSourceSmall_CDN_Mobile == "" then
    self.ImageSourceSmall_CDN_Mobile = serverInfo.IamgeSourceSmall_CDN_Mobile
  end
  if self.ImageSourceBig_CDN_Mobile == nil or self.ImageSourceBig_CDN_Mobile == "" then
    self.ImageSourceBig_CDN_Mobile = serverInfo.IamgeSourceBig_CDN_Mobile
  end
  if self.ImageSourceLogo_CDN_CN_Mobile == nil or self.ImageSourceLogo_CDN_CN_Mobile == "" then
    self.ImageSourceLogo_CDN_CN_Mobile = serverInfo.ImageSourceLogo_CDN_CN_Mobile
  end
  if self.ImageSourceLogo_CDN_EN_Mobile == nil or self.ImageSourceLogo_CDN_EN_Mobile == "" then
    self.ImageSourceLogo_CDN_EN_Mobile = serverInfo.ImageSourceLogo_CDN_EN_Mobile
  end
  self.BadgeTagID = serverInfo.BadgeTagID
end

function StoreRecommendItem:RefreshServerThemeInfo(serverThemeInfo)
  if serverThemeInfo == nil then
    logerror("[StoreRecommendItem] RefreshServerThemeInfo serverThemeInfo is nil")
    return
  end
  self.ThemeOnlineTime = serverThemeInfo.start_time
  self.ThemeOfflineTime = serverThemeInfo.end_time
end

return StoreRecommendItem
