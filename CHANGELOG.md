### 7.0.1 2026-12-12

* Packaging privacy
  * Package only Ruby library files, README, changelog, and license.
  * Remove local IDE configuration from version control and ignore editor state.
  * Move internal development guidance outside the public repository.
  * Check tracked files and the actual gem archive in CI to prevent recurrence.

### 7.0.0 2026-12-12

[Published release and commit record](https://github.com/gangelo/LittleWeasel/blob/main/docs/RELEASES.md)

* Breaking requirements
  * Support CRuby 3.3, 3.4, and 4.0 (`>= 3.3, < 4.1`); remove Ruby 3.2 support.
  * Require patched Active Support `>= 8.1.4.1, < 9.0`.
* Bug fixes
  * Preserve unrelated metadata when deleting a dictionary.
  * Preserve shared dictionaries and metadata until the last cache reference is removed.
  * Keep metadata refresh and detached-state reporting correct for surviving shared references.
  * Pass words through disabled/nonmatching preprocessors and retain the final applied result,
    including equal-order stages; report all-disabled chains as unprocessed.
  * Return accurate invalid-word byte counts at and beyond the cache limit.
  * Roll back failed dictionary creation without changing existing dictionaries, allowing retry.
  * Correct the DictionaryKey constant in the benchmark task.
* Development and security
  * Refresh runtime and development dependencies, including Active Support, concurrent-ruby,
    JSON, REXML, YARD, WEBrick, FactoryBot, RuboCop and its plugins, and benchmark-ips.
  * Upgrade Bundler and debugger tooling for Ruby 4; remove SimpleCov and its unused dependencies.
  * Test the latest patch releases of Ruby 3.3, 3.4, and 4.0 in GitHub Actions.
  * Refresh checkout/CodeQL actions, correct CodeQL triggers to main, and add dependency,
    API documentation, and package checks to CI.
  * Add lifecycle, preprocessor pipeline, and cache-boundary regression specifications.

### 6.0.0 2025-07-09

* Breaking changes
  * Remove support for Ruby versions < 3.2.8.>
  * Minimum Ruby version is now 3.2.8
* Other Changes
 * Update gems.
 * Add 'observer' gem to dependencies.

### 5.0.13 2024-08-03

* Changes
 * Update gems.

### 5.0.12 2024-08-03

* Changes
 * Update gems.
 * Update rexml gem to patch CVE.

### 5.0.11 2024-02-18

* Changes
 * Update gems.

### 5.0.10 2024-01-07

* Changes
 * Relax ruby version requirements Gem::Requirement.new('>= 3.0.1', '< 4.0')
 * Update gems.

### 5.0.9 2023-12-28
* Changes
  * Ruby gem updates.
  * Add github actions to run specs.

### 5.0.8 2023-12-02
* Changes
  * Ruby gem updates.

### 5.0.7 2023-10-30
* Changes
  * Ruby gem updates.

### 5.0.6
* Changes
  * Ruby gem updates.

### 5.0.5
* Changes
  * Ruby gem updates.

### 5.0.4
* Changes
  * Fix README.md erroneous references to WordResults#successful? (should be #success?)
  * Gem update.

### 5.0.3
* Changes
  * Update gems to patch CVE.

### 5.0.2
* Changes
  * Update gems.

### 5.0.1
* Bug Fix
  * Fix error loading support files in LittleWeasel.rb.

### 5.0.0
* Changes
  * Add spec coverage where lacking.
  * Remove unused DictionaryLoaderService and associated modules, specs, factories.
  * Refactor Locale, Language and Region modules to simplify.
  * Fix up DictionaryManager#dictionary_for which was published
    half-baked in 4.0.0.
  * DeprecateDictionaryCacheService#dictionary_exists? (plural); add typical DeprecateDictionaryCacheService#dictionary_exist? method in its palce.
  *  Update rake gem version to eliminate command injection vulerability.
  * Change description and summary reflecting 4.0.0 Changes.
  * Various reek gem violation fixes/suppressions where reasonable.
  * Fix most rubocop violations.

### 4.0.0
* Enhancements
  * Complete overhaul; see README.md

### 3.0.4
* Enhancements
  * Relax requirements on ruby version to ~> 2.0.

### 3.0.3

* Enhancements
  * Add single_word_mode option (default: false); when single_word_mode: true, LittleWeasel::Checker.instance.exists? will return false, if more than one word is being checked for existance.

### 3.0.2

* Enhancements
  * None

* Bug Fix
  * Calling #exists? no longer alters the original input.
