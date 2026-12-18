# [Agent Desk](https://github.com/maximlamanovskiy/agent-desk)

## Установка через Homebrew

Для macOS и Linux на arm64 и amd64 выполните команду без `sudo`.

```sh
brew install maximlamanovskiy/tap/agent-desk
type -a agent-desk
```

Если первой в списке стоит старая копия, поставьте `$(brew --prefix)/bin` раньше её каталога в `PATH` терминала и Codex. Если Agent Desk уже работает с этим профилем, остановите прежнюю службу перед запуском новой.

```sh
brew services start agent-desk
agent-desk status
agent-desk open questions
```

На Linux для `brew services` нужен systemd. Без него запустите `agent-desk serve` в отдельном терминале. По умолчанию служба не запускает диалоги и не отправляет сообщения в Codex.

Для личной службы укажите переменные в `~/.homebrew/services/agent-desk.env` по одной строке `ИМЯ=значение`. Если задана переменная `HOMEBREW_USER_CONFIG_HOME`, используйте её каталог вместо `~/.homebrew`. Выполните `brew services restart agent-desk`, чтобы применить изменения.

### Плагин Codex

Homebrew устанавливает файлы плагина. Если плагин ещё не подключён, выполните команды ниже. Если вы уже подключили его из другого каталога, не включайте вторую копию.

```sh
codex plugin marketplace add "$(brew --prefix agent-desk)/libexec"
codex plugin add agent-desk@agent-desk-local
```

Codex может сохранить путь с номером версии. Чтобы каталог оставался доступным после обновлений, выполните `echo "$(brew --prefix agent-desk)/libexec"` и укажите полученный абсолютный путь в поле `source` раздела `[marketplaces.agent-desk-local]` в `~/.codex/config.toml`.

### Обновление

```sh
brew update
brew upgrade agent-desk
brew services restart agent-desk
```

Для остановки службы и отключения автозапуска выполните `brew services stop agent-desk`.
