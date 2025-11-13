#!/bin/sh
set -e

echo "Activating feature 'docker-cli-plugins'"

tee /usr/local/bin/setup-docker-cli-plugins.sh > /dev/null \
<< EOF
#!/bin/sh
set -e

mkdir -p $_REMOTE_USER_HOME/.docker/cli-plugins

docker rm -f plugin 2>/dev/null || true

echo "Setting up Docker CLI plugins..."
docker container create --name=plugin docker:28.5.1
docker cp plugin:/usr/local/libexec/docker/cli-plugins $_REMOTE_USER_HOME/.docker/cli-plugins
docker container rm plugin

if [ "$INSTALL_SANDBOX" = "true" ]; then
    echo "Setting up Docker Sandbox CLI plugin..."
    docker pull docker/docker-desktop-sandbox-desktop-module:${SANDBOX_VERSION}
    docker container create --name=plugin docker/docker-desktop-sandbox-desktop-module:${SANDBOX_VERSION} /no-op
    docker cp plugin:/cli-plugins/sandbox/linux/docker-sandbox $_REMOTE_USER_HOME/.docker/cli-plugins
    docker container rm plugin
else
    echo "Skipping Docker Sandbox CLI plugin installation."
fi

if [ "$INSTALL_MODEL_RUNNER" = "true" ]; then
    echo "Setting up Docker Model CLI plugin..."
    docker pull docker/docker-model-cli-desktop-module:${MODEL_RUNNER_VERSION}
    docker container create --name=plugin docker/docker-model-cli-desktop-module:${MODEL_RUNNER_VERSION} /no-op
    docker cp plugin:/cli-plugins/model/linux/docker-model $_REMOTE_USER_HOME/.docker/cli-plugins
    docker container rm plugin
else
    echo "Skipping Docker Model CLI plugin installation."
fi

if [ "$INSTALL_MCP" = "true" ]; then
    echo "Setting up Docker MCP CLI plugin..."
    docker pull docker/docker-mcp-cli-desktop-module:${MCP_VERSION}
    docker container create --name=plugin docker/docker-mcp-cli-desktop-module:${MCP_VERSION} /no-op
    docker cp plugin:/cli-plugins/mcp/linux/docker-mcp $_REMOTE_USER_HOME/.docker/cli-plugins
    docker container rm plugin
else
    echo "Skipping Docker MCP CLI plugin installation."
fi

chown -R $_REMOTE_USER:$_REMOTE_USER $_REMOTE_USER_HOME/.docker
ls -la $_REMOTE_USER_HOME/.docker/cli-plugins/
EOF

chmod +x /usr/local/bin/setup-docker-cli-plugins.sh
