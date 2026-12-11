# Протокол проверок A01–A13

| Код | Проверка | Результат | Где смотреть |
|---|---|---|---|
| A01 | БД создана, схема существует | ✅ | deploy_log.txt |
| A02 | Таблицы созданы, PK/FK/CHECK/NOT NULL/UNIQUE/DEFAULT есть | ✅ | deploy_log.txt |
| A03 | Нарушения NOT NULL/UNIQUE отклоняются | ✅ | constraints_check.txt |
| A04 | Нарушения CHECK отклоняются | ✅ | constraints_check.txt |
| A05 | Данные ≥ 20/30/5/10/50/100 | ✅ | deploy_log.txt |
| A06 | Q01–Q10 возвращают корректные результаты | ✅ | queries_output.txt |
| A07 | Нарушения FK (ON DELETE RESTRICT) отклоняются | ✅ | constraints_check.txt |
| A08 | D01–D04: COMMIT сохраняет, ROLLBACK отменяет | ✅ | dml_transactions_output.txt |
| A09 | Индексы I01–I03 созданы, планы до/после сохранены | ✅ | plans_before.txt, plans_after.txt |
| A10 | operator: только разрешённые операции | ✅ | roles_check.txt |
| A11 | observer: только SELECT | ✅ | roles_check.txt |
| A12 | Дамп восстановлен, счётчики совпадают | ✅ | restore_check.txt |
| A13 | Полный прогон на чистой базе | ✅ | deploy_log.txt |

## Сравнение планов (A09)

| План | До индексов | После индексов |
|---|---|---|
| №1 (status + accepted_date) | Seq Scan, ~1,6 мс | Index Scan, ~0,17 мс |
| №2 (order_items по order_id) | Seq Scan, ~5,3 мс | Index Scan, ~0,36 мс |
