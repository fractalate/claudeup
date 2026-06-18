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

Make sure you set `CLAUDEUP_HOME_DIR` (maybe in your `.profile` or `.bashrc` file):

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

## Customized Container

You can extend this container and install additional tools relevant to your project. Here's an example `Dockerfile`:

```dockerfile
FROM localhost/claudeup:latest

COPY my_script.sh /usr/local/bin/my_script.sh
```

If you tag your custom container as `myproject-claude` you can tell `claudeup` to use the custom image by creating a `.claudeup` file in the root of your project and setting `CLAUDEUP_CONTAINER_IMAGE`:

```bash
CLAUDEUP_CONTAINER_IMAGE=localhost/myproject-claude:latest
```
