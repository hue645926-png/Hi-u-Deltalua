const $=s=>document.querySelector(s);
const state={route:'overview',csrf:'',licenses:[],sellers:[],page:1,total:0,platform:'all',owner:'all',selected:null,selectedSeller:null,checked:new Set(),daysScope:'all',settings:null,menuVersions:[],menuChannel:null,menuSource:null,menuFilename:''};
const routes={overview:['Tổng quan','Theo dõi lưu lượng người chơi, key và thiết bị đang hoạt động.'],licenses:['Danh sách key','Tạo, gia hạn và quản lý quyền truy cập.'],sellers:['Đại lý (Seller)','Cấp tài khoản, nạp hạn mức ngày và kiểm soát toàn bộ đại lý.'],menus:['Lua menu','Tải Lua nguồn, biên dịch trên server và chọn phiên bản đang dùng.'],releases:['Phiên bản','Mở hoặc khóa quyền truy cập theo từng bản phát hành.'],audit:['Nhật ký','Theo dõi các thay đổi và phiên đăng nhập.'],settings:['Thiết lập','Thông tin kết nối cho ứng dụng NVHMOD.']};
const escape=v=>String(v??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const date=v=>v?new Intl.DateTimeFormat('vi-VN',{dateStyle:'short',timeStyle:'short'}).format(new Date(v*1000)):'Chưa kích hoạt';
const shortHour=v=>new Intl.DateTimeFormat('vi-VN',{hour:'2-digit',minute:'2-digit',hour12:false}).format(new Date(v*1000));
const shortId=v=>v?(v.length>20?v.slice(0,12)+'…'+v.slice(-6):v):'Không có';
const statusOf=l=>l.status==='blocked'?'blocked':!l.activated_at?'unactivated':l.expires_at*1000<=Date.now()?'expired':'active';
const statusNames={active:'Đang hoạt động',unactivated:'Chưa kích hoạt',expired:'Hết hạn',blocked:'Đã khóa'};
function toast(message){$('#toast').textContent=message;$('#toast').hidden=false;clearTimeout(toast.timer);toast.timer=setTimeout(()=>$('#toast').hidden=true,4500);}
function loggedOut(){state.csrf='';state.checked.clear();$('#app').hidden=true;$('#login-screen').hidden=false;document.querySelectorAll('dialog[open]').forEach(d=>d.close());}
async function api(path,options={}){
 const response=await fetch('api/'+path,{credentials:'same-origin',...options,headers:{'Content-Type':'application/json','X-CSRF-Token':state.csrf,...options.headers}});
 let result;try{result=await response.json();}catch{throw Error('Máy chủ trả về dữ liệu không hợp lệ.');}
 if(!response.ok){if(response.status===401&&result.code==='UNAUTHORIZED')loggedOut();throw Error(result.message||'Không thể thực hiện yêu cầu.');}return result;
}
async function busy(button,fn){button.disabled=true;try{return await fn();}finally{button.disabled=false;}}
function show(dialog){dialog.querySelectorAll('.form-error').forEach(p=>p.textContent='');dialog.showModal();}
document.querySelectorAll('.close-dialog').forEach(button=>button.addEventListener('click',()=>button.closest('dialog').close()));
$('#created-dialog').addEventListener('close',()=>$('#created-key').value='');
$('#batch-result-dialog').addEventListener('close',()=>$('#batch-keys-output').value='');
$('#login-form').addEventListener('submit',async event=>{event.preventDefault();$('#login-error').textContent='';try{await busy(event.submitter,async()=>{const response=await api('admin/login',{method:'POST',body:JSON.stringify({password:$('#password').value})});state.csrf=response.csrf;$('#password').value='';$('#login-screen').hidden=true;$('#app').hidden=false;await navigate(location.hash.slice(1)||'overview');});}catch(error){$('#login-error').textContent=error.message;}});
$('#logout').addEventListener('click',async()=>{try{await api('admin/logout',{method:'POST',body:'{}'});}finally{loggedOut();}});
$('#nav-toggle').addEventListener('click',()=>{const open=$('#sidebar').classList.toggle('open');$('#nav-toggle').setAttribute('aria-expanded',String(open));});
document.querySelectorAll('[data-route]').forEach(button=>button.addEventListener('click',()=>navigate(button.dataset.route).catch(e=>toast(e.message))));
window.addEventListener('hashchange',()=>{const route=location.hash.slice(1);if(state.csrf&&state.route!==route)navigate(route).catch(e=>toast(e.message));});
function syncSelectionUI(){
 const count=state.checked.size;
 $('#selected-count').textContent=count?`Đã chọn ${count} key`:'Chưa chọn key';
 for(const id of['#bulk-reset-dev','#bulk-days-sel','#bulk-block-sel','#bulk-unblock-sel','#bulk-reset-sel','#bulk-delete-sel'])$(id).disabled=count===0;
 const visibleIds=Array.from(document.querySelectorAll('[data-select]')).map(el=>el.dataset.select);
 $('#select-all').checked=visibleIds.length>0&&visibleIds.every(id=>state.checked.has(id));
}
async function navigate(route){
 if(!Object.hasOwn(routes,route))route='overview';state.route=route;location.hash=route;$('#sidebar').classList.remove('open');$('#nav-toggle').setAttribute('aria-expanded','false');
 const [title,description]=routes[route];$('#page-title').textContent=title;$('#breadcrumb').textContent=title;$('#page-description').textContent=description;
 document.querySelectorAll('[data-route]').forEach(b=>b.classList.toggle('active',b.dataset.route===route));
 for(const id of['licenses','sellers','menus','releases','audit','settings'])$('#'+id+'-panel').hidden=id==='licenses'?!['overview','licenses'].includes(route):route!==id;
 $('#runtime-panel').hidden=route!=='overview';
 const onKeys=['overview','licenses'].includes(route);
 $('#stats').hidden=!onKeys;$('#platform-bar').hidden=!onKeys;$('#new-license').hidden=!onKeys;$('#batch-license').hidden=!onKeys;
 $('#download-admin-entrance').hidden=!['overview','licenses','menus','settings'].includes(route);
 if(onKeys){state.page=1;state.checked.clear();$('#table-title').textContent=route==='overview'?'Key gần đây':'Tất cả key';await Promise.all([refresh(),route==='overview'?loadRuntime():Promise.resolve()]);}
 if(route==='sellers')await loadSellers();
 if(route==='menus')await menus();if(route==='releases')await releases();if(route==='audit')await audit();if(route==='settings')await settings();
}
const platformLabels={all:'',android:'Android',ios:'iOS',other:'PC / Khác',online:'Đang online (10p)'};
async function syncOwnerFilter(){
 try{
  const res=await api('admin/sellers');state.sellers=res.sellers||[];
  const sel=$('#owner-filter');const cur=state.owner||'all';
  sel.innerHTML='<option value="all">Tất cả nguồn key</option><option value="admin">Chỉ key Admin</option><option value="sellers">Tất cả Seller</option>'+state.sellers.map(s=>`<option value="${escape(s.id)}">Seller: ${escape(s.display_name)} (@${escape(s.username)})</option>`).join('');
  sel.value=Array.from(sel.options).some(o=>o.value===cur)?cur:'all';state.owner=sel.value;
 }catch{}
}
async function refresh(){
 if(!state.sellers.length)await syncOwnerFilter();
 const [stats,data]=await Promise.all([api('admin/stats'),api(`admin/licenses?page=${state.page}&q=${encodeURIComponent($('#search').value)}&status=${$('#status-filter').value}&platform=${state.platform}&owner=${encodeURIComponent(state.owner||'all')}&full=1`)]);
 state.licenses=data.licenses;state.total=data.total;
 const validIds=new Set(data.licenses.map(l=>l.id));
 for(const id of Array.from(state.checked))if(!validIds.has(id))state.checked.delete(id);
 $('#stats').innerHTML=[['TỔNG SỐ KEY',stats.total,'Tất cả key đã cấp'],['ĐANG HOẠT ĐỘNG',stats.active,'Key đã kích hoạt, còn hạn'],['CHƯA KÍCH HOẠT',stats.unactivated,'Chưa bắt đầu tính thời hạn'],['THIẾT BỊ',stats.devices,`${stats.online_devices||0} đang online · ${stats.blocked} khóa`]].map(([label,value,note])=>`<article class="stat"><small>${label}</small><strong>${value}</strong><span>${note}</span></article>`).join('');
 const p=stats.platforms||{};const other=(p.windows||0)+(p.macos||0)+(p.linux||0)+(p.unknown||0);
 const curStatus=$('#status-filter').value;
 $('#platform-bar').innerHTML=[
  ['online','Đang dùng (10p)',stats.online_devices||0,'máy','platform','online',state.platform==='online'],
  ['android','Android',p.android||0,'máy','platform','android',state.platform==='android'],
  ['ios','iOS',p.ios||0,'máy','platform','ios',state.platform==='ios'],
  ['other','PC / Khác',other,'máy','platform','other',state.platform==='other'],
  ['expired','Key hết hạn',stats.expired||0,'key','status','expired',curStatus==='expired'],
  ['blocked','Key đã khóa',stats.blocked||0,'key','status','blocked',curStatus==='blocked']
 ].map(([cls,label,val,unit,filterType,filterVal,isActive])=>`<button type="button" class="plat-chip ${cls}${isActive?' active-filter':''}" data-filter-type="${filterType}" data-filter-val="${filterVal}"><i></i><span>${label}</span><b>${val}</b><small>${unit}</small></button>`).join('');
 const rows=state.route==='overview'?data.licenses.slice(0,8):data.licenses;
 const filterNote=state.platform!=='all'?` · Đang lọc: ${platformLabels[state.platform]}`:'';
 $('#license-count').textContent=(data.total?`${data.total} key trong danh sách`:'Không có key nào phù hợp.')+filterNote;
 $('#license-rows').innerHTML=rows.length?rows.map(l=>{const ownerTag=l.seller_id?`<span class="owner-pill seller">Seller: ${escape(l.seller_name||l.seller_username||'Đại lý')}</span>`:'<span class="owner-pill admin">ADMIN</span>';const shownKey=l.full_key||l.key_prefix;return `<tr><td class="col-check"><input type="checkbox" data-select="${l.id}" ${state.checked.has(l.id)?'checked':''} aria-label="Chọn ${escape(l.label||l.key_prefix)}"></td><td><button type="button" class="key-prefix key-copy-btn" data-copy-key="${l.id}" data-full-key="${escape(l.full_key||'')}" title="Bấm để sao chép đầy đủ mã key">${escape(shownKey)} ⧉</button> ${ownerTag}<small>${escape(l.label||'Chưa có ghi chú')}</small></td><td><span class="badge ${statusOf(l)}">${statusNames[statusOf(l)]}</span></td><td>${l.activated_at?escape(date(l.expires_at)):`${Math.round(l.duration_seconds/86400)} ngày`}<small>${l.activated_at?'Từ '+escape(date(l.activated_at)):'Từ lần kích hoạt đầu tiên'}</small></td><td>${l.device_count} <span class="muted">/ ${l.device_limit}</span></td><td><button class="row-action" data-manage="${l.id}" aria-label="Quản lý ${escape(l.label||l.key_prefix)}">⋯</button></td></tr>`;}).join(''):'<tr><td colspan="6" class="empty"><strong>Chưa có key phù hợp</strong>Bấm vào chip đang chọn để bỏ lọc hoặc tạo key mới.</td></tr>';
 $('#pagination-label').textContent=`Trang ${state.page} · ${data.total} key`;$('#prev-page').disabled=state.page<=1;$('#next-page').disabled=state.page*50>=data.total;
 $('.pagination').hidden=state.route==='overview';$('#updated-at').textContent='CẬP NHẬT '+new Date().toLocaleTimeString('vi-VN');
 syncSelectionUI();
}
$('#platform-bar').addEventListener('click',event=>{
 const btn=event.target.closest('[data-filter-type]');if(!btn)return;
 const type=btn.dataset.filterType,val=btn.dataset.filterVal;
 if(type==='platform'){state.platform=state.platform===val?'all':val;}
 else if(type==='status'){$('#status-filter').value=$('#status-filter').value===val?'all':val;}
 state.page=1;refresh().catch(e=>toast(e.message));
});
$('#refresh').addEventListener('click',()=>refresh().catch(e=>toast(e.message)));
let searchTimer;$('#search').addEventListener('input',()=>{clearTimeout(searchTimer);searchTimer=setTimeout(()=>{state.page=1;refresh().catch(e=>toast(e.message));},250);});
$('#status-filter').addEventListener('change',()=>{state.page=1;refresh().catch(e=>toast(e.message));});
$('#owner-filter').addEventListener('change',()=>{state.owner=$('#owner-filter').value;state.page=1;refresh().catch(e=>toast(e.message));});
$('#prev-page').addEventListener('click',()=>{state.page--;refresh().catch(e=>toast(e.message));});$('#next-page').addEventListener('click',()=>{state.page++;refresh().catch(e=>toast(e.message));});
$('#new-license').addEventListener('click',()=>show($('#create-dialog')));
$('#batch-license').addEventListener('click',()=>show($('#batch-dialog')));
$('#create-form').addEventListener('submit',async event=>{event.preventDefault();try{await busy(event.submitter,async()=>{const result=await api('admin/licenses',{method:'POST',body:JSON.stringify({label:$('#license-label').value,days:Number($('#license-days').value),device_limit:Number($('#license-devices').value),custom_key:$('#custom-key').value.trim()||undefined})});$('#create-dialog').close();$('#created-key').value=result.key;show($('#created-dialog'));$('#create-form').reset();await refresh();});}catch(error){$('#create-dialog .form-error').textContent=error.message;}});
$('#batch-form').addEventListener('submit',async event=>{event.preventDefault();try{await busy(event.submitter,async()=>{const result=await api('admin/licenses/batch',{method:'POST',body:JSON.stringify({label:$('#batch-label').value,count:Number($('#batch-count').value),days:Number($('#batch-days').value),device_limit:Number($('#batch-devices').value)})});$('#batch-dialog').close();$('#batch-keys-output').value=result.keys.map(k=>k.key).join('\n');show($('#batch-result-dialog'));$('#batch-form').reset();await refresh();toast(`Đã tạo ${result.keys.length} key.`);});}catch(error){$('#batch-dialog .form-error').textContent=error.message;}});
$('#copy-key').addEventListener('click',async()=>{try{await navigator.clipboard.writeText($('#created-key').value);toast('Đã sao chép key.');}catch{$('#created-key').select();toast('Hãy sao chép key trong ô đã chọn.');}});
$('#copy-batch-keys').addEventListener('click',async()=>{try{await navigator.clipboard.writeText($('#batch-keys-output').value);toast('Đã sao chép toàn bộ danh sách key.');}catch{$('#batch-keys-output').select();toast('Hãy sao chép danh sách key trong ô đã chọn.');}});
$('#select-all').addEventListener('change',event=>{
 const checked=event.target.checked;
 document.querySelectorAll('[data-select]').forEach(cb=>{cb.checked=checked;if(checked)state.checked.add(cb.dataset.select);else state.checked.delete(cb.dataset.select);});
 syncSelectionUI();
});
$('#license-rows').addEventListener('change',event=>{
 const cb=event.target.closest('[data-select]');if(!cb)return;
 if(cb.checked)state.checked.add(cb.dataset.select);else state.checked.delete(cb.dataset.select);
 syncSelectionUI();
});
$('#license-rows').addEventListener('click',async event=>{
 const copyBtn=event.target.closest('[data-copy-key]');
 if(copyBtn){
  try{
   let full=copyBtn.dataset.fullKey;
   if(!full){const res=await api(`admin/licenses/${copyBtn.dataset.copyKey}/reveal`);full=res.key;}
   await navigator.clipboard.writeText(full);
   toast('Đã sao chép key: '+full);
  }catch(err){
   toast(err.message.includes('Không tìm thấy')?'Key cũ tạo trước bản cập nhật này không lưu bản đầy đủ.':err.message);
  }
  return;
 }
 const b=event.target.closest('[data-manage]');if(b)manage(b.dataset.manage).catch(e=>toast(e.message));
});
async function runBulk(action,scope,extra={}){
 const payload={action,scope,...extra};
 if(scope==='selected')payload.ids=Array.from(state.checked);
 const res=await api('admin/licenses/bulk',{method:'POST',body:JSON.stringify(payload)});
 if(action==='delete')state.checked.clear();
 await refresh();
 return res.affected||0;
}
function openDaysDialog(scope){
 state.daysScope=scope;
 $('#days-dialog-title').textContent=scope==='all'?'Cộng / trừ ngày cho TOÀN BỘ key':`Cộng / trừ ngày cho ${state.checked.size} key đã chọn`;
 $('#days-dialog-desc').textContent=scope==='all'?'Áp dụng tăng hoặc giảm số ngày sử dụng cho tất cả key hiện có.':'Áp dụng tăng hoặc giảm số ngày sử dụng cho các key đang tích chọn.';
 show($('#days-dialog'));
}
$('#days-form').addEventListener('submit',async event=>{
 event.preventDefault();const sign=Number(event.submitter?.dataset.sign||1);const days=Math.abs(Number($('#bulk-days-value').value))*sign;
 try{await busy(event.submitter,async()=>{const n=await runBulk('adjust-days',state.daysScope,{days});$('#days-dialog').close();toast(`Đã ${days>0?'cộng':'trừ'} ${Math.abs(days)} ngày cho ${n} key.`);});}catch(error){$('#days-dialog .form-error').textContent=error.message;}
});
$('#bulk-reset-dev').addEventListener('click',async()=>{if(!await confirmAction('Reset thiết bị các key đã chọn?',`Gỡ toàn bộ thiết bị và thu hồi phiên của ${state.checked.size} key đã chọn?`))return;try{const n=await runBulk('reset-devices','selected');toast(`Đã reset thiết bị cho ${n} key.`);}catch(e){toast(e.message);}});
$('#bulk-days-sel').addEventListener('click',()=>openDaysDialog('selected'));
$('#bulk-block-sel').addEventListener('click',async()=>{if(!await confirmAction('Khóa các key đã chọn?',`Khóa và thu hồi phiên của ${state.checked.size} key đã chọn?`))return;try{const n=await runBulk('block','selected');toast(`Đã khóa ${n} key.`);}catch(e){toast(e.message);}});
$('#bulk-unblock-sel').addEventListener('click',async()=>{try{const n=await runBulk('unblock','selected');toast(`Đã mở khóa ${n} key.`);}catch(e){toast(e.message);}});
$('#bulk-reset-sel').addEventListener('click',async()=>{if(!await confirmAction('Reset các key đã chọn?',`Đưa ${state.checked.size} key về trạng thái chưa kích hoạt, gỡ hết thiết bị và mở khóa?`))return;try{const n=await runBulk('reset-all','selected');toast(`Đã reset ${n} key về trạng thái chưa kích hoạt.`);}catch(e){toast(e.message);}});
$('#bulk-delete-sel').addEventListener('click',async()=>{if(!await confirmAction('Xóa vĩnh viễn các key đã chọn?',`Xóa hoàn toàn ${state.checked.size} key đã chọn khỏi cơ sở dữ liệu? Thao tác không thể hoàn tác.`))return;try{const n=await runBulk('delete','selected');toast(`Đã xóa ${n} key.`);}catch(e){toast(e.message);}});
$('#all-reset-dev').addEventListener('click',async()=>{if(!await confirmAction('Reset thiết bị TOÀN BỘ key?','Gỡ thiết bị liên kết và thu hồi phiên đăng nhập của TẤT CẢ key? Người dùng sẽ cần đăng nhập lại.'))return;try{const n=await runBulk('reset-devices','all');toast(`Đã reset thiết bị cho toàn bộ ${n} key.`);}catch(e){toast(e.message);}});
$('#all-adjust-days').addEventListener('click',()=>openDaysDialog('all'));
$('#all-reset-keys').addEventListener('click',async()=>{if(!await confirmAction('Reset TOÀN BỘ key?','Đưa TẤT CẢ key về trạng thái chưa kích hoạt, gỡ toàn bộ thiết bị và mở khóa tất cả?'))return;try{const n=await runBulk('reset-all','all');toast(`Đã reset toàn bộ ${n} key.`);}catch(e){toast(e.message);}});
$('#all-clean-dead').addEventListener('click',async()=>{if(!await confirmAction('Dọn key hết hạn & đã khóa?','Xóa vĩnh viễn tất cả key đang ở trạng thái Hết hạn hoặc Đã khóa?'))return;try{const n=await runBulk('delete','expired_or_blocked');toast(`Đã dọn ${n} key hết hạn/đã khóa.`);}catch(e){toast(e.message);}});
$('#all-delete-keys').addEventListener('click',async()=>{if(!await confirmAction('XÓA TOÀN BỘ KEY?','CẢNH BÁO: Xóa sạch TẤT CẢ key, thiết bị và phiên đang có trong hệ thống? Không thể khôi phục!'))return;if(!await confirmAction('Xác nhận lần cuối','Bấm Xác nhận để xóa vĩnh viễn TOÀN BỘ key.'))return;try{const n=await runBulk('delete','all');toast(`Đã xóa toàn bộ ${n} key.`);}catch(e){toast(e.message);}});
const platformNames={android:'Android',ios:'iOS',windows:'Windows',macos:'macOS',linux:'Linux',unknown:'Chưa rõ hệ điều hành'};
function deviceCard(d){
 const i=d.info||{};const label=platformNames[i.platform]||platformNames.unknown;
 const idSource=i.id_source||'installation_only';
 const idValue=d.native_hash?`${shortId(d.native_hash)} (${idSource})`:`${shortId(d.device_hash)} (ID cài đặt)`;
 const fields=[
  ['Hệ điều hành',label+(i.os_version?' · '+i.os_version:'')],
  ['Model máy',i.model||'API chưa cung cấp'],
  ['Nhận diện (ID máy)',idValue],
  ['Client / bản menu',(i.client_build||'Bản cũ')+' / '+(i.release_id||'Chưa có dữ liệu')],
  ['Hoạt động gần nhất',date(d.last_seen)],
  ['Liên kết lần đầu',date(d.first_seen)]
 ];
 return `<article class="device-item device-card"><div class="device-card-heading"><strong>${escape(label)} · ${escape(i.model||'Chưa rõ model')}</strong><span class="badge ${d.active_recently?'active':'unactivated'}">${d.active_recently?'Vừa xác thực':'Không có phiên gần đây'}</span></div><div class="device-meta">${fields.map(([k,v])=>`<div><small>${escape(k)}</small><span class="${k.includes('ID')?'mono':''}">${escape(v)}</span></div>`).join('')}</div><details><summary>Xem đầy đủ mã SHA-256</summary><p>ID máy từ game (${escape(idSource)})</p><code class="copyable" data-copy="${escape(d.native_hash||'')}">${escape(d.native_hash||'Không khả dụng — chưa ràng buộc ID máy')}</code><p>ID cài đặt (SHA-256)</p><code class="copyable" data-copy="${escape(d.device_hash)}">${escape(d.device_hash)}</code><p>Ứng dụng: ${escape(i.package_name||'Chưa rõ')}</p></details></article>`;
}
function renderConfigBox(licenseId,cfg){
 if(!cfg||!cfg.connected){
  return `<div class="config-status-row"><span class="badge unactivated">Chưa đồng bộ Cloud</span><small>Key chưa lưu cấu hình riêng lên server.</small></div>`;
 }
 const vals=cfg.config?.values||{};const skins=cfg.config?.skins||{};
 const skinTotal=Object.keys(skins.gun||{}).length+Object.keys(skins.knife||{}).length+Object.keys(skins.character||{}).length;
 const summary=[
  `ESP: ${vals.esp?'Bật':'Tắt'}`,
  `Ngắm: ${vals.aim?'Hỗ trợ ngắm':(vals.homing?'Theo dõi đạn':'Tắt')}`,
  `FOV: ${vals.aim_radius??'—'}`,
  `FPS: ${vals.fps??'—'}`,
  `Vật phẩm: ${vals.loot?'Bật':'Tắt'}`,
  `Skin đã lưu: ${skinTotal}`
 ].join(' · ');
 return `<details class="config-details"><summary class="config-summary"><span class="badge active">Đã kết nối đồng bộ Cloud</span><small>Cập nhật ${escape(date(cfg.updated_at))} · Bấm để xem chi tiết</small></summary><div class="config-body"><p class="config-summary-line">${escape(summary)}</p><pre class="config-json">${escape(JSON.stringify(cfg.config,null,2))}</pre><div class="config-actions"><button type="button" class="danger" data-reset-config="${escape(licenseId)}">Xóa config cloud của key</button></div></div></details>`;
}
$('#manage-config-box').addEventListener('click',async event=>{
 const btn=event.target.closest('[data-reset-config]');if(!btn)return;
 if(!await confirmAction('Xóa cấu hình Cloud của key này?','Key sẽ trở về cài đặt mặc định ở lần đăng nhập kế tiếp.'))return;
 try{await api(`admin/licenses/${btn.dataset.resetConfig}/config`,{method:'DELETE'});await manage(btn.dataset.resetConfig,false);toast('Đã xóa cấu hình Cloud của key.');}catch(e){toast(e.message);}
});
$('#device-list').addEventListener('click',async event=>{
 const code=event.target.closest('[data-copy]');if(!code||!code.dataset.copy)return;
 try{await navigator.clipboard.writeText(code.dataset.copy);toast('Đã sao chép ID thiết bị.');}catch{}
});
async function manage(licenseId,reopen=true){
 const license=state.licenses.find(l=>l.id===licenseId);if(!license)return;state.selected=license;
 $('#manage-title').textContent=license.label||'Key không có ghi chú';$('#manage-prefix').textContent=license.full_key||license.key_prefix;
 $('#toggle-block').textContent=license.status==='blocked'?'Mở khóa key':'Khóa key';
 const [response,cfg]=await Promise.all([api(`admin/licenses/${licenseId}/devices`),api(`admin/licenses/${licenseId}/config`).catch(()=>({connected:false,config:null,updated_at:null}))]);
 $('#manage-info').innerHTML=[['Trạng thái',statusNames[statusOf(license)]],['Thiết bị',license.device_count+' / '+license.device_limit],['Kích hoạt',date(license.activated_at)],['Hết hạn',license.expires_at?date(license.expires_at):Math.round(license.duration_seconds/86400)+' ngày sau kích hoạt']].map(([k,v])=>`<div><small>${k}</small>${escape(v)}</div>`).join('');
 $('#manage-config-box').innerHTML=renderConfigBox(licenseId,cfg);
 $('#device-list').innerHTML=response.devices.length?response.devices.map(deviceCard).join(''):'<p>Chưa liên kết thiết bị.</p>';
 if(reopen)show($('#manage-dialog'));
}
async function licenseAction(action,data={}){const id=state.selected.id;await api(`admin/licenses/${id}/${action}`,{method:'POST',body:JSON.stringify(data)});await refresh();await manage(id,false);}
$('#extend-form').addEventListener('submit',async event=>{event.preventDefault();const sign=Number(event.submitter?.dataset.sign||1);const days=Math.abs(Number($('#extend-days').value))*sign;try{await busy(event.submitter,()=>licenseAction('extend',{days}));toast(days>0?`Đã cộng ${days} ngày.`:`Đã trừ ${Math.abs(days)} ngày.`);}catch(error){$('#manage-dialog .form-error').textContent=error.message;}});
$('#toggle-block').addEventListener('click',async event=>{try{const action=state.selected.status==='blocked'?'unblock':'block';await busy(event.currentTarget,()=>licenseAction(action));toast(action==='block'?'Đã khóa key và thu hồi các phiên.':'Đã mở khóa key.');}catch(error){$('#manage-dialog .form-error').textContent=error.message;}});
function confirmAction(title,message){$('#confirm-title').textContent=title;$('#confirm-message').textContent=message;$('#confirm-dialog').showModal();return new Promise(resolve=>{const finish=value=>{$('#confirm-dialog').close();$('#confirm-yes').onclick=null;$('#confirm-no').onclick=null;resolve(value);};$('#confirm-yes').onclick=()=>finish(true);$('#confirm-no').onclick=()=>finish(false);});}
$('#reset-devices').addEventListener('click',async()=>{if(!await confirmAction('Đặt lại thiết bị?','Các thiết bị đã liên kết sẽ được gỡ và các phiên đăng nhập hiện tại bị thu hồi. Người dùng có thể liên kết lại.'))return;try{await licenseAction('reset-devices');toast('Đã đặt lại thiết bị.');}catch(error){$('#manage-dialog .form-error').textContent=error.message;}});
$('#reset-single-key').addEventListener('click',async()=>{if(!await confirmAction('Reset key này?','Đưa key về trạng thái chưa kích hoạt, gỡ thiết bị và mở khóa key?'))return;try{await licenseAction('reset');toast('Đã reset key về chưa kích hoạt.');}catch(error){$('#manage-dialog .form-error').textContent=error.message;}});
$('#delete-single-key').addEventListener('click',async()=>{if(!await confirmAction('Xóa vĩnh viễn key này?','Xóa hoàn toàn key, thiết bị và phiên khỏi hệ thống? Không thể hoàn tác.'))return;try{const id=state.selected.id;await api(`admin/licenses/${id}/delete`,{method:'POST',body:'{}'});$('#manage-dialog').close();await refresh();toast('Đã xóa key.');}catch(error){$('#manage-dialog .form-error').textContent=error.message;}});

async function loadRuntime(){
 const r=await api('admin/runtime-stats');
 const peakText=r.peak?`${r.peak.players} máy lúc ${date(r.peak.bucket_hour)}`:'Chưa có dữ liệu cao điểm';
 $('#runtime-cards').innerHTML=[
  ['ĐANG CHƠI (10P)',r.online_now,`Android: ${r.online_platforms.android} · iOS: ${r.online_platforms.ios} · Khác: ${r.online_platforms.other}`],
  ['NGƯỜI CHƠI HÔM NAY',r.today_players,`${r.today_logins} lượt đăng nhập hôm nay`],
  ['TUẦN NÀY (7 NGÀY)',r.week_players,`${r.week_logins} lượt đăng nhập tuần này`],
  ['THÁNG NÀY (30 NGÀY)',r.month_players,`${r.month_logins} lượt đăng nhập tháng này`]
 ].map(([label,val,note])=>`<article class="stat"><small>${label}</small><strong>${val}</strong><span>${escape(note)}</span></article>`).join('');
 $('#runtime-peak-badge').textContent='Cao điểm nhất: '+peakText;
 const maxVal=Math.max(1,...(r.hourly||[]).map(h=>h.players));
 $('#runtime-chart').innerHTML=(r.hourly||[]).map(h=>{
  const pct=Math.max(4,Math.round(h.players/maxVal*100));
  const isPeak=r.peak&&h.bucket_hour===r.peak.bucket_hour&&h.players>0;
  return `<div class="bar-col${isPeak?' peak':''}" title="${escape(date(h.bucket_hour))}: ${h.players} người chơi"><span class="bar-val">${h.players||''}</span><div class="bar-track"><div class="bar-fill h-${Math.min(100,Math.ceil(pct/5)*5)}"></div></div><small>${escape(shortHour(h.bucket_hour))}</small></div>`;
 }).join('');
 const active=r.active_sessions||[];
 $('#runtime-online-rows').innerHTML=active.length?active.map(s=>`<tr><td><span class="key-prefix">${escape(s.key_prefix)}</span><small>${escape(s.label||'Chưa có ghi chú')}</small></td><td><span class="badge ${s.platform==='android'?'active':s.platform==='ios'?'unactivated':'expired'}">${escape(platformNames[s.platform]||s.platform)}</span><small>${escape(s.model||'Chưa rõ model')}${s.os_version?' · '+escape(s.os_version):''}</small></td><td><code class="mono">${escape(s.native_hash?shortId(s.native_hash):'Chỉ có ID cài đặt')}</code><small>${escape(s.id_source)}</small></td><td>${escape(s.menu_version||'—')}</td><td>${escape(date(s.last_seen))}</td></tr>`).join(''):'<tr><td colspan="5" class="empty"><strong>Chưa có người chơi online trong 10 phút qua</strong></td></tr>';
 $('#updated-at').textContent='CẬP NHẬT '+new Date().toLocaleTimeString('vi-VN');
}
$('#refresh-runtime').addEventListener('click',()=>loadRuntime().catch(e=>toast(e.message)));

async function releases(){const response=await api('admin/releases');$('#release-list').innerHTML=response.releases.length?response.releases.map(r=>`<article class="release-card"><h3>${escape(r.version)} <span class="badge ${r.enabled?'active':'blocked'}">${r.enabled?'Đang mở':'Đã khóa'}</span></h3><p class="mono">${escape(r.id)}</p><p>Tạo ${escape(date(r.created_at))}</p><p>SHA-256: ${escape(r.payload_sha256.slice(0,24))}…</p><button class="secondary" data-release="${escape(r.id)}" data-action="${r.enabled?'disable':'enable'}">${r.enabled?'Khóa bản này':'Mở bản này'}</button></article>`).join(''):'<div class="empty"><strong>Chưa có bản phát hành</strong>Nhập tệp đăng ký từ công cụ đóng gói để cho phép ứng dụng đăng nhập.</div>';}
$('#release-list').addEventListener('click',async event=>{const button=event.target.closest('[data-release]');if(!button)return;try{await busy(button,async()=>{await api(`admin/releases/${button.dataset.release}/${button.dataset.action}`,{method:'POST',body:'{}'});await releases();});}catch(error){toast(error.message);}});
$('#import-release').addEventListener('click',()=>$('#release-file').click());
$('#release-file').addEventListener('change',async event=>{try{const file=event.target.files[0];if(!file)return;if(file.size>8192)throw Error('Tệp đăng ký quá lớn.');const record=JSON.parse(await file.text());await api('admin/releases',{method:'POST',body:JSON.stringify(record)});await releases();toast('Đã nhập bản phát hành.');}catch(error){toast(error.message);}finally{event.target.value='';}});
const actionNames={'license.create':'Tạo key','license.batch_create':'Tạo key hàng loạt','license.extend':'Cộng/trừ ngày key','license.block':'Khóa key','license.unblock':'Mở khóa key','license.reset_devices':'Đặt lại thiết bị','license.reset':'Reset key','license.delete':'Xóa key','license.config_reset':'Xóa config cloud','license.bulk_reset_devices':'Reset thiết bị hàng loạt','license.bulk_delete':'Xóa key hàng loạt','license.bulk_adjust_days':'Cộng/trừ ngày hàng loạt','license.bulk_reset_all':'Reset key hàng loạt','license.bulk_block':'Khóa hàng loạt','license.bulk_unblock':'Mở khóa hàng loạt','auth.login':'Ứng dụng đăng nhập','release.create':'Thêm phiên bản','release.enable':'Mở phiên bản','release.disable':'Khóa phiên bản','menu.compile':'Biên dịch Lua menu','menu.activate':'Chọn phiên bản menu','seller.create':'Tạo đại lý Seller','seller.balance':'Nạp/trừ ngày Seller','seller.reset_code':'Đổi mã Seller','seller.update':'Sửa quyền Seller','seller.block':'Khóa Seller','seller.unblock':'Mở khóa Seller','seller.delete':'Xóa Seller','seller.login':'Seller đăng nhập','seller.license_create':'Seller tạo key','seller.license_batch':'Seller tạo key hàng loạt','seller.license_extend':'Seller gia hạn key','seller.license_delete':'Seller xóa key','seller.license_reset_devices':'Seller reset thiết bị'};
const ledgerReasons={admin_topup:'Admin nạp ngày',admin_deduct:'Admin trừ ngày',create_key:'Tạo 1 key',batch_create:'Tạo hàng loạt',extend_key:'Gia hạn key',refund_unused_key:'Hoàn ngày (xóa key chưa kích hoạt)'};
function showSellerCreds(username,code){
 const url=location.origin+'/seller';
 $('#seller-creds-output').value=`Link đăng nhập Seller: ${url}\nTài khoản: ${username}\nMã cấp quyền: ${code}`;
 show($('#seller-code-dialog'));
}
async function loadSellers(){
 const res=await api('admin/sellers');state.sellers=res.sellers||[];
 await syncOwnerFilter();
 $('#seller-rows').innerHTML=state.sellers.length?state.sellers.map(s=>{
  const perms=[`≤${s.max_devices_per_key} máy`,s.allow_reset_device?'Reset TB':'',s.allow_extend?'Gia hạn':'',s.allow_delete?'Xóa':''].filter(Boolean).join(' · ');
  return `<tr><td><strong>${escape(s.display_name)}</strong><small class="mono">@${escape(s.username)}${s.note?' · '+escape(s.note):''}</small></td><td><span class="badge ${s.status==='active'?'active':'blocked'}">${s.status==='active'?'Hoạt động':'Đã khóa'}</span><small>${s.last_login_at?'Online: '+escape(date(s.last_login_at)):'Chưa đăng nhập'}</small></td><td><strong class="mono">${s.balance_days} ngày</strong><small>Đã dùng: ${s.total_days_spent} ngày</small></td><td><strong>${s.total_keys} key</strong><small>${s.active_keys} chạy · ${s.online_devices} online</small></td><td><small>${escape(perms)}</small></td><td><div class="seller-actions"><button class="secondary" data-s-act="balance" data-sid="${s.id}">± Ngày</button><button class="secondary" data-s-act="keys" data-sid="${s.id}">Xem key</button><button class="secondary" data-s-act="ledger" data-sid="${s.id}">Đối soát</button><button class="secondary" data-s-act="edit" data-sid="${s.id}">Quyền</button><button class="secondary" data-s-act="code" data-sid="${s.id}">Đổi mã</button><button class="danger" data-s-act="${s.status==='active'?'block':'unblock'}" data-sid="${s.id}">${s.status==='active'?'Khóa':'Mở'}</button></div></td></tr>`;
 }).join(''):'<tr><td colspan="6" class="empty"><strong>Chưa có đại lý (Seller) nào</strong>Bấm "Tạo Seller mới" để cấp tài khoản đại lý đầu tiên.</td></tr>';
 $('#updated-at').textContent='CẬP NHẬT '+new Date().toLocaleTimeString('vi-VN');
}
$('#refresh-sellers').addEventListener('click',()=>loadSellers().catch(e=>toast(e.message)));
$('#copy-seller-url').addEventListener('click',async()=>{const u=location.origin+'/seller';try{await navigator.clipboard.writeText(u);toast('Đã sao chép link: '+u);}catch{toast(u);}});
$('#new-seller').addEventListener('click',()=>show($('#create-seller-dialog')));
$('#create-seller-form').addEventListener('submit',async event=>{
 event.preventDefault();const err=$('#create-seller-dialog .form-error');err.textContent='';
 try{
  await busy(event.submitter,async()=>{
   const res=await api('admin/sellers',{method:'POST',body:JSON.stringify({username:$('#seller-username').value.trim(),display_name:$('#seller-display').value.trim(),balance_days:Number($('#seller-balance').value),max_devices_per_key:Number($('#seller-maxdev').value),allow_reset_device:$('#seller-allow-reset').checked,allow_extend:$('#seller-allow-extend').checked,allow_delete:$('#seller-allow-delete').checked,note:$('#seller-note').value.trim(),code:$('#seller-custom-code').value.trim()||undefined})});
   $('#create-seller-form').reset();$('#create-seller-dialog').close();
   await loadSellers();showSellerCreds(res.seller.username,res.code);toast('Đã tạo tài khoản Seller.');
  });
 }catch(error){err.textContent=error.message;}
});
$('#copy-seller-creds').addEventListener('click',async()=>{try{await navigator.clipboard.writeText($('#seller-creds-output').value);toast('Đã sao chép thông tin đăng nhập Seller.');}catch{$('#seller-creds-output').select();toast('Hãy sao chép thủ công.');}});
$('#seller-rows').addEventListener('click',async event=>{
 const btn=event.target.closest('[data-s-act]');if(!btn)return;
 const s=state.sellers.find(x=>x.id===btn.dataset.sid);if(!s)return;
 state.selectedSeller=s;const act=btn.dataset.sAct;
 if(act==='keys'){state.owner=s.id;$('#owner-filter').value=s.id;await navigate('licenses');return;}
 if(act==='balance'){$('#seller-balance-title').textContent=`Nạp / Trừ ngày — ${s.display_name}`;$('#seller-balance-desc').textContent=`Số dư hiện tại: ${s.balance_days} ngày (@${s.username}).`;$('#seller-balance-form').reset();show($('#seller-balance-dialog'));return;}
 if(act==='edit'){$('#seller-edit-title').textContent=`Sửa đại lý @${s.username}`;$('#edit-seller-display').value=s.display_name;$('#edit-seller-maxdev').value=s.max_devices_per_key;$('#edit-seller-reset').checked=s.allow_reset_device;$('#edit-seller-extend').checked=s.allow_extend;$('#edit-seller-delete').checked=s.allow_delete;$('#edit-seller-note').value=s.note||'';show($('#seller-edit-dialog'));return;}
 if(act==='ledger'){
  $('#seller-ledger-title').textContent=`Đối soát — ${s.display_name} (${s.balance_days} ngày)`;
  $('#seller-ledger-rows').innerHTML='<tr><td colspan="5" class="muted">Đang tải…</td></tr>';show($('#seller-ledger-dialog'));
  try{
   const res=await api(`admin/sellers/${s.id}/ledger`);
   $('#seller-ledger-rows').innerHTML=res.ledger.length?res.ledger.map(i=>{let d='';try{const o=JSON.parse(i.detail||'{}');d=o.note||(o.count?`${o.count} key × ${o.days} ngày`:o.days?`${o.days} ngày`:o.key_prefix||'');}catch{}return `<tr><td class="mono">${escape(date(i.at))}</td><td>${escape(ledgerReasons[i.reason]||i.reason)}</td><td><span class="badge ${i.delta_days>0?'active':'blocked'}">${i.delta_days>0?'+':''}${i.delta_days}</span></td><td class="mono">${i.balance_after}</td><td>${escape(d||'—')}</td></tr>`;}).join(''):'<tr><td colspan="5" class="empty">Chưa có giao dịch.</td></tr>';
  }catch(e){$('#seller-ledger-rows').innerHTML=`<tr><td colspan="5" class="error">${escape(e.message)}</td></tr>`;}
  return;
 }
 if(act==='code'){
  if(!await confirmAction('Đổi mã đăng nhập Seller?',`Tạo mã đăng nhập mới cho @${s.username} và đăng xuất tất cả phiên hiện tại của đại lý này?`))return;
  try{const res=await api(`admin/sellers/${s.id}/reset-code`,{method:'POST',body:'{}'});showSellerCreds(s.username,res.code);toast('Đã cấp mã đăng nhập mới.');}catch(e){toast(e.message);}
  return;
 }
 if(act==='block'||act==='unblock'){
  if(!await confirmAction(act==='block'?'Khóa đại lý?':'Mở khóa đại lý?',act==='block'?`Khóa tài khoản @${s.username}? Đại lý sẽ không thể đăng nhập hoặc tạo thêm key.`:`Cho phép @${s.username} hoạt động trở lại?`))return;
  try{await api(`admin/sellers/${s.id}/${act}`,{method:'POST',body:'{}'});await loadSellers();toast(act==='block'?'Đã khóa đại lý.':'Đã mở khóa đại lý.');}catch(e){toast(e.message);}
 }
});
$('#seller-balance-form').addEventListener('submit',async event=>{
 event.preventDefault();if(!state.selectedSeller)return;
 const err=$('#seller-balance-dialog .form-error');err.textContent='';
 const sign=Number(event.submitter?.dataset.sign||1);
 const delta=sign*Number($('#seller-delta-days').value);
 try{
  await busy(event.submitter,async()=>{
   const res=await api(`admin/sellers/${state.selectedSeller.id}/balance`,{method:'POST',body:JSON.stringify({delta_days:delta,note:$('#seller-delta-note').value.trim()})});
   $('#seller-balance-dialog').close();await loadSellers();toast(`Đã cập nhật số dư: ${res.balance_days} ngày.`);
  });
 }catch(error){err.textContent=error.message;}
});
$('#seller-edit-form').addEventListener('submit',async event=>{
 event.preventDefault();if(!state.selectedSeller)return;
 const err=$('#seller-edit-dialog .form-error');err.textContent='';
 try{
  await busy(event.submitter,async()=>{
   await api(`admin/sellers/${state.selectedSeller.id}/update`,{method:'POST',body:JSON.stringify({display_name:$('#edit-seller-display').value.trim(),max_devices_per_key:Number($('#edit-seller-maxdev').value),allow_reset_device:$('#edit-seller-reset').checked,allow_extend:$('#edit-seller-extend').checked,allow_delete:$('#edit-seller-delete').checked,note:$('#edit-seller-note').value.trim()})});
   $('#seller-edit-dialog').close();await loadSellers();toast('Đã lưu cấu hình đại lý.');
  });
 }catch(error){err.textContent=error.message;}
});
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
