#!/bin/bash
# Диагностика падения сборки: apple_common.get_split_build_configs не найден (rules_apple vs Bazel 9.2.0)
# Запуск на раннере (или локально) из любой директории:
#   bash debug_telegram_build.sh [/путь/к/репозиторию]
# Результат пишется в debug_output.txt рядом со скриптом. Пришлите его целиком.
# Скрипт ничего не меняет в репозитории (только читает). Секреты не выводятся.

REPO="${1:-/Users/Shared/telegram-ios}"
OUT="$(cd "$(dirname "$0")" && pwd)/debug_output.txt"
RA="build-system/bazel-rules/rules_apple"

exec > >(tee "$OUT") 2>&1

sec() { echo; echo "=================================================================="; echo "## $*"; echo "=================================================================="; }
run() { echo "\$ $*"; eval "$@" 2>&1; echo "[exit=$?]"; echo; }
# убираем возможные токены из URL
scrub() { sed -E 's#(https?://)[^/@]+@#\1***@#g'; }

sec "0. Окружение"
run "date"
run "uname -a"
run "sw_vers"
run "whoami"
run "xcodebuild -version"
run "xcode-select -p"
run "python3 --version"
run "git --version"
run "echo \$PATH"

sec "1. Репозиторий"
if [ ! -d "$REPO" ]; then echo "НЕТ директории $REPO"; exit 1; fi
cd "$REPO" || exit 1
run "pwd"
run "git remote -v | sed -E 's#(https?://)[^/@]+@#\1***@#g'"
run "git rev-parse HEAD"
run "git branch -a --list | head -30"
run "git log -8 --format='%h %ad %an %s' --date=short"
run "git status --short | head -50"
run "git describe --always --dirty"
run "cat build_number_offset"
run "cat versions.json"
run "cat .bazelversion 2>/dev/null || echo '.bazelversion отсутствует'"
run "ls -la build-input/ | head -40"

sec "2. Сабмодули"
run "cat .gitmodules"
run "git submodule status 2>&1 | head -80"
run "git ls-tree HEAD $RA build-system/bazel-rules/rules_swift build-system/bazel-rules/apple_support build-system/bazel-rules/rules_xcodeproj"

sec "3. rules_apple (рабочая копия)"
if [ ! -e "$RA" ]; then echo "НЕТ $RA"; else
  run "ls -la $RA | head -40"
  run "ls -la $RA/.git 2>&1 | head -5"
  run "git -C $RA rev-parse HEAD"
  run "git -C $RA describe --tags --always"
  run "git -C $RA log -5 --format='%h %ad %s' --date=short"
  run "git -C $RA remote -v | sed -E 's#(https?://)[^/@]+@#\1***@#g'"
  run "git -C $RA status --short | head -30"
  echo "--- git diff --stat (видно, наложен ли патч):"
  run "git -C $RA diff --stat | head -30"
  echo "--- История linking_support.bzl:"
  run "git -C $RA log -5 --format='%h %ad %s' --date=short -- apple/internal/linking_support.bzl"
  echo "--- MODULE.bazel самого rules_apple:"
  run "head -40 $RA/MODULE.bazel"
  run "cat $RA/.bazelversion 2>/dev/null || echo 'нет .bazelversion'"
fi

sec "4. Где вызывается get_split_build_configs"
run "grep -rn 'get_split_build_configs' build-system/bazel-rules/ --include='*.bzl' --include='*.patch' 2>/dev/null | head -30"
run "grep -rn 'get_split_build_configs' build-system/bazel-patches/ 2>/dev/null | head -30"
echo "--- linking_support.bzl строки 190-220:"
run "sed -n '190,220p' $RA/apple/internal/linking_support.bzl"
echo "--- Другие вызовы apple_common.* в linking_support.bzl:"
run "grep -n 'apple_common\.' $RA/apple/internal/linking_support.bzl | head -40"

sec "5. Патчи"
run "ls -la build-system/bazel-patches/"
run "cat build-system/bazel-patches/CLAUDE.md 2>/dev/null | head -120"
echo "--- Применён ли патч сейчас? (reverse --check, 0 = патч уже применён):"
run "git -C $RA apply -R --check ../../../build-system/bazel-patches/rules_apple-bazel9.patch"
echo "--- Применился бы патч на чистое дерево? (forward --check, 0 = ещё не применён и применим):"
run "git -C $RA apply --check ../../../build-system/bazel-patches/rules_apple-bazel9.patch"
echo "--- Список файлов, которые трогает патч:"
run "grep -E '^(diff --git|\+\+\+ )' build-system/bazel-patches/rules_apple-bazel9.patch | head -60"
echo "--- Патч целиком (до 400 строк):"
run "head -400 build-system/bazel-patches/rules_apple-bazel9.patch"

sec "6. Bazel"
BZL="$(ls build-input/bazel-* 2>/dev/null | head -1)"
echo "Бинарник: $BZL"
if [ -n "$BZL" ]; then
  run "ls -la $BZL"
  run "$BZL --output_user_root=/private/var/tmp/_bazel_containerhost version 2>&1 | head -20"
fi
run "cat .bazelrc | head -80"
run "ls -la MODULE.bazel MODULE.bazel.lock 2>&1"
run "git log -5 --format='%h %ad %s' --date=short -- MODULE.bazel MODULE.bazel.lock"

sec "7. Сравнение с upstream (TelegramMessenger/Telegram-iOS)"
export GIT_TERMINAL_PROMPT=0
run "git ls-remote https://github.com/TelegramMessenger/Telegram-iOS.git HEAD 2>&1 | head -3"
UP="$(git remote | grep -i -E '^upstream$' | head -1)"
if [ -n "$UP" ]; then
  echo "Есть remote upstream. Пробую лёгкий fetch (без сабмодулей):"
  run "git fetch $UP --depth=1 --no-recurse-submodules 2>&1 | tail -5"
  run "git ls-tree FETCH_HEAD $RA 2>&1"
  run "git show FETCH_HEAD:.gitmodules 2>&1 | head -60"
  run "git show FETCH_HEAD:versions.json 2>&1"
  run "git show FETCH_HEAD:build-system/bazel-patches/rules_apple-bazel9.patch 2>&1 | head -5"
else
  echo "Remote 'upstream' не настроен. Если хотите сравнить, добавьте:"
  echo "  git remote add upstream https://github.com/TelegramMessenger/Telegram-iOS.git"
fi
echo "--- Адрес rules_apple в .gitmodules:"
run "git config -f .gitmodules --get-regexp 'submodule.*rules_apple.*'"

sec "8. GitHub Actions workflow"
run "ls -la .github/workflows/ 2>&1"
for f in .github/workflows/*.yml .github/workflows/*.yaml; do
  [ -f "$f" ] || continue
  echo "------ $f ------"
  head -250 "$f" | sed -E 's#(https?://)[^/@]+@#\1***@#g'
  echo
done

sec "9. Раннер: что может влиять на состояние"
run "ls -la /Users/Shared/ | head -30"
run "ls -la /private/var/tmp/_bazel_containerhost 2>&1 | head -10"
run "ps aux | grep -i -E 'bazel|Runner.Listener' | grep -v grep | head -10"

sec "ГОТОВО"
echo "Вывод сохранён в: $OUT"