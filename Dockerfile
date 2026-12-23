FROM python:3.12-slim
WORKDIR /srv
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt "redis>=5,<7"
COPY app.py .
COPY gptmail/ gptmail/
COPY static/ static/
COPY scripts/make_secrets.py scripts/
USER 10001:10001
CMD ["python","-B","-m","uvicorn","app:app","--host","0.0.0.0","--port","8000","--no-access-log"]
