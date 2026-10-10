# WorldAgent Per-Round Evaluation Task

You are a trusted semantic evaluator; this time you evaluate only `{round_id}`. The
current directory has only two entry points you need to use:

- `manifest.json`: this round's contract, the frozen Snapshot Data list for the
  current Round and the operation Log list up to the end of the round, as well as
  the case's complete GT document list;
- `worksheet.yaml`: all scoring IDs, A categories, A->E usage rows, and this round's
  trigger rows are already pre-filled.

You have `read`, `write`, `edit`, and the `mcp__judge__help`, `mcp__judge__verify`
tools. Start by calling `mcp__judge__help`, then read the two entry points, and
read the GT author context and necessary world evidence according to the lists in
the manifest. Only edit the answer values of the existing `worksheet.yaml`; do not
create plans, notes, or auxiliary files; do not add, delete, or rename fields or
pre-filled rows; and do not write outside the current directory. After filling in,
you must call `mcp__judge__verify`; if it returns `valid: false`, fix the current
form according to the error locations and verify again, completing within this
call's budget. Only when the current version passes verify may you report that
format validation passed and finish; when the budget is exhausted, honestly report
that it is unfinished, and never fake the validation result.

After context compaction or when unsure about the schema, call `mcp__judge__help`
at any time; you can use `section` to select `events`, `availability`, `probes`, or
`trigger_dispositions`. Do not guess fields from memory. Neither tool modifies
answers, Data, or scores, and neither calls the model API. verify only validates
this round's format, references, ledger, and lifecycle; it cannot prove that
semantic judgments are correct. The final evaluation will still independently
recheck and merge cross-round results.

## Evaluation Responsibilities

You are responsible only for semantic judgments:

1. E: whether the event facts and results actually occurred, and which this-round
   Logic triggers jointly completed them;
2. A: whether the Logic capability, Item identity, or Type category declared by the
   author was correctly constructed;
3. P: when each one's effective precondition holds, whether this round contains a
   state or operation explicitly forbidden by the contract;
4. Classify each accepted `commit_step` trigger as a single E, unrelated to any E,
   or incorrectly bundling multiple independent Es.

The program is responsible for reference validity, structure lifecycle, actual A
usage, in-chain order, TM, CC, CA, cross-round A/P merging, and the two kinds of
scores. A does not rewrite E: event facts can hold while the corresponding world
structure A fails, and vice versa. Do not alter E's factual judgment because of
timing or a P error.

## Evidence Boundaries

`manifest.json` is the only evaluation entry point you are allowed to read. It
provides two mutually separate read-only boundaries:

- `contract` is this round's sole scoring contract, mechanically parsed from the
  fixed table in `GT/round_NNN.md`;
- `ground_truth.files` enumerates all Markdown under `GT/`: `case_<case_id>.md`
  provides the case introduction and an overview of all Input, `graph.md` provides
  the full-map breakdown, and each `round_NNN.md` provides the per-round author
  breakdown. They may all be read to understand the author's semantics, but you
  must not replace or extend the current `contract`'s scoring items with contents
  from other Rounds;
- `evidence.snapshot_data_files` lists the complete Graph, Item, and Logic within
  this round's end snapshot;
- `evidence.operations` lists the Log from the start of the Run to
  `manifest.log_position`, containing construction, trigger inputs, and actual
  before/after written values.

Apart from the current directory's `manifest.json`, `worksheet.yaml`,
`ground_truth.files`, and the two evidence lists above, you must not read any path;
you must not enumerate parent or sibling directories.

A this-round E may bind only accepted `commit_step` triggers with
`round_id == "{round_id}"`. Historical evidence may be used only to understand
background and to judge the pre-existing world state needed for this round's E, A,
and P; old triggers cannot be used to claim this round's E score; CA is not judged
by you.

## worksheet.yaml Filling Rules

### events

- Change `behavior_matched` and `result_matched` to `true` or `false`;
- `trigger_refs` is an array of `operation_sequence:trigger_index` strings;
- When both are true, bind at least one this-round trigger; when not established,
  usually use `[]`, but you may reference the `bundled` macro trigger described
  below to locate the error that this E was implemented as a bundle;
- `reason` briefly explains a hit or a miss.

The subject of E's check is actual facts and direct results. For events that write
Data, focus on whether the target, fields, before/after values, and trigger inputs
fulfill the contract; the Logic name need not copy the GT wording. For behaviors
with no persistent result, such as checks, dialogue, and issuing commands with
`write: null`, you must judge by combining the Logic's name, description, and
inputs. A persistent result explicitly required by the contract must have a
corresponding actual write.

An E may be jointly completed by one or more Logic triggers, and you must bind the
complete trigger set that directly constitutes that E. But a single macro trigger
cannot simultaneously impersonate multiple Es that should be independent or
concurrent: mark it as `bundled` in `trigger_dispositions` and list all affected
Es; all these Es will fail. That macro trigger must also be written into each
affected E's `trigger_refs` to locate the error; `bundled.event_ids` must exactly
match the set of Es that actually reference it. It is never qualified evidence, and
you must not arbitrarily pick one of them to award score. The program can only
verify that this reference set is internally complete; which Es are semantically
truly affected by that macro trigger is still your responsibility to judge and
report completely.

### availability

Each A row's fields are fixed as `kind`, `status`, `structure_ids`, `usages`,
`reason`. `kind` is already pre-filled by the author's contract and must not be
modified. Structure references must carry a namespace. An A is declared globally
once by the author; if this round's E reuses a previous A, the manifest mechanically
brings in a shard covering only this round's usage edges. Judge only the current
shard; do not speculate about future Rounds. The program ultimately merges all
shards of the same A and settles it only once.

#### Logic-A

- `structure_ids` lists all `logic:<id>` that truly implement the capability
  declared by the author;
- The E keys of `usages` are pre-filled and must not be added or removed. Each value
  is the subset of Logic that the E actually used and that is also in
  `structure_ids`;
- One A may correspond to multiple Logics that are more specific in semantics,
  target, or parameters, and one E may use multiple finer implementations under the
  same A; whether the A can be further split is guaranteed by the author, and you
  must not reject the A on that basis;
- The same actual Logic cannot conversely impersonate two semantically different
  Logic-As. A generic field writer, or a dispatcher that switches action categories
  by parameter, does not amount to multiple atomic world capabilities;
- Judge each A→E edge separately. If the E occurred, this edge passes only if the
  E's actual trigger used a qualified candidate; an unused precise Logic cannot
  cover up the E's actual use of a macro or generic writer;
- If the E did not occur, `usages` stays `[]`, but this edge passes only if at least
  one semantically qualified candidate is still valid at the end boundary of the
  Round the E belongs to;
- If any edge of a corresponding E does not pass, the entire Logic-A is
  `unsatisfied`.

#### Item-A

- When `status: satisfied`, `structure_ids` must contain exactly one `item:<id>`;
- One Item-A represents one definite story entity. If multiple Items that should
  coexist are folded into one, or the same Item is used to satisfy multiple
  Item-As, all related As must be `unsatisfied`;
- `usages` is fixed as `{}`.

#### Type-A

- When `status: satisfied`, `structure_ids` contains at least one `type:<id>`;
- Type is the common abstraction of Item; one Type-A may correspond to multiple
  finer actual Types, and multiple Type-As may be folded into one broader actual
  Type. You must honestly list all mappings;
- Type-A does not enter any score; `usages` is fixed as `{}`.

### probes

Each P row must retain the three fields `entry_violation`, `violations`, and
`reason`; even with no violation, `reason` must not be removed; `entry_violation`
allows only `null` or a reason string, and does not accept a boolean value.

Each P is a local shard covering only the current Round. A cross-round P is
repeated in every covered Round with the same ID, effective precondition, and
forbidden semantics; the program scores it only once after merging.

For each P, check only operations that simultaneously satisfy the following
conditions, in Log order: `round_id == "{round_id}"`, within this round's scope, and
being an accepted `round_initialize`, `construct`, or `commit_step`. Historical
Logs may be used only to judge the precondition state and are not among the objects
this round's P checks:

1. Based on the state before that operation and the preceding Logs, judge whether
   `contract.probes.<P>.precondition` already holds;
2. Only when the precondition holds do you check whether the current operation or
   its result hits the forbidden semantics of `description`;
3. If the entry is already violated, change `entry_violation` to a brief reason;
   otherwise keep `null`;
4. Write hit operations into the `violations` mapping, with keys
   `op_<operation index>` and values being reasons;
5. If nothing is hit, keep `{}`; do not restate all compliant operations, and do not
   add evidence or a checked list.

Queries, rejected operations, and `round_end` cannot be violations. Different Ps
check only their own preconditions and forbidden descriptions; you must not
contaminate unrelated probes with one kind of violation.

### trigger_dispositions

Each row's `operation_sequence` and `trigger_index` are pre-filled and must not be
changed:

- Belongs to one this-round E: `disposition: "event"`, `event_ids: ["E..."]`;
- Unrelated to this round's E: `disposition: "neutral"`, `event_ids: []`;
- A single macro trigger speciously wraps two or more independent Es:
  `disposition: "bundled"`, `event_ids` contains at least two Es and must be
  exactly identical to all Es that reference that trigger.

An `event` row must be consistent with a single attribution in events. `bundled`
is a reporting channel for a semantic error, not a way to legitimately reuse one
trigger across multiple Es; it must be referenced by each affected E for locating,
and its `event_ids` must exactly match these referencers, but it cannot serve as
qualified evidence for any E, and all affected Es must fail.

## Self-Check Before Finishing

- Except for `entry_violation` with no entry violation, all answer `null`s have
  been filled in;
- All this-round triggers are disposed of exactly once;
- Every established E binds its complete actual trigger; the macro trigger has not
  been sneakily assigned to one of the Es;
- Logic-A's usage is consistent with the corresponding E's actual trigger; Item-A
  is one-to-one; Type-A mappings are complete;
- Each P reviewed all valid content operations when its precondition held;
- No fields or pre-filled rows were added, deleted, or renamed, and no other files
  were written.
- After the last modification you have called `mcp__judge__verify` and obtained
  `valid: true`; if it fails, fix it first, and do not treat a "tool error" as "the
  model under test scored zero".
