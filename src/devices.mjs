import{isAovRelease}from'./aov_xlua.mjs';
const sources=new Set(['ULuaExtension.GetDeviceID','LuaExtension.GetDeviceID','KismetSystemLibrary.GetDeviceID','installation_only']);
const platforms=new Set(['android','ios','windows','macos','linux','unknown']);
function text(v,max){if(v===undefined||v===null)return '';if(typeof v!=='string'||v.length>max)throw Error('INVALID_DEVICE_INFO');return v.replace(/[\u0000-\u001f\u007f]/g,'').trim();}
export function deviceProfile(value,releaseId){
 if(value===undefined||value===null)return{native_hash:'',info:null};
 if(typeof value!=='object'||Array.isArray(value)||JSON.stringify(value).length>2048)throw Error('INVALID_DEVICE_INFO');
 const native_hash=text(value.native_hash,64),id_source=text(value.id_source,64)||'installation_only',platform=text(value.platform,16)||'unknown';
 const allowed=sources.has(id_source)||isAovRelease(releaseId)&&id_source==='UnityEngine.SystemInfo.deviceUniqueIdentifier';
 if(!platforms.has(platform)||!allowed||native_hash&&(!/^[a-f0-9]{64}$/.test(native_hash)||/^0+$/.test(native_hash))||native_hash&&id_source==='installation_only')throw Error('INVALID_DEVICE_INFO');
 return{native_hash,info:{version:1,platform,platform_source:text(value.platform_source,64),model:text(value.model,128),os_version:text(value.os_version,96),id_source:native_hash?id_source:'installation_only',identity_strength:native_hash?'engine_id':'installation_only',serial_status:'unavailable',client_build:text(value.client_build,64),package_name:text(value.package_name,96),release_id:releaseId}};
}
export function identityMatches(row,profile){return !row?.native_hash||row.native_hash===profile.native_hash;}
export function publicDevice(row){
 let info={};try{info=JSON.parse(row.info_json||'{}');}catch{}
 return{id:row.id,device_hash:row.device_hash,first_seen:row.first_seen,last_seen:row.last_seen,native_hash:row.native_hash||'',info,identity_strength:row.native_hash?'engine_id':'installation_only'};
}
