# Contributing

Fixes to the three templates and new templates are both welcome. For anything larger than a fix, open an issue first so we can agree on it.

## Every template must

- compile with pdfLaTeX, so it works on Overleaf's free plan
- fit on one page
- stay single-column, with no text inside images, so applicant tracking systems can read it
- use fictional example content: no real names, emails or phone numbers
- share the command names in the [README](../README.md#commands), so content moves between templates

## Making a change

1. Fork the repository and create a branch.
2. Edit `templates/<name>/resume.tex`. A new template goes in its own folder there.
3. Run `sh scripts/build.sh` from the repo root. It compiles every template and refreshes the images in `previews/`.
4. Open the PDF, select all and paste the text into a plain editor. It should read in order.
5. Open a pull request with the updated preview image.

The [build workflow](workflows/build.yml) compiles every template on a pull request and fails if a resume runs past one page.

If a template is adapted from someone else's, name the original and its licence at the top of the `.tex` file and in the README's credits. The licence must allow it.

Contributions are released under the repository's [MIT licence](../LICENSE).
