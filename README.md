# qte77.github.io

Account blog — live at [qte77.github.io](https://qte77.github.io).

Notes on AI agents, ML, evaluation, GitHub Actions, and lab automation —
accompanying the work at [github.com/qte77](https://github.com/qte77).

## Build

Jekyll, built by GitHub Pages from `master`. To preview locally (there is no
Gemfile; the `github-pages` gem brings the versions Pages uses):

```bash
gem install github-pages
jekyll serve --baseurl ""
```

`--baseurl ""` is needed because `_config.yml` sets it to `/`, which gives
`//assets/...` links locally. The site needs no environment variables or keys.

## Checks

CI lints the Markdown and checks every link on pull requests. Locally:

```bash
markdownlint-cli2 "README.md" "_posts/<your-post>.md"
lychee "**/*.md"
```

Fix or unlink a dead link rather than adding it to `lychee.toml`.

## Machine-readable files

[/developers/](https://qte77.github.io/developers/) lists them. Do not edit
`llms.txt` by hand: change `.github/templates/llms.txt.tpl`, and a workflow
opens a pull request with the new file.

## Theme

A custom theme — the EyeRest warm, zero-blue palette (light/dark), self-hosted
brand fonts (Inter + JetBrains Mono), and bespoke SEO/GEO. Originally
bootstrapped from [Reverie](https://github.com/amitmerchant1990/reverie) (MIT)
by [Amit Merchant](https://www.amitmerchant.com), since heavily diverged.
