# Peiyu He's academic website

Live at https://xiaoshiziguoer.github.io. Built on the [PRISM](https://github.com/xyjoey/PRISM)
template (MIT license, see `LICENSE`), with a few changes listed at the bottom.

## Where things are

Everything you normally edit is in `content/`:

| File | What it controls |
|---|---|
| `config.toml` | Name, title, institution, photo, email and other links, menu |
| `bio.md` | The "About" text on the home page |
| `about.toml` | Research interests in the sidebar; which sections the home page shows |
| `news.toml` | News items on the home page |
| `education.md` | Education section on the home page |
| `publications.bib` | Papers and manuscripts shown on the Research page (the comments at the top explain the fields) |
| `research.toml` | Title and section headings of the Research page |
| `talks.toml` | Talks page |
| `awards.toml` | Honors and awards page |
| `teaching.toml` | Teaching and service page |

Images go in `public/`. To use a photo, save it as `public/avatar.jpg` and set
`avatar = "/avatar.jpg"` in `content/config.toml`.

## Preview on this computer

    ./preview.sh

Then open http://localhost:3000. Edits to files in `content/` show up after a refresh.
Press Ctrl+C in the terminal to stop.

## Publish

    git add . && git commit -m "Update" && git push
    ./publish.sh

The first line saves your source files to GitHub. `./publish.sh` builds the site and puts
it online. Stop the preview before publishing.

## Notes

- The build tools need Node.js 22 or newer. The scripts use a private copy in `.tools/`
  (downloaded on first use), so nothing is installed system-wide.
- The earlier Quarto version of the site is kept under the git tag `quarto-site`.
- Changes made to the PRISM template for this site: papers page split into
  "Journal Articles" and "Manuscripts" with arXiv buttons, years such as "2026+", and
  a `note` shown after the venue; fonts no longer loaded from an outside server;
  "Last updated" in the footer is the build date; dependencies updated.
