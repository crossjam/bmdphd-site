# bmdphd-site

Source for [bmdphd.info](https://bmdphd.info), a [Quarto](https://quarto.org/) website
using the `cosmo` theme.

## Requirements

- [Quarto](https://quarto.org/docs/get-started/) on `PATH`
- [uv](https://docs.astral.sh/uv/)
- `rsync` and SSH access to the web host, for deploying

Run `uv sync` once to install the task runner.

## Tasks

Tasks live under `[tool.poe.tasks]` in `pyproject.toml`. List them with `uv run poe`;
the `Makefile` wraps the same tasks for `make`.

| Task | What it does |
| --- | --- |
| `check` | Verify the Quarto installation |
| `html` | Run `lint-md`, then render the site into `_site/` (`--MD format` runs `format-md` instead) |
| `clean` | Remove `_site/` (Quarto's `.quarto/` cache is kept) |
| `rebuild` | `clean`, then `html` |
| `serve` | Live-reloading preview (`--port N`) |
| `lint-md` | Check Markdown and `.qmd` formatting with both `lint-md-py` and `lint-md-rs` |
| `lint-md-py` | Check with flowmark (Python) |
| `lint-md-rs` | Check with flowmark-rs (Rust port) |
| `format-md` | Reformat in place with flowmark-rs (`--IMPL py` for flowmark, `--FILES "a.md b.qmd"` for specific files) |
| `rsync_upload` | `rebuild`, then rsync `_site/` to the web host |

The footer shows when the site was last published, to the hour.
`scripts/stamp_published.py` writes that note before every render; only `rsync_upload`
stamps the time, so local renders say "Local preview, not published".

`rsync_upload` options:

- `--DRY_RUN 1` shows what would change without writing to the host
- `--DELETE 1` removes files on the host that the site no longer has
- `--SSH_KEY path` uses a specific private key

```sh
uv run poe rsync_upload --DRY_RUN 1   # look first
uv run poe rsync_upload               # then deploy
make rsync_upload DRY_RUN=1           # same, via make
```
