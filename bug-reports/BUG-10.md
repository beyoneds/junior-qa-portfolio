# BUG-10 · Кнопка Finish не завершает заказ для error_user

| Поле | Значение |
| --- | --- |
| Сценарий | [WEB-20](../test-cases/README.md#web-20) |
| Серьёзность | Высокая |
| Приоритет | P1 |
| Воспроизводимость | 2 из 2 на тестируемой сборке |
| Среда | Windows 11 25H2, Microsoft Edge 158.0.4370.45, 1280 × 900, headless |
| Сборка | [SauceDemo `558efe0`](https://github.com/saucelabs/sample-app-web/tree/558efe07ca87644afd28eb6978f309fff090c638) |
| Дата | 3 декабря 2026, Asia/Tbilisi |

**Предусловия.** error_user, в корзине Sauce Labs Backpack. Начать в чистой сессии. Для входа использовать [демо-данные](../web-testing/README.md#демо-аккаунты).

## Шаги

1. Открыть корзину и нажать Checkout.
2. Ввести Alex и 01001, оставить Last Name пустым, как позволяет демо-аккаунт.
3. Нажать Continue и затем Finish.

**Ожидаемый результат.** Открывается Checkout: Complete!, счётчик корзины исчезает.

**Фактический результат.** После нажатия остаётся /checkout-step-two.html, счётчик корзины 1. Браузер зафиксировал Da.cesetRart is not a function.

У error_user переход с пустым Last Name предусмотрен демо-логикой. Финальный сбой проверяется после успешного открытия Overview.

[Скриншот](../evidence/browser/WEB-20.png) · [Данные обоих прогонов](../evidence/browser/browser-run-final.json)
