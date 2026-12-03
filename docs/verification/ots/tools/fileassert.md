## FileAssert Verification

This document provides the verification evidence for the `FileAssert` OTS software item.
Requirements for this OTS item are defined in `docs/reqstream/ots/tools/fileassert.yaml`.

### Required Functionality

DemaConsulting.FileAssert validates the files produced by the build against the acceptance criteria of
`.fileassert.yaml`: the NuGet package, the SonarScanner report-task file, the rendered diagrams, and every
generated HTML and PDF document.

### Verification Approach

The CI build-docs job runs `dotnet fileassert --validate --results artifacts/fileassert-self-validation.trx`
after the documents are generated, which exercises the built-in self-validation suite and records the results
for ReqStream. The FileAssert checks of the other OTS items (Pandoc, WeasyPrint, SysML2Tools, ApiMark,
SonarScanner) also show that the tool runs and reports its results.

### Test Scenarios

#### FileAssert_VersionDisplay

**Scenario**: FileAssert self-validation requests the tool version.

**Expected**: Exits 0 and prints the version.

#### FileAssert_HelpDisplay

**Scenario**: FileAssert self-validation requests the usage help.

**Expected**: Exits 0 and prints the usage.

### Requirements Coverage

- **`SpdxModel-OTS-FileAssert`**: FileAssert_VersionDisplay, FileAssert_HelpDisplay
