# nixos/scripts/copy-file-with-filename.nix

{ pkgs }:

pkgs.writeScriptBin "copy" ''
  #!/usr/bin/env bash
  set -eo pipefail

  # Добавляем wl-clipboard в PATH скрипта
  PATH="${pkgs.wl-clipboard}/bin:$PATH"

  usage() {
    cat <<'EOF'
  Использование: copy [ОПЦИИ] <файл|директория>...

  Копирует в буфер обмена содержимое файлов вместе с их полными путями.
  Формат каждой записи:

    === <полный путь> ===
    <содержимое>

  Опции:
    -r, --recursive   Рекурсивно обходить директории
    -q, --quiet       Не выводить содержимое в терминал
    -h, --help        Показать эту справку
    --                Конец опций (дальше — только имена файлов)
  EOF
  }

  RECURSIVE=0
  QUIET=0
  TARGETS=()

  # Разбор аргументов
  while [ $# -gt 0 ]; do
    case "$1" in
      -r|--recursive) RECURSIVE=1; shift ;;
      -q|--quiet)     QUIET=1; shift ;;
      -h|--help)      usage; exit 0 ;;
      --)             shift; TARGETS+=("$@"); break ;;
      -*)             echo "Ошибка: неизвестная опция '$1'" >&2; usage >&2; exit 1 ;;
      *)              TARGETS+=("$1"); shift ;;
    esac
  done

  if [ ''${#TARGETS[@]} -eq 0 ]; then
    echo "Ошибка: укажите файл или директорию." >&2
    usage >&2
    exit 1
  fi

  FILES=()

  # Собираем список реальных файлов
  for target in "''${TARGETS[@]}"; do
    if [ -f "$target" ]; then
      FILES+=("$target")
    elif [ -d "$target" ]; then
      if [ "$RECURSIVE" -eq 1 ]; then
        while IFS= read -r -d "" f; do
          FILES+=("$f")
        done < <(find -- "$target" -type f -print0 | sort -z)
      else
        echo "Ошибка: '$target' — директория. Используйте -r." >&2
        exit 1
      fi
    elif [ -e "$target" ]; then
      echo "Ошибка: '$target' не является обычным файлом или директорией." >&2
      exit 1
    else
      echo "Ошибка: '$target' не существует." >&2
      exit 1
    fi
  done

  if [ ''${#FILES[@]} -eq 0 ]; then
    echo "Ошибка: не найдено файлов для обработки." >&2
    exit 1
  fi

  # Формирование одной записи
  render_entry() {
    local f="$1"
    local real
    real=$(realpath -- "$f")
    printf '=== %s ===\n' "$real"
    cat -- "$f"
    printf '\n'
  }

  # Собираем общий вывод во временный файл,
  # чтобы гарантировать одинаковое содержимое для терминала и буфера
  buf=$(mktemp)
  trap 'rm -f "$buf"' EXIT

  for f in "''${FILES[@]}"; do
    render_entry "$f" >> "$buf"
  done

  if [ "$QUIET" -eq 0 ]; then
    cat "$buf"
  fi

  wl-copy < "$buf"

  echo "Скопировано файлов в буфер обмена: ''${#FILES[@]}" >&2
''
