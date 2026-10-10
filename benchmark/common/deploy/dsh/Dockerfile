# WorldAgent tested-agent image (dsh harness).
#
# Build (from the repository root):
#   docker build -f benchmark/common/deploy/dsh/Dockerfile \
#     --build-arg DSH_VERSION=0.1.1-rc.2 \
#     --build-arg AGENT_API_KEY_ENV=API_KEY \
#     -t worldagent-dsh:local .
#
# DSH_VERSION must match the version recorded by benchmark.maintenance_track.runtime.harness_runtime
# (runtime.json). AGENT_API_KEY_ENV is documentation only at build time; the
# real key is injected per Run by the generated compose.yaml.
ARG NODE_IMAGE=node:24-bookworm-slim
ARG DSH_VERSION=0.1.1-rc.2
FROM ${NODE_IMAGE}

# An ARG declared before FROM is not visible to instructions inside the stage,
# so it must be re-declared here: without this line ${DSH_VERSION} expands to
# empty and npm silently installs whatever `latest` is, while runtime.json
# keeps claiming the pinned version.
ARG DSH_VERSION
# cordis-plugin-hmr must stay <=1.0.17: dsh-app-boot (as of 0.1.1-rc.2) calls
# hmr.registerConfig(), which 1.0.18+ removed; npm's ^1.0.16 range otherwise
# floats to 1.0.19 and profile boot dies at user-patch watching. The nested
# copy inside @deepseek-ai/dsh/node_modules shadows the global one at runtime,
# so it is replaced in place after install.
ARG HMR_VERSION=1.0.17
RUN test -n "${DSH_VERSION}" \
    && npm install --no-audit --no-fund -g "@deepseek-ai/dsh@${DSH_VERSION}" \
    && npm install --no-audit --no-fund -g "@deepseek-ai/cordis-plugin-hmr@${HMR_VERSION}" \
    && rm -rf /usr/local/lib/node_modules/@deepseek-ai/dsh/node_modules/@deepseek-ai/cordis-plugin-hmr \
    && cp -r /usr/local/lib/node_modules/@deepseek-ai/cordis-plugin-hmr \
        /usr/local/lib/node_modules/@deepseek-ai/dsh/node_modules/@deepseek-ai/cordis-plugin-hmr \
    && npm cache clean --force

COPY benchmark/common/deploy/dsh/agent_entrypoint.sh /usr/local/bin/worldagent-agent
RUN chmod 0555 /usr/local/bin/worldagent-agent

WORKDIR /agent-workspace
ENTRYPOINT ["worldagent-agent"]
