# ansible-lint GitHub Action

A GitHub Action that runs [ansible-lint](https://github.com/ansible/ansible-lint)
to check Ansible playbooks, roles and collections.

It runs the [`ghcr.io/its-me/ansible:lint`](https://github.com/its-me?tab=packages)
container image, which has ansible-lint as its entrypoint, so there's no
Python setup or package install on the runner. Findings show up as inline
annotations on the files in the job summary and pull requests.

## Usage

### Basic usage

Lints the whole repository:

```yaml
name: ansible-lint

on:
  push:
    branches: ['**']
  pull_request:
  workflow_dispatch:

permissions:
  contents: read

jobs:
  ansible-lint:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v7
      - uses: its-me/action.ansible.lint@v0
```

### Lint specific paths with options

```yaml
      - uses: actions/checkout@v7
        with:
          submodules: true
      - uses: its-me/action.ansible.lint@v0
        with:
          args: --offline --profile production roles/ playbooks/
```

## Inputs

| Name    | Description                                                                                                    | Default                       |
| ------- | -------------------------------------------------------------------------------------------------------------- | ----------------------------- |
| `args`  | Whitespace-separated arguments passed to ansible-lint: options and files or directories to lint. Lints the whole repository if empty. | _(unset)_                     |
| `image` | Container image with ansible-lint as its entrypoint.                                                           | `ghcr.io/its-me/ansible:lint` |

ansible-lint always runs from the repository root, so its configuration
(`.ansible-lint`) is picked up from there, and annotation paths match the
repository layout. To lint a subdirectory, pass it in `args` instead of
changing the working directory.

The action uses Docker, so it needs a Linux runner.

## License

[MIT](LICENSE)
