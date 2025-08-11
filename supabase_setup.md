
# Настройка Supabase для проекта

## Необходимые переменные окружения

Для подключения к Supabase вам понадобятся следующие переменные окружения:

### 1. SUPABASE_URL
URL вашего проекта Supabase
```
SUPABASE_URL=https://your-project-id.supabase.co
```

### 2. SUPABASE_ANON_KEY
Анонимный ключ (публичный ключ) для доступа к Supabase API
```
SUPABASE_ANON_KEY=your-anon-key-here
```

### 3. SUPABASE_DB_URL
Прямой URL подключения к PostgreSQL базе данных
```
SUPABASE_DB_URL=postgresql://postgres:[password]@db.[project-id].supabase.co:5432/postgres
```

## Как получить эти переменные

1. Зайдите в ваш проект на [supabase.com](https://supabase.com)
2. Перейдите в Settings → API
3. Найдите секцию "Project API keys"
4. Скопируйте `anon` ключ для SUPABASE_ANON_KEY
5. Скопируйте Project URL для SUPABASE_URL
6. Перейдите в Settings → Database
7. Найдите секцию "Connection string" и выберите "URI"
8. Скопируйте строку подключения для SUPABASE_DB_URL

## Установка переменных в Replit

1. Откройте ваш Repl
2. Нажмите на кнопку "Secrets" в левой панели
3. Добавьте каждую переменную как новый секрет:
   - Key: SUPABASE_URL, Value: ваш URL
   - Key: SUPABASE_ANON_KEY, Value: ваш ключ
   - Key: SUPABASE_DB_URL, Value: ваша строка подключения

## Проверка подключения

Запустите скрипт проверки:
```bash
go run test_supabase.go
```

Если все настроено правильно, вы увидите сообщение об успешном подключении.

## Создание таблиц

После успешного подключения вам нужно будет создать необходимые таблицы в вашей Supabase базе данных. Используйте SQL Editor в панели Supabase для создания структуры базы данных.
