<div align="center">

# asdf-poof [![Build](https://github.com/pirafrank/asdf-poof/actions/workflows/build.yml/badge.svg)](https://github.com/pirafrank/asdf-poof/actions/workflows/build.yml) [![Lint](https://github.com/pirafrank/asdf-poof/actions/workflows/lint.yml/badge.svg)](https://github.com/pirafrank/asdf-poof/actions/workflows/lint.yml)

[poof](https://github.com/pirafrank/poof) plugin for the [asdf version manager](https://asdf-vm.com).

</div>

# Contents

- [Dependencies](#dependencies)
- [Install](#install)
- [Contributing](#contributing)
- [License](#license)

# Dependencies

**TODO: adapt this section**

- `bash`, `curl`, `tar`, and [POSIX utilities](https://pubs.opengroup.org/onlinepubs/9699919799/idx/utilities.html).
- `SOME_ENV_VAR`: set this environment variable in your shell config to load the correct version of tool x.

# Install

Plugin:

```shell
asdf plugin add poof
# or
asdf plugin add poof https://github.com/pirafrank/asdf-poof.git
```

poof:

```shell
# Show all installable versions
asdf list-all poof

# Install specific version
asdf install poof latest

# Set a version globally (on your ~/.tool-versions file)
asdf global poof latest

# Now poof commands are available
poof --version
```

Check [asdf](https://github.com/asdf-vm/asdf) readme for more instructions on how to
install & manage versions.

# Contributing

Contributions of any kind welcome! See the [contributing guide](contributing.md).

[Thanks goes to these contributors](https://github.com/pirafrank/asdf-poof/graphs/contributors)!

# License

See [LICENSE](LICENSE) © [Francesco Pira](https://github.com/pirafrank/)
