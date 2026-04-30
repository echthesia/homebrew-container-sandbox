# homebrew-container-sandbox

Homebrew tap for [container-sandbox](https://github.com/echthesia/container-sandbox), a plugin for [Apple's `container` framework](https://github.com/apple/container) that creates isolated sandboxes for AI coding agents.

## Install

```sh
brew tap echthesia/container-sandbox
brew install container-sandbox
```

This installs the plugin into Homebrew's keg and creates a symlink under
`$(brew --prefix container)/libexec/container-plugins/sandbox`, so the
plugin is invoked as a `container` subcommand:

```sh
container sandbox --help
```

## After upgrading `container`

`brew upgrade container` rebuilds container's keg and clears third-party
plugin symlinks. To restore the symlink:

```sh
brew postinstall container-sandbox
```

## License

Formula: Apache-2.0. See the [container-sandbox repo](https://github.com/echthesia/container-sandbox) for the plugin source.
