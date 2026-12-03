# Тестирование API · Postman Echo

[Импортируйте коллекцию](postman-echo.postman_collection.json) в Postman и запустите её через Collection Runner. Переменная `baseUrl` уже задана. Сервис отражает параметры, заголовки и тела запросов. Операции в коллекции не создают заказов. [Документация Postman Echo](https://learning.postman.com/latest-v-12/docs/reference/developer-resources/echo-api)

Для запуска из терминала:

```bash
npx --yes newman@6.2.3 run postman/postman-echo.postman_collection.json
```

| ID | Запрос | Проверка |
| --- | --- | --- |
| API-01 | GET /get | HTTP 200, два query-параметра с точными строковыми значениями |
| API-02 | GET /get | HTTP 200, кириллица и амперсанд после декодирования |
| API-03 | GET /headers | HTTP 200, отражённый X-QA-Run |
| API-04 | POST /post | HTTP 200, точное вложенное JSON-тело и типы |
| API-05 | PUT /put | HTTP 200, точное полное JSON-тело |
| API-06 | PATCH /patch | HTTP 200, тело с одним полем |
| API-07 | DELETE /delete | HTTP 200, отражённый идентификатор |
| API-08 | GET /status/404 | HTTP 404 |

Прогон 3 декабря 2026 в Newman 6.2.3 завершился успешно. Выполнено 8 запросов и 16 проверок. [Протокол прогона](../evidence/api-run.json)
