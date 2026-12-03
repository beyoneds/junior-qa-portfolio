# Junior QA Portfolio

[Русский](README.md)

QA practice portfolio covering the SauceDemo sample store, the browser game 2048, and Postman Echo. It includes test designs, recorded results, and supporting evidence from 3 December 2026. Detailed case and bug descriptions are in Russian.

| Section | Contents |
| --- | --- |
| [Test cases](test-cases/README.md) | 30 cases with steps and expected results |
| [Bug reports](bug-reports/README.md) | 10 reproduced defects with screenshots |
| [Checklists](checklists/README.md) | Web, API and game |
| [Postman](postman/README.md) | 8 requests and 16 passing Newman assertions |
| [SQL](sql/README.md) | 12 queries with verified results |
| [Web application](web-testing/README.md) | SauceDemo, 20 executed cases |
| [Game](game-testing/README.md) | 2048, 10 executed cases |
| [Regression report](regression/README.md) | 20 scenarios across two SauceDemo builds |
| [Russian README](README.md) | Russian-language version |

The browser run covered 30 cases. In SauceDemo, 10 passed and 10 exposed failures in intentionally faulted demo accounts. All 10 game checks passed. Each reported web defect was reproduced in two fresh sessions of the tested build. [Browser run evidence](evidence/browser/browser-run-final.json)

Start with the [bug reports](bug-reports/README.md) and [regression report](regression/README.md). Import the collection into Postman or run `node sql/verify.mjs` to reproduce the SQL checks.
