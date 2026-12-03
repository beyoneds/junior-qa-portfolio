# Баг-репорты · SauceDemo

Десять отдельных дефектов воспроизведены в браузере на учебной сборке SauceDemo. Профили `problem_user`, `visual_user` и `error_user` специально демонстрируют сбои. Серьёзность и приоритет ниже — оценка их влияния на сценарий магазина в рамках упражнения.

| Дефект | Кейс | Приоритет | Наблюдение |
| --- | --- | --- | --- |
| [BUG-01](BUG-01.md) | [WEB-11](../test-cases/README.md#web-11) | P2 | Шесть товаров показывают одну заглушку вместо своих фотографий |
| [BUG-02](BUG-02.md) | [WEB-12](../test-cases/README.md#web-12) | P1 | Ссылка Sauce Labs Backpack открывает Fleece Jacket |
| [BUG-03](BUG-03.md) | [WEB-13](../test-cases/README.md#web-13) | P2 | Price (low to high) сохраняет исходный порядок товаров |
| [BUG-04](BUG-04.md) | [WEB-14](../test-cases/README.md#web-14) | P1 | Fleece Jacket не добавляется в корзину из каталога |
| [BUG-05](BUG-05.md) | [WEB-15](../test-cases/README.md#web-15) | P1 | Bike Light остаётся в корзине после Remove в каталоге |
| [BUG-06](BUG-06.md) | [WEB-16](../test-cases/README.md#web-16) | P1 | Поле Last Name перезаписывает First Name и блокирует Checkout |
| [BUG-07](BUG-07.md) | [WEB-17](../test-cases/README.md#web-17) | P1 | Цены visual_user отличаются от контрольных цен тех же SKU |
| [BUG-08](BUG-08.md) | [WEB-18](../test-cases/README.md#web-18) | P3 | Ссылка About в меню указывает на /error/404 |
| [BUG-09](BUG-09.md) | [WEB-19](../test-cases/README.md#web-19) | P2 | В карточке Backpack отсутствует описание |
| [BUG-10](BUG-10.md) | [WEB-20](../test-cases/README.md#web-20) | P1 | Кнопка Finish не завершает заказ для error_user |

P1 — покупка или ключевой пользовательский сценарий, P2 — заметная деградация функции, P3 — локальный сбой второстепенного действия. Воспроизводимость и статус относятся к зафиксированным сборкам.
