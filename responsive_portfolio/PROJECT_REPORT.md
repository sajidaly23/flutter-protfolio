# PROJECT REPORT: Smart Resume & Portfolio Builder App

**Course Title:** Mobile Application Development (BBIT-SECTION-A, Semester 6th)  
**Institution:** Department of Computer Science, Karakoram International University (KIU)  
**Submission Date:** June 30, 2026  

---

## 1. Project Title & Abstract

### Project Title
**Smart Resume & Portfolio Builder App**

### Abstract
In the modern professional landscape, developers and students require a responsive, easily accessible digital portfolio and an automated method to generate professional resumes. The **Smart Resume & Portfolio Builder App** is a cross-platform mobile and web application built using Flutter. It functions as a dynamic, interactive digital portfolio showcasing personal details, work experience, projects, and animated technical skill meters. Additionally, it integrates an interactive resume builder form that caches data locally using `shared_preferences` and compiles it into a professional, double-column PDF resume in real time. The PDF can be directly previewed, printed, or downloaded from the app. By eliminating manual formatting and providing a beautiful, responsive user interface, the application bridges the gap between portfolio presentation and formal resume submissions.

---

## 2. Problem Statement & Objectives

### Problem Statement
Creating and updating professional resumes and portfolios is often a tedious process. Traditional word processors require manual spacing alignment, page formatting, and design adjustments that can easily break when new information is added. Furthermore, developers need a dual solution: a visually engaging digital dashboard to show recruiters on-the-go, and a standard, structured PDF resume to submit for formal job openings. A solution is needed that provides a responsive digital presentation alongside real-time, automated document compilation.

### Objectives
1. **Responsive UI/UX**: Develop an adaptive interface that works seamlessly on mobile devices (portrait) and desktop browsers/desktop windows (wide screens) with light and dark theme toggling.
2. **Interactive Form Input**: Design a multi-tab dynamic editor allowing users to add, update, and delete skills, education history, work experience, and projects.
3. **Data Persistence**: Store resume data locally so that user edits are persisted between app launches.
4. **Automated PDF Compilation**: Implement an on-device PDF generation engine that maps user input into a beautifully structured, double-column academic resume format.
5. **Print & Export Capabilities**: Provide a built-in interactive previewer allowing the user to print or download the PDF resume instantly.

---

## 3. System Design & Architecture

### System Architecture
The application follows a modular, lightweight MVC (Model-View-Controller) architecture layout to separate representation from business logic:
* **Model**: Holds the structured Dart objects (`ResumeData`, `PersonalDetails`, `Education`, `Experience`, `Project`, `Skill`) and their JSON serialization.
* **View (Screens)**: Renders the UI (`HomeScreen`, `EditResumeScreen`, `PdfPreviewScreen`).
* **Controller/Service**: Manages core business logic and side effects (`StorageService` for local caching, `PdfService` for document layout compilation).

```mermaid
graph TD
    A[App Startup] --> B[StorageService: Load Cached JSON]
    B --> C[ResumeData Model Created]
    C --> D[HomeScreen UI Displays Portfolio]
    D -->|Toggle Theme| E[Main Theme state change]
    D -->|Click Edit| F[EditResumeScreen Form Editor]
    F -->|Edit & Save| G[StorageService: Write JSON]
    G --> C
    D -->|Click Export PDF| H[PdfPreviewScreen]
    H -->|Compiles| I[PdfService Layout Engine]
    I --> J[PdfPreview Widget Rendered]
    J -->|Action| K[Print / Download PDF Document]
```

---

## 4. Tools & Technologies Used

* **Framework**: **Flutter SDK** (Version 3.3.0+) for high-performance, single-codebase cross-platform rendering.
* **Language**: **Dart** for object-oriented, asynchronous application code.
* **Local Caching**: **`shared_preferences`** package to read/write JSON serialized strings onto the local file system.
* **PDF Compilation**: **`pdf`** package for programmatic document construction using canvas-like widgets.
* **PDF Previewing**: **`printing`** package for native printing and share overlays.
* **Typography**: **`google_fonts`** to render clean modern fonts (Outfit, Inter, Roboto Mono).
* **Development Environment**: VS Code / Android Studio, Dart DevTools, and Google Chrome for web debugging.

---

## 5. Implementation Details

### File Structure
```text
lib/
├── main.dart                      # App entry point, MaterialApp and Dark/Light theme state
├── models/
│   └── resume_data.dart           # Resume, Skill, Education, Project and Experience models
├── services/
│   ├── storage_service.dart       # SharedPreferences persistence layer
│   └── pdf_service.dart           # Programmatic PDF layout and compiling engine
└── screens/
    ├── home_screen.dart           # Adaptive dashboard (Mobile view & Desktop sidebar view)
    ├── edit_resume_screen.dart    # Form editors with dynamic lists (add/remove)
    └── pdf_preview_screen.dart    # PdfPreview component wrapper
```

### Key Code Snippets

#### 1. Real-time PDF Layout Builder (`pdf_service.dart`)
This function maps data from the `ResumeData` object into a double-column PDF document using the `pdf/widgets.dart` framework:
```dart
static Future<Uint8List> generateResumePdf(PdfPageFormat format, ResumeData data) async {
  final pdf = pw.Document();
  final primaryColor = PdfColor.fromHex('#006D77');
  
  pdf.addPage(
    pw.Page(
      pageFormat: format,
      margin: const pw.EdgeInsets.all(32),
      build: (pw.Context context) {
        return pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            // Left Column (Skills and Contact)
            pw.Expanded(
              flex: 3,
              child: pw.Column(
                children: [
                  pw.Text(data.personalDetails.name, style: titleStyle),
                  // Render skills with custom skill levels...
                ]
              ),
            ),
            pw.VerticalDivider(width: 24),
            // Right Column (About, Experience, Education)
            pw.Expanded(
              flex: 6,
              child: pw.Column(
                children: [
                  pw.Text('WORK EXPERIENCE', style: sectionHeaderStyle),
                  // Map experience lists...
                ]
              ),
            )
          ]
        );
      }
    )
  );
  return pdf.save();
}
```

#### 2. Local Storage Persistence (`storage_service.dart`)
Reads and writes the data to the disk in JSON format:
```dart
static Future<void> saveResumeData(ResumeData data) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final String jsonString = jsonEncode(data.toJson());
  await prefs.setString(_keyResumeData, jsonString);
}
```

---

## 6. Testing & Results

The system was evaluated under multiple environments (Web Browser, Windows Desktop, Mobile Emulator) using the following testing protocols:

1. **Responsiveness Test**: Tested by resizing the Google Chrome window. The app successfully transitioned from a sidebar layout (width > 800px) to a single-column layout (width <= 800px) without overflow exceptions.
2. **Form Validation Test**: Invalid fields (e.g. empty Name/Email) triggered standard error indicators under the text boxes, preventing submission until corrected.
3. **Data Persistence Test**: App was fully closed, background processes terminated, and restarted. The edited fields correctly loaded from the cache and updated the dashboard.
4. **PDF Live Sync Test**: Editing a project title immediately reflected inside the `PdfPreviewScreen` upon clicking the PDF button, showing successful real-time rendering.

---

## 7. Conclusion & Future Work

### Conclusion
The **Smart Resume & Portfolio Builder App** delivers a highly responsive, modern cross-platform application that successfully implements UI/UX styling, local storage, dynamic form controls, and live document generation. By combining a personal portfolio site with a structured PDF resume generator, it meets all criteria outlined for the Mobile Application Development semester project.

### Future Work
* **Cloud Database Synchronization**: Integrate Supabase or Firebase Firestore to allow users to access and edit their portfolios from multiple devices.
* **Multiple PDF Templates**: Create options for different resume layouts (creative, minimalist, academic, ATS-friendly).
* **Analytics Integration**: Add a tracker page to record how many visitors look at the online web portfolio or download the resume.
