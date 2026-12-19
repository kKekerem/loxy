const http = require('http');
const fs = require('fs');
const path = require('path');
const url = require('url');
const { exec, spawn } = require('child_process');

const PORT = 3000;
const PUBLIC_DIR = path.join(__dirname, 'public');
const ADB_PATH = 'C:\\Users\\kkeke\\AppData\\Local\\Android\\Sdk\\platform-tools\\adb.exe';

const MIME_TYPES = {
    '.html': 'text/html',
    '.css': 'text/css',
    '.js': 'text/javascript',
    '.json': 'application/json',
    '.png': 'image/png',
    '.jpg': 'image/jpeg',
    '.jpeg': 'image/jpeg',
    '.webp': 'image/webp',
    '.mp4': 'video/mp4',
    '.svg': 'image/svg+xml'
};

function runAdb(cmd, res, asBinary = false) {
    const fullCmd = `"${ADB_PATH}" ${cmd}`;
    if (asBinary) {
        exec(fullCmd, { encoding: 'buffer', maxBuffer: 10 * 1024 * 1024 }, (err, stdout) => {
            if (err) {
                res.writeHead(500, { 'Content-Type': 'application/json' });
                res.end(JSON.stringify({ error: err.message }));
                return;
            }
            res.writeHead(200, { 'Content-Type': 'image/png', 'Cache-Control': 'no-cache' });
            res.end(stdout);
        });
    } else {
        exec(fullCmd, { timeout: 3000 }, (err, stdout, stderr) => {
            res.writeHead(200, { 'Content-Type': 'application/json' });
            res.end(JSON.stringify({
                success: !err,
                output: (stdout || '').trim(),
                error: (stderr || (err ? err.message : '')).trim()
            }));
        });
    }
}

const server = http.createServer((req, res) => {
    // Enable CORS
    res.setHeader('Access-Control-Allow-Origin', '*');
    res.setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');

    const parsedUrl = url.parse(req.url, true);
    const pathname = parsedUrl.pathname;
    const query = parsedUrl.query;

    // API Routes
    if (pathname === '/api/devices') {
        return runAdb('devices', res);
    }

    if (pathname === '/api/key') {
        const code = query.code || '26';
        return runAdb(`shell input keyevent ${code}`, res);
    }

    if (pathname === '/api/tap') {
        const x = Math.round(query.x || 540);
        const y = Math.round(query.y || 1200);
        return runAdb(`shell input tap ${x} ${y}`, res);
    }

    if (pathname === '/api/swipe') {
        const x1 = Math.round(query.x1 || 540);
        const y1 = Math.round(query.y1 || 1600);
        const x2 = Math.round(query.x2 || 540);
        const y2 = Math.round(query.y2 || 400);
        const d = Math.round(query.d || 300);
        return runAdb(`shell input swipe ${x1} ${y1} ${x2} ${y2} ${d}`, res);
    }

    if (pathname === '/api/text') {
        const text = encodeURIComponent(query.text || '').replace(/'/g, '');
        return runAdb(`shell input text "${text}"`, res);
    }

    if (pathname === '/api/reboot') {
        return runAdb('reboot', res);
    }

    if (pathname === '/api/uimode') {
        const mode = query.mode === 'night' ? 'night yes' : 'night no';
        return runAdb(`shell cmd uimode ${mode}`, res);
    }

    if (pathname === '/api/screencap') {
        return runAdb('exec-out screencap -p', res, true);
    }

    // Static File Serving
    let filePath = path.join(PUBLIC_DIR, pathname === '/' ? 'index.html' : pathname);
    fs.stat(filePath, (err, stats) => {
        if (err || !stats.isFile()) {
            res.writeHead(404, { 'Content-Type': 'text/plain' });
            res.end('404 Not Found');
            return;
        }

        const ext = path.extname(filePath).toLowerCase();
        const contentType = MIME_TYPES[ext] || 'application/octet-stream';
        res.writeHead(200, { 'Content-Type': contentType });
        fs.createReadStream(filePath).pipe(res);
    });
});

server.listen(PORT, '0.0.0.0', () => {
    console.log(`[LOXY OS WEB CONSOLE] Server running at http://localhost:${PORT}/`);
    console.log(`[LOXY OS WEB CONSOLE] Network address: http://127.0.0.1:${PORT}/`);
});
