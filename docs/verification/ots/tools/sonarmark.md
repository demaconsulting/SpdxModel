## SonarMark Verification

This document provides the verification evidence for the `SonarMark` OTS software item.
Requirements for this OTS item are defined in `docs/reqstream/ots/tools/sonarmark.yaml`.

### Required Functionality

DemaConsulting.SonarMark retrieves the SonarCloud quality gate, issues, and hotspots and writes the markdown
SonarCloud report of the Code Quality document.

### Verification Approach

The CI build-docs job runs `dotnet sonarmark --validate --results artifacts/sonarmark-self-validation.trx`,
which exercises the built-in self-validation suite against mock data and records the results for ReqStream.
The same job then generates the real report, and FileAssert checks the compiled Code Quality document.

### Test Scenarios

#### SonarMark_QualityGateRetrieval

**Scenario**: SonarMark self-validation retrieves a mock quality-gate status.

**Expected**: Exits 0 and reads the status correctly.

#### SonarMark_IssuesRetrieval

**Scenario**: SonarMark self-validation retrieves mock issues.

**Expected**: Exits 0 and reads the issues correctly.

#### SonarMark_HotSpotsRetrieval

**Scenario**: SonarMark self-validation retrieves mock security hotspots.

**Expected**: Exits 0 and reads the hotspots correctly.

#### SonarMark_MarkdownReportGeneration

**Scenario**: SonarMark self-validation writes a markdown report from mock data.

**Expected**: Exits 0 and writes the expected report.

### Requirements Coverage

- **`SpdxModel-OTS-SonarMark`**: SonarMark_QualityGateRetrieval, SonarMark_IssuesRetrieval,
  SonarMark_HotSpotsRetrieval, SonarMark_MarkdownReportGeneration
