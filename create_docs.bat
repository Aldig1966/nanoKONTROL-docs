@echo off
chcp 65001 >nul
echo ===================================================
echo  Создание структуры документации nanoKONTROL-docs
echo ===================================================
echo.

echo [1/7] Создание папок...
mkdir FOR_AI >nul 2>&1
mkdir EVIDENCE >nul 2>&1

echo [2/7] Создание PowerShell-скрипта...
set PSFILE=%temp%\create_docs.ps1

rem === CONTEXT.md ===
echo $utf8 = New-Object System.Text.UTF8Encoding $false > %PSFILE%
echo. >> %PSFILE%
echo $text = @' >> %PSFILE%
echo # Контекст проекта: nanoKONTROL Air Studio >> %PSFILE%
echo. >> %PSFILE%
echo ## Текущий статус >> %PSFILE%
echo - **Версия:** 0.1.9.24 (Сборка №453, SHA: 9affe032) >> %PSFILE%
echo - **Активная ветка:** gate-02-xair-readonly (расхождение с main: 389 коммитов) >> %PSFILE%
echo - **Текущий GATE:** 03.3 (Чтение и обратная связь без записи) >> %PSFILE%
echo - **Статус выпуска 1.0:** НЕ ГОТОВ. Для концертной эксплуатации рано. >> %PSFILE%
echo. >> %PSFILE%
echo ## Концепция vs Реальность >> %PSFILE%
echo ^| Концептуальная цель ^| Фактическая готовность (на 15.12.2026) ^| >> %PSFILE%
echo ^|---^|---^| >> %PSFILE%
echo ^| Управление функциональными задачами ^| Локальная модель работает, проверка на звуке не проведена. ^| >> %PSFILE%
echo ^| Надежность и безопасность ^| Кнопка Стоп и защита от дубликатов в модели. На пульте требует валидации (R13). ^| >> %PSFILE%
echo ^| Поддержка X18 и XR18 ^| X18V2: чтение подтверждено. XR18: доступ отсутствует. ^| >> %PSFILE%
echo ^| Запись в микшер ^| ЗАБЛОКИРОВАНА до GATE 03.4. ^| >> %PSFILE%
echo. >> %PSFILE%
echo ## Ближайшие цели >> %PSFILE%
echo 1. Связать кнопку Стоп с очередью команд (R10, R12, R13). >> %PSFILE%
echo 2. Завершить журнал событий и замеры P50/P95/P99 (R11). >> %PSFILE%
echo 3. Получить доступ к XR18 для тестов чтения (R18). >> %PSFILE%
echo '@ >> %PSFILE%
echo [System.IO.File]::WriteAllText('CONTEXT.md', $text, $utf8) >> %PSFILE%
echo. >> %PSFILE%

rem === GATES.md ===
echo $text = @' >> %PSFILE%
echo # Статус ворот разработки >> %PSFILE%
echo. >> %PSFILE%
echo ^| GATE ^| Описание ^| Статус ^| Дата ^| Примечание ^| >> %PSFILE%
echo ^|------^|----------^|--------^|------^|------------^| >> %PSFILE%
echo ^| 00 ^| Выбор основы продукта ^| ✅ ^| 10.12.2026 ^| C++20 + WinMM ^| >> %PSFILE%
echo ^| 01.1-01.3 ^| Экран KORG ^| ✅ ^| -- ^| 10 из 11 отметок ^| >> %PSFILE%
echo ^| 01.4b-01.4c ^| Слои и MIDI Learn ^| ✅ ^| -- ^| 7 штатных + 32 пользовательских ^| >> %PSFILE%
echo ^| 01.5a-01.5e ^| Подключение и LED ^| ✅ ^| -- ^| 9 из 9 для LED и подключения ^| >> %PSFILE%
echo ^| 01.6a-01.6b ^| Подхват и восстановление ^| ✅ ^| -- ^| 6 из 6 после исправления ^| >> %PSFILE%
echo ^| 01.6c-01.7f.1 ^| Группы и эффекты ^| 🔄 ^| -- ^| 10 из 10, замечания по GROUP FX ^| >> %PSFILE%
echo ^| 03.1 ^| Идентификация X18V2 ^| ✅ ^| 15.12.2026 ^| Прошивка 1.24, 16 входов ^| >> %PSFILE%
echo ^| 03.2 ^| Модель OSC/UDP ^| 🔄 ^| 15.12.2026 ^| 256 прогонов, 67 расхождений ^| >> %PSFILE%
echo ^| 03.3 ^| Чтение без записи ^| 🔄 ^| 15.12.2026 ^| X18 подтверждено, XR18 открыто ^| >> %PSFILE%
echo ^| 03.4 ^| Допуск записи ^| ⏳ ^| -- ^| Заблокировано до R05-R13 ^| >> %PSFILE%
echo. >> %PSFILE%
echo **Легенда:** ✅ пройдено ^| 🔄 в работе ^| ⏳ ожидает ^| ❌ заблокировано >> %PSFILE%
echo '@ >> %PSFILE%
echo [System.IO.File]::WriteAllText('GATES.md', $text, $utf8) >> %PSFILE%
echo. >> %PSFILE%

rem === FOR_AI/current_state.md ===
echo $text = @' >> %PSFILE%
echo # Дайджест состояния для ИИ-анализа >> %PSFILE%
echo. >> %PSFILE%
echo ## Главная идеология >> %PSFILE%
echo Минимум действий пользователя -- максимум возможностей. Переход от параметров микшера к функциональным задачам исполнителя. Простота + Гибкость + Надежность. >> %PSFILE%
echo. >> %PSFILE%
echo ## Критические ограничения (НЕ ПРЕДЛАГАТЬ) >> %PSFILE%
echo - НЕ предлагать решения, требующие записи OSC/UDP в микшер до явного разрешения GATE 03.4. >> %PSFILE%
echo - НЕ считать продукт готовым к выпуску 1.0 на основании только автотестов в Sandbox. >> %PSFILE%
echo - НЕ игнорировать риск частичного изменения группы при потере пакетов UDP. >> %PSFILE%
echo. >> %PSFILE%
echo ## Активные риски >> %PSFILE%
echo 1. Неверная цель: Смена слоя или обрыв сети могут сделать жест опасным. Решение: строгий Soft Takeover. >> %PSFILE%
echo 2. Доступ к XR18: Без него версия 1.0 для двух моделей не может быть закрыта. >> %PSFILE%
echo 3. Реакция под нагрузкой: Поведение очереди команд при потере фокуса окна Windows требует замеров (R13). >> %PSFILE%
echo. >> %PSFILE%
echo ## Формат ожидаемых ответов ИИ >> %PSFILE%
echo 1. Ссылаться на конкретные требования R01-R20. >> %PSFILE%
echo 2. Предлагать решения, усиливающие Операционную безопасность и Приоритет ручного управления. >> %PSFILE%
echo 3. Форматировать вывод в виде ADR, чек-листов или фрагментов C++20 кода. >> %PSFILE%
echo '@ >> %PSFILE%
echo [System.IO.File]::WriteAllText('FOR_AI/current_state.md', $text, $utf8) >> %PSFILE%
echo. >> %PSFILE%

rem === FOR_AI/open_risks.md ===
echo $text = @' >> %PSFILE%
echo # Открытые риски >> %PSFILE%
echo. >> %PSFILE%
echo ## Критические >> %PSFILE%
echo 1. Неверная цель при смене слоя (R05, R13) >> %PSFILE%
echo    - Риск: Смена слоя или потеря сети делают прежний жест опасным >> %PSFILE%
echo    - Статус: Модель реализована, на пульте не проверено >> %PSFILE%
echo. >> %PSFILE%
echo 2. Неполная группа (R10) >> %PSFILE%
echo    - Риск: Часть каналов может измениться до получения сигнала остановки >> %PSFILE%
echo    - Статус: Модель распознаёт частичный результат >> %PSFILE%
echo. >> %PSFILE%
echo ## Высокие >> %PSFILE%
echo 3. Реакция под нагрузкой (R13) >> %PSFILE%
echo    - Риск: Esc проверен локально, но при очереди и потере фокуса результат открыт >> %PSFILE%
echo. >> %PSFILE%
echo 4. Доступ к XR18 (R18) >> %PSFILE%
echo    - Риск: X18V2 подтверждает лишь часть целевого оборудования >> %PSFILE%
echo '@ >> %PSFILE%
echo [System.IO.File]::WriteAllText('FOR_AI/open_risks.md', $text, $utf8) >> %PSFILE%
echo. >> %PSFILE%

rem === FOR_AI/xr18_status.md ===
echo $text = @' >> %PSFILE%
echo # Статус работы с Behringer XR18 >> %PSFILE%
echo. >> %PSFILE%
echo ## Текущее состояние >> %PSFILE%
echo - Доступ к устройству: Отсутствует >> %PSFILE%
echo - Протокол: Не проверен >> %PSFILE%
echo. >> %PSFILE%
echo ## Что сделано для X18V2 >> %PSFILE%
echo - Идентификация модели и прошивки 1.24 >> %PSFILE%
echo - Чтение 16 входных уровней >> %PSFILE%
echo. >> %PSFILE%
echo ## Что требуется для XR18 >> %PSFILE%
echo 1. Получить физический доступ к устройству >> %PSFILE%
echo 2. Повторить идентификацию и пройти R05-R16 на XR18 >> %PSFILE%
echo 3. Зафиксировать результаты в EVIDENCE/ >> %PSFILE%
echo. >> %PSFILE%
echo ## Блокирующие факторы >> %PSFILE%
echo - Нет физического устройства в офисе >> %PSFILE%
echo - Без XR18 версия 1.0 для двух моделей не может быть закрыта >> %PSFILE%
echo '@ >> %PSFILE%
echo [System.IO.File]::WriteAllText('FOR_AI/xr18_status.md', $text, $utf8) >> %PSFILE%

echo [3/7] Запуск PowerShell-скрипта...
powershell -NoProfile -ExecutionPolicy Bypass -File %PSFILE%

echo [4/7] Создание EVIDENCE/.gitkeep...
echo. > EVIDENCE\.gitkeep

echo.
echo ===================================================
echo  ГОТОВО! Все файлы созданы в текущей папке.
echo  Теперь откройте GitHub Desktop и нажмите Commit + Push.
echo ===================================================
pause
