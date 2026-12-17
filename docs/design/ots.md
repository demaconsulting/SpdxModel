# OTS Integration Design

This chapter describes how SpdxModel integrates each Off-The-Shelf (OTS) item. OTS items are
third-party components that are not developed in-house. Each item has its own design document in
this chapter covering its purpose, the features used, and the integration pattern.

## Runtime OTS Items

Runtime OTS items ship with the library. Both are NuGet dependencies of the `netstandard2.0` build
only; the `net10.0` and `net11.0` builds use the copies in .NET. They are parts of the system in
`docs/sysml2/model/ots.sysml`, and each unit that uses one declares a dependency on it:

- System.Text.Json (*system-text-json.md*) — JSON reader and writer of the IO subsystem
- Microsoft.Bcl.HashCode (*bcl-hash-code.md*) — `HashCode.Combine` for the equality comparers

## OTS Tools

OTS tools build, test, document, and check the library but never ship. They are parts of the
`Toolchain` in `docs/sysml2/model/tools.sysml`, and their design documents are in `ots/tools/`:

![OTS Tools](ToolchainView.svg)

- ApiMark (*apimark.md*) — API documentation generator packed into the NuGet package
- BuildMark (*buildmark.md*) — build-notes documentation tool
- CanvasNet (*canvasnet.md*) — diagram and image rendering tool
- FileAssert (*fileassert.md*) — generated-file assertion tool
- LintMark (*lintmark.md*) — Markdown lint and auto-fix tool
- Pandoc (*pandoc.md*) — Markdown-to-HTML conversion tool
- ReqStream (*reqstream.md*) — requirements traceability tool
- ReviewMark (*reviewmark.md*) — file review enforcement tool
- SarifMark (*sarifmark.md*) — SARIF report conversion tool
- SbomMark (*sbommark.md*) — package SBOM generation, verification, and reporting tool
- SonarMark (*sonarmark.md*) — SonarCloud quality report tool
- SonarScanner (*sonarscanner.md*) — SonarCloud static analysis scanner
- SysML2Tools (*sysml2tools.md*) — architecture model validation and diagram rendering tool
- TextLint (*textlint.md*) — spell-checking tool
- VersionMark (*versionmark.md*) — tool-version documentation tool
- WeasyPrint (*weasyprint.md*) — HTML-to-PDF conversion tool
- xUnit (*xunit.md*) — unit-testing framework
- YamlLint (*yamllint.md*) — YAML lint and auto-fix tool
