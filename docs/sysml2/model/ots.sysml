package OtsDependencies {
    private import SoftwareItemMetadata::*;

    doc /* Off-the-shelf (OTS) runtime dependencies shipped with the netstandard2.0 build of SpdxModel. */

    part def SystemTextJson {
        doc /* OTS: System.Text.Json, the JSON reader and writer (a package dependency of the netstandard2.0 build only). */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/system-text-json.md");
            verificationFiles = ("docs/verification/ots/system-text-json.md");
            requirementFiles = ("docs/reqstream/ots/system-text-json.yaml");
        }
    }

    part def BclHashCode {
        doc /* OTS: Microsoft.Bcl.HashCode, System.HashCode for the netstandard2.0 build (a package dependency of that build only). */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/bcl-hash-code.md");
            verificationFiles = ("docs/verification/ots/bcl-hash-code.md");
            requirementFiles = ("docs/reqstream/ots/bcl-hash-code.yaml");
        }
    }
}