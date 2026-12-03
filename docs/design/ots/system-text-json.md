## System.Text.Json Integration Design

### Purpose

System.Text.Json is the JSON reader and writer of the IO subsystem. The library uses its document object
model rather than reflection-based serialization, so the SPDX field mapping stays explicit in the code.

### Features Used

- `JsonNode.Parse` and the `JsonNode`, `JsonObject`, and `JsonArray` types, used by `Spdx2JsonDeserializer`
  to read SPDX JSON; malformed input raises `JsonException`.
- `JsonObject`/`JsonArray` construction and `ToJsonString` with indented `JsonSerializerOptions`, used by
  `Spdx2JsonSerializer` to write SPDX JSON.

### Integration Pattern

The project references the `System.Text.Json` package only for the `netstandard2.0` target, so the package
becomes a NuGet dependency of that build and is installed with the library. The `net10.0` and `net11.0`
builds use the copy that ships with .NET and take no package dependency.
