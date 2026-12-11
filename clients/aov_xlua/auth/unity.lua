-- Native API names are checked against UnityFramework/metadata for build 1.64.1.1810130.
local U={}
function U.new(config,J,C,H,M)
 local cs=assert(rawget(_G,'CS'),'NVH_NO_CS')
 local ue=assert(cs.UnityEngine,'NVH_NO_UNITY')
 local pp=assert(ue.PlayerPrefs,'NVH_NO_PREFS')
 local fields={
  code='라이선스상태저장소.표시코드',expiry='라이선스상태저장소.만료시각',
  plan='라이선스상태저장소.패키지명',features='라이선스상태저장소.활성기능수',
 }
 local deviceSlot='NVHMOD.AOV5013.install.v2'
 local markerName='리소스동기화완료표식'
 local p={}
 function p.clock()
  local value=tonumber(ue.Time.realtimeSinceStartup)
  assert(value,'NVH_NO_CLOCK');return value
 end
 function p.wall()return os.time()end
 function p.loadDevice()return pp.GetString(deviceSlot,'')end
 function p.saveDevice(value)pp.SetString(deviceSlot,value);pp.Save()end
 function p.deviceProfile()
  -- The deployed backend accepts installation identity and UE-specific native sources.
  -- Use its supported installation identity; never label a Unity ID as a UE ID.
  local info={id_source='installation_only',platform='ios',platform_source='measured_ios_ipa',
   model=tostring(ue.SystemInfo.deviceModel or ''),os_version=tostring(ue.SystemInfo.operatingSystem or ''),
   client_build='aov-xlua-5013-v1',package_name='com.garena.game.kgvn'}
  local ok,uid=pcall(function()return ue.SystemInfo.deviceUniqueIdentifier end)
  if ok and type(uid)=='string'and #uid>=16 and #uid<=256 and not uid:gsub('-',''):match('^0+$')then info.id_source='UnityEngine.SystemInfo.deviceUniqueIdentifier';info.native_hash=C.hex(C.sha256(uid))end
  return info
 end
 function p.license(s,authorized,scope)
  local marker=ue.GameObject.Find(markerName)
  if authorized then
   if marker==nil then marker=ue.GameObject(markerName);ue.Object.DontDestroyOnLoad(marker)end
   pp.SetString(fields.code,'NVHMOD-'..(scope or 'SESSION'))
   pp.SetString(fields.expiry,tostring(s.license_expires_at or 0))
   pp.SetString(fields.plan,'NVHMOD');pp.SetString(fields.features,'Phiên có chữ ký')
  else
   if marker~=nil then marker:SetActive(false);ue.Object.Destroy(marker)end
   for _,key in pairs(fields)do pp.DeleteKey(key)end
  end
 end
 local http=assert(H,'NVH_NO_NATIVE_HTTP_MODULE').new(J,cs,p.clock,C)
 local menu=config.runtime_menu_required and assert(M,'NVH_NO_MENU_MODULE').new(cs,p.clock)or nil
 p.transport=http.transport;p.cancelRequests=http.cancelRequests
 function p.pump()http.pump();if menu then menu.pump()end end
 if menu then p.menuStart=menu.start;p.menuStop=menu.stop;p.menuState=menu.state end
 function p.startTick(callback)
  local n=rawget(_G,'N')
  local cls=(n and n.OLDSYS_CTimerManager)or cs.OLDSYS_CTimerManager
  assert(cls,'NVH_NO_TIMER_CLASS')
  local tm=cls.instance or(cls.GetInstance and cls.GetInstance())
  assert(tm,'NVH_NO_TIMER_INSTANCE')
  local interval=(config.runtime and config.runtime.tick_ms)or 50
  assert(interval>=50 and interval<=1000,'NVH_TIMER_INTERVAL')
  local alive=true
  -- Measured _AddTimer maps count=0 to -1 (repeat). Register once; never
  -- append another timer from this callback: UpdateTimer visits new entries.
  local id=tm:AddTimer(interval,0,function()if alive then callback()end end)
  assert(type(tonumber(id))=='number','NVH_TIMER_START_FAILED')
  return function()
   if not alive then return end
   alive=false
   pcall(function()tm:RemoveTimer(id)end)
   p.cancelRequests()
  end
 end
 function p.openGui(key,submit)
  local fn=rawget(_G,'NVH_AOV_OPEN_GUI')
  if type(fn)=='function'then fn(key,submit)end
 end
 return p
end
return U
