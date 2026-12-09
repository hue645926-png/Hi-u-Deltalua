// Store a candidate source version without selecting it or activating any user key.
import { readFile, writeFile } from 'node:fs/promises'; import assert from 'node:assert/strict'; import { createHash } from 'node:crypto';
import { spawnSync } from 'node:child_process';
const build = spawnSync('python3', ['menu/engine_source/build.py'], { encoding: 'utf8' }); assert.equal(build.status, 0, 'SOURCE_BUILD_FAILED');
const config = JSON.parse(await readFile('artifacts/channel-v15/PUBLIC_CONFIG.json'));
const secret = JSON.parse(await readFile('.state/production/secrets.json'));
const source = await readFile('menu/engine_source/dist/NVHMOD_MENU_SOURCE.lua', 'utf8');
const version = 'NVHMOD V1 - V20.5 AIM HEAD NECK LEGS EXPOSED REGIONS'; const hash = createHash('sha256').update(source).digest('hex');
let cookie = '', csrf = '';
async function request(path, data) {
    const response = await fetch(config.endpoint + path, { method: data === undefined ? 'GET' : 'POST', headers: { 'Content-Type': 'application/json', Cookie: cookie, 'X-CSRF-Token': csrf }, ...(data === undefined ? {} : { body: JSON.stringify(data) }), signal: AbortSignal.timeout(120000) });
    const body = await response.json(); assert(response.ok, path + ': ' + (body.code || response.status)); return { body, response };
}
const owner = await request('/api/admin/login', { password: secret.password }); cookie = owner.response.headers.get('set-cookie').split(';')[0]; csrf = owner.body.csrf;
try {
    const before = (await request('/api/admin/menu-versions')).body;
    let candidate = before.versions.find(v => v.version === version && v.source_sha256 === hash && v.status === 'ready');
    if (!candidate) candidate = (await request('/api/admin/menu-versions', {
        version, filename: 'NVHMOD_MENU_SOURCE.lua', source,
        notes: 'V20.5: Vị trí ngắm gồm Đầu, Cổ, Chân, Hở là dính. Chọn vùng tự động dùng xương thật và kiểm tra tia từng điểm, không thay bằng LineOfSightTo toàn nhân vật; giới hạn truy vấn mỗi tick và xác nhận lại vùng đang giữ. Cấu hình Ngực/Bụng cũ chuyển về Đầu. Giữ bù giật, mức dự đoán và thanh kéo V20.4. Đã kiểm tra fixture source/WASM; chưa test điện thoại.'
    })).body.version;
    assert.equal(candidate.status, 'ready', candidate.error); assert.equal(candidate.source_sha256, hash);
    const downloaded = await fetch(config.endpoint + '/api/admin/menu-versions/' + candidate.id + '/source', { headers: { Cookie: cookie }, signal: AbortSignal.timeout(30000) });
    assert(downloaded.ok); assert.equal(await downloaded.text(), source);
    const after = (await request('/api/admin/menu-versions')).body;
    assert.equal(after.channel.active_release_id, before.channel.active_release_id, 'ACTIVE_VERSION_MUST_STAY_UNCHANGED');
    const report = {
        done: true, at: new Date().toISOString(), endpoint: config.endpoint, id: candidate.id, version,
        status: candidate.status, source_sha256: hash, source_bytes: Buffer.byteLength(source), bundle_bytes: candidate.bundle_bytes,
        source_download_exact: true, active_release_id: after.channel.active_release_id, active_preserved: true,
        client_rebuild_required: false, user_key_used: false, real_phone_tested: false
    };
    await writeFile('.state/production/engine-v20-5-source-report.json', JSON.stringify(report, null, 2));
    console.log(JSON.stringify({ ready: true, version, id: candidate.id, source_bytes: report.source_bytes, bundle_bytes: report.bundle_bytes, active_preserved: true }));
} finally { await request('/api/admin/logout', {}); }
