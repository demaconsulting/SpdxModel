## VersionMark Verification

This document provides the verification evidence for the `VersionMark` OTS software item.
Requirements for this OTS item are defined in `docs/reqstream/ots/tools/versionmark.yaml`.

### Required Functionality

DemaConsulting.VersionMark captures the versions of the tools used in each CI job and publishes them as the
versions report of the Build Notes document.

### Verification Approach

The CI quality-checks, build, and build-docs jobs run `dotnet versionmark --validate --results ...`, which
exercises the built-in self-validation suite and records the results for ReqStream. The build-docs job then
publishes the captured versions, and FileAssert checks the compiled Build Notes document.

### Test Scenarios

#### VersionMark_CapturesVersions

**Scenario**: VersionMark self-validation captures the versions of sample tools.

**Expected**: Exits 0 and records the versions.

#### VersionMark_GeneratesMarkdownReport

**Scenario**: VersionMark self-validation publishes captured versions as markdown.

**Expected**: Exits 0 and writes the expected report.

### Requirements Coverage

- **`SpdxModel-OTS-VersionMark`**: VersionMark_CapturesVersions, VersionMark_GeneratesMarkdownReport
