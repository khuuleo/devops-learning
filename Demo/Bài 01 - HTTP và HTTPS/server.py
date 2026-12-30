#!/usr/bin/env python3
"""
Demo Bài 1 — HTTP vs HTTPS & các phương thức GET / POST / PUT / DELETE
Series "DevOps từ con số 0"

Máy chạy file này = MÁY SERVER. Học viên dùng trình duyệt trên máy của họ
(cùng mạng Wi-Fi) để gọi vào.

    python3 server.py

Không cần cài thêm gì (chỉ dùng thư viện có sẵn của Python 3).
HTTPS cần lệnh `openssl` để tạo chứng chỉ (macOS / Linux có sẵn).
"""
import json
import os
import shutil
import socket
import ssl
import subprocess
import sys
import threading
from datetime import datetime
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

HTTP_PORT, HTTPS_PORT = 8000, 8443
HERE = os.path.dirname(os.path.abspath(__file__))

# Danh sách ghi chú dùng chung cho cả lớp (lưu trong RAM, tắt server là mất)
LOCK = threading.Lock()
NOTES = {1: {"id": 1, "tac_gia": "Thầy", "noi_dung": "Chào cả lớp! Hãy thử GET, POST, PUT, DELETE nhé."}}
NEXT_ID = [2]

if os.name == "nt":
    os.system("")
C = {k: f"\033[{v}m" for k, v in dict(r=31, g=32, y=33, b=34, m=35, c=36, d=2, B=1, x=0).items()}
MCOL = {"GET": C["g"], "POST": C["y"], "PUT": C["b"], "DELETE": C["r"]}


def lan_ip():
    """Tìm IP của máy này trong mạng Wi-Fi/LAN (không gửi dữ liệu ra ngoài)."""
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        s.connect(("8.8.8.8", 80))
        return s.getsockname()[0]
    except OSError:
        return "127.0.0.1"
    finally:
        s.close()


class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def version_string(self):
        return "DemoBai01"

    def log_message(self, *args):
        pass

    # ---------- in log cho người dạy ----------
    def log(self, body, code):
        kenh = f"{C['g']}🔒 HTTPS{C['x']}" if self.server.is_https else f"{C['r']}🔓 HTTP {C['x']}"
        now = datetime.now().strftime("%H:%M:%S")
        col = MCOL.get(self.command, C["m"])
        print(f"{C['d']}{now}{C['x']} {kenh} {C['c']}{self.client_address[0]:<15}{C['x']} "
              f"{C['B']}{col}{self.command:<6}{C['x']} {self.path:<22} → {C['B']}{code}{C['x']}")
        if body:
            print(f"{'':>34}{C['m']}body: {body.decode('utf-8', 'replace')[:200]}{C['x']}")

    def reply(self, code, obj, ctype="application/json; charset=utf-8"):
        data = obj.encode() if isinstance(obj, str) else json.dumps(obj, ensure_ascii=False, indent=2).encode()
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)
        return code

    # ---------- định tuyến ----------
    def do_GET(self):
        self.handle_any()

    do_POST = do_PUT = do_DELETE = do_GET

    def handle_any(self):
        n = int(self.headers.get("Content-Length") or 0)
        body = self.rfile.read(n) if n else b""
        code = self.route(body)
        self.log(body, code)

    def route(self, body):
        m, p = self.command, self.path.split("?")[0].rstrip("/") or "/"
        if p == "/" and m == "GET":
            return self.reply(200, PAGE.replace("__IP__", self.server.ip), "text/html; charset=utf-8")

        if p == "/api/ghi-chu":
            if m == "GET":                                     # GET = XEM
                with LOCK:
                    return self.reply(200, list(NOTES.values()))
            if m == "POST":                                    # POST = THÊM MỚI
                d = parse(body)
                if not d.get("noi_dung"):
                    return self.reply(400, {"loi": "Thiếu nội dung"})
                with LOCK:
                    i = NEXT_ID[0]; NEXT_ID[0] += 1
                    NOTES[i] = {"id": i, "tac_gia": str(d.get("tac_gia") or "Ẩn danh")[:30], "noi_dung": str(d["noi_dung"])[:200]}
                    return self.reply(201, NOTES[i])

        if p.startswith("/api/ghi-chu/"):
            tail = p.rsplit("/", 1)[1]
            i = int(tail) if tail.isdigit() else -1
            with LOCK:
                if i not in NOTES:
                    return self.reply(404, {"loi": f"Không có ghi chú số {tail}"})
                if m == "GET":
                    return self.reply(200, NOTES[i])
                if m == "PUT":                                 # PUT = SỬA
                    d = parse(body)
                    if d.get("noi_dung"):
                        NOTES[i]["noi_dung"] = str(d["noi_dung"])[:200]
                    return self.reply(200, NOTES[i])
                if m == "DELETE":                              # DELETE = XOÁ
                    del NOTES[i]
                    return self.reply(200, {"da_xoa": i})

        if p == "/dang-nhap" and m == "POST":
            d = parse(body)
            return self.reply(200, {"thong_bao": f"Server đã nhận tài khoản '{d.get('ten', '')}' và mật khẩu."
                                    + ("" if self.server.is_https else " ⚠️ Gửi qua HTTP: ai nghe lén cũng đọc được!")})

        return self.reply(404, {"loi": "Không tìm thấy"})


def parse(body):
    try:
        d = json.loads(body.decode("utf-8") or "{}")
        return d if isinstance(d, dict) else {}
    except ValueError:
        return {}


def make_cert(ip):
    """Tạo chứng chỉ tự ký cho IP hiện tại (tạo lại nếu IP đổi)."""
    cert, key, mark = (os.path.join(HERE, f) for f in ("cert.pem", "key.pem", "cert-ip.txt"))
    if os.path.exists(cert) and os.path.exists(mark) and open(mark).read().strip() == ip:
        return cert, key
    if not shutil.which("openssl"):
        print("⚠️  Không có lệnh openssl → bỏ qua HTTPS (Windows: cài Git for Windows hoặc dùng WSL).")
        return None
    print(f"🔐 Tạo chứng chỉ tự ký cho {ip} …")
    base = ["openssl", "req", "-x509", "-newkey", "rsa:2048", "-nodes", "-keyout", key, "-out", cert,
            "-days", "30", "-subj", "/CN=DevOps Demo"]
    r = subprocess.run(base + ["-addext", f"subjectAltName=IP:{ip},IP:127.0.0.1,DNS:localhost"], capture_output=True)
    if r.returncode:
        subprocess.run(base, check=True, capture_output=True)
    open(mark, "w").write(ip)
    return cert, key


def start(port, ip, https=False):
    try:
        srv = ThreadingHTTPServer(("0.0.0.0", port), Handler)  # 0.0.0.0 = nhận kết nối từ máy khác
    except OSError as e:
        sys.exit(f"❌ Không mở được port {port}: {e}")
    srv.is_https, srv.ip = https, ip
    if https:
        pair = make_cert(ip)
        if not pair:
            return None
        ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
        ctx.load_cert_chain(*pair)
        # bắt tay TLS diễn ra trong luồng riêng của từng kết nối, không chặn các học viên khác
        srv.socket = ctx.wrap_socket(srv.socket, server_side=True, do_handshake_on_connect=False)
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    return srv


def main():
    ip = lan_ip()
    start(HTTP_PORT, ip)
    has_https = start(HTTPS_PORT, ip, https=True)
    line = "═" * 60
    print(f"\n{C['c']}{line}{C['x']}")
    print(f"  {C['B']}🖥️  MÁY SERVER ĐÃ SẴN SÀNG. Học viên mở trên trình duyệt:{C['x']}\n")
    print(f"     🔓 HTTP :  {C['B']}{C['y']}http://{ip}:{HTTP_PORT}{C['x']}")
    if has_https:
        print(f"     🔒 HTTPS:  {C['B']}{C['g']}https://{ip}:{HTTPS_PORT}{C['x']}   {C['d']}(chứng chỉ tự ký → bấm “Nâng cao → Tiếp tục”){C['x']}")
    print(f"\n  {C['d']}Học viên phải dùng CHUNG mạng Wi-Fi với máy này. Ctrl+C để tắt.{C['x']}")
    print(f"{C['c']}{line}{C['x']}\n")
    print(f"{C['d']}GIỜ      KÊNH     MÁY HỌC VIÊN    PHƯƠNG THỨC + ĐƯỜNG DẪN        KẾT QUẢ{C['x']}")
    try:
        threading.Event().wait()
    except KeyboardInterrupt:
        print("\n👋 Đã tắt server.")


PAGE = r"""<!DOCTYPE html>
<html lang="vi"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Demo HTTP / HTTPS</title>
<style>
:root{--bg:#0a0f1f;--panel:#121a33;--panel2:#18223f;--line:#26335c;--ink:#e9edf8;--muted:#97a3c6;--blue:#4f8cff;--green:#2ecc9a;--orange:#ffb547;--red:#ff6b6b;--cyan:#38d5f0;
--font:system-ui,-apple-system,'Segoe UI',Roboto,sans-serif;--mono:ui-monospace,Menlo,Consolas,monospace}
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:var(--font);color:var(--ink);background:radial-gradient(1000px 600px at 80% -10%,#1a2550 0%,transparent 60%),var(--bg);min-height:100vh;padding:24px;max-width:1200px;margin:0 auto}
.kicker{font-size:13px;letter-spacing:.14em;text-transform:uppercase;color:var(--cyan);font-weight:700}
h1{font-size:30px;margin:4px 0 16px}h2{font-size:20px;margin-bottom:10px}
.card{background:linear-gradient(180deg,var(--panel2),var(--panel));border:1px solid var(--line);border-radius:16px;padding:18px;margin-bottom:18px}
.banner{display:flex;gap:16px;align-items:center;border-width:2px}
.banner .ico{font-size:46px}.banner b{font-size:22px}
.banner.http{border-color:var(--red);background:#3a162055}.banner.https{border-color:var(--green);background:#123a3355}
.banner a{color:var(--cyan)}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:18px}
@media(max-width:820px){.grid{grid-template-columns:1fr}}
.m{display:flex;gap:8px;align-items:center;margin-bottom:10px;flex-wrap:wrap}
.tag{font-family:var(--mono);font-weight:800;font-size:13px;border-radius:7px;padding:4px 8px;min-width:68px;text-align:center}
.GET{background:#2ecc9a22;color:var(--green)}.POST{background:#ffb54722;color:var(--orange)}.PUT{background:#4f8cff22;color:var(--blue)}.DELETE{background:#ff6b6b22;color:var(--red)}
input{font-family:var(--font);font-size:15px;background:#0b1129;color:#fff;border:1px solid var(--line);border-radius:8px;padding:8px 10px;outline:none;flex:1;min-width:90px}
input.id{flex:0 0 70px}
button{font-family:var(--font);font-weight:700;font-size:14px;border:0;border-radius:9px;padding:9px 14px;cursor:pointer;color:#0a0f1f}
button.GET{background:var(--green);color:#002116}button.POST{background:var(--orange);color:#241700}button.PUT{background:var(--blue);color:#fff}button.DELETE{background:var(--red);color:#2a0000}
.desc{font-size:13.5px;color:var(--muted);margin:-4px 0 12px 76px}
pre{font-family:var(--mono);font-size:13px;line-height:1.5;background:#070c1f;border:1px solid var(--line);border-radius:10px;padding:10px 12px;white-space:pre-wrap;word-break:break-word;color:#cfe0ff;min-height:60px}
.k{color:var(--orange)}.dim{color:#6c7aa6}
.note{display:flex;gap:10px;padding:8px 10px;border-bottom:1px solid var(--line);font-size:14.5px}
.note .id{font-family:var(--mono);color:var(--cyan);min-width:28px}.note .a{color:var(--muted);font-size:12.5px}
#list{max-height:300px;overflow:auto}
.warn{border-left:4px solid var(--orange);background:#ffb5470f;padding:10px 14px;border-radius:0 10px 10px 0;font-size:14.5px;line-height:1.55;margin-bottom:12px}
@keyframes flash{from{background:#38d5f033}to{background:transparent}}.new{animation:flash 1.2s}
</style></head><body>
<div class="kicker">Series DevOps từ con số 0 · Demo Bài 1</div>
<h1>HTTP / HTTPS: hỏi &amp; đáp với máy server</h1>

<div class="card banner" id="banner"></div>

<div class="grid">
  <div class="card">
    <h2>📮 4 phương thức cơ bản</h2>
    <div class="m"><span class="tag GET">GET</span><button class="GET" onclick="getAll()">Xem danh sách</button></div>
    <div class="desc">Lấy dữ liệu về: như <b>xem sổ</b>.</div>
    <div class="m"><span class="tag POST">POST</span><input id="ten" placeholder="Tên bạn" style="flex:0 0 110px"><input id="nd" placeholder="Nội dung ghi chú"><button class="POST" onclick="add()">Thêm</button></div>
    <div class="desc">Gửi dữ liệu mới lên: như <b>ghi bút toán mới</b>.</div>
    <div class="m"><span class="tag PUT">PUT</span><input class="id" id="pid" placeholder="Số"><input id="pnd" placeholder="Nội dung mới"><button class="PUT" onclick="edit()">Sửa</button></div>
    <div class="desc">Sửa dữ liệu đã có: như <b>điều chỉnh bút toán</b>.</div>
    <div class="m"><span class="tag DELETE">DELETE</span><input class="id" id="did" placeholder="Số"><button class="DELETE" onclick="del()">Xoá</button></div>
    <div class="desc">Xoá dữ liệu: như <b>huỷ bút toán</b>.</div>
    <h2 style="margin-top:6px">📨 Request vừa gửi &amp; response nhận về</h2>
    <pre id="raw" class="dim">Bấm một nút ở trên…</pre>
  </div>
  <div class="card">
    <h2>📒 Sổ ghi chú chung của cả lớp</h2>
    <p class="dim" style="font-size:13.5px;margin-bottom:8px">Dữ liệu nằm trên MÁY SERVER: ai thêm/sửa/xoá thì cả lớp bấm GET đều thấy.</p>
    <div id="list"></div>
  </div>
</div>

<div class="card">
  <h2>🕵️ Thí nghiệm nghe lén: gửi "mật khẩu" qua HTTP và HTTPS</h2>
  <div class="warn">⚠️ Chỉ gõ <b>mật khẩu giả</b> (vd <code>matkhau123</code>), <b>không</b> dùng mật khẩu thật! Gửi một lần bằng HTTP, một lần bằng HTTPS, rồi xem màn hình của người dạy.</div>
  <div class="m"><input id="u" placeholder="Tên đăng nhập" value="ketoan01"><input id="pw" type="password" placeholder="Mật khẩu (giả!)"><button class="POST" onclick="login()">Đăng nhập (POST)</button></div>
  <pre id="lres" class="dim">…</pre>
</div>

<script>
const $=s=>document.querySelector(s), IP='__IP__';
const https=location.protocol==='https:';
$('#banner').className='card banner '+(https?'https':'http');
$('#banner').innerHTML=https
 ?`<span class="ico">🔒</span><div><b style="color:var(--green)">Bạn đang dùng HTTPS: dữ liệu được MÃ HOÁ</b><br>Người ở giữa chỉ thấy “phong bì niêm phong”. Thử bản không mã hoá: <a href="http://${IP}:8000">http://${IP}:8000</a></div>`
 :`<span class="ico">🔓</span><div><b style="color:var(--red)">Bạn đang dùng HTTP: dữ liệu KHÔNG mã hoá</b><br>Trình duyệt ghi “Không an toàn” trên thanh địa chỉ. Thử bản có mã hoá: <a href="https://${IP}:8443">https://${IP}:8443</a></div>`;
const esc=t=>String(t).replace(/&/g,'&amp;').replace(/</g,'&lt;');
async function call(m,path,data,out='#raw'){
  const opt={method:m,headers:{}};
  if(data){opt.body=JSON.stringify(data);opt.headers['Content-Type']='application/json';}
  let req=`<span class="k">${m}</span> ${path} <span class="dim">HTTP/1.1</span>\nHost: ${location.host}`+(data?`\nContent-Type: application/json\n\n${esc(opt.body)}`:'');
  try{
    const r=await fetch(path,opt), t=await r.text();
    const c=r.status<300?'var(--green)':r.status<500?'var(--orange)':'var(--red)';
    $(out).innerHTML=`<span class="dim">➡️ REQUEST</span>\n${req}\n\n<span class="dim">⬅️ RESPONSE</span>\n<b style="color:${c}">HTTP/1.1 ${r.status} ${esc(r.statusText)}</b>\n${esc(t)}`;
    return r.ok?JSON.parse(t):null;
  }catch(e){$(out).textContent='❌ Không kết nối được máy server: '+e;}
}
function render(items){$('#list').innerHTML=(items||[]).map(n=>`<div class="note new"><span class="id">#${n.id}</span><div>${esc(n.noi_dung)}<div class="a">— ${esc(n.tac_gia)}</div></div></div>`).join('')||'<p class="dim">Sổ trống.</p>';}
async function getAll(){render(await call('GET','/api/ghi-chu'));}
async function refresh(){try{render(await (await fetch('/api/ghi-chu')).json());}catch(e){}}
async function add(){if(!$('#nd').value.trim())return;await call('POST','/api/ghi-chu',{tac_gia:$('#ten').value||'Ẩn danh',noi_dung:$('#nd').value});$('#nd').value='';refresh();}
async function edit(){if(!$('#pid').value)return;await call('PUT','/api/ghi-chu/'+$('#pid').value,{noi_dung:$('#pnd').value});refresh();}
async function del(){if(!$('#did').value)return;await call('DELETE','/api/ghi-chu/'+$('#did').value);refresh();}
async function login(){await call('POST','/dang-nhap',{ten:$('#u').value,mat_khau:$('#pw').value},'#lres');}
getAll();
</script></body></html>"""

if __name__ == "__main__":
    main()
