#!/bin/bash
set -e

mkdir -p build

git show "refs/tags/$1:app.py" > build/new.py
python3 -m py_compile build/new.py
echo "Сборка $1 успешна"

mv build/new.py build/app.py

if python3 build/app.py; then
    cp build/app.py build/good.py
    echo "Релиз $1 успешен"
    exit 0
fi

echo "Ошибка запуска версии $1"

if [ -f build/good.py ]; then
    echo "Автоматический откат"
    cp build/good.py build/app.py
    python3 build/app.py
    echo "Откат выполнен"
else
    rm -f build/app.py
    echo "Нет рабочей версии для отката"
fi

exit 1
