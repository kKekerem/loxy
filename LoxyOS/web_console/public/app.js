// Loxy OS Web Console - Client Application

let currentLayer = 'boot'; // boot, lock, home, app, screen-off
let isPoweredOn = true;
let currentApp = null;
let currentVolume = 65;
let volumeTimeout = null;

// DOM Elements
const bootLayer = document.getElementById('boot-layer');
const lockLayer = document.getElementById('lock-layer');
const homeLayer = document.getElementById('home-layer');
const appLayer = document.getElementById('app-view-layer');
const bootCanvas = document.getElementById('boot-canvas');
const bootStatusText = document.getElementById('boot-status-text');
const ctx = bootCanvas.getContext('2d');

// Saat ve Tarih Güncelleyici
function updateClocks() {
    const now = new Date();
    const hours = String(now.getHours()).padStart(2, '0');
    const minutes = String(now.getMinutes()).padStart(2, '0');
    const timeStr = `${hours}:${minutes}`;

    const days = ['Pazar', 'Pazartesi', 'Salı', 'Çarşamba', 'Perşembe', 'Cuma', 'Cumartesi'];
    const months = ['Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran', 'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'];
    const dateStr = `${now.getDate()} ${months[now.getMonth()]} ${days[now.getDay()]}`;

    document.getElementById('sb-time-lock').textContent = timeStr;
    document.getElementById('sb-time-home').textContent = timeStr;
    document.getElementById('lock-big-time').textContent = timeStr;
    document.getElementById('lock-date').textContent = dateStr;
    document.getElementById('card-time').textContent = timeStr;
}
setInterval(updateClocks, 1000);
updateClocks();

// ============================================================================
// ANAYASAL 60 FPS BOOT ANİMASYONU SİSTEMİ
// - part0: Loxy Kristal Doğuşu
// - part1: Dinamik Asenkron Döngü
// - part2: 0.3s Logo Fade -> 0.65s (TAM 39 KARE) PBA -> 0.3s Fade -> Masaüstü
// ============================================================================

let bootStartTime = 0;
let bootAnimFrameId = null;

function runBootAnimation() {
    switchLayer('boot');
    bootStatusText.textContent = "LOXY OS YÜKLENİYOR...";
    bootStartTime = performance.now();

    const W = bootCanvas.width;
    const H = bootCanvas.height;

    // Faz Süreleri
    const PART0_DURATION = 1500; // 1.5 sn
    const PART1_DURATION = 2500; // 2.5 sn dinamik bekleme döngüsü
    const LOGO_FADE_DURATION = 300; // 0.3 sn logo silinme
    const PBA_DURATION = 650; // TAM 0.65 SANİYE (Madde 54)
    const PBA_FADE_DURATION = 300; // 0.3 sn PBA silinme

    function render(timestamp) {
        const elapsed = timestamp - bootStartTime;
        ctx.fillStyle = "#000000";
        ctx.fillRect(0, 0, W, H);

        if (elapsed < PART0_DURATION) {
            // FAZ 0: Kristal Doğuşu
            const progress = elapsed / PART0_DURATION;
            const scale = 0.5 + 0.5 * Math.sin(progress * Math.PI / 2);
            const alpha = Math.min(1, progress * 1.5);
            drawLoxyCrystal(W / 2, H / 2, 120 * scale, progress * 180, alpha);
            bootAnimFrameId = requestAnimationFrame(render);
        } else if (elapsed < PART0_DURATION + PART1_DURATION) {
            // FAZ 1: Dinamik Nefes ve Renk Döngüsü
            const p1Elapsed = elapsed - PART0_DURATION;
            const cycleProgress = (p1Elapsed % 2000) / 2000;
            const breath = 1 + 0.04 * Math.sin(cycleProgress * Math.PI * 2);
            drawLoxyCrystal(W / 2, H / 2, 120 * breath, cycleProgress * 360, 1.0);
            bootAnimFrameId = requestAnimationFrame(render);
        } else if (elapsed < PART0_DURATION + PART1_DURATION + LOGO_FADE_DURATION) {
            // FAZ 2A: Loxy Logosunun 0.3 sn Silinmesi
            const fadeElapsed = elapsed - (PART0_DURATION + PART1_DURATION);
            const alpha = 1.0 - (fadeElapsed / LOGO_FADE_DURATION);
            drawLoxyCrystal(W / 2, H / 2, 120, 0, Math.max(0, alpha));
            bootAnimFrameId = requestAnimationFrame(render);
        } else if (elapsed < PART0_DURATION + PART1_DURATION + LOGO_FADE_DURATION + PBA_DURATION) {
            // FAZ 2B: TAM 0.65 SANİYE "powered by android" (Madde 54)
            drawPoweredByAndroid(W / 2, H / 2, 1.0);
            bootAnimFrameId = requestAnimationFrame(render);
        } else if (elapsed < PART0_DURATION + PART1_DURATION + LOGO_FADE_DURATION + PBA_DURATION + PBA_FADE_DURATION) {
            // FAZ 2C: PBA Logosunun 0.3 sn Silinmesi
            const pbaFade = elapsed - (PART0_DURATION + PART1_DURATION + LOGO_FADE_DURATION + PBA_DURATION);
            const alpha = 1.0 - (pbaFade / PBA_FADE_DURATION);
            drawPoweredByAndroid(W / 2, H / 2, Math.max(0, alpha));
            bootAnimFrameId = requestAnimationFrame(render);
        } else {
            // Açılış Tamamlandı -> Doğrudan Ana Ekrana Geç
            ctx.fillRect(0, 0, W, H);
            cancelAnimationFrame(bootAnimFrameId);
            setTimeout(() => {
                switchLayer('home');
            }, 100);
        }
    }

    bootAnimFrameId = requestAnimationFrame(render);
}

// Kristal Logo Çizici
function drawLoxyCrystal(cx, cy, radius, rotationDeg, alpha) {
    ctx.save();
    ctx.globalAlpha = alpha;
    ctx.translate(cx, cy);
    ctx.rotate(rotationDeg * Math.PI / 180);

    const facets = [
        { color: '#8b5cf6', angle: 0 },
        { color: '#3b82f6', angle: Math.PI / 3 },
        { color: '#06b6d4', angle: 2 * Math.PI / 3 },
        { color: '#10b981', angle: Math.PI },
        { color: '#a855f7', angle: 4 * Math.PI / 3 },
        { color: '#ec4899', angle: 5 * Math.PI / 3 }
    ];

    facets.forEach((f, i) => {
        ctx.beginPath();
        ctx.moveTo(0, 0);
        const x1 = radius * Math.cos(f.angle);
        const y1 = radius * Math.sin(f.angle);
        const x2 = radius * Math.cos(f.angle + Math.PI / 3);
        const y2 = radius * Math.sin(f.angle + Math.PI / 3);
        ctx.lineTo(x1, y1);
        ctx.lineTo(x2, y2);
        ctx.closePath();
        ctx.fillStyle = f.color;
        ctx.shadowColor = f.color;
        ctx.shadowBlur = 15;
        ctx.fill();
    });

    // Merkez çekirdeği
    ctx.beginPath();
    ctx.arc(0, 0, radius * 0.28, 0, Math.PI * 2);
    ctx.fillStyle = '#ffffff';
    ctx.shadowColor = '#ffffff';
    ctx.shadowBlur = 20;
    ctx.fill();

    ctx.restore();

    // Alt Loxy Yazısı
    ctx.save();
    ctx.globalAlpha = alpha;
    ctx.font = "bold 32px -apple-system, Roboto, sans-serif";
    ctx.fillStyle = "#ffffff";
    ctx.textAlign = "center";
    ctx.letterSpacing = "6px";
    ctx.fillText("LOXY", cx, cy + radius + 70);
    ctx.restore();
}

// Anayasal 0.65s "powered by android" Çizici
function drawPoweredByAndroid(cx, cy, alpha) {
    ctx.save();
    ctx.globalAlpha = alpha;
    ctx.textAlign = "center";

    // powered by
    ctx.font = "300 24px -apple-system, Roboto, sans-serif";
    ctx.fillStyle = "rgba(255, 255, 255, 0.75)";
    ctx.fillText("powered by", cx, cy - 10);

    // android
    ctx.font = "700 38px -apple-system, Roboto, sans-serif";
    ctx.fillStyle = "#3ddc84"; // Resmi Android Yeşili
    ctx.shadowColor = "rgba(61, 220, 132, 0.5)";
    ctx.shadowBlur = 14;
    ctx.fillText("android", cx, cy + 36);

    ctx.restore();
}

// Katman Değiştirici
function switchLayer(layer) {
    [bootLayer, lockLayer, homeLayer, appLayer].forEach(l => l.classList.remove('active'));
    currentLayer = layer;
    if (layer === 'boot') bootLayer.classList.add('active');
    if (layer === 'lock') lockLayer.classList.add('active');
    if (layer === 'home') homeLayer.classList.add('active');
    if (layer === 'app') appLayer.classList.add('active');
}

// Kilit Ekranından Açılış
lockLayer.addEventListener('click', () => {
    switchLayer('home');
});

// Donanım Butonları ve Yan Düğmeler
document.getElementById('hw-power').addEventListener('click', togglePower);
document.getElementById('btn-power').addEventListener('click', togglePower);

function togglePower() {
    if (!isPoweredOn) {
        isPoweredOn = true;
        document.getElementById('phone-casing').style.opacity = "1";
        switchLayer('lock');
        fetch('/api/key?code=26').catch(() => {});
    } else {
        if (currentLayer === 'boot') return;
        isPoweredOn = false;
        document.getElementById('phone-casing').style.opacity = "0.2";
        fetch('/api/key?code=26').catch(() => {});
    }
}

document.getElementById('hw-vol-up').addEventListener('click', () => adjustVolume(5));
document.getElementById('hw-vol-down').addEventListener('click', () => adjustVolume(-5));

function adjustVolume(delta) {
    currentVolume = Math.max(0, Math.min(100, currentVolume + delta));
    showVolumeToast(currentVolume);
    const code = delta > 0 ? 24 : 25;
    fetch(`/api/key?code=${code}`).catch(() => {});
}

function showVolumeToast(vol) {
    let toast = document.getElementById('vol-toast');
    if (!toast) {
        toast = document.createElement('div');
        toast.id = 'vol-toast';
        toast.style.cssText = `
            position: absolute; right: 16px; top: 120px;
            background: rgba(0,0,0,0.7); backdrop-filter: blur(16px);
            padding: 8px 14px; border-radius: 20px; color: white;
            font-size: 12px; z-index: 200; border: 1px solid rgba(255,255,255,0.15);
            display: flex; align-items: center; gap: 8px;
        `;
        document.querySelector('.phone-bezel').appendChild(toast);
    }
    toast.innerHTML = `<span>🔊</span> <strong>${vol}%</strong>`;
    toast.style.display = 'flex';
    clearTimeout(volumeTimeout);
    volumeTimeout = setTimeout(() => {
        toast.style.display = 'none';
    }, 1500);
}

// Alt Navigasyon Tuşları
function triggerBack() {
    if (currentLayer === 'app') {
        closeApp();
    }
    fetch('/api/key?code=4').catch(() => {});
}

function triggerHome() {
    if (currentLayer === 'app') {
        closeApp();
    } else {
        switchLayer('home');
    }
    fetch('/api/key?code=3').catch(() => {});
}

function triggerRecents() {
    fetch('/api/key?code=187').catch(() => {});
}

// Uygulama Başlatma Sistemi
function launchApp(appId) {
    currentApp = appId;
    const title = document.getElementById('app-view-title');
    const body = document.getElementById('app-view-body');

    switchLayer('app');

    if (appId === 'camera') {
        title.textContent = "Loxy Camera";
        body.innerHTML = `
            <div style="height: 100%; display: flex; flex-direction: column; justify-content: space-between; align-items: center; padding: 20px 0;">
                <div style="font-size: 13px; color: #a5b4fc; background: rgba(99,102,241,0.15); padding: 4px 12px; border-radius: 12px;">LOXY AI VISION • 4K 60FPS</div>
                <div style="width: 260px; height: 340px; background: #1a1c26; border-radius: 24px; border: 2px dashed #4f46e5; display: flex; justify-content: center; align-items: center; flex-direction: column; gap: 12px;">
                    <span style="font-size: 48px;">📷</span>
                    <span style="font-size: 12px; color: #94a3b8;">Canlı Vizör Hazır</span>
                </div>
                <div style="width: 68px; height: 68px; border-radius: 50%; border: 4px solid white; display: flex; justify-content: center; align-items: center; cursor: pointer;" onclick="alert('Fotoğraf çekildi!')">
                    <div style="width: 52px; height: 52px; border-radius: 50%; background: #ef4444;"></div>
                </div>
            </div>
        `;
    } else if (appId === 'calendar') {
        title.textContent = "Loxy Calendar";
        body.innerHTML = `
            <div style="display: flex; flex-direction: column; gap: 16px;">
                <div style="background: rgba(255,255,255,0.05); padding: 16px; border-radius: 16px;">
                    <h4 style="color: #818cf8; margin-bottom: 8px;">BUGÜN • 12 EKİM</h4>
                    <p style="font-size: 13px; color: #cbd5e1;">Loxy OS 1.0 Baklava Dağıtım İncelemesi</p>
                    <small style="color: #64748b;">14:00 - 15:30</small>
                </div>
                <div style="background: rgba(255,255,255,0.05); padding: 16px; border-radius: 16px;">
                    <h4 style="color: #10b981; margin-bottom: 8px;">PLANLANAN</h4>
                    <p style="font-size: 13px; color: #cbd5e1;">AOSP 60 FPS Bootanimasyon Doğrulama</p>
                    <small style="color: #64748b;">Tamamlandı ✓</small>
                </div>
            </div>
        `;
    } else if (appId === 'settings') {
        title.textContent = "Loxy Ayarlar";
        body.innerHTML = `
            <div style="display: flex; flex-direction: column; gap: 10px;">
                <div style="background: rgba(255,255,255,0.05); padding: 14px; border-radius: 14px; display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <strong>Koyu Tema (OLED Siyahı)</strong>
                        <div style="font-size: 11px; color: #94a3b8;">One UI Saf Siyah Standardı</div>
                    </div>
                    <input type="checkbox" checked style="transform: scale(1.3);">
                </div>
                <div style="background: rgba(255,255,255,0.05); padding: 14px; border-radius: 14px;">
                    <strong>Hareket Stüdyosu (Madde 57)</strong>
                    <div style="font-size: 11px; color: #94a3b8; margin-top: 4px;">Yay Dinamiği: Damping 0.82 • 60/120 FPS</div>
                </div>
                <div style="background: rgba(255,255,255,0.05); padding: 14px; border-radius: 14px;">
                    <strong>Loxy OS Hakkında</strong>
                    <div style="font-size: 11px; color: #94a3b8; margin-top: 4px;">Sürüm: 1.0 (Android 17 Baklava API 36)</div>
                    <div style="font-size: 11px; color: #94a3b8;">Derleme: BE2A.250530.026.D1</div>
                </div>
            </div>
        `;
    } else if (appId === 'terminal') {
        title.textContent = "Loxy Terminal";
        body.innerHTML = `
            <div style="font-family: monospace; font-size: 12px; color: #34d399; line-height: 1.6;">
                <div>loxy@phone:~$ uname -a</div>
                <div style="color: #94a3b8;">Linux loxy-phone 6.6.0-android17-x86_64</div>
                <div style="margin-top: 8px;">loxy@phone:~$ getprop ro.build.display.id</div>
                <div style="color: #60a5fa;">Loxy OS 1.0 (Android 17 Baklava)</div>
                <div style="margin-top: 8px;">loxy@phone:~$ getprop ro.build.version.release</div>
                <div style="color: #60a5fa;">16 (Trunk Staging)</div>
                <div style="margin-top: 8px;">loxy@phone:~$ _</div>
            </div>
        `;
    } else {
        title.textContent = appId.toUpperCase();
        body.innerHTML = `
            <div style="text-align: center; margin-top: 60px; color: #94a3b8;">
                <span style="font-size: 48px;">✦</span>
                <p style="margin-top: 12px;">${appId} Uygulaması Hazır</p>
            </div>
        `;
    }
}

function closeApp() {
    switchLayer('home');
    currentApp = null;
}

// Buton Olayları
document.getElementById('btn-reboot').addEventListener('click', () => {
    runBootAnimation();
    fetch('/api/reboot').catch(() => {});
});

document.getElementById('btn-dark').addEventListener('click', () => {
    alert("One UI Koyu Tema aktif: Saf OLED Siyahı (#000000).");
    fetch('/api/uimode?mode=night').catch(() => {});
});

// ADB Durum Kontrolü
function checkAdbStatus() {
    fetch('/api/devices')
        .then(res => res.json())
        .then(data => {
            const statusEl = document.getElementById('bridge-status');
            if (data.output && data.output.includes('device')) {
                statusEl.innerHTML = `<span style="color: #10b981;">● ADB Bağlı</span>`;
            } else {
                statusEl.innerHTML = `<span style="color: #6366f1;">● Web Motoru Aktif</span>`;
            }
        })
        .catch(() => {
            document.getElementById('bridge-status').innerHTML = `<span style="color: #6366f1;">● Web Motoru Aktif</span>`;
        });
}
setInterval(checkAdbStatus, 5000);
checkAdbStatus();

// Sayfa Yüklendiğinde Otomatik Loxy Boot Animasyonunu Başlat
window.addEventListener('DOMContentLoaded', () => {
    runBootAnimation();
});
