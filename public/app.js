const $=s=>document.querySelector(s);
const state={route:'overview',csrf:'',licenses:[],page:1,total:0,selected:null,settings:null,menuVersions:[],menuChannel:null,menuSource:null,menuFilename:''};
const routes={overview:['Tổng quan','Theo dõi key và các thiết bị đang sử dụng.'],licenses:['Danh sách key','Tạo, gia hạn và quản lý quyền truy cập.'],menus:['Lua menu','Tải Lua nguồn, biên dịch trên server và chọn phiên bản đang dùng.'],releases:['Phiên bản','Mở hoặc khóa quyền truy cập theo từng bản phát hành.'],audit:['Nhật ký','Theo dõi các thay đổi và phiên đăng nhập.'],settings:['Thiết lập','Thông tin kết nối cho ứng dụng NVHMOD.']};
const escape=v=>String(v??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const date=v=>v?new Intl.DateTimeFormat('vi-VN',{dateStyle:'short',timeStyle:'short'}).format(new Date(v*1000)):'Chưa kích hoạt';
const statusOf=l=>l.status==='blocked'?'blocked':!l.activated_at?'unactivated':l.expires_at*1000<=Date.now()?'expired':'active';
const statusNames={active:'Đang hoạt động',unactivated:'Chưa kích hoạt',expired:'Hết hạn',blocked:'Đã khóa'};
function toast(message){$('#toast').textContent=message;$('#toast').hidden=false;clearTimeout(toast.timer);toast.timer=setTimeout(()=>$('#toast').hidden=true,4500);}
function loggedOut(){state.csrf='';$('#app').hidden=true;$('#login-screen').hidden=false;document.querySelectorAll('dialog[open]').forEach(d=>d.close());}
async function api(path,options={}){
 const response=await fetch('api/'+path,{credentials:'same-origin',...options,headers:{'Content-Type':'application/json','X-CSRF-Token':state.csrf,...options.headers}});
 let result;try{result=await response.json();}catch{throw Error('Máy chủ trả về dữ liệu không hợp lệ.');}
 if(!response.ok){if(response.status===401&&result.code==='UNAUTHORIZED')loggedOut();throw Error(result.message||'Không thể thực hiện yêu cầu.');}return result;
}
async function busy(button,fn){button.disabled=true;try{return await fn();}finally{button.disabled=false;}}
function show(dialog){dialog.querySelectorAll('.form-error').forEach(p=>p.textContent='');dialog.showModal();}
document.querySelectorAll('.close-dialog').forEach(button=>button.addEventListener('click',()=>button.closest('dialog').close()));
$('#created-dialog').addEventListener('close',()=>$('#created-key').value='');
$('#login-form').addEventListener('submit',async event=>{event.preventDefault();$('#login-error').textContent='';try{await busy(event.submitter,async()=>{const response=await api('admin/login',{method:'POST',body:JSON.stringify({password:$('#password').value})});state.csrf=response.csrf;$('#password').value='';$('#login-screen').hidden=true;$('#app').hidden=false;await navigate(location.hash.slice(1)||'overview');});}catch(error){$('#login-error').textContent=error.message;}});
$('#logout').addEventListener('click',async()=>{try{await api('admin/logout',{method:'POST',body:'{}'});}finally{loggedOut();}});
$('#nav-toggle').addEventListener('click',()=>{const open=$('#sidebar').classList.toggle('open');$('#nav-toggle').setAttribute('aria-expanded',String(open));});
document.querySelectorAll('[data-route]').forEach(button=>button.addEventListener('click',()=>navigate(button.dataset.route).catch(e=>toast(e.message))));
window.addEventListener('hashchange',()=>{const route=location.hash.slice(1);if(state.csrf&&state.route!==route)navigate(route).catch(e=>toast(e.message));});
async function navigate(route){
 if(!Object.hasOwn(routes,route))route='overview';state.route=route;location.hash=route;$('#sidebar').classList.remove('open');$('#nav-toggle').setAttribute('aria-expanded','false');
 const [title,description]=routes[route];$('#page-title').textContent=title;$('#breadcrumb').textContent=title;$('#page-description').textContent=description;
 document.querySelectorAll('[data-route]').forEach(b=>b.classList.toggle('active',b.dataset.route===route));
 for(const id of['licenses','menus','releases','audit','settings'])$('#'+id+'-panel').hidden=id==='licenses'?!['overview','licenses'].includes(route):route!==id;
 $('#stats').hidden=!['overview','licenses'].includes(route);$('#new-license').hidden=!['overview','licenses'].includes(route);
 if(['overview','licenses'].includes(route)){state.page=1;$('#table-title').textContent=route==='overview'?'Key gần đây':'Tất cả key';await refresh();}
 if(route==='menus')await menus();if(route==='releases')await releases();if(route==='audit')await audit();if(route==='settings')await settings();
}
async function refresh(){
 const [stats,data]=await Promise.all([api('admin/stats'),api(`admin/licenses?page=${state.page}&q=${encodeURIComponent($('#search').value)}&status=${$('#status-filter').value}`)]);state.licenses=data.licenses;state.total=data.total;
 $('#stats').innerHTML=[['TỔNG SỐ KEY',stats.total,'Tất cả key đã cấp'],['ĐANG HOẠT ĐỘNG',stats.active,'Key đã kích hoạt, còn hạn'],['CHƯA KÍCH HOẠT',stats.unactivated,'Chưa bắt đầu tính thời hạn'],['THIẾT BỊ',stats.devices,stats.blocked+' key đang bị khóa']].map(([label,value,note])=>`<article class="stat"><small>${label}</small><strong>${value}</strong><span>${note}</span></article>`).join('');
 const rows=state.route==='overview'?data.licenses.slice(0,8):data.licenses;
 $('#license-count').textContent=data.total?`${data.total} key trong danh sách`:'Bắt đầu bằng cách tạo key đầu tiên.';
 $('#license-rows').innerHTML=rows.length?rows.map(l=>`<tr><td><span class="key-prefix">${escape(l.key_prefix)}</span><small>${escape(l.label||'Chưa có ghi chú')}</small></td><td><span class="badge ${statusOf(l)}">${statusNames[statusOf(l)]}</span></td><td>${l.activated_at?escape(date(l.expires_at)):`${Math.round(l.duration_seconds/86400)} ngày`}<small>${l.activated_at?'Từ '+escape(date(l.activated_at)):'Từ lần kích hoạt đầu tiên'}</small></td><td>${l.device_count} <span class="muted">/ ${l.device_limit}</span></td><td><button class="row-action" data-manage="${l.id}" aria-label="Quản lý ${escape(l.label||l.key_prefix)}">⋯</button></td></tr>`).join(''):'<tr><td colspan="5" class="empty"><strong>Chưa có key phù hợp</strong>Key bạn tạo sẽ xuất hiện tại đây.</td></tr>';
 $('#pagination-label').textContent=`Trang ${state.page} · ${data.total} key`;$('#prev-page').disabled=state.page<=1;$('#next-page').disabled=state.page*50>=data.total;
 $('.pagination').hidden=state.route==='overview';$('#updated-at').textContent='CẬP NHẬT '+new Date().toLocaleTimeString('vi-VN');
}
$('#refresh').addEventListener('click',()=>refresh().catch(e=>toast(e.message)));
let searchTimer;$('#search').addEventListener('input',()=>{clearTimeout(searchTimer);searchTimer=setTimeout(()=>{state.page=1;refresh().catch(e=>toast(e.message));},250);});
$('#status-filter').addEventListener('change',()=>{state.page=1;refresh().catch(e=>toast(e.message));});
$('#prev-page').addEventListener('click',()=>{state.page--;refresh().catch(e=>toast(e.message));});$('#next-page').addEventListener('click',()=>{state.page++;refresh().catch(e=>toast(e.message));});
$('#new-license').addEventListener('click',()=>show($('#create-dialog')));
$('#create-form').addEventListener('submit',async event=>{event.preventDefault();try{await busy(event.submitter,async()=>{const result=await api('admin/licenses',{method:'POST',body:JSON.stringify({label:$('#license-label').value,days:Number($('#license-days').value),device_limit:Number($('#license-devices').value),custom_key:$('#custom-key').value.trim()||undefined})});$('#create-dialog').close();$('#created-key').value=result.key;show($('#created-dialog'));$('#create-form').reset();await refresh();});}catch(error){$('#create-dialog .form-error').textContent=error.message;}});
$('#copy-key').addEventListener('click',async()=>{try{await navigator.clipboard.writeText($('#created-key').value);toast('Đã sao chép key.');}catch{$('#created-key').select();toast('Hãy sao chép key trong ô đã chọn.');}});
$('#license-rows').addEventListener('click',event=>{const b=event.target.closest('[data-manage]');if(b)manage(b.dataset.manage).catch(e=>toast(e.message));});
const platformNames={android:'Android',ios:'iOS',windows:'Windows',macos:'macOS',linux:'Linux',unknown:'Chưa rõ hệ điều hành'};
function deviceCard(d){
 const i=d.info||{};const label=platformNames[i.platform]||platformNames.unknown;
 const fields=[['Hệ điều hành',label+(i.os_version?' · '+i.os_version:'')],['Model máy',i.model||'API chưa cung cấp'],['Nhận diện',d.native_hash?'Có ID từ game':'Chỉ có ID cài đặt'],['Client / bản menu',(i.client_build||'Bản cũ')+' / '+(i.release_id||'Chưa có dữ liệu')],['Seri phần cứng','API không cung cấp'],['Hoạt động gần nhất',date(d.last_seen)]];
 return `<article class="device-item device-card"><div class="device-card-heading"><strong>${escape(label)} · ${escape(i.model||'Chưa rõ model')}</strong><span class="badge ${d.active_recently?'active':'unactivated'}">${d.active_recently?'Vừa xác thực':'Không có phiên gần đây'}</span></div><div class="device-meta">${fields.map(([k,v])=>`<div><small>${escape(k)}</small><span>${escape(v)}</span></div>`).join('')}</div><details><summary>Xem ID thiết bị</summary><p>ID cài đặt (SHA-256)</p><code>${escape(d.device_hash)}</code><p>ID máy do game cung cấp (SHA-256)</p><code>${escape(d.native_hash||'Không khả dụng — chưa ràng buộc ID máy')}</code><p>Nguồn ID: ${escape(i.id_source||'installation_only')} · Ứng dụng: ${escape(i.package_name||'Chưa rõ')}</p><p>Liên kết lần đầu: ${escape(date(d.first_seen))}</p></details></article>`;
}
async function manage(licenseId,reopen=true){
 const license=state.licenses.find(l=>l.id===licenseId);if(!license)return;state.selected=license;
 $('#manage-title').textContent=license.label||'Key không có ghi chú';$('#manage-prefix').textContent=license.key_prefix;
 $('#manage-info').innerHTML=[['Trạng thái',statusNames[statusOf(license)]],['Thiết bị',license.device_count+' / '+license.device_limit],['Kích hoạt',date(license.activated_at)],['Hết hạn',license.expires_at?date(license.expires_at):Math.round(license.duration_seconds/86400)+' ngày sau kích hoạt']].map(([k,v])=>`<div><small>${k}</small>${escape(v)}</div>`).join('');
 $('#toggle-block').textContent=license.status==='blocked'?'Mở khóa key':'Khóa key';
 const response=await api(`admin/licenses/${licenseId}/devices`);$('#device-list').innerHTML=response.devices.length?response.devices.map(deviceCard).join(''):'<p>Chưa liên kết thiết bị.</p>';
 if(reopen)show($('#manage-dialog'));
}
async function licenseAction(action,data={}){const id=state.selected.id;await api(`admin/licenses/${id}/${action}`,{method:'POST',body:JSON.stringify(data)});await refresh();await manage(id,false);}
$('#extend-form').addEventListener('submit',async event=>{event.preventDefault();try{await busy(event.submitter,()=>licenseAction('extend',{days:Number($('#extend-days').value)}));toast('Đã gia hạn key.');}catch(error){$('#manage-dialog .form-error').textContent=error.message;}});
$('#toggle-block').addEventListener('click',async event=>{try{const action=state.selected.status==='blocked'?'unblock':'block';await busy(event.currentTarget,()=>licenseAction(action));toast(action==='block'?'Đã khóa key và thu hồi các phiên.':'Đã mở khóa key.');}catch(error){$('#manage-dialog .form-error').textContent=error.message;}});
function confirmAction(title,message){$('#confirm-title').textContent=title;$('#confirm-message').textContent=message;$('#confirm-dialog').showModal();return new Promise(resolve=>{const finish=value=>{$('#confirm-dialog').close();$('#confirm-yes').onclick=null;$('#confirm-no').onclick=null;resolve(value);};$('#confirm-yes').onclick=()=>finish(true);$('#confirm-no').onclick=()=>finish(false);});}
$('#reset-devices').addEventListener('click',async()=>{if(!await confirmAction('Đặt lại thiết bị?','Các thiết bị đã liên kết sẽ được gỡ và các phiên đăng nhập hiện tại bị thu hồi. Người dùng có thể liên kết lại.'))return;try{await licenseAction('reset-devices');toast('Đã đặt lại thiết bị.');}catch(error){$('#manage-dialog .form-error').textContent=error.message;}});
async function releases(){const response=await api('admin/releases');$('#release-list').innerHTML=response.releases.length?response.releases.map(r=>`<article class="release-card"><h3>${escape(r.version)} <span class="badge ${r.enabled?'active':'blocked'}">${r.enabled?'Đang mở':'Đã khóa'}</span></h3><p class="mono">${escape(r.id)}</p><p>Tạo ${escape(date(r.created_at))}</p><p>SHA-256: ${escape(r.payload_sha256.slice(0,24))}…</p><button class="secondary" data-release="${escape(r.id)}" data-action="${r.enabled?'disable':'enable'}">${r.enabled?'Khóa bản này':'Mở bản này'}</button></article>`).join(''):'<div class="empty"><strong>Chưa có bản phát hành</strong>Nhập tệp đăng ký từ công cụ đóng gói để cho phép ứng dụng đăng nhập.</div>';}
$('#release-list').addEventListener('click',async event=>{const button=event.target.closest('[data-release]');if(!button)return;try{await busy(button,async()=>{await api(`admin/releases/${button.dataset.release}/${button.dataset.action}`,{method:'POST',body:'{}'});await releases();});}catch(error){toast(error.message);}});
$('#import-release').addEventListener('click',()=>$('#release-file').click());
$('#release-file').addEventListener('change',async event=>{try{const file=event.target.files[0];if(!file)return;if(file.size>8192)throw Error('Tệp đăng ký quá lớn.');const record=JSON.parse(await file.text());await api('admin/releases',{method:'POST',body:JSON.stringify(record)});await releases();toast('Đã nhập bản phát hành.');}catch(error){toast(error.message);}finally{event.target.value='';}});
const actionNames={'license.create':'Tạo key','license.extend':'Gia hạn key','license.block':'Khóa key','license.unblock':'Mở khóa key','license.reset_devices':'Đặt lại thiết bị','auth.login':'Ứng dụng đăng nhập','release.create':'Thêm phiên bản','release.enable':'Mở phiên bản','release.disable':'Khóa phiên bản','menu.compile':'Biên dịch Lua menu','menu.activate':'Chọn phiên bản menu'};
async function audit(){const response=await api('admin/audit');$('#audit-rows').innerHTML=response.events.length?response.events.map(e=>`<tr><td>${escape(date(e.at))}</td><td>${escape(actionNames[e.action]||e.action)}</td><td class="mono">${escape(e.target_id||'—')}</td></tr>`).join(''):'<tr><td colspan="3" class="empty">Chưa có thao tác nào.</td></tr>';}
async function settings(){state.settings=await api('admin/settings');const s=state.settings;$('#settings-content').innerHTML=[['Địa chỉ API',s.endpoint],['Kiểu tính hạn','Từ lần đăng nhập thành công đầu tiên'],['Làm mới phiên',s.refresh_interval+' giây'],['Chờ mất mạng',s.offline_grace+' giây'],['Mã khóa ký công khai',s.public_key.kid],['Thuật toán chữ ký','RSA-SHA256 / RS256']].map(([k,v])=>`<div><small>${k}</small><code>${escape(v)}</code></div>`).join('');}
$('#copy-settings').addEventListener('click',async()=>{try{await navigator.clipboard.writeText(JSON.stringify(state.settings,null,2));toast('Đã sao chép cấu hình công khai.');}catch{toast('Không sao chép được trên trình duyệt này.');}});
try{const response=await api('admin/me');state.csrf=response.csrf;$('#login-screen').hidden=true;$('#app').hidden=false;await navigate(location.hash.slice(1)||'overview');}catch{loggedOut();}

async function menus(){
 const r=await api('admin/menu-versions');state.menuVersions=r.versions;state.menuChannel=r.channel;
 const active=r.versions.find(v=>v.id===r.channel?.active_release_id);
 $('#menu-active').textContent=active?'ĐANG DÙNG: '+active.version+' · Áp dụng khi người dùng đăng nhập mới.':'Chưa chọn phiên bản menu. Tải Lua lên rồi chọn Sử dụng.';
 $('#menu-versions').innerHTML=r.versions.length?r.versions.map(v=>`<article class="menu-version" data-menu-id="${escape(v.id)}"><div class="menu-version-head"><h3>${escape(v.version)}</h3><span class="badge ${v.status==='failed'?'blocked':v.id===r.channel?.active_release_id?'active':'unactivated'}">${v.id===r.channel?.active_release_id?'Đang dùng':v.status==='ready'?'Sẵn sàng':v.status==='failed'?'Lỗi biên dịch':'Đang xử lý'}</span></div><p>${escape(v.notes||'Không có ghi chú')}</p><p class="menu-version-meta">${escape(date(v.created_at))} · ${v.source_bytes?Math.ceil(v.source_bytes/1024)+' KB Lua':''}${v.bundle_bytes?' · '+Math.ceil(v.bundle_bytes/1024)+' KB bytecode':''}${v.legacy?'Bản dự phòng trước upload':''}</p>${v.error?`<pre class="compile-error">${escape(v.error)}</pre>`:''}<div class="menu-version-actions">${v.source_available?`<a class="secondary" href="api/admin/menu-versions/${encodeURIComponent(v.id)}/source" download>Tải Lua nguồn</a><button class="secondary" data-menu-edit="${escape(v.id)}">Tạo bản mới từ bản này</button>`:''}${v.status==='ready'?`<button class="primary" data-menu-use="${escape(v.id)}" ${v.id===r.channel?.active_release_id?'disabled':''}>${v.id===r.channel?.active_release_id?'Đang sử dụng':'Sử dụng bản này'}</button>`:''}</div></article>`).join(''):'<div class="empty"><strong>Chưa có phiên bản Lua</strong>Chọn Tải Lua lên để bắt đầu.</div>';
}
function openMenuUpload(source=null,filename='menu.lua',name=''){
 state.menuSource=source;state.menuFilename=filename;$('#upload-menu-form').reset();$('#menu-version-name').value=name;$('#menu-file-info').textContent=source?filename+' · Đã lấy source từ bản cũ; chọn file khác để thay.':'';$('#menu-upload-status').textContent='';$('#menu-upload-error').textContent='';show($('#upload-menu-dialog'));
}
$('#upload-menu-open').addEventListener('click',()=>openMenuUpload());
$('#menu-lua-file').addEventListener('change',async event=>{const file=event.target.files[0];if(!file)return;if(file.size>8*1024*1024){$('#menu-upload-error').textContent='File Lua vượt 8 MB.';state.menuSource=null;return;}state.menuSource=await file.text();state.menuFilename=file.name;$('#menu-file-info').textContent=file.name+' · '+Math.ceil(file.size/1024)+' KB';$('#menu-upload-error').textContent='';});
$('#upload-menu-form').addEventListener('submit',async event=>{
 event.preventDefault();if(!state.menuSource){$('#menu-upload-error').textContent='Chọn một file Lua nguồn trước.';return;}
 try{await busy(event.submitter,async()=>{$('#menu-upload-status').textContent='Đang tải và biên dịch trên server…';$('#menu-upload-error').textContent='';const r=await api('admin/menu-versions',{method:'POST',body:JSON.stringify({version:$('#menu-version-name').value,notes:$('#menu-notes').value,filename:state.menuFilename,source:state.menuSource})});await menus();if(r.version.status==='ready'){$('#upload-menu-dialog').close();state.menuSource=null;toast('Biên dịch thành công. Chọn Sử dụng bản này để áp dụng.');}else{$('#menu-upload-status').textContent='Đã lưu bản Lua lỗi; bản đang dùng được giữ nguyên.';$('#menu-upload-error').textContent=r.version.error;}});}catch(error){$('#menu-upload-status').textContent='';$('#menu-upload-error').textContent=error.message;}
});
$('#menu-versions').addEventListener('click',async event=>{
 const use=event.target.closest('[data-menu-use]'),edit=event.target.closest('[data-menu-edit]');try{
  if(use)await busy(use,async()=>{await api('admin/menu-versions/'+use.dataset.menuUse+'/activate',{method:'POST',body:'{}'});await menus();toast('Đã chọn phiên bản. Áp dụng ở lần đăng nhập mới.');});
  if(edit){const v=state.menuVersions.find(v=>v.id===edit.dataset.menuEdit);const r=await fetch('api/admin/menu-versions/'+encodeURIComponent(v.id)+'/source',{credentials:'same-origin'});if(!r.ok)throw Error('Không tải được Lua nguồn.');openMenuUpload(await r.text(),v.filename||'menu.lua',v.version+' mới');}
 }catch(error){toast(error.message);}
});
