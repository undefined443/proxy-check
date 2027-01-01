# proxy-check

A zsh function that inspects the proxy environment variables loaded by running processes.

## Dependencies

- zsh
- `pgrep` and `ps`
- `python3`

## Installation

### Manual

```zsh
git clone https://github.com/undefined443/proxy-check.git ~/.zsh/plugins/proxy-check
echo "source ~/.zsh/plugins/proxy-check/proxy-check.plugin.zsh" >> ~/.zshrc
```

### oh-my-zsh

```zsh
git clone https://github.com/undefined443/proxy-check.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/proxy-check
```

Add `proxy-check` to the `plugins=(...)` array in `~/.zshrc`.

### zinit

```zsh
zinit light undefined443/proxy-check
```

### antidote

```zsh
antidote bundle undefined443/proxy-check
```

## Usage

Pass one or more process name fragments:

```zsh
proxy-check ChatGPT
proxy-check ChatGPT "Visual Studio Code"
```

For each matching process, `proxy-check` outputs a JSON array grouped by pattern. Each process entry contains `pid`, `name`, `command`, and `proxy_env` (a sorted map of `http_proxy`, `https_proxy`, `all_proxy`, and `no_proxy`, case-insensitive). If none are present, `proxy_env` is `{}`.

Calling `proxy-check` without arguments prints a usage line to stderr and returns exit status `1`.

To filter the output with `jq` and show only `pid`, `name`, and `proxy_env`:

```zsh
proxy-check "Visual Studio Code" | jq '.[].processes[] | {pid, name, proxy_env}'
```

## License

MIT
