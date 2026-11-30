# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.3.3] - 2026-11-30
### Changed
- Update test data with ML-DSA signatures.
- Code cleanups.

## [1.3.2] - 2026-08-21
### Removed
- Remove the "-3" suffix from scripts.

## [1.3.1] - 2026-07-24
### Fixed
- Fix bug where non-predefined "USE" attribute value would cause grading to report failure

### Changed
- Apply conditional handling of DV concealing bitstream errors to DV streams inside container formats/files.

## [1.3.0] - 2026-04-28
### Added
- Ignore "concealing bitstream errors" validation messages for forensically analysed DV files

## [1.2.0] - 2026-04-10
### Changed
- Adapt to changes in file-scraper for Nonetype file format versions

## [1.1.0] - 2026-02-20
### Added
- Support for valid files in a sustainable format that are marked for bit-level preservation

### Fixed
- Fix incorrect version number in Python package metadata by using setuptools-scm

## [1.0.4] - 2025-10-29
### Fixed
- Handle new exceptions raised by file-scraper.

## [1.0.3] - 2025-10-02
### Fixed
- Handle new exceptions raised by file-scraper.

## [1.0.2] - 2025-08-13
### Changed
- Fix bug with number rounding

## [1.0.1] - 2025-07-25
### Changed
- Code cleanup

## [1.0.0] - 2025-05-27
### Added
 - Add support for mets:file USE="fi-dpres-ignore-validation-errors" case

### Changed
 - Moved the project to use Keep a Changelog format and Semantic Versioning

## [0.106]

Change checksum comparison to be character size independent

## [0.105]

Update deprecated timezone calls.

## [0.104]

Installation instructions for AlmaLinux 9 using RPM packages

## [0.103]

Code cleanups and syntax fixes.

## [0.102]

Accept unsupported formats for bit-level preservation when submitted with supported formats.

## [0.101]

Add RHEL9 RPM spec file

Fix Python package build

## [0.100]

Python 2.7 support officially removed.

Adapt to API change of PREMIS library.

## [0.99]

Update requirements.

## [0.98]

Update installation guide for Python 3.6 in README.rst and requirements in
setup files.

## [0.97]

Fixed character encoding issue in bagit manifest.

## [0.96]

Added file-scraper's grading support in METS validation.
Terminology prefix change to fi-dpres.

## [0.95]

Encountering an error when checking waw files generated a very compact error
message that was hard to read. The error message is now more human readable.

## [0.94]

Remove hard coded MS Office file format versions from known unav versions list.

## [0.93]

Build rhel7 python3 rpm for dpres-ipt.

## [0.92]

Support for updated term for marking files to bit-level preservation.

## 0.91

NEW:
Support for local schema files and catalogs in XML validation. New option --catalog_path
is added to check-sip-digital-objects script to support this.

Support to create local schema catalogs with create-schema-catalog script.
The created local schema catalog can be used for check-sip-digital-objects script.


## 0.84

Makes use of ISO Schematron XSLT1 instead of dpres-xml-schemas
for XSLT related conversion tool.
Uses file-scraper for all file validation and metadata scraping.
Can be run under Python 3.6.


## 0.77

Adds support for WAV and BWF audio files.


## 0.76

Supports PREMIS containers and bitstreams in SIP technical metadata.
Adds support for PDF/A-2 documents and HTML5 documents.
The following file formats are handled differently with new tools:
DPX files, UTF-8 text files, XHTML documents, PDFs, PDF/A-1 files, CSV files
Character encoding validation has been updated.
Separate text validation for files reported as text/plain in the SIP metadata.
Updates to MPEG audio and video validation.


## 0.53

XML/Schematron catalogs and signature code moved to dpres-xml-schemas and
dpres-signature repositories, respectively.


## 0.41

The XML catalogs are all now under /etc/xml/information-package-tools
The RPM post script should configure the centralized /etc/xml/catalog
correctly. In case that does not happen, the catalog file should have the
following lines in it:

<nextCatalog catalog="/etc/xml/information-package-tools/digital-object-catalog/digital-object-catalog.xml"/>
<nextCatalog catalog="/etc/xml/information-package-tools/kdk-mets-catalog/catalog-local.xml"/>
<nextCatalog catalog="/etc/xml/information-package-tools/private-catalog/private-catalog.xml"/>


## 0.39

FIX: Unsupported mimetype error fixed

NEW: Add support for warc 0.18

NEW: Refactored validator code and mets parsing.


## 0.35

NEW:
Implemented arc/warc validation with Warctools. Jhove2 is no more used for this.

Configuration changes: validators.json has to be updated.

warctools rpm has to be updated, since this release is using version 4.8.3.
Warctools update also fixes the incorrect trailing newline bug with some
warcs.

NEW:
HTML validation implemented with jhove.

FIX:
xmllint huge-parameter added to make large file validation work.

[Unreleased]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v1.3.3...HEAD
[1.3.3]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v1.3.2...v1.3.3
[1.3.2]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v1.3.1...v1.3.2
[1.3.1]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v1.3.0...v1.3.1
[1.3.0]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v1.2.0...v1.3.0
[1.2.0]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v1.1.0...v1.2.0
[1.1.0]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v1.0.4...v1.1.0
[1.0.4]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v1.0.3...v1.0.4
[1.0.3]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v1.0.2...v1.0.3
[1.0.2]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v1.0.1...v1.0.2
[1.0.1]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.106...v1.0.0
[0.106]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.105...v0.106
[0.105]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.104...v0.105
[0.104]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.103...v0.104
[0.103]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.102...v0.103
[0.102]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.101...v0.102
[0.101]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.100...v0.101
[0.100]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.99...v0.100
[0.99]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.98...v0.99
[0.98]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.97...v0.98
[0.97]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.96...v0.97
[0.96]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.95...v0.96
[0.95]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.94...v0.95
[0.94]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.93...v0.94
[0.93]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.92...v0.93
[0.92]: https://github.com/Digital-Preservation-Finland/dpres-ipt/compare/v0.91...v0.92
