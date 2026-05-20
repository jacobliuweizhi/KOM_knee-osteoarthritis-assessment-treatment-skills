# Security and Privacy

KOM Skills is designed for research and clinical decision-support development. It should not contain identifiable patient data in a public repository.

## Do Not Commit

- patient names or identifiers
- dates of birth
- addresses, phone numbers, emails
- raw EMR exports
- DICOM metadata
- full-resolution clinical images unless fully de-identified and approved for sharing
- API keys or credentials
- proprietary full-text article content

## Clinical Safety Boundary

The skills do not provide autonomous medical diagnosis or treatment. All outputs should be reviewed by qualified clinicians before any clinical use.

## Vulnerability or Safety Issue

If a safety issue is found, record it using the self-evolution workflow and mark it as high priority. Do not silently patch clinical logic without logging the change.

