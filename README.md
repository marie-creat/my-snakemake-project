# Snakemake Workflow для анализа текста

Этот проект создан в рамках учебного задания. Он содержит простой пайплайн на Snakemake, который:
1.  Генерирует (или скачивает) текстовый файл.
2.  Подсчитывает количество слов в нем.
3.  Формирует итоговый отчет.

## Как запустить проект в Google Colab

1.  **Откройте** [новый блокнот Google Colab](https://colab.research.google.com/).
2.  **Выполните в первой ячейке** установку:
    ```bash
    !apt-get update && apt-get install -y git
    !pip install snakemake
    ```
3.  **Склонируйте этот репозиторий** и перейдите в его папку:
    ```bash
    !git clone https://github.com/marie-creat/my-snakemake-project.git
    %cd my-snakemake-project
    ```
    *(Замените `YOUR_USERNAME` на ваш логин GitHub)*.
4.  **Запустите пайплайн**:
    ```bash
    !snakemake --cores 1 --printshellcmds
    ```
5.  **Проверьте результат**. В папке `results/` появятся файлы:
    *   `word_count.txt` — промежуточный результат с подсчетом слов.
    *   `final_report.txt` — итоговый отчет (его содержимое будет выведено командой `!cat results/final_report.txt`).

## Ожидаемый вывод

После успешного запуска команды `!snakemake --cores 1 --printshellcmds` вы должны увидеть в терминале Colab примерно следующее:
