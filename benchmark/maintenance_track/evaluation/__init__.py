"""Evaluator internals: schema validation, ledger audit, and settlement.

Evaluation has three stages; this package splits modules by stage:

- ``schema``      — validates the structure and reference legality of the
                    semantic judgment output (entry checks for stages 1 and 3)
- ``ledger``      — firing attribution, macro events and A->E Logic usage audit
- ``settlement``  — deterministic settlement of E/A/P completion and
                    intra-chain ordering / CA/TM/CC relation scores
- ``workspace``   — inventories the current Round snapshot Data, the Log
                    prefix and the prefilled scoring sheet, and checks
                    evidence fingerprints
- ``dsh_adapter`` — drives DSH to complete the semantic judgment with an
                    isolated minimal Judge profile

The system under test is the Agent that maintains Data; this package
implements the gauge that verifies it. A's authoritative availability is
bound by the Evaluator from the author deadline, actual usage, structural
lifecycle and revision generation.
"""

from . import dsh_adapter, ledger, schema, settlement, workspace

__all__ = ["dsh_adapter", "ledger", "schema", "settlement", "workspace"]
