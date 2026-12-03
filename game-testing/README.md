# Тестирование игры · 2048

Проверен оригинальный браузерный проект Gabriele Cirulli из снимка `478b6ec`, запущенного локально. Десять сценариев выполнены в Edge в десяти чистых контекстах. Внешние ресурсы в локальном прогоне были отключены. [Проверенный снимок](https://github.com/gabrielecirulli/2048/tree/478b6ec346e3787f589e4af751378d06ded4cbbc)

## Результаты

| Область | Кейсы | Итог |
| --- | --- | --- |
| Старт и движение | [GAME-01](../test-cases/README.md#game-01)–[GAME-02](../test-cases/README.md#game-02) | 2 PASS |
| Слияния и пустой ход | [GAME-03](../test-cases/README.md#game-03)–[GAME-06](../test-cases/README.md#game-06) | 4 PASS |
| Сохранение и перезапуск | [GAME-07](../test-cases/README.md#game-07)–[GAME-08](../test-cases/README.md#game-08) | 2 PASS |
| Проигрыш и победа | [GAME-09](../test-cases/README.md#game-09)–[GAME-10](../test-cases/README.md#game-10) | 2 PASS |

Всего 10 PASS, 0 FAIL. Использовались клавиши браузера и кнопки интерфейса. Проверки случайной плитки учитывают допустимые позиции и значения. [Полный журнал с фактическими полями и счётом](../evidence/browser/browser-run-final.json)

## Подготовка поля

Воспроизводить на локальной копии проверенного снимка. Можно запустить статическую раздачу через `python -m http.server 8080 --bind 127.0.0.1` в корне скачанной игры и открыть `http://127.0.0.1:8080/`. Для GAME-01 открыть чистый контекст. Для остальных кейсов состояние задаётся через консоль DevTools. В этом примере подготовлено поле для GAME-03.

```javascript
const rows = [[2, 2, 0, 0], [], [], []];
const size = 4;
const cells = Array.from({ length: size }, (_, x) =>
  Array.from({ length: size }, (_, y) => rows[y]?.[x]
    ? { position: { x, y }, value: rows[y][x] }
    : null)
);
localStorage.setItem('gameState', JSON.stringify({
  grid: { size, cells },
  score: 0,
  over: false,
  won: false,
  keepPlaying: false
}));
localStorage.setItem('bestScore', '0');
location.reload();
```

Для каждого кейса замените `rows` на значения из предусловий. Пустая строка `[]` означает четыре пустых клетки. Для фикстуры «Последний ход» из GAME-09 используйте:

```javascript
const rows = [
  [2, 2, 8, 16],
  [8, 16, 32, 64],
  [16, 32, 64, 128],
  [32, 64, 128, 256]
];
```

После объединения первых двух плиток новая плитка занимает единственную пустую клетку. При обоих допустимых значениях соседей для следующего слияния нет.
