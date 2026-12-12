# LittleWeasel releases

## 7.0.0 — December 12, 2026

- Published gem: [LittleWeasel 7.0.0](https://rubygems.org/gems/LittleWeasel/versions/7.0.0).
- Released commit: [`29d8956e86cb3fc941b264fde4c10a26f9e8f967`](https://github.com/gangelo/LittleWeasel/commit/29d8956e86cb3fc941b264fde4c10a26f9e8f967).
- Tag: [`v7.0.0`](https://github.com/gangelo/LittleWeasel/tree/v7.0.0).
- Changes and review: [PR #47](https://github.com/gangelo/LittleWeasel/pull/47).
- Destination checks: [Ruby matrix](https://github.com/gangelo/LittleWeasel/actions/runs/48977302021), [CodeQL](https://github.com/gangelo/LittleWeasel/actions/runs/48977302031).

Ruby 3.3.14, 3.4.13, and 4.0.10 each pass 458 specifications and RuboCop.
The dependency audit has no known vulnerabilities, GitHub reports no open
Dependabot alerts, and CodeQL has no open findings. Dependency PRs #43–#45 were
superseded and closed after the merged fixes were verified.

Readability: largest new function is `DictionaryCreatorService#with_dictionary_source`,
12 source lines. The main review concerns were shared-source metadata ownership and
scoped failure rollback. Existing readability limits and test assertions remain intact.

The published package was checked against the built package and installed in a fresh
isolated environment for a public API smoke test. Ruby 3.2 and Active Support below
8.1.4.1 are no longer supported; see [the changelog](../CHANGELOG.md).
