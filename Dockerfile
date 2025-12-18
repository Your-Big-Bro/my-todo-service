# Версия Питона
FROM python:3.11-slim

# Рабочая папка внутри контейнера
WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt 

COPY ToDo_service.py .

# Порт
EXPOSE 8000

# Команда для запуска
CMD ["uvicorn", "ToDo_service:app", "--host", "0.0.0.0", "--port", "8000"]