# claudeup

Container for isolated [Claude](https://claude.com/product/claude-code) development.

## Setup

Build the image:

```bash
make
```

Make sure `claudeup` is in your path:

```bash
export PATH="$PATH:path/to/the/checkout"
```

Make sure you set `CLAUDEUP_HOME_DIR`:

```bash
mkdir -p "$HOME/.claudeup/home"
export CLAUDEUP_HOME_DIR="$HOME/.claudeup/home"
```

## Running

Run `claudeup` on your project to enter the `bash` prompt:

```bash
claudeup path/to/my/project
```

Run `claude` to begin using Claude:

```bash
claude
```
