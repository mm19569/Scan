# ScanGrade 50 v0.9 — Auto Continuous Phone Scanning

## Phone workflow
1. Open the same assessment and roster as the computer.
2. Open Batch Transfer.
3. Choose the first student in the class roster.
4. Tap **Start continuous scanning** once.
5. Open the camera and capture each student's answer sheet in roster order.
6. After each capture is added, the app automatically advances to the next student and displays their name and ID.
7. Continue until the app reports that all students have been processed.
8. Create the ZIP or use Send ZIP from phone (AirDrop on iPhone/Mac).

You can also choose a photo from the photo library; it advances the roster after the photo is added. The session does not perform optical recognition on the phone.

## Computer workflow
1. Open the same class assessment on the computer.
2. In Batch Transfer, select the ZIP from the phone.
3. Click Import ZIP and grade all sheets.
4. The computer performs optical mark recognition, matches student IDs, scores all valid sheets and reports failures.

## Controls and safeguards
- Start from any student in the selected class, useful when continuing partway through a roster.
- End session stops auto-advance but keeps the captured batch.
- Removing a queued image does not rewind the roster; start a new session at the desired student if you need to retake it.
- Keep phone and computer roster/assessment versions aligned.
- No cloud accounts or server are used. Data remains local to each browser.
- ZIP packaging requires JSZip CDN; image recognition on the computer requires OpenCV.js CDN on first load.
