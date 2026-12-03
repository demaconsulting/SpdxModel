# SpdxModel

![SpdxModel Structure](SpdxModelView.svg)

DemaConsulting.SpdxModel is a .NET library providing a complete implementation of the SPDX
(Software Package Data Exchange) data model. The library exposes an in-memory object model
representing all SPDX document elements, with serialization and transformation capabilities.

## Architecture

```mermaid
flowchart TD
    subgraph IO
        Spdx2JsonDeserializer
        Spdx2JsonSerializer
        SpdxConstants
    end
    subgraph Transform
        SpdxRelationships
    end
    SpdxDocument
    SpdxElement
    SpdxLicenseElement
    SpdxPackage
    SpdxFile
    SpdxSnippet
    SpdxRelationship
    SpdxAnnotation
    SpdxChecksum
    SpdxCreationInformation
    SpdxExternalDocumentReference
    SpdxExternalReference
    SpdxExtractedLicensingInfo
    SpdxPackageVerificationCode
    SpdxHelpers

    SpdxDocument --> SpdxElement
    SpdxLicenseElement --> SpdxElement
    SpdxPackage --> SpdxLicenseElement
    SpdxFile --> SpdxLicenseElement
    SpdxSnippet --> SpdxLicenseElement
    SpdxRelationship --> SpdxElement
    SpdxAnnotation --> SpdxElement

    Spdx2JsonDeserializer --> SpdxDocument
    Spdx2JsonDeserializer --> SpdxConstants
    Spdx2JsonSerializer --> SpdxDocument
    Spdx2JsonSerializer --> SpdxConstants
    SpdxRelationships --> SpdxDocument
    SpdxRelationships --> SpdxRelationship
    SpdxDocument --> SpdxPackage
    SpdxDocument --> SpdxFile
    SpdxDocument --> SpdxSnippet
    SpdxDocument --> SpdxRelationship
    SpdxDocument --> SpdxAnnotation
    SpdxDocument --> SpdxExternalDocumentReference
    SpdxDocument --> SpdxCreationInformation
    SpdxDocument --> SpdxExtractedLicensingInfo
    SpdxFile --> SpdxChecksum
    SpdxPackage --> SpdxChecksum
    SpdxPackage --> SpdxExternalReference
    SpdxPackage --> SpdxPackageVerificationCode
    SpdxExternalDocumentReference --> SpdxChecksum
    SpdxElement & SpdxLicenseElement & SpdxPackage & SpdxFile & SpdxSnippet --> SpdxHelpers
    SpdxRelationship & SpdxAnnotation & SpdxChecksum & SpdxCreationInformation --> SpdxHelpers
    SpdxExternalDocumentReference & SpdxExternalReference --> SpdxHelpers
    SpdxExtractedLicensingInfo & SpdxPackageVerificationCode --> SpdxHelpers
```

## External Interfaces

**SPDX JSON Input**: JSON file conforming to the SPDX 2.2 or 2.3 JSON schema.

- *Type*: File (JSON)
- *Role*: Consumer
- *Contract*: `Spdx2JsonDeserializer.Deserialize(string)` accepts raw JSON text and returns a
  populated `SpdxDocument`.
- *Constraints*: Input must be valid JSON; SPDX field validation is performed after
  deserialization via `SpdxDocument.Validate()`.

**SPDX JSON Output**: JSON file conforming to the SPDX 2.3 JSON schema.

- *Type*: File (JSON)
- *Role*: Provider
- *Contract*: `Spdx2JsonSerializer.Serialize(SpdxDocument)` returns a complete SPDX 2.3 JSON
  string.
- *Constraints*: Optional fields are omitted when empty or null; output always conforms to SPDX
  2.3 schema.

**In-Process .NET Public API**: Object model and transformation API consumed by .NET callers.

- *Type*: In-process .NET public API
- *Role*: Provider
- *Contract*: Exposes `SpdxDocument` and all data model classes, `Spdx2JsonDeserializer`,
  `Spdx2JsonSerializer`, and `SpdxRelationships` as public types.
- *Constraints*: Targets `netstandard2.0`, `net10.0`, and `net11.0`.

**Error Handling**:

- `Spdx2JsonDeserializer.Deserialize` throws `System.Text.Json.JsonException` when the input
  is fatally malformed JSON that cannot be parsed. Missing or unknown SPDX fields do not throw;
  they produce default or empty values in the resulting `SpdxDocument`.
- `SpdxDocument.Validate(List<string>)` never throws. It appends human-readable issue strings
  to the supplied list; an empty list after the call indicates a valid document.

## Dependencies

- **System.Text.Json**: used by the IO subsystem for JSON DOM parsing and serialization;
  available in-box on the `net10.0` and `net11.0` targets and via NuGet for .NET Standard 2.0.
- **Microsoft.Bcl.HashCode**: provides `HashCode.Combine` to the equality comparers of the data
  model on .NET Standard 2.0; the `net10.0` and `net11.0` targets use the in-box type.

Both are runtime OTS items (see the OTS Integration Design chapter). The tools that build, test,
and document the library are OTS tools of the Toolchain and are not dependencies of the system.

## Risk Control Measures

N/A - not a safety-classified software item.

## Data Flow

```mermaid
flowchart LR
    A[JSON File] --> B[Spdx2JsonDeserializer]
    B --> C[SpdxDocument]
    C --> D[Transform utilities]
    D --> C
    C --> E[Spdx2JsonSerializer]
    E --> F[JSON File]
```

1. Caller provides a JSON string to `Spdx2JsonDeserializer.Deserialize`.
2. The deserializer uses `System.Text.Json.Nodes` to parse the JSON DOM.
3. Per-element helpers populate a new `SpdxDocument` instance.
4. The caller inspects or modifies the `SpdxDocument` in memory, optionally using
   `SpdxRelationships` utilities.
5. `Spdx2JsonSerializer.Serialize` traverses the `SpdxDocument` and produces a JSON string.

## Design Constraints

- Targets `netstandard2.0`, `net10.0`, and `net11.0` simultaneously; the library builds and runs on
  Windows, Linux, and macOS. Consumers on older runtimes use the `netstandard2.0` build.
- Minimal runtime dependencies: relies on BCL/framework APIs where possible; compatibility NuGet
  packages used on older targets.
- Nullable reference types enabled: all public API members declare nullability explicitly.
- Data model classes use public mutable properties to allow flexible construction; deep-copy
  methods provide safe cloning.
- No static mutable state in data model classes; thread safety is the caller's responsibility.
