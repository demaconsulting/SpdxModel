## BuildMark Verification

This document provides the verification evidence for the `BuildMark` OTS software item.
Requirements for this OTS item are defined in `docs/reqstream/ots/tools/buildmark.yaml`.

### Required Functionality

DemaConsulting.BuildMark queries the GitHub API for the workflow run and renders it as the markdown
build-notes document included in the release artifacts.

### Verification Approach

The CI build-docs job runs `dotnet buildmark --validate --results artifacts/buildmark-self-validation.trx`,
which exercises the built-in self-validation suite and records the results for ReqStream. The same job then
generates `docs/build_notes/generated/build_notes.md`, which Pandoc and WeasyPrint compile into the Build
Notes document checked by FileAssert (`WeasyPrint_BuildNotesPdf`).

### Test Scenarios

#### BuildMark_MarkdownReportGeneration

**Scenario**: BuildMark self-validation generates a build-notes report from mock repository data.

**Expected**: Exits 0 and writes a non-empty markdown report.

### Requirements Coverage

- **`SpdxModel-OTS-BuildMark`**: BuildMark_MarkdownReportGeneration
