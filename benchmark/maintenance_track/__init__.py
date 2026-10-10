"""WorldAgent Benchmark trunk (Mode-A).

Subpackages by function (each subpackage's __init__ documents its duties):

- ``authoring``   Case author side: GT contract loading, mechanical case
                  validation and author-side review
- ``runtime``     Run plane (the interaction plane for the agent under test):
                  the authoritative Data store, the Engine as sole writer,
                  the Runner service and under-test container deployment
- ``world``       Presentation and replay: Presentation freeze/bind and the
                  Log Player replay check
- ``evaluation``  Evaluator main flow and gauge internals
                  (schema/ledger/settlement/DSH)

``common`` holds basic utilities shared across subpackages.
"""
