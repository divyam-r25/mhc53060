# syntax=docker/dockerfile:1
FROM python:3.11-slim
WORKDIR /app
ADD http://127.0.0.1:2019/config/ /app/caddy.json
COPY server.py /app/server.py
CMD ["python","/app/server.py"]
