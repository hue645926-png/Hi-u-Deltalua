local root=arg[1];local D=assert(loadfile(arg[2]or root..'/device_info.lua','bt'))();local C=dofile(root..'/crypto.lua');local J=dofile(root..'/json.lua')
local n=0;local function check(v,m)n=n+1;assert(v,m)end
local calls=0;local function value(s)return function(...)assert(select('#',...)==0,'documented API must get zero args');calls=calls+1;return s end end
local host={ULuaExtension={GetDeviceID=value('native-device-example-A'),GetDeviceMakeAndModel=value('Samsung SM-S928B'),GetOSVersion=value('Android 15')},GameplayStatics={GetPlatformName=value('Android')},io={open=function()error('no identity disk IO')end},os={execute=function()error('no shell or privileged API')end}}
local a=D.collect(host,C,'/storage/emulated/0/Android/data/com.garena.game.dfvn/files/','DEVICE_V14')
check(a.platform=='android'and a.platform_source=='GameplayStatics.GetPlatformName','Android platform from documented API')
check(a.model=='Samsung SM-S928B'and a.os_version=='Android 15','model and OS are genuine API values')
check(a.native_hash==C.hex(C.sha256('NVHMOD_ENGINE_ID_V1|android|native-device-example-A')),'native ID is hashed with scope')
check(a.serial_status=='unavailable'and not J.encode(a):find('native-device-example-A',1,true),'native raw ID and made-up serial are never sent')
check(a.package_name=='com.garena.game.dfvn'and a.client_build=='DEVICE_V14','client identity metadata retained')
check(D.collect(host,C,'/storage/emulated/0/Android/data/com.garena.game.dfvn/files/','DEVICE_V14').native_hash==a.native_hash,'same physical API value gives stable fingerprint')
local other=D.collect({ULuaExtension={GetDeviceID=value('native-device-example-B')}},C,'/storage/emulated/0/Android/data/pkg/files/','DEVICE_V14');check(other.native_hash~=a.native_hash,'copying installation ID cannot copy a separately read native ID')
local ios=D.collect({ULuaExtension={GetDeviceID=value({ReturnValue='native-device-ios-example'}),GetDeviceMakeAndModel=value('iPhone16,2'),GetOSVersion=value('iOS 18.1')},GameplayStatics={GetPlatformName=value('IOS')}},C,'/var/mobile/Containers/Data/Application/abc/Documents/','DEVICE_V14')
check(ios.platform=='ios'and ios.model=='iPhone16,2'and #ios.native_hash==64,'iOS and boxed FString values are supported')
local fallback=D.collect({KismetSystemLibrary={GetDeviceID=value('native-fallback-example')}},C,'/var/mobile/Containers/Data/','DEVICE_V14')
check(fallback.platform=='ios'and fallback.platform_source=='runtime_path'and fallback.id_source=='KismetSystemLibrary.GetDeviceID','documented native fallback and explicit path-derived platform')
for _,id in ipairs({'','unknown','00000000-0000-0000-0000-000000000000',string.rep('x',257)})do
 local v=D.collect({ULuaExtension={GetDeviceID=value(id)}},C,'/other/','DEVICE_V14');check(v.native_hash==''and v.id_source=='installation_only','unavailable or placeholder native IDs stay weak')
end
local bad=D.collect({import=function()error('class unavailable')end},C,'/storage/emulated/0/Android/data/pkg/','DEVICE_V14')
check(bad.platform=='android'and bad.native_hash==''and not bad.model,'missing APIs do not crash or fabricate model/identity')
local unsafe=D.collect({ULuaExtension={GetDeviceID=function()error('permission denied')end,GetDeviceMakeAndModel=value(string.rep('m',129)),GetOSVersion=value('unknown')}},C,'/other/','DEVICE_V14')
check(unsafe.native_hash==''and not unsafe.model and not unsafe.os_version,'permission failure and invalid metadata are safe')
check(calls<60,'collection is bounded and has no frame polling')
print('Device information PASS: '..n..' assertions; Android/iOS, stable native hash, missing API, zero-argument calls, no raw identifier/serial or disk IO')
