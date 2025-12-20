# Правило по умолчанию, которое будет запущено, если просто вызвать snakemake
rule all:
    input:
        "results/final_report.txt"

# Правило для загрузки данных из интернета
rule download_data:
    output:
        "data/hello_world.txt"
    shell:
        """
        echo "Привет, мир! Это тестовый текст для анализа." > {output}
        # Или можно скачать реальный файл:
        # curl -s https://example.com/text.txt -o {output}
        """

# Правило для анализа текста (подсчет слов)
rule analyze_text:
    input:
        "data/hello_world.txt"
    output:
        "results/word_count.txt"
    shell:
        """
        # Считаем слова: разбиваем текст на слова по пробелам и считаем их количество
        words=$(wc -w < {input})
        echo "Файл: {input}" > {output}
        echo "Количество слов: $words" >> {output}
        """

# Правило для создания финального отчета
rule generate_report:
    input:
        "results/word_count.txt"
    output:
        "results/final_report.txt"
    shell:
        """
        echo "=== ОТЧЕТ ОБ АНАЛИЗЕ ТЕКСТА ===" > {output}
        date >> {output}
        echo "--------------------------------" >> {output}
        cat {input} >> {output}
        echo "--------------------------------" >> {output}
        echo "Анализ завершен успешно!" >> {output}
        """
