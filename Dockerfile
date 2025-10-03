FROM python:3.8-slim
WORKDIR /usr/src/app
COPY . .
RUN pip install --no-cache-dir fastapi uvicorn
# "app:app" = файл app.py/hello.py : объект FastAPI
CMD ["uvicorn", "hello:app", "--host", "0.0.0.0", "--port", "8000"]
