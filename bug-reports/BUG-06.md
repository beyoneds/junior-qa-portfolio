# BUG-06 · Поле Last Name перезаписывает First Name и блокирует Checkout

| Поле | Значение |
| --- | --- |
| Сценарий | [WEB-16](../test-cases/README.md#web-16) |
| Серьёзность | Высокая |
| Приоритет | P1 |
| Воспроизводимость | 2 из 2 на тестируемой сборке |
| Среда | Windows 11 25H2, Microsoft Edge 158.0.4370.45, 1280 × 900, headless |
| Сборка | [SauceDemo `558efe0`](https://github.com/saucelabs/sample-app-web/tree/558efe07ca87644afd28eb6978f309fff090c638) |
| Дата | 3 декабря 2026, Asia/Tbilisi |

**Предусловия.** problem_user, в корзине Sauce Labs Backpack. Начать в чистой сессии. Для входа использовать [демо-данные](../web-testing/README.md#демо-аккаунты).

## Шаги

1. Открыть корзину и нажать Checkout.
2. Ввести First Name Alex, Last Name Tester, Zip/Postal Code 01001.
3. Нажать Continue.

**Ожидаемый результат.** Имя и фамилия сохраняют свои значения. Открывается Checkout: Overview без ошибки.

**Фактический результат.** После ввода First Name содержит Tester, Last Name пусто. Continue оставляет пользователя на первом шаге с Error: Last Name is required.

В standard_user штатный переход подтверждён WEB-10.

[Скриншот](../evidence/browser/WEB-16.png) · [Данные обоих прогонов](../evidence/browser/browser-run-final.json)
