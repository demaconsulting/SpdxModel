## ReviewMark Verification

This document provides the verification evidence for the `ReviewMark` OTS software item.
Requirements for this OTS item are defined in `docs/reqstream/ots/tools/reviewmark.yaml`.

### Required Functionality

DemaConsulting.ReviewMark reads `.reviewmark.yaml` and the review evidence store and writes the review plan
and review report.

### Verification Approach

The CI build-docs job runs `dotnet reviewmark --validate --results artifacts/reviewmark-self-validation.trx`,
which exercises the built-in self-validation suite and records the results for ReqStream. The same job then
generates the plan and report, which FileAssert checks after Pandoc and WeasyPrint compile them.

### Test Scenarios

#### ReviewMark_ReviewPlanGeneration

**Scenario**: ReviewMark self-validation generates a review plan from a sample configuration.

**Expected**: Exits 0 and writes the expected plan.

#### ReviewMark_ReviewReportGeneration

**Scenario**: ReviewMark self-validation generates a review report from sample evidence.

**Expected**: Exits 0 and writes the expected report.

### Requirements Coverage

- **`SpdxModel-OTS-ReviewMark`**: ReviewMark_ReviewPlanGeneration, ReviewMark_ReviewReportGeneration
