<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Telehealth Demo FE (__APP_ENV__)</title>
  <style>
    body { font-family: -apple-system, sans-serif; background: #090b0e; color: #f3f5f8; display: grid; place-items: center; min-height: 100vh; margin: 0; }
    .card { background: #111419; border: 1px solid rgba(255,255,255,0.12); border-radius: 16px; padding: 28px 32px; max-width: 520px; }
    .badge { display: inline-block; padding: 4px 10px; border-radius: 999px; font-family: monospace; font-size: 12px; background: rgba(20,184,166,0.15); color: #2dd4bf; border: 1px solid rgba(20,184,166,0.35); }
    code { font-family: monospace; color: #34d399; }
    h1 { font-size: 20px; margin: 14px 0 8px; }
    p { color: #94a3b8; font-size: 14px; line-height: 1.6; }
  </style>
</head>
<body>
  <div class="card">
    <span class="badge">FE REBUILD MODE • ENV: __APP_ENV__</span>
    <h1>Telehealth Demo Frontend</h1>
    <p>Build Version: <code>__APP_VERSION__</code></p>
    <p>Build-Time API URL: <code>__API_URL__</code></p>
    <p>Banner: <strong>__APP_BANNER__</strong></p>
  </div>
</body>
</html>
