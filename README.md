# Justin A. Brantley — Résumé

[**View or download the résumé (PDF)**](JustinBrantley_Resume.pdf)

[![Résumé — page 1](images/resume_preview-1.png)](JustinBrantley_Resume.pdf)
[![Résumé — page 2](images/resume_preview-2.png)](JustinBrantley_Resume.pdf)

The full academic CV is preserved in [academic-cv/](academic-cv/), including its [compiled PDF](academic-cv/JustinBrantley_Full_CV.pdf).

## Build the résumé

Requires XeLaTeX and `latexmk`. The fonts used by the résumé (Roboto and FontAwesome) are bundled in `fonts/`.

```sh
make          # builds into build/ and exports JustinBrantley_Resume.pdf
make preview  # refreshes the README page images from the exported PDF
make clean    # removes temporary build files; keeps the exported PDF and previews
```

`make preview` requires Poppler's `pdftoppm`. Run it after compiling changes so the README and PDF stay in sync.

On Overleaf, set the compiler to XeLaTeX and the main document to `resume.tex`.

## Layout

| Path | Purpose |
| --- | --- |
| `JustinBrantley_Resume.pdf` | Current compiled résumé; stable filename for sharing |
| `images/resume_preview-*.png` | Page previews displayed above |
| `resume.tex` | Entry point: header and section inputs |
| `resume.cls` | Single-column résumé class |
| `sections/` | Summary, experience, education, skills, and optional authored sections |
| `fonts/` | Bundled Roboto and FontAwesome fonts used by the résumé |
| `academic-cv/` | Self-contained legacy academic CV, sources, and authored résumé archive |
| `build/` | Ignored temporary compilation files |

To tailor for a role, edit `sections/summary.tex` and reorder or trim bullets in `sections/experience.tex` and rows in `sections/skills.tex`.

Build the legacy academic CV from inside `academic-cv/` with XeLaTeX/Biber.
