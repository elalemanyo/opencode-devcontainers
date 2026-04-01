# DevContainers Features

A collection of Dev Container features to enhance your development environment.

## Features

### OpenCode

[OpenCode](https://opencode.ai) is an AI-powered coding assistant that helps you write, debug, and understand code more efficiently.

This feature installs OpenCode by SST directly into your Dev Container, giving you access to advanced code intelligence tools right in your development environment.

<details>
<summary>Installation & Configuration</summary>

#### Installation

Add the OpenCode feature to your `devcontainer.json`:

```json
{
    "features": {
        "ghcr.io/danzilberdan/devcontainers/opencode:0": {}
    }
}
```

#### OpenCode Configuration Files

This feature can copy up to three optional OpenCode files into the container when you mount them from the host:

- `auth.json` configures provider authentication and API credentials.
- `opencode.json` configures the main OpenCode application behavior, including plugins and load order.
- `tui.json` configures the terminal UI, including theme settings.

During shell startup, mounted files are copied to these destinations inside the container:

- `/mnt/opencode-auth.json` -> `~/.local/share/opencode/auth.json`
- `/mnt/opencode-opencode.json` -> `~/.config/opencode/opencode.json`
- `/mnt/opencode-tui.json` -> `~/.config/opencode/tui.json`

Each file is optional and only copied if mounted.

##### Repo-safe workspace mounts

If you want a shareable repository setup, create workspace-local files in `.opencode/` and mount them all explicitly:

```json
{
    "features": {
        "ghcr.io/danzilberdan/devcontainers/opencode:0": {}
    },
    "mounts": [
        "source=${localWorkspaceFolder}/.opencode/auth.json,target=/mnt/opencode-auth.json,type=bind,consistency=cached",
        "source=${localWorkspaceFolder}/.opencode/opencode.json,target=/mnt/opencode-opencode.json,type=bind,consistency=cached",
        "source=${localWorkspaceFolder}/.opencode/tui.json,target=/mnt/opencode-tui.json,type=bind,consistency=cached"
    ]
}
```

This repository ships placeholder `.opencode/*.json` files containing `{}` so the sample mounts resolve cleanly. Do not commit real secrets to the tracked workspace `auth.json`; use a host-home mount or an ignored local override for real credentials.

##### Reuse existing local OpenCode files

If you already use OpenCode locally, you can mount your existing files from your home directory instead:

```json
{
    "features": {
        "ghcr.io/danzilberdan/devcontainers/opencode:0": {}
    },
    "mounts": [
        "source=${localEnv:HOME}/.local/share/opencode/auth.json,target=/mnt/opencode-auth.json,type=bind,consistency=cached",
        "source=${localEnv:HOME}/.config/opencode/opencode.json,target=/mnt/opencode-opencode.json,type=bind,consistency=cached",
        "source=${localEnv:HOME}/.config/opencode/tui.json,target=/mnt/opencode-tui.json,type=bind,consistency=cached"
    ]
}
```

If only one or two of those files exist for you, mount just those files.

##### `auth.json` example

Your `auth.json` file should follow the standard OpenCode format with provider-specific configurations:

```json
{
    "anthropic": {
        "type": "api",
        "key": "your-anthropic-api-key"
    },
    "openai": {
        "type": "api",
        "key": "your-openai-api-key"
    },
    "openrouter": {
        "type": "api",
        "key": "your-openrouter-api-key"
    }
}
```

##### Related OpenCode docs

- Themes and `tui.json`: https://opencode.ai/docs/themes/#using-a-theme
- Plugins and `opencode.json` load order: https://opencode.ai/docs/plugins/#load-order

##### How it Works

- Each mounted file is copied on shell startup only when the mount exists.
- Files are copied only when the destination file is missing or older than the mounted source.
- Target directories are created automatically when needed.
- Copied files are written with `600` permissions.

##### Security Note

Keep real credentials out of tracked workspace files. If you use workspace-local config, prefer an ignored local override or mount `${localEnv:HOME}/.local/share/opencode/auth.json` directly from your existing OpenCode installation.

</details>

### Infisical

[Infisical](https://infisical.com) is a secret management platform that helps you manage and access secrets securely.

This feature installs the Infisical CLI directly into your Dev Container, allowing you to interact with Infisical secrets from within your development environment.

<details>
<summary>Installation & Configuration</summary>

#### Installation

Add the Infisical feature to your `devcontainer.json`:

```json
{
    "features": {
        "ghcr.io/danzilberdan/devcontainers/infisical:0": {}
    }
}
```

#### Configuration

To automatically load Infisical secrets into your shell environment, configure a dotenv file with your project ID and environment.

##### Setup

1. Create a dotenv file (e.g., `.infisical.env`) in your workspace with the following variables:

```bash
INFISICAL_PROJECT_ID=your-project-id
INFISICAL_ENV=dev
```

2. Configure the feature in your `devcontainer.json` to point to this file:

```json
{
    "features": {
        "ghcr.io/danzilberdan/devcontainers/infisical:0": {
            "dotenvFile": "/workspaces/project/.infisical.env"
        }
    }
}
```

##### How it Works

- Upon container startup, an `infisical_env` function is added to your shell and runs automatically
- The function reads your configured dotenv file and fetches the corresponding secrets into your environment

##### Security Note

Ensure your dotenv file containing sensitive project IDs is not committed to version control. Consider adding it to your `.gitignore` file.

</details>

<!-- Future features can be added here as additional ### sections -->
