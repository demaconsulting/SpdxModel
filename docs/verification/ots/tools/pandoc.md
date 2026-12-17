## Pandoc Verification

This document provides the verification evidence for the `Pandoc` OTS software item.
Requirements for this OTS item are defined in `docs/reqstream/ots/tools/pandoc.yaml`.

### Required Functionality

DemaConsulting.PandocTool converts the Markdown documents listed in each `definition.yaml` to HTML.

### Verification Approach

Pandoc has no self-validation, so it is verified by FileAssert checks on the HTML it produces in the CI
build-docs job. Each check asserts that the HTML file exists, is not trivially small, has a title element, and
contains the expected document content. These checks run before ReqStream consumes the results.

### Test Scenarios

#### Pandoc_BuildNotesHtml

**Scenario**: Pandoc converts the Build Notes document to HTML.

**Expected**: The HTML exists, has a title, and contains the expected content, including the SBOM section
("Dependency Report" and a shipped component).

#### Pandoc_CodeQualityHtml

**Scenario**: Pandoc converts the Code Quality document to HTML.

**Expected**: The HTML exists, has a title, and contains the expected content.

#### Pandoc_ReviewPlanHtml

**Scenario**: Pandoc converts the Code Review Plan to HTML.

**Expected**: The HTML exists, has a title, and contains the expected content.

#### Pandoc_ReviewReportHtml

**Scenario**: Pandoc converts the Code Review Report to HTML.

**Expected**: The HTML exists, has a title, and contains the expected content.

#### Pandoc_DesignHtml

**Scenario**: Pandoc converts the Design document to HTML.

**Expected**: The HTML exists, has a title, and contains the expected content.

#### Pandoc_UserGuideHtml

**Scenario**: Pandoc converts the User Guide to HTML.

**Expected**: The HTML exists, has a title, and contains the expected content.

### Requirements Coverage

- **`SpdxModel-OTS-Pandoc`**: Pandoc_BuildNotesHtml, Pandoc_CodeQualityHtml, Pandoc_ReviewPlanHtml,
  Pandoc_ReviewReportHtml, Pandoc_DesignHtml, Pandoc_UserGuideHtml
