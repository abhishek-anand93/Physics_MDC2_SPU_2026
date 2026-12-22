# Astronomy and Astrophysics — MDC Lecture Notes and Assignments

**Course:** BPHYS-MDC-201, *Astronomy and Astrophysics* (Semester II, Multidisciplinary Course)  
**Syllabus:** based on the syllabus provided by Sardar Patel University (SPU), Mandi  
**Academic sessions:** 2026–27, 2027–28, 2028–29

> **Important notice.** This is an independent, unofficial study resource. It is **not affiliated with, sponsored by, or endorsed by Sardar Patel University, Mandi**, or its Department of Physics. It has been prepared in accordance with the syllabus provided by SPU, Mandi, for BPHYS-MDC-201. The official syllabus remains the authoritative document for course structure, credits and assessment.

This folder contains a complete, compile-ready LaTeX book of lecture notes for the three units of the syllabus, plus three 30-mark formative assignments (one per unit) with marking schemes.

## What is included

```
MDC_2/
├── book/
│   ├── main.pdf                 Compiled lecture-notes book (119 pages)
│   ├── main.tex                 Master LaTeX file
│   ├── front/
│   │   ├── edition.tex          Disclaimer, AI/tool credits and suggested citation
│   │   └── preface.tex          Preface, course-at-a-glance and syllabus map
│   └── chapters/
│       ├── ch01.tex … ch12.tex  12 chapters (4 per unit)
│       ├── appA.tex             Astronomical constants and conversions
│       ├── appB.tex             Practical night-sky guide
│       └── references.tex       References and further resources
├── formative-assignments/
│   ├── unit1.pdf / unit1.tex    Formative Assignment 1 (Unit I, 30 marks)
│   ├── unit2.pdf / unit2.tex    Formative Assignment 2 (Unit II, 30 marks)
│   └── unit3.pdf / unit3.tex    Formative Assignment 3 (Unit III, 30 marks)
├── syllabus.pdf                 The original syllabus supplied by the University
├── Makefile                     One-command build (optional)
└── README.md
```

## The book

The book is written in the `book` document class and is divided into three parts, corresponding to Units I–III:

| Part | Unit | Chapters | Main topics |
|---|---|---|---|
| I | Unit I: The Sky and the Solar System | 1–4 | Celestial sphere and coordinates; Moon, eclipses, seasons, timekeeping and calendars; Sun, planets and Kepler's laws; small bodies and the nebular hypothesis |
| II | Unit II: Telescopes and the Lives of Stars | 5–8 | Light, electromagnetic spectrum and telescopes; multi-wavelength and space astronomy; magnitudes and parallax; stellar spectra, H–R diagram and nuclear fusion; stellar life cycles and compact remnants |
| III | Unit III: Galaxies and Cosmology | 9–12 | Milky Way and interstellar medium; galaxies, clusters and dark matter; expanding universe, Big Bang, CMB and dark energy; exoplanets, search for life and India's astronomy |

**Features of every chapter**

- Learning outcomes
- Conceptual explanations with schematic TikZ diagrams and tables
- Worked examples (solved)
- Practice problems (unsolved) after each major topic, with brief answers to selected problems at the end of the chapter
- Chapter summary, key terms and further reading

The book includes 13 original schematic diagrams, 52 worked examples, 53 practice sets and a complete set of references. All diagrams are drawn in LaTeX/TikZ; no external image files are required.

## Credits and disclaimer

The book contains an **“About This Edition”** page with the full disclaimer, production credits and a suggested citation. In brief:

- This is independent study material based on the syllabus provided by SPU, Mandi; it is not an official University publication.
- The edition was prepared with the assistance of DeepSeek's **`deepseek-flash`** model, accessed through **DeepSeek Harness 0.3.0-rc.4** (December 2026). The model build number was not exposed in the preparation session.
- Typesetting used pdfTeX from TeX Live 2023, LaTeX, TikZ/pgfplots, tcolorbox and other open-source packages. The exact versions and a suggested citation are recorded on the “About This Edition” page and in the reference list.

**Suggested citation.** *Astronomy and Astrophysics: Lecture Notes, Worked Examples, Practice Problems and Formative Assignments for BPHYS-MDC-201* (2026). Independent study resource based on the syllabus provided by Sardar Patel University, Mandi; prepared with DeepSeek's `deepseek-flash` model via DeepSeek Harness 0.3.0-rc.4. Not affiliated with, sponsored by, or endorsed by Sardar Patel University, Mandi.

## The formative assignments

There is one 30-mark assignment per unit:

- **Unit I:** Formative Assignment 1 — *The Sky and the Solar System*
- **Unit II:** Formative Assignment 2 — *Telescopes and the Lives of Stars*
- **Unit III:** Formative Assignment 3 — *Galaxies and Cosmology*

Each assignment has the same structure:

| Section | Type | Marks |
|---|---|---|
| A | Multiple choice (6 × 1) | 6 |
| B | Very short answers (4 × 2) | 8 |
| C | Short answers (3 × 3) | 9 |
| D | Long answer with internal choice (1 × 7) | 7 |
| **Total** | | **30** |

Each PDF includes a **Marking Scheme and Answer Key (Instructor Copy)** on a separate page after the question paper. The question paper occupies the first two pages; you can print those for students and retain the marking scheme pages for assessment.

Each assignment carries the independent-study disclaimer and an AI/tooling credit line in its header, plus a footer stating that it is not affiliated with SPU Mandi.

## How to compile

Requirements: a working TeX Live installation (or MiKTeX) with `pdflatex` and the standard packages `tcolorbox`, `tikz`, `pgfplots`, `titlesec`, `fancyhdr`, `enumitem`, `booktabs`, `tabularx`, `hyperref`, `lmodern` and `microtype`. `latexmk` is recommended but not essential.

### Book

```bash
cd book
latexmk -pdf main.tex
# or, without latexmk:
pdflatex main.tex
pdflatex main.tex
```

Two passes are needed so that the table of contents and cross-references are resolved.

### Assignments

```bash
cd formative-assignments
for f in unit1 unit2 unit3; do
  latexmk -pdf "$f.tex"
done
# or simply:
pdflatex unit1.tex
pdflatex unit2.tex
pdflatex unit3.tex
```

### Everything at once

From the top-level folder, if `make` is available:

```bash
make all
```

`make clean` removes auxiliary files while keeping the PDFs.

## Editing the sources

- The master file is `book/main.tex`; chapter content is in `book/chapters/`.
- The title page, chapter style, coloured boxes, headers and page layout are defined in the preamble of `book/main.tex`.
- To change a chapter, edit the corresponding `chXX.tex` and recompile.
- Each assignment is self-contained, so it can be copied and compiled by itself.
- The `syllabus.pdf` file is the original syllabus; `syllabus.txt` is a plain-text extraction for quick searching.

## Notes on use

- The notes are based on the syllabus provided by SPU, Mandi, for BPHYS-MDC-201, but the ordering has been reorganised into twelve chapters to improve clarity and flow. They are independent material and are not affiliated with or endorsed by the University.
- The course is conceptual; equations are used only where they make an idea precise, and every worked example is explained in words.
- Numerical values are approximate and may differ slightly between textbooks. Chapter 3 and Appendix A collect the values used most often.
- The question papers and marking schemes are suggestions; instructors are free to adapt the marks, questions and answer keys to their own assessment plan.
- The original syllabus is the authoritative document for course structure, credits and examination rules.
