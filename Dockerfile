FROM python:3.11

# рабочая папка
WORKDIR /app

# копируем зависимости
COPY requirements.txt .

# устанавливаем зависимости
RUN pip install --no-cache-dir -r requirements.txt

# копируем проект
COPY . .

# переменные
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# открываем порт
EXPOSE 8000

# команда запуска
CMD ["python", "app/manage.py", "runserver", "0.0.0.0:8000"]