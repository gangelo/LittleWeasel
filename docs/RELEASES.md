# LittleWeasel releases

## 7.0.1 — December 12, 2026

This patch removes private development files from the distributed gem. The published
package checksum matches the qualified build.

- Published gem: [LittleWeasel 7.0.1](https://rubygems.org/gems/LittleWeasel/versions/7.0.1).
- Released commit: [`ed696f8209469c49dc397765be4e51bd4799ebc0`](https://github.com/gangelo/LittleWeasel/commit/ed696f8209469c49dc397765be4e51bd4799ebc0).
- Tag: [`v7.0.1`](https://github.com/gangelo/LittleWeasel/tree/v7.0.1).
- Packaging changes: [PR #48](https://github.com/gangelo/LittleWeasel/pull/48).
- Packaging commit: [`46a348776a5e0282900dccddb3f36e39c898a0a9`](https://github.com/gangelo/LittleWeasel/commit/46a348776a5e0282900dccddb3f36e39c898a0a9).
- Validation: [Ruby matrix and package privacy check](https://github.com/gangelo/LittleWeasel/actions/runs/48983086097), [CodeQL](https://github.com/gangelo/LittleWeasel/actions/runs/48983086099).

The package contains 72 allowed files: Ruby library files, README, changelog, and
license. Editor state and internal development guidance are excluded. Each supported
Ruby series passes 458 specifications and lint. The privacy guard rejects the old
7.0.0 package and tracked private-development fixtures, and accepts the cleaned gem.

The SHA-256 checksum is `300f5337cd5c0be84d79a0fd2d105f4b3135243c1cf4e030b7914433cfc150b4`.
The exact published version was installed from RubyGems.org into a fresh isolated
environment. Its checksum, archive allowlist, public API, preprocessor/cache behavior,
and packaged README/changelog passed verification on Ruby 4.0.10.

The historical 7.0.0 package and Git history still contain the old development files.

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

The published package was checked against the built package and installed in a fresh
isolated environment for a public API smoke test. Ruby 3.2 and Active Support below
8.1.4.1 are no longer supported; see [the changelog](../CHANGELOG.md).
