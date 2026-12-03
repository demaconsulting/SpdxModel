package SpdxModel_SpdxSnippet {
    private import SoftwareItemMetadata::*;

    part def SpdxSnippet {
        doc /* Portion of a file whose licensing or provenance differs from the rest of the file. */

        metadata info : SoftwareInfo {
            sourceFiles = ("src/DemaConsulting.SpdxModel/SpdxSnippet.cs");
            testFiles = ("test/DemaConsulting.SpdxModel.Tests/SpdxSnippetTests.cs");
            designFiles = ("docs/design/spdx-model/spdx-snippet.md");
            verificationFiles = ("docs/verification/spdx-model/spdx-snippet.md");
            requirementFiles = ("docs/reqstream/spdx-model/spdx-snippet.yaml");
        }
    }

    // Its Same comparer computes hash codes with HashCode.Combine (Microsoft.Bcl.HashCode on netstandard2.0).
    dependency SpdxSnippet to OtsDependencies::BclHashCode;
}
