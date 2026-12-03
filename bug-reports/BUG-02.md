# BUG-02 · Ссылка Sauce Labs Backpack открывает Fleece Jacket

| Поле | Значение |
| --- | --- |
| Сценарий | [WEB-12](../test-cases/README.md#web-12) |
| Серьёзность | Высокая |
| Приоритет | P1 |
| Воспроизводимость | 2 из 2 на тестируемой сборке |
| Среда | Windows 11 25H2, Microsoft Edge 158.0.4370.45, 1280 × 900, headless |
| Сборка | [SauceDemo `558efe0`](https://github.com/saucelabs/sample-app-web/tree/558efe07ca87644afd28eb6978f309fff090c638) |
| Дата | 3 декабря 2026, Asia/Tbilisi |

**Предусловия.** Каталог, problem_user. Начать в чистой сессии. Для входа использовать [демо-данные](../web-testing/README.md#демо-аккаунты).

## Шаги

1. Нажать на название Sauce Labs Backpack.
2. Прочитать заголовок на открывшейся странице.

**Ожидаемый результат.** Заголовок карточки совпадает с выбранным товаром Sauce Labs Backpack.

**Фактический результат.** После клика в карточке виден заголовок Sauce Labs Fleece Jacket. Пользователь видит другой товар.

Контрольный WEB-06 открывает Backpack.

[Скриншот](../evidence/browser/WEB-12.png) · [Данные обоих прогонов](../evidence/browser/browser-run-final.json)
