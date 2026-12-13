FAZEUP — ФАЙЛЫ ДЛЯ ДОБАВЛЕНИЯ В GITHUB

В архиве находятся только два новых файла:
1) wrangler.jsonc — конфигурация Cloudflare Worker;
2) migrations/0001_payments.sql — создание таблиц счетов и платежей.

КАК ДОБАВИТЬ С ТЕЛЕФОНА
1. Откройте репозиторий Fazeup на GitHub.
2. Add file -> Upload files.
3. Распакуйте этот архив на телефоне и загрузите wrangler.jsonc в корень репозитория.
4. Создайте папку migrations (если её нет) и загрузите туда 0001_payments.sql.
5. НЕ заменяйте существующий worker.js.

ОБЯЗАТЕЛЬНО ДО ПУБЛИКАЦИИ
В wrangler.jsonc заменить:
- REPLACE_WITH_EXISTING_MAIN_WORKER_NAME — на точное имя существующего основного Worker;
- REPLACE_WITH_EXISTING_D1_DATABASE_ID — на Database ID существующей D1 базы fazeup-db.

Без этих двух настоящих значений конфигурация НЕ ГОТОВА к deploy.
Не угадывайте их и не создавайте новую D1.

ВАЖНО
- Не удалять и не пересоздавать таблицу users.
- Не менять существующие балансы.
- Не загружать BOT_TOKEN, WEBHOOK_SECRET, SETUP_KEY или другие секреты в GitHub.
- После добавления миграцию нужно применить к существующей D1 базе (wrangler d1 migrations apply fazeup-db --remote) только после проверки ID базы и схемы.
- Убедиться, что таблица users содержит telegram_id и balance, как в существующей базе.
- В загруженном worker.js платёжный webhook задан на отдельный Worker fazeup-payments. Эта конфигурация для основного Worker сама по себе НЕ разворачивает и НЕ настраивает платёжный Worker.
- Не нажимать Deploy, пока не проверены имя Worker, ID D1, Secrets, Variables и отдельный платёжный Worker.
