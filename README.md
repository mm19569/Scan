# ScanGrade 50 — prototype v0.1

## Included
- `index.html`: PWA-style teacher app (assessment setup, camera/photo scan, answer review, scoring, CSV export).
- `answer-sheet.html`: printable A4 50-question answer sheet, A–D, with four registration markers.
- `manifest.webmanifest` and `sw.js`: installability and same-origin shell caching.

## Run
Serve this folder over HTTPS (or `http://localhost`) because camera access and service workers require a secure context. For example:
`python -m http.server 8000`
Then open `http://localhost:8000` on a computer. For iPhone use an HTTPS host, open the URL in Safari, and choose Share → Add to Home Screen.

## Important prototype limitations
- The first version is a controlled prototype, not a production-grade or validated grading system.
- OpenCV.js currently loads from the OpenCV public CDN; first load requires internet.
- Scanning expects the supplied answer sheet, all four corner markers visible, a flat page, and reasonably even lighting.
- Detected answers must be reviewed before saving. The bubble thresholds need testing against real printed sheets, printers, pens, phones, and camera angles.
- Student records are stored in browser localStorage on the current device only. There is no login, cloud sync, encryption, backup, roster import, or FERPA/COPPA review.
- The answer sheet includes handwritten name/ID fields; for now the teacher enters the student identifier in the app after each scan.
- This prototype does not read handwritten names or IDs, nor does it support multiple-choice questions with more than one correct answer.

## Next validation step
Print the answer sheet at 100% / actual size (do not fit to page), fill a few samples with pencil and pen, photograph them on an iPhone, and compare detections with the marks. Tune registration and bubble thresholds before classroom use.


## v0.3 Student Roster update
- Added a reusable Student Roster section.
- Add students manually using Student ID, name, and class/section.
- Import/export roster CSV (`student_id,name,class`).
- During scanning, select a student from the roster instead of typing the name every time.
- Saved results now retain Student ID and class snapshots.
- Existing assessment and results in the same browser localStorage are preserved; the roster starts empty and must be imported or entered.
- Data remains local to the browser/device; this version does not sync rosters between devices.


## v0.4 First-release scope
- This first release is intentionally fixed at exactly 50 multiple-choice questions.
- Each question has four options: A, B, C, and D.
- The app is course-neutral and can be used for any subject that uses this answer format.
- The Student Roster, CSV import/export, scan review, grading, and result reporting remain included.
