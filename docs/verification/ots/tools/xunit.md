## xUnit Verification

This document provides the verification evidence for the `xUnit` OTS software item.
Requirements for this OTS item are defined in `docs/reqstream/ots/tools/xunit.yaml`.

### Required Functionality

xUnit v3 discovers and runs the test methods of `DemaConsulting.SpdxModel.Tests` and writes TRX results for
coverage reporting and requirements traceability.

### Verification Approach

xUnit is verified by the test run itself. The CI build job runs `dotnet test` on Windows, Linux, and macOS
and stores the TRX results. Representative tests that always run are named below; their passing results in
the TRX files show that xUnit discovered, ran, and reported them.

### Test Scenarios

#### Spdx2JsonDeserializer_Deserialize_ValidSpdx22Json_ReturnsExpectedDocument

**Scenario**: xUnit runs a test that deserializes the SPDX 2.2 example document.

**Expected**: The test is discovered, runs, and is reported as passed.

#### Spdx2JsonDeserializer_Deserialize_ValidSpdx23Json_ReturnsExpectedDocument

**Scenario**: xUnit runs a test that deserializes the SPDX 2.3 example document.

**Expected**: The test is discovered, runs, and is reported as passed.

#### Spdx2JsonSerializer_SerializeDocument_ValidInput_CorrectResults

**Scenario**: xUnit runs a test that serializes a document.

**Expected**: The test is discovered, runs, and is reported as passed.

### Requirements Coverage

- **`SpdxModel-OTS-xUnit`**: Spdx2JsonDeserializer_Deserialize_ValidSpdx22Json_ReturnsExpectedDocument,
  Spdx2JsonDeserializer_Deserialize_ValidSpdx23Json_ReturnsExpectedDocument,
  Spdx2JsonSerializer_SerializeDocument_ValidInput_CorrectResults
