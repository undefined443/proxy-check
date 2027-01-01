# proxy-check

A zsh function that inspects the proxy environment variables loaded by running processes.

## Dependencies

- zsh
- `pgrep`, `ps`, `tr`, `cut`, and `sort`
- `rg` (ripgrep)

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

For each matching process, `proxy-check` prints the PID, the first 120 characters of its command line, and sorted unique lines matching `http_proxy`, `https_proxy`, `all_proxy`, or `no_proxy` (case-insensitive). If none are present, it prints `(no proxy env)`.

Calling `proxy-check` without arguments prints a usage line to stderr and returns exit status `1`.

## License

MIT
