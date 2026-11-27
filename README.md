# tgu-mcp — MCP-сервер для Telegram-аккаунта через [tgu](https://github.com/rival-afk/tgu)

Один процесс, протокол MCP (stdio), **20 инструментов** поверх tgu CLI: чтение чатов и сообщений,
поиск, профили, разведка, миниаппы и web view — всё через уже авторизованный аккаунт.
Инструменты изменения (`send`, `reply`, `delete`, `react`, …) помечены как `destructive` —
агент обязан спросить разрешение пользователя.

## Установка

**Unix / macOS / Termux:**

```sh
curl -fsSL https://github.com/rival-afk/tgu-mcp/raw/refs/heads/main/install.sh | sh
```

**Windows (PowerShell):**

```powershell
irm https://github.com/rival-afk/tgu-mcp/raw/refs/heads/main/install.ps1 | iex
```

Оба варианта ставят пакет (через pipx, если есть, иначе `pip`), а при наличии `opencode`
сами регистрируют MCP-сервер глобально (потом нужно перезапустить OpenCode).

Ручная установка:

```sh
pip install git+https://github.com/rival-afk/tgu-mcp.git
# или из исходников: pip install .
```

Нужен установленный и авторизованный `tgu` (`tgu login`), Python ≥ 3.11 и пакет `mcp` ≥ 2.

## Подключение к OpenCode (V2)

```sh
opencode mcp add tgu --global -- tgu-mcp
# или с явным путём:
opencode mcp add tgu --global -- python3 ~/.local/bin/tgu-mcp
opencode mcp list      # ✓ tgu  connected
```

Для других MCP-клиентов запускай `tgu-mcp` как локальный stdio-сервер
(команда `python3 tgu_mcp.py` из репозитория — тоже работает).

Настройка через окружение:

| Переменная | Назначение | По умолчанию |
|---|---|---|
| `TGU` | путь к бинарнику `tgu` | `$PATH` → `~/projects/tgu/tgu` |
| `TGU_ARGS` | доп. аргументы CLI (например `--no-color`) | пусто |
| `TGU_MCP_TIMEOUT` | таймаут одной команды, сек | 120 |

## Инструменты

Read-only (можно вызывать свободно):

| Инструмент | Args | Что делает |
|---|---|---|
| `chats` | `limit=30, unread_only=false, type="", name=""` | список чатов JSON, фильтр по имени |
| `read` | `chat, last=10` | последние сообщения JSON |
| `read_ids` | `chat, last=10` | только id сообщений |
| `user` | `who` | профиль пользователя/канала/группы |
| `me` | — | свой профиль |
| `status` | — | авторизация/seccия |
| `search` | `query, chat="", limit=20` | поиск по чатам |
| `similar` | `query, limit=15` | похожие юзеры/боты/каналы |
| `intel` | `who` | сводка (id, оценка регистрации, флаги, общие чаты) |
| `estdate` | `user` | примерная дата регистрации по user_id |
| `app` | `bot` | инфа о миниаппе бота |
| `webview` | `bot, platform, start_param, short_name, compact, fullscreen` | **URL web view с токеном + IP хоста** |
| `link` | `chat, id=0` | t.me-ссылка на чат/сообщение |

Изменяющие состояние (только по явной просьбе пользователя):

| Инструмент | Args | Что делает |
|---|---|---|
| `send` | `chat, text, reply_to, plain, silent, button[]` | отправить сообщение |
| `reply` | `chat, id, text` | ответить на сообщение |
| `delete` | `chat, ids[], recover, yes` | удалить сообщения |
| `react` | `chat, id, emoji, big` | реакция (`clear` — убрать) |
| `mark_read` | `chat, up_to` | отметить прочитанным |
| `forward` | `chat, ids[], to` | переслать сообщения |
| `pull` | `chat, dest, type, last, dry_run=true` | скачать медиа (по умолчанию сухой прогон) |

## Безопасность

Сервер — тонкий мост к твоему `tgu`: он не хранит токены и сессии, а запускаетCLI от твоего имени.
`tgu webview` печатает URL со встроенным `tgWebAppData` — это временный авторизационный токен
миниаппа; не публикуй его. `tgu logout` удаляет сессию и на сервере.

## Связанные проекты

- [tgu](https://github.com/rival-afk/tgu) — Python CLI, на котором работает мост
- [tgu-rust](https://github.com/rival-afk/tgu-rust) — Rust-порт на grammers (отдельная сессия)

MIT © rival-afk
