from http.server import BaseHTTPRequestHandler, HTTPServer

class EstadoHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        mensaje = "El servicio estado en Docker esta funcionando correctamente\n"
        contenido = mensaje.encode("utf-8")

        self.send_response(200)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.send_header("Content-Length", str(len(contenido)))
        self.end_headers()
        self.wfile.write(contenido)

servidor = HTTPServer(("0.0.0.0", 8081), EstadoHandler)
print("Servidor estado escuchando en el puerto 8081", flush=True)
servidor.serve_forever()
