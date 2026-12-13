# WPA Integrity Guardian Workbench R01 · 1.0.0-rc1
Status: isolated local desktop candidate, not a deployed public or authenticated reviewer portal. Engine R02 remains unchanged. No paid services, web server, uploads, public collection endpoints or background schedule.

## Launch
Install Python 3.12+ with Tk support (standard Windows Python distribution with Tcl/Tk selected, or an appropriate Tk package on your own OS). From a local copy of the candidate branch run:

    python scripts/wpa_integrity_workbench.py

1. Create a private local folder outside Git, public directories and cloud-sync folders. Put the UTF-8 TXT manuscript and permitted source snapshots in that folder with simple Latin filenames, e.g. manuscript.txt and source-01.txt. Keep original document version and extraction mapping separately.
2. Select the folder and manuscript. Confirm the folder is private. Add cited DOI records with title, year, optional first author and individual public-DOI attestation. Add source snapshots with verified source link, locator, rights evidence and both rights/identity attestations.
3. The network option is OFF by default. If enabled, the user confirms how many individually approved public DOIs can be sent to Crossref/DataCite. Only DOI identifiers leave the device via the existing R02 engine.
4. Start the review. The UI builds a hash-bound JSON request and runs the actual R02 engine as a separate local process without a shell. Review can be cancelled; a 420-second total workbench limit applies. Failed/cancelled runs do not become accepted reports. Inspect any residual private request/partial output before retaining or deleting it.
5. Read the detailed JSON evidence in the UI. Request and document hashes must match the launched review. Open a saved local report when handing off to a reviewer; imported reports are explicitly unverified and unsigned.
6. Enter the reviewer's name, conflict declaration, source/attribution/context assessment, author response if available, and recommendation. Save a separate unsigned reviewer draft bound to the exact displayed report SHA-256 and manuscript SHA-256. Changed reports must be reopened. No editor approval or publication authority is created.

Output files are uniquely named JSON files in the chosen private folder. No overwrite, auto-upload or repository write. Local confidentiality still depends on user folder permissions, device security and backups. Windows ACLs and sync folders are not automatically verified. Reviewer identity and independence are self-declared, not authenticated. External source text is supplied and rights-confirmed by a human; the system does not download it. Exact 12-token window comparison is bounded; no semantic, translated or corpus-wide plagiarism clearance. UI is Macedonian; machine status codes and some errors remain English in this RC. TXT only, not direct DOCX/PDF import.

## Acceptance
Existing 21 R02 deterministic tests, two public API probes and CodeQL must stay intact. New tests verify the private folder boundary, source-rights gate, byte hashes, input validation, unsigned reviewer draft, tamper detection and a real Tk window executing the local R02 subprocess against synthetic Macedonian data. Xvfb is a Linux fixture for real Tk, not proof of Windows/Mac installation or an independent human reviewer decision.
No real confidential document is used in CI. No new network access from the desktop test.
Human Gate HOLD until CI and authorised local user acceptance. Rollback by closing the draft PR or reverting the authorised merge.
