## Microsoft.Bcl.HashCode Verification

This document provides the verification evidence for the `Microsoft.Bcl.HashCode` OTS software item.
Requirements for this OTS item are defined in `docs/reqstream/ots/bcl-hash-code.yaml`.

### Required Functionality

Microsoft.Bcl.HashCode provides `HashCode.Combine` on `netstandard2.0`, returning equal hash codes for equal
inputs so that the `Same` comparers are consistent with their equality checks.

### Verification Approach

Microsoft.Bcl.HashCode is verified by the comparer tests, which assert that matching elements get the same
hash code. The `net481` test target (Windows only) consumes the `netstandard2.0` build, the one that depends
on the package, and the CI build job includes a Windows runner, so every CI build exercises the package. On
`net10.0` and `net11.0` the same tests exercise the .NET copy of the type.

### Test Scenarios

#### SpdxAnnotation_SameComparer_ComparesCorrectly

**Scenario**: Two matching annotations are compared and hashed with `SpdxAnnotation.Same`.

**Expected**: They compare equal and have the same hash code.

#### SpdxChecksum_SameComparer_SameOrDifferentValues_ReturnsCorrectEquality

**Scenario**: Matching checksums are compared and hashed with `SpdxChecksum.Same`.

**Expected**: They compare equal and have the same hash code.

#### SpdxExternalReference_SameComparer_EqualAndUnequalInstances_ComparesCorrectly

**Scenario**: Matching external references are compared and hashed with `SpdxExternalReference.Same`.

**Expected**: They compare equal and have the same hash code.

#### SpdxPackage_SameComparer_ComparesCorrectly

**Scenario**: Matching packages are compared and hashed with `SpdxPackage.Same`.

**Expected**: They compare equal and have the same hash code.

#### SpdxRelationship_SameComparer_MatchingRelationships_ReturnsSameHashCode

**Scenario**: Matching relationships are hashed with `SpdxRelationship.Same`.

**Expected**: The hash codes are equal.

#### SpdxRelationship_SameElementsComparer_MatchingElements_ReturnsSameHashCode

**Scenario**: Relationships with matching elements are hashed with `SpdxRelationship.SameElements`.

**Expected**: The hash codes are equal.

#### SpdxSnippet_SameComparer_SameFileAndByteRange_ReturnsEqual

**Scenario**: Matching snippets are compared and hashed with `SpdxSnippet.Same`.

**Expected**: They compare equal and have the same hash code.

### Requirements Coverage

- **`SpdxModel-OTS-BclHashCode`**: SpdxAnnotation_SameComparer_ComparesCorrectly,
  SpdxChecksum_SameComparer_SameOrDifferentValues_ReturnsCorrectEquality,
  SpdxExternalReference_SameComparer_EqualAndUnequalInstances_ComparesCorrectly,
  SpdxPackage_SameComparer_ComparesCorrectly,
  SpdxRelationship_SameComparer_MatchingRelationships_ReturnsSameHashCode,
  SpdxRelationship_SameElementsComparer_MatchingElements_ReturnsSameHashCode,
  SpdxSnippet_SameComparer_SameFileAndByteRange_ReturnsEqual
