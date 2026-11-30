# Changelog

This file lists the notable changes in Onibex OneConnect Data Modeler for SAP ECC. It is written in the [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) format, and version numbers use [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

One version covers the whole repository.

## [Unreleased]

## [1.0.0] - 2026-11-30

First release of this repository.

### Added

- Five abapGit packages under `abap/`, in the native abapGit format: `ZONIBEX_ONECONNECT`, `ZONIBEX_ONECONNECT_BOR_EVENT`, `ZONIBEX_BTE`, `ZONIBEX_DL` and `ZONIBEX_BW`. Import them in that order. Minimum release: SAP NetWeaver 7.40 SP08.
- Bilingual documentation (`docs/en/`, `docs/es/`): overview, abapGit import and post-import setup, index of user manuals, a reference page for each package and a list of the objects the Data Modeler uses.
- Continuous integration with GitHub Actions: abaplint syntax and breakpoint check of the ABAP sources for release 7.40 SP08 and documentation check with `scripts/docs_check.py` (`ci.yml`); license header, XML provenance and content checks with `scripts/license_headers.py`, `scripts/xml_provenance.py` and `scripts/content_check.py`, and gitleaks secret scanning (`license.yml`).
- Repository files: `README.md` (English and Spanish), `CONTRIBUTING.md`, `SECURITY.md`, `SUPPORT.md`, issue templates, a pull request template and `llms.txt`.
- Licensing files: `LICENSE` (PolyForm Strict 1.0.0 or PolyForm Free Trial 1.0.0, at your option), `NOTICE`, `COMMERCIAL-LICENSE.md`, `THIRD-PARTY-NOTICES.md` and `CITATION.cff`.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.

[Unreleased]: https://github.com/Onibex/oneconnect-data-modeler-ecc/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/Onibex/oneconnect-data-modeler-ecc/releases/tag/v1.0.0
