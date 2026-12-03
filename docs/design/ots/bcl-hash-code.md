## Microsoft.Bcl.HashCode Integration Design

### Purpose

Microsoft.Bcl.HashCode supplies `System.HashCode` to the `netstandard2.0` build, which lacks the type, so the
equality comparers can compute well-distributed composite hash codes on every target.

### Features Used

- `HashCode.Combine`, used by the `Same` comparers of `SpdxAnnotation`, `SpdxChecksum`,
  `SpdxExternalReference`, `SpdxPackage`, `SpdxRelationship`, and `SpdxSnippet`.

### Integration Pattern

The project references the `Microsoft.Bcl.HashCode` package only for the `netstandard2.0` target, so the
package becomes a NuGet dependency of that build and is installed with the library. The `net10.0` and
`net11.0` builds use the type that ships with .NET and take no package dependency.
