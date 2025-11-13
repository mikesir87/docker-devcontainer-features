
# Docker CLI plugins (docker-cli-plugins)

A feature to provide Docker CLI plugins

## Example Usage

```json
"features": {
    "ghcr.io/mikesir87/docker-devcontainer-features/docker-cli-plugins:0": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| install-scout | Install the `docker scout` plugin? | boolean | false |
| scout-version | The version of the `docker scout` plugin to install | string | latest |
| install-mcp | Install the `docker mcp` plugin? | boolean | true |
| mcp-version | The version of the `docker mcp` plugin to install | string | v0.27.0 |
| install-model-runner | Install the `docker model` plugin? | boolean | true |
| model-runner-version | The version of the `docker model` plugin to install | string | v1.0.0 |
| install-sandbox | Install the `docker sandbox` plugin? | boolean | true |
| sandbox-version | The version of the `docker sandbox` plugin to install | string | latest |



---

_Note: This file was auto-generated from the [devcontainer-feature.json](https://github.com/mikesir87/docker-devcontainer-features/blob/main/src/docker-cli-plugins/devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
