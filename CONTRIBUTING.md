# Contributing to Browso

Thanks for helping improve Browso. The source code and documentation are in this repository.

## Code changes

1. For larger changes, open an issue in the [current public issue tracker](https://github.com/madriztra/Madify/issues) first.
2. Fork `Charteredprofessionals/browso`, create a focused branch, and make your change.
3. On 64-bit Windows with the MSVC Rust toolchain, run `.\build.ps1 -Test`. See the [developer guide](README.developer.md).
4. Open a pull request describing what changed and why.
5. In your first pull request, agree to the [CLA](CLA.md) with its required comment.

## Translations and documentation

Interface translations are in `assets/lang.txt`, with seven columns: Indonesian, English, Spanish, Chinese, Arabic, Vietnamese, and Russian. Keep placeholders aligned across columns; tests check the table.

Documentation is in `docs/`. Security issues should be reported privately as described in [SECURITY.md](SECURITY.md), not in a public issue.

Keep changes focused, search existing issues first, and be kind to other people.
