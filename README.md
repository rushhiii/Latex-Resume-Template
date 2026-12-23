# LaTeX Resume Templates

[![Compiles with pdfLaTeX](https://img.shields.io/badge/compiles_with-pdfLaTeX-1f3a5f?logo=latex&logoColor=white)](#on-your-computer)
[![Opens in Overleaf](https://img.shields.io/badge/opens_in-Overleaf-47A141?logo=overleaf&logoColor=white)](#on-overleaf-no-install)
[![Three one-page templates](https://img.shields.io/badge/templates-3,_one_page_each-1f3a5f)](templates)
[![MIT licence](https://img.shields.io/github/license/rushhiii/Latex-Resume-Template?color=1f3a5f)](LICENSE)

Three one-page LaTeX resume templates for software and CS roles. They're all single-column, pass ATS parsing, and compile with pdfLaTeX, so they work on Overleaf's free plan with no setup.

| Classic | Compact | Modern |
| :---: | :---: | :---: |
| <img src="previews/classic.png" width="260" alt="Classic template preview"> | <img src="previews/compact.png" width="260" alt="Compact template preview"> | <img src="previews/modern.png" width="260" alt="Modern template preview"> |
| [Open in Overleaf][ol-classic] | [Open in Overleaf][ol-compact] | [Open in Overleaf][ol-modern] |
| [`resume.tex`](templates/classic/resume.tex) | [`resume.tex`](templates/compact/resume.tex) | [`resume.tex`](templates/modern/resume.tex) |

- **Classic**: the well-known Jake's Resume layout, cleaned up. It has a centred name and small-caps section rules.
- **Compact**: a denser version of Classic, with bold section titles, skills and coursework up front, and tighter margins. Use it when you have a lot to fit.
- **Modern**: the XCharter typeface, a left-aligned header, one accent colour on the section labels, and muted dates. It has an optional two-line profile.

The example content is fictional. Each bullet shows a pattern worth copying: an action verb, what you built, and a number that shows the result.

For one in real use, see [my own resume](resume/resume.pdf), which has the same Jake's Resume base as Classic ([source](resume/resume.tex)).

## Use it

### On Overleaf (no install)

Click **Open in Overleaf** above. A new project opens with the template as `resume.tex`. Edit it and press Recompile.

### On your computer

Install [TeX Live](https://tug.org/texlive/) (Linux, Windows) or [MacTeX](https://tug.org/mactex/), or [MiKTeX](https://miktex.org/) (Windows). Then:

```sh
git clone https://github.com/rushhiii/Latex-Resume-Template.git
cd Latex-Resume-Template/templates/modern
latexmk -pdf resume.tex
```

To build all three and refresh the preview images, run `sh scripts/build.sh` from the repo root.

In VS Code, the [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop) extension builds the PDF every time you save.

## Customise

| To change | Do this |
| --- | --- |
| Paper size | Replace `letterpaper` with `a4paper` in `\documentclass` and in `\geometry`. |
| Margins | Edit the `\usepackage[...]{geometry}` line. |
| Font | Classic and Compact list alternative fonts under `FONT OPTIONS`. Uncomment one. |
| Accent colour (Modern) | Change `accent` under `COLOURS`. Set it to `1C1A17` for an all-black page. |
| PDF title and author | Edit `\hypersetup`. Applicant tracking systems and PDF viewers read these fields. |
| Two roles at one company | Use `\resumeSubSubheading` under the first `\resumeSubheading`. Classic has a commented example. |

### Commands

All three templates share these command names, so you can move your content from one to another:

```latex
\resumeSubheading{Role}{Dates}{Company}{Location}   % each file notes the order above the definition
\resumeItemListStart
  \resumeItem{Cut build time from 22 to 8 minutes by caching dependencies}
\resumeItemListEnd
```

`\resumeProjectHeading` takes two arguments in Classic and Compact (`{Name | stack}{dates or link}`). In Modern it takes four (`{Name}{Stack}{Link text}{URL}`).

## ATS notes

Each template uses `glyphtounicode` and `\pdfgentounicode=1`, so the text in the PDF copies out as real characters and not as glyph codes. Layouts are single-column with no text inside images, and the contact links in each header show their full address. To check yours, open the PDF, select all, paste the text into a plain editor, and make sure it reads in order.

## Continuous build

[`.github/workflows/build.yml`](.github/workflows/build.yml) compiles every template on each push and fails if any resume runs past one page. The PDFs are attached to the workflow run as an artifact. If you fork this repo to keep your own resume, the same check runs on your copy.

## More templates

- [Jake's Resume](https://www.overleaf.com/latex/templates/jakes-resume/syzfjbzwjncs): the original that Classic and Compact are based on
- [Jake's Resume (anonymous)](https://www.overleaf.com/latex/templates/jakes-resume-anonymous/cstpnrbkhndn)
- [harshibar's Resume](https://www.overleaf.com/latex/templates/harshibars-resume/sbcyynmtpnyd): a simpler one-page take on Jake's
- [Brutal Resume](https://www.overleaf.com/latex/templates/brutal-resume/bksyyybqbhsy): extremely slim
- [Sidney Hann's Resume](https://www.overleaf.com/articles/sidney-hanns-resume/wzmvhxpyskxv)
- [Software Engineer Professional](https://www.overleaf.com/latex/templates/resume-professional-template-software-engineer/ttwtyxskrcsz)
- [Matty's Resume](https://www.overleaf.com/latex/templates/mattys-resume/hsfvwkkqxyfy): Jake's alternative for students
- [First-year CS Resume](https://www.overleaf.com/latex/templates/first-year-resume-template-for-cs/sdmvdsgzxpwy): for little or no experience, based on ModernCV
- [All resume templates on Overleaf](https://www.overleaf.com/latex/templates?q=resume)

## Contributing

Fixes and new templates are welcome: see [CONTRIBUTING.md](.github/CONTRIBUTING.md).

## Credits and license

Classic and Compact are adapted from [Jake Gutierrez's resume](https://github.com/jakegut/resume), which is based on [Sourabh Bajaj's](https://github.com/sb2nov/resume). Both are MIT licensed. This repository is [MIT](LICENSE) too.

[ol-classic]: https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fraw.githubusercontent.com%2Frushhiii%2FLatex-Resume-Template%2Fmain%2Ftemplates%2Fclassic%2Fresume.tex&engine=pdflatex
[ol-compact]: https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fraw.githubusercontent.com%2Frushhiii%2FLatex-Resume-Template%2Fmain%2Ftemplates%2Fcompact%2Fresume.tex&engine=pdflatex
[ol-modern]: https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fraw.githubusercontent.com%2Frushhiii%2FLatex-Resume-Template%2Fmain%2Ftemplates%2Fmodern%2Fresume.tex&engine=pdflatex
