# BUG-08 · Ссылка About в меню указывает на /error/404

| Поле | Значение |
| --- | --- |
| Сценарий | [WEB-18](../test-cases/README.md#web-18) |
| Серьёзность | Низкая |
| Приоритет | P3 |
| Воспроизводимость | 2 из 2 на тестируемой сборке |
| Среда | Windows 11 25H2, Microsoft Edge 158.0.4370.45, 1280 × 900, headless |
| Сборка | [SauceDemo `558efe0`](https://github.com/saucelabs/sample-app-web/tree/558efe07ca87644afd28eb6978f309fff090c638) |
| Дата | 3 декабря 2026, Asia/Tbilisi |

**Предусловия.** Каталог, problem_user. Начать в чистой сессии. Для входа использовать [демо-данные](../web-testing/README.md#демо-аккаунты).

## Шаги

1. Открыть боковое меню.
2. Проверить адрес ссылки About через Copy link address или DevTools.

**Ожидаемый результат.** Ссылка указывает на https://saucelabs.com/.

**Фактический результат.** Атрибут href содержит https://saucelabs.com/error/404. Источник подтверждения — адрес ссылки в DOM.

Внешняя навигация исключена из локального прогона, HTTP-статус целевой страницы не измерялся.

[Скриншот](../evidence/browser/WEB-18.png) · [Данные обоих прогонов](../evidence/browser/browser-run-final.json)
