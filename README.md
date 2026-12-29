# gate0: что предсказывает оценку за словарный запас в эссе

*English version below.*

## Вопрос

Можно ли предсказать оценку за словарный запас (от 1 до 5) по двум признакам эссе: разнообразию лексики (MTLD) и длине текста?

## Данные

Открытый корпус [ELLIPSE](https://github.com/scrosseye/ELLIPSE-Corpus), обучающая часть: 3 911 эссе школьников 8–12 классов, изучающих английский. Скрипты читают таблицу прямо из репозитория авторов, скачивать её не нужно.

**Проверка данных.** Столбец `num_words` в части эссе завышает число слов, чаще всего из-за лишних пробелов. В 161 эссе он больше настоящего числа слов в полтора раза и сильнее, в одном случае 2 611 вместо 152. Поэтому в модели используется столбец `num_words3`, который совпадает с подсчётом по самим текстам.

## Модель

Линейная регрессия `Vocabulary ~ MTLD + num_words3`, скрипт [`checkpoint2.R`](checkpoint2.R).

| Показатель | Значение |
|---|---|
| Прибавка к оценке за 1 пункт MTLD | 0,0185 (95% ДИ от 0,017 до 0,020) |
| Прибавка к оценке за 100 слов | 0,075 |
| R² | 0,19 |
| Типичная ошибка | 0,52 балла |

![MTLD и оценка за словарный запас по классам](MTLD-faceting.png)

*MTLD и оценка за словарный запас в каждом классе, с 8 по 12.*

## Вывод

Чем разнообразнее лексика и длиннее текст, тем выше оценка. Но вместе эти признаки объясняют только 19% различий, а модель обычно ошибается примерно на полбалла. Для автоматической оценки этого мало.

**Ограничение.** Модель проверена на тех же эссе, на которых построена. Отдельной тестовой выборки пока нет.

## Как запустить

```r
install.packages(c("tidyverse", "broom"))
source("checkpoint2.R", echo = TRUE)
```

## Файлы

| Файл | Что внутри |
|---|---|
| `checkpoint2.R` | модель и разбор результатов |
| `ellipse.R` | первый просмотр данных: графики, фильтры, сводка по уровням (нужен ещё пакет `ggthemes`) |
| `MTLD-faceting.png` | график из `ellipse.R` |
| остальные `.R` | учебные упражнения; `data/fake_spr.csv` содержит выдуманные данные для них |

---

## In English

**Question.** Can an essay's vocabulary score (1 to 5) be predicted from its lexical diversity (MTLD) and its length?

**Data.** The training part of the open ELLIPSE corpus: 3,911 essays by English language learners in grades 8 to 12. The `num_words` column is inflated in some essays, mostly by extra spaces. In 161 essays it is more than 1.5 times the real count, so the model uses `num_words3`.

**Result.** In `Vocabulary ~ MTLD + num_words3`, both predictors are linked to a higher score, but together they explain only 19% of the variation, with a typical error of 0.52 points. That is not enough for automatic scoring. The model has not yet been tested on held-out essays.

**Run it.** `source("checkpoint2.R", echo = TRUE)` after installing `tidyverse` and `broom`.

## Источник данных / Data source

Crossley, S. A., Tian, Y., Baffour, P., Franklin, A., Kim, Y., Morris, W., Benner, B., Picou, A., & Boser, U. (2023). Measuring second language proficiency using the English Language Learner Insight, Proficiency and Skills Evaluation (ELLIPSE) Corpus. *International Journal of Learner Corpus Research, 9*(2), 248–269. CC BY 4.0.
