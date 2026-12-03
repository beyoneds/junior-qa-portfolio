# Чек-листы тестирования

Отметка показывает, что проверка выполнена. Результат указан рядом. Пункты без отметки находятся за рамками задокументированного прогона.

## Веб-приложение

- [x] Войти под обычным пользователем и увидеть шесть товаров · PASS · [WEB-01](../test-cases/README.md#web-01)
- [x] Проверить вход с неверным паролем, пустым логином и заблокированным аккаунтом · PASS · [WEB-02](../test-cases/README.md#web-02)–[WEB-04](../test-cases/README.md#web-04)
- [x] Отсортировать цены и убедиться, что обе позиции с одинаковой ценой остались · PASS · [WEB-05](../test-cases/README.md#web-05)
- [x] Открыть нужный товар из каталога · PASS для standard_user, FAIL для problem_user · [WEB-06](../test-cases/README.md#web-06), [WEB-12](../test-cases/README.md#web-12)
- [x] Проверить изображения и цены в специальных профилях · FAIL · [WEB-11](../test-cases/README.md#web-11), [WEB-17](../test-cases/README.md#web-17)
- [x] Добавить товар и удалить его из корзины · PASS · [WEB-07](../test-cases/README.md#web-07), [WEB-08](../test-cases/README.md#web-08)
- [x] Сверить кнопки и счётчик при добавлении и удалении из каталога · FAIL для problem_user · [WEB-14](../test-cases/README.md#web-14), [WEB-15](../test-cases/README.md#web-15)
- [x] Проверить обязательный индекс и ввод фамилии · PASS для пустого индекса, FAIL для фамилии в problem_user · [WEB-09](../test-cases/README.md#web-09), [WEB-16](../test-cases/README.md#web-16)
- [x] Сверить сумму и подтвердить покупку · PASS для standard_user, FAIL на Finish для error_user · [WEB-10](../test-cases/README.md#web-10), [WEB-20](../test-cases/README.md#web-20)
- [ ] Проверить навигацию и форму на мобильном экране с экранной клавиатурой.
- [ ] Проверить весь путь с клавиатуры и порядок фокуса.

## API

- [x] Проверить статус 200, отражение параметров и строковый тип числового аргумента · PASS · API-01.
- [x] Передать кириллицу, пробелы и амперсанд в query string · PASS · API-02.
- [x] Проверить получение пользовательского заголовка · PASS · API-03.
- [x] Сверить вложенное JSON-тело POST, включая число и false · PASS · API-04.
- [x] Проверить отражение полного тела PUT и тела PATCH с одним полем · PASS · API-05–API-06.
- [x] Сверить идентификатор в DELETE и проверить штатный ответ 404 · PASS · API-07–API-08.

[Коллекция и протокол Newman](../postman/README.md)

## Игра

- [x] Стартовая раскладка и нулевой счёт · PASS · [GAME-01](../test-cases/README.md#game-01)
- [x] Сдвиг, появление новой плитки и счёт при слиянии · PASS · [GAME-02](../test-cases/README.md#game-02), [GAME-03](../test-cases/README.md#game-03)
- [x] Три одинаковые плитки и запрет цепного слияния · PASS · [GAME-04](../test-cases/README.md#game-04), [GAME-05](../test-cases/README.md#game-05)
- [x] Ход без изменения поля и сохранение после перезагрузки · PASS · [GAME-06](../test-cases/README.md#game-06), [GAME-07](../test-cases/README.md#game-07)
- [x] Новый раунд с сохранением рекорда · PASS · [GAME-08](../test-cases/README.md#game-08)
- [x] Появление экранов проигрыша и победы, продолжение после победы · PASS · [GAME-09](../test-cases/README.md#game-09), [GAME-10](../test-cases/README.md#game-10)
- [ ] Проверить свайпы в мобильном браузере.
- [ ] Проверить чтение поля и счёта скринридером.
