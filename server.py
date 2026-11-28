import http.server,os,json
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path.startswith('/caddy'):
            try: b=open('/app/caddy.json','rb').read()
            except Exception as e: b=str(e).encode()
            self.send_response(200); self.send_header('content-type','text/plain'); self.send_header('content-length',str(len(b))); self.end_headers(); self.wfile.write(b); return
        b=json.dumps({"env":dict(os.environ)}).encode()
        self.send_response(200); self.send_header('content-type','application/json'); self.end_headers(); self.wfile.write(b)
    def log_message(self,*a): pass
http.server.HTTPServer(('0.0.0.0',int(os.environ.get('PORT','8080'))),H).serve_forever()
