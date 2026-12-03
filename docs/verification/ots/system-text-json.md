## System.Text.Json Verification

This document provides the verification evidence for the `System.Text.Json` OTS software item.
Requirements for this OTS item are defined in `docs/reqstream/ots/system-text-json.yaml`.

### Required Functionality

System.Text.Json parses SPDX JSON text into a `JsonNode` tree, reports malformed JSON as a `JsonException`,
and writes a `JsonObject` tree as indented JSON text.

### Verification Approach

System.Text.Json is verified by the library tests that read and write SPDX JSON through it. The tests run on
`net481`, `net10.0`, and `net11.0` on Windows and on `net10.0` and `net11.0` on Linux and macOS. The `net481`
target consumes the `netstandard2.0` build of the library, the one that depends on the package, and the CI
build job includes a Windows runner, so every CI build exercises the package.

### Test Scenarios

#### Spdx2JsonDeserializer_Deserialize_ValidSpdx22Json_ReturnsExpectedDocument

**Scenario**: The SPDX 2.2 example document is parsed and mapped to the model.

**Expected**: The document and all its elements are read correctly.

#### Spdx2JsonDeserializer_Deserialize_ValidSpdx23Json_ReturnsExpectedDocument

**Scenario**: The SPDX 2.3 example document is parsed and mapped to the model.

**Expected**: The document and all its elements are read correctly.

#### Spdx2JsonDeserializer_Deserialize_MalformedJson_ThrowsJsonException

**Scenario**: Malformed JSON text is deserialized.

**Expected**: A `JsonException` is thrown.

#### Spdx2JsonSerializer_Serialize_ValidInput_CorrectResults

**Scenario**: A document is serialized to JSON text.

**Expected**: The text is indented JSON with the expected fields.

#### SpdxModelIO_ReadWriteSpdxJson_Spdx22Document_RoundTripProducesValidDocument

**Scenario**: The SPDX 2.2 example is read, written, and read again.

**Expected**: The round-trip produces an equivalent, valid document.

#### SpdxModelIO_ReadWriteSpdxJson_Spdx23Document_RoundTripProducesValidDocument

**Scenario**: The SPDX 2.3 example is read, written, and read again.

**Expected**: The round-trip produces an equivalent, valid document.

### Requirements Coverage

- **`SpdxModel-OTS-SystemTextJson-Parse`**:
  Spdx2JsonDeserializer_Deserialize_ValidSpdx22Json_ReturnsExpectedDocument,
  Spdx2JsonDeserializer_Deserialize_ValidSpdx23Json_ReturnsExpectedDocument,
  Spdx2JsonDeserializer_Deserialize_MalformedJson_ThrowsJsonException
- **`SpdxModel-OTS-SystemTextJson-Write`**: Spdx2JsonSerializer_Serialize_ValidInput_CorrectResults,
  SpdxModelIO_ReadWriteSpdxJson_Spdx22Document_RoundTripProducesValidDocument,
  SpdxModelIO_ReadWriteSpdxJson_Spdx23Document_RoundTripProducesValidDocument
