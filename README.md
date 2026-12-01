# Personal academic website (Quarto)

| File | What it is |
|---|---|
| `_quarto.yml` | Site title, navbar, theme, footer |
| `index.qmd` | Home / About page (photo, bio, links) |
| `research.qmd` | Publications, manuscripts, software |
| `talks.qmd` | Talks and posters |
| `teaching.qmd` | Teaching and service |
| `images/` | Profile photo |

Search for `TODO` to find what is still missing (photo, Google Scholar link).

## Preview locally

    quarto preview

## Publish to GitHub Pages (free)

1. On GitHub, create a public repo named `xiaoshiziguoer.github.io`.
2. Here:

        git init && git add . && git commit -m "Initial site"
        git branch -M main
        git remote add origin https://github.com/xiaoshiziguoer/xiaoshiziguoer.github.io.git
        git push -u origin main
        quarto publish gh-pages

3. On GitHub, go to Settings → Pages and set the source to the `gh-pages` branch.
   The site goes live at `https://xiaoshiziguoer.github.io`.

After you edit:

    git add . && git commit -m "Update" && git push
    quarto publish gh-pages
