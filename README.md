# Focusday — Freelance Project Workspace

[简体中文](README.zh-CN.md) | English

Focusday is an AI-assisted personal Flutter demo for organizing freelance projects. It is not a paid client project and does not contain company source code, customer data, or third-party visual assets. Review, run, personalize, and describe your own contribution accurately before presenting it in a portfolio.

## Features

- Overview dashboard with active projects, unfinished tasks, and approaching deadlines
- Create projects with client, budget/currency, and due date
- Search projects by project or client name; filter by active/completed status
- Project detail page with budget, deadline, completion progress, and status changes
- Per-project task checklist with live completion progress
- Import multiple local files into a project, see file names/sizes, and remove attachments
- Chinese / English language switch; preference and project data persist between launches
- In-app guided walkthrough and technical highlights for portfolio demos
- Material 3 interface with empty states and responsive layouts

## Run locally

Install Flutter. In this folder, generate Android/iOS platform wrappers once if they are not already present, then install dependencies and run tests:

```sh
flutter create --platforms=android,ios --project-name focusday_demo .
flutter pub get
flutter test
flutter run
```

File attachments are copied into the app's private documents directory on the device. They are not sent to a server or synced between devices. The demo currently has no account system, cloud upload, sharing, or remote backup. A real cloud-upload feature needs a chosen backend/storage provider, authentication, upload limits, and privacy/security rules. Removing a project also removes its copies from the app's attachment folder.

Project metadata and language preference are saved locally. Sample projects are included on first launch to make the demo easy to explore; after the first save, app data is kept on the device.

## Portfolio walkthrough

The Overview screen links to an in-app walkthrough covering the recommended demo flow, architecture, local persistence, attachment handling, localization, and widget tests. A timed 75–90 second recording plan is in [`docs/portfolio-demo-script.md`](docs/portfolio-demo-script.md). It is a script only; record and review the real app on the target device or simulator before uploading a video.

## Portfolio description draft

Use only after you have run and reviewed the app, and personalize the description to match what you actually did:

**Focusday — Freelance Project Workspace (Flutter)**

An AI-assisted personal demo built with Flutter and Dart. It demonstrates a project dashboard, budget and deadline tracking, project task checklists, local file attachments, persistent app data, and a Chinese/English language switch. This is a personal concept project, not paid client work. Attachments are stored locally and are not uploaded to a cloud service.
