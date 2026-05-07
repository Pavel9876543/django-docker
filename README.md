# Django REST API (Docker)

## 📦 Запуск контейнера

### 1. Собрать образ
docker build -t django-api .

### 2. Запустить контейнер
docker run -p 8000:8000 --env-file .env django-api

Сервер будет доступен:
http://localhost:8000

---

## 🔧 Основные команды

### Миграции
docker run django-api python manage.py migrate

### Создать суперпользователя
docker run -it django-api python manage.py createsuperuser

---

## 🧪 Проверка API

Можно использовать:

- Postman
- VS Code REST Client

Пример запроса:

GET http://localhost:8000/api/warehouses/

---

## 📁 Стек

- Django
- Django REST Framework
- SQLite
- Dockera