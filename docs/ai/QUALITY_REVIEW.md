# LittleWeasel quality review

## Scope and cadence

Review the design and affected standards before implementation, each coherent slice
while working, and the complete affected diff at the release checkpoint. Run focused
checks during development and the full affected gates at that checkpoint. Reopen
checks when a change invalidates their evidence. Preserve unrelated work, existing
owner approvals, test assertions, and unresolved findings.

## Main branch approval

Every commit or push to `main`, and every merge into `main`, requires Gene's
separate, explicit approval. Approval to start work, publish a gem, or run checks
does not grant that approval. Prepare changes on a feature branch and leave the PR
available for Gene to review before requesting approval to merge.

## Code quality

Use sound general programming practices and idiomatic Ruby compatible with every
supported series. Prefer simple designs (KISS/YAGNI), clear names, flat flow, cohesive
modules, encapsulation, deliberate mutation, explicit failure handling, and comments
that explain why. Apply DRY to business rules and review all applicable SOLID
principles: single responsibility, open/closed, Liskov substitution, interface
segregation, and dependency inversion. Explain material tradeoffs.

Preserve custom filter, preprocessor, and observer contracts. Review Ruby truthiness,
block return values, keyword arguments, method visibility, exceptions, and resource
handling. Check source sharing, metadata isolation, rollback, encoded byte limits,
and nil/false/empty distinctions. Review time and memory costs; keep per-word lookups
efficient and invalid-word caches bounded. Measure performance-sensitive changes
at a documented scale.

Tests read as specifications and contain real behavioral assertions. Cover relevant
success, failure, boundary, and shared-state cases. Regression tests demonstrate the
original failure and the corrected behavior. Review new test helpers for readability
although legacy spec files are excluded from RuboCop.

## Measurable readability

The repository's stricter RuboCop limits apply: method length 20, class length 200,
cyclomatic complexity 9, and perceived complexity 10. Keep new methods within these
limits. The owner's general target is 30–40 lines; explain any new function over
50 lines, without treating that explanation as an exemption from stricter limits.
New functions receive no legacy exemption. Do not enlarge baselines/allowances or
disable metrics to conceal new work; reduce obsolete allowances when improvements
make that possible. Existing disabled metrics are not evidence of a pass.

Report actual lint results and one **Readability:** line identifying the largest new
function, its source line count, and the hard parts. Record concrete review findings
for correctness, DRY, SOLID, extensibility, scalability, Ruby idioms, and test quality.

## Commands and release checkpoint

- `bundle exec rake`: complete RSpec suite and RuboCop on Ruby 3.3, 3.4, and 4.0.
- `bundle exec bundle-audit check --update`: current dependency advisory check.
- `bundle exec yard doc --no-output --no-save`: API documentation parsing.
- `git -c core.whitespace=blank-at-eol,blank-at-eof,space-before-tab,cr-at-eol diff --check`:
  whitespace consistency, allowing the README's existing CRLF line endings.
- Run affected public examples and bounded benchmarks when their behavior/dependencies change.
- Inspect and install the built gem in isolation; smoke-test the public API.
- Validate workflow configuration and require green destination CI and applicable
  repository reviews before publication. Recheck the published package and metadata.

Keep the complete legacy code audit deferred. This release covers the affected code
and its five confirmed bug fixes. Git, the PR, CI, and RubyGems hold the durable
release record; remove task-owned scratch files after successful closeout.
