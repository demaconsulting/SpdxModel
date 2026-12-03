## SarifMark Verification

This document provides the verification evidence for the `SarifMark` OTS software item.
Requirements for this OTS item are defined in `docs/reqstream/ots/tools/sarifmark.yaml`.

### Required Functionality

DemaConsulting.SarifMark reads the CodeQL SARIF results and writes the markdown CodeQL report of the Code
Quality document.

### Verification Approach

The CI build-docs job runs `dotnet sarifmark --validate --results artifacts/sarifmark-self-validation.trx`,
which exercises the built-in self-validation suite and records the results for ReqStream. The same job then
converts the real CodeQL results, and FileAssert checks the compiled Code Quality document.

### Test Scenarios

#### SarifMark_SarifReading

**Scenario**: SarifMark self-validation reads a sample SARIF file.

**Expected**: Exits 0 and reads the results correctly.

#### SarifMark_MarkdownReportGeneration

**Scenario**: SarifMark self-validation writes a markdown report from sample results.

**Expected**: Exits 0 and writes the expected report.

### Requirements Coverage

- **`SpdxModel-OTS-SarifMark`**: SarifMark_SarifReading, SarifMark_MarkdownReportGeneration
