# pain_

**A lightweight desktop drawing and image editing application inspired by Microsoft Paint.**

<p align="center">
  <strong>Simple Drawing. Creative Freedom.</strong>
</p>

## 1. Introduction

**pain_** is a lightweight 2D drawing and image editing application developed with Python.

The project aims to recreate the essential drawing experience of traditional desktop painting software such as Microsoft Paint, providing users with a simple and intuitive environment to create drawings, edit images, and experiment with digital graphics.

The application focuses on usability, performance, and extensibility, making it suitable for beginners and users who need a straightforward graphics editor.

## 2. Project Objectives

- Build a desktop drawing application with a clean and intuitive interface.
- Provide essential drawing and image editing tools.
- Support importing, editing, and exporting images.
- Implement undo and redo functionality.
- Develop a modular architecture for future expansion.
- Support both Linux and Windows environments.

## 3. Core Features

### Drawing Tools
- Pencil – Freehand drawing.
- Brush – Drawing with adjustable brush sizes.
- Eraser – Remove drawn content.
- Line – Draw straight lines.
- Color Picker – Select colors from the canvas.

### Shape Tools
- Rectangle.
- Circle and Ellipse.
- Polygon.
- Straight Line.

### Color Management
- Built-in color palette.
- Custom color selection.
- Adjustable foreground and background colors.
- Brush color and size customization.

### Text Tools
- Insert text into the canvas.
- Customize font size and color.
- Adjust text position.

### Image Editing
- Open existing images.
- Resize images.
- Rotate and flip images.
- Crop selected regions.
- Clear canvas.

### File Management
- Create a new canvas.
- Open image files.
- Save drawing projects.
- Export images as PNG, JPG, and BMP.

### Editing Controls
- Undo.
- Redo.
- Copy and paste.
- Zoom in and zoom out.

## 4. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Main programming language |
| PySide6 | Desktop GUI framework |
| QPainter | Drawing and rendering |
| QPixmap | Image and canvas management |
| Pillow | Image processing |
| Git | Version control |

## 5. Project Architecture

The project is designed with a modular structure to separate the user interface, drawing engine, tools, and image processing logic.

```text
pain_/
│
├── main.py
├── requirements.txt
├── README.md
├── LICENSE
│
├── src/
│   ├── app.py
│   │
│   ├── ui/
│   │   ├── main_window.py
│   │   ├── toolbar.py
│   │   ├── color_panel.py
│   │   └── canvas_view.py
│   │
│   ├── canvas/
│   │   ├── drawing_canvas.py
│   │   └── canvas_manager.py
│   │
│   ├── tools/
│   │   ├── pencil.py
│   │   ├── brush.py
│   │   ├── eraser.py
│   │   ├── shapes.py
│   │   └── color_picker.py
│   │
│   ├── image/
│   │   ├── image_loader.py
│   │   ├── image_saver.py
│   │   └── image_processor.py
│   │
│   └── core/
│       ├── history.py
│       └── settings.py
│
├── assets/
│   ├── icons/
│   └── resources/
│
└── tests/
    └── test_image_processing.py
```

## 6. Installation

### Requirements

- Python 3.11 or newer.
- pip.
- Git.

### Clone repository

```bash
git clone https://github.com/TuNGuyen-037/pain_.git
cd pain_
```

### Create virtual environment

Linux:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Windows PowerShell:

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
```

### Install dependencies

```bash
pip install -r requirements.txt
```

### Run application

```bash
python main.py
```

## 7. Development Roadmap

The project will be developed incrementally.

- [ ] Phase 1: Project initialization and GUI layout.
- [ ] Phase 2: Drawing canvas implementation.
- [ ] Phase 3: Basic drawing tools.
- [ ] Phase 4: Shape and color tools.
- [ ] Phase 5: Image import and export.
- [ ] Phase 6: Undo and redo system.
- [ ] Phase 7: Image editing functionality.
- [ ] Phase 8: UI/UX improvements and testing.
- [ ] Phase 9: Application packaging and release.

## 8. Future Improvements

Potential features for future versions:

- Layer management.
- Advanced brush styles.
- Gradient and fill tools.
- Image filters and effects.
- Keyboard shortcuts.
- Customizable workspace.
- AI-assisted image editing.

## 9. Platform Support

The application is intended to support:

- Ubuntu Linux.
- Windows 10 and Windows 11.

Cross-platform compatibility will be tested during development.

## 10. License

This project is intended to be open-source.

The license will be specified when the project reaches its initial release.

## 11. Acknowledgements

This project is inspired by the simplicity and accessibility of Microsoft Paint.

It is an independent implementation and is not affiliated with or endorsed by Microsoft.

---

**pain_ – A simple space to draw, create, and experiment.**
