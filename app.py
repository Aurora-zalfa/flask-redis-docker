from flask import Flask
from redis import Redis
import os

app = Flask(__name__)
# Koneksi ke redis menggunakan nama service 'redis' di docker-compose
redis = Redis(host='redis', port=6379)

@app.route('/')
def hello():
    count = redis.incr('hits')
    return f'Halo Aurora! Pesan ini dari Flask. Halaman ini telah dikunjungi {count} kali.\n'

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
