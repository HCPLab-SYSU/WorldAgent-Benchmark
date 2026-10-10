ARG PAOS_BASE_IMAGE=worldagent-paos-base:local
FROM ${PAOS_BASE_IMAGE}

# One PAOS image serves both tracks: the default entrypoint is the Mode-A
# (world maintenance) adapter; the Mode-B (deduction) adapter is installed
# alongside as deduction_agent.py and selected by the deduction-track compose entrypoint
# override (see benchmark/deduction_track/agents/harness_prepare.py).
USER root
COPY benchmark/common/deploy/paos/paos_adapter_core.py /opt/worldagent/paos_adapter_core.py
COPY benchmark/common/deploy/paos/benchmark_agent.py /opt/worldagent/benchmark_agent.py
COPY benchmark/deduction_track/agents/paos_agent.py /opt/worldagent/deduction_agent.py
RUN chmod 0555 /opt/worldagent/paos_adapter_core.py /opt/worldagent/benchmark_agent.py /opt/worldagent/deduction_agent.py

WORKDIR /agent-workspace
ENTRYPOINT ["python", "/opt/worldagent/benchmark_agent.py"]
