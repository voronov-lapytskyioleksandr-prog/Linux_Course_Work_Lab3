#!/bin/bash

# Визначення шляху до першого скрипту (припускаємо, що вони в одній директорії)
SCRIPT_A_PATH="./script_a.sh"

# Перевірка, чи існує перший скрипт
if [ ! -f "$SCRIPT_A_PATH" ]; then
    echo "Помилка: Скрипт '$SCRIPT_A_PATH' не знайдено."
    echo "Переконайтеся, що script_a.sh знаходиться в цій же директорії і має права на виконання."
    exit 1
fi

# Визначення цільової директорії. За замовчуванням беремо поточну директорію
TARGET_DIR="${1:-$(pwd)}"

# --- Вибір команди терміналу ---
# GNOME Terminal (стандарт для Ubuntu)
if command -v gnome-terminal &> /dev/null; then
    TERMINAL_CMD="gnome-terminal"
    # Параметри: --title для заголовка, -- /bin/bash -c "..." для виконання команди
    # exec -a "$SCRIPT_A_PATH" "$TARGET_DIR" - це виконання script_a.sh
    # ; bash -K - це команда, яка залишає термінал відкритим
    COMMAND_TO_RUN="exec -a 'Script A' $SCRIPT_A_PATH '$TARGET_DIR'; echo 'Натисніть Enter, щоб закрити вікно...'; read -r"

    echo "Запуск '$SCRIPT_A_PATH' у новому вікні GNOME Terminal для директорії: '$TARGET_DIR'..."
    $TERMINAL_CMD --title="Lab 3 - Скрипт A" -- /bin/bash -c "$COMMAND_TO_RUN" &

# Konsole (для KDE/інших DE)
elif command -v konsole &> /dev/null; then
    TERMINAL_CMD="konsole"
    # Параметри: -e для виконання команди, -p "..." для профілю (не завжди потрібно),
    # --hold - це опція, яка залишає вікно відкритим після виконання
    COMMAND_TO_RUN="$SCRIPT_A_PATH '$TARGET_DIR'"

    echo "Запуск '$SCRIPT_A_PATH' у новому вікні Konsole (з --hold) для директорії: '$TARGET_DIR'..."
    $TERMINAL_CMD --separate -p 'tabtitle=Lab 3 - Скрипт A' -e $COMMAND_TO_RUN --hold &

# XTerm (як резервний варіант)
elif command -v xterm &> /dev/null; then
    TERMINAL_CMD="xterm"
    # Параметри: -e для виконання команди
    COMMAND_TO_RUN="/bin/bash -c '$SCRIPT_A_PATH \"$TARGET_DIR\"; echo \"Натисніть Enter, щоб закрити вікно...\"; read -r'"

    echo "Запуск '$SCRIPT_A_PATH' у новому вікні XTerm для директорії: '$TARGET_DIR'..."
    $TERMINAL_CMD -title "Lab 3 - Скрипт A" -e "$COMMAND_TO_RUN" &

else
    echo "Помилка: Не знайдено підтримуваного терміналу (gnome-terminal, konsole, xterm). Виконайте скрипт A вручну:"
    echo "./script_a.sh '$TARGET_DIR'"
    exit 1
fi

echo "Скрипт B завершено. Нове вікно терміналу має бути відкрито."
