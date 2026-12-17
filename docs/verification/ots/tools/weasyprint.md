## WeasyPrint Verification

This document provides the verification evidence for the `WeasyPrint` OTS software item.
Requirements for this OTS item are defined in `docs/reqstream/ots/tools/weasyprint.yaml`.

### Required Functionality

DemaConsulting.WeasyPrintTool renders the HTML documents produced by Pandoc to PDF/A.

### Verification Approach

WeasyPrint has no self-validation, so it is verified by FileAssert checks on the PDF files it produces in the
CI build-docs job. Each check asserts that the PDF exists, is not trivially small, has at least one page, and
contains the expected document text. These checks run before ReqStream consumes the results.

### Test Scenarios

#### WeasyPrint_BuildNotesPdf

**Scenario**: WeasyPrint renders the Build Notes HTML to PDF.

**Expected**: The PDF exists, has pages, and contains the expected text, including the SBOM section
("Dependency Report" and a shipped component).

#### WeasyPrint_CodeQualityPdf

**Scenario**: WeasyPrint renders the Code Quality HTML to PDF.

**Expected**: The PDF exists, has pages, and contains the expected text.

#### WeasyPrint_ReviewPlanPdf

**Scenario**: WeasyPrint renders the Code Review Plan HTML to PDF.

**Expected**: The PDF exists, has pages, and contains the expected text.

#### WeasyPrint_ReviewReportPdf

**Scenario**: WeasyPrint renders the Code Review Report HTML to PDF.

**Expected**: The PDF exists, has pages, and contains the expected text.

#### WeasyPrint_DesignPdf

**Scenario**: WeasyPrint renders the Design HTML to PDF.

**Expected**: The PDF exists, has pages, and contains the expected text.

#### WeasyPrint_UserGuidePdf

**Scenario**: WeasyPrint renders the User Guide HTML to PDF.

**Expected**: The PDF exists, has pages, and contains the expected text.

### Requirements Coverage

- **`SpdxModel-OTS-WeasyPrint`**: WeasyPrint_BuildNotesPdf, WeasyPrint_CodeQualityPdf,
  WeasyPrint_ReviewPlanPdf, WeasyPrint_ReviewReportPdf, WeasyPrint_DesignPdf, WeasyPrint_UserGuidePdf
