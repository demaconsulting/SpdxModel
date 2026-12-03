## ReqStream Verification

This document provides the verification evidence for the `ReqStream` OTS software item.
Requirements for this OTS item are defined in `docs/reqstream/ots/tools/reqstream.yaml`.

### Required Functionality

DemaConsulting.ReqStream reads `requirements.yaml` and the TRX test results, writes the requirements,
justifications, and trace matrix documents, and with `--enforce` fails the build when any requirement lacks
passing test evidence.

### Verification Approach

The CI build-docs job runs `dotnet reqstream --validate --results artifacts/reqstream-self-validation.trx`,
which exercises the built-in self-validation suite and records the results. The same job then runs ReqStream
with `--enforce` over all TRX evidence, so a passing pipeline also shows enforcement on the real requirements.

### Test Scenarios

#### ReqStream_EnforcementMode

**Scenario**: ReqStream self-validation runs enforcement over requirements with and without test evidence.

**Expected**: Passes when every requirement is satisfied and fails when one is not.

### Requirements Coverage

- **`SpdxModel-OTS-ReqStream`**: ReqStream_EnforcementMode
