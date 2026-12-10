# Profile README blueprint

Read this first before changing anything. This repo (`santoshkrsah/santoshkrsah`, branch `master`)
is the GitHub profile page: whatever is in `README.md` shows on https://github.com/santoshkrsah.

## Owner's working rules

- Talk to the owner in simple Hinglish.
- Show a preview (screenshot) first. **Push only after the owner says yes**, every time.
- Commits must show **only the owner** as author and committer. No co-author lines, no tool
  attribution in commits, files or descriptions (the tools listed in the Tech Stack panel are fine).
  ```
  git -c user.name="SANTOSH KUMAR SAH" -c user.email="104618650+santoshkrsah@users.noreply.github.com" commit -m "..."
  ```
- Before every push read the full `git diff` (the owner may have edited the file in between).
- Style wanted: attractive but professional, standard (not oversized) sizes, everything aligned.
- Only write facts the owner confirmed or that are visible in public repos.

## Files

| Path | What it is |
|---|---|
| `README.md` | The page itself (edited by hand) |
| `assets/*.svg` | Generated graphics. Do not edit by hand |
| `tools/build_assets.ps1` | Builds every file in `assets/` |
| `BLUEPRINT.md` | This file |

Rebuild graphics (Windows PowerShell, needs internet):

```
powershell -ExecutionPolicy Bypass -File tools\build_assets.ps1
```

## Page layout (top to bottom)

| Section | Made from | Size in README |
|---|---|---|
| Header banner | capsule-render.vercel.app | 100%, height=170 |
| Typing line | readme-typing-svg.demolab.com (`lines=` in the URL, `;` separates lines) | width=650 |
| 3 contact buttons | `portfolio.svg`, `linkedin.svg`, `email.svg` | width=190 |
| Section headings | `h-about`, `h-tech`, `h-projects`, `h-stats` | width=340 |
| About Me + test run animation | `test-run.svg`, floated right | width=300 |
| Tech Stack panel | `tech-stack.svg` | width=665 |
| 4 project cards (2 x 2) | `p-*.svg` | width=330 |
| Contribution graph | github-profile-summary-cards.vercel.app `profile-details` | width=99.4% |
| Stats, Top Languages, Streak in one row | summary-cards `stats`, `repos-per-language`, streak-stats.demolab.com | 32.6% each |
| Profile views | komarev.com, style=flat, color=1e3a8a | natural |
| Footer wave | capsule-render.vercel.app | 100%, height=80 |

Theme: navy / blue / cyan with purple accents, `tokyonight` for analytics cards, panels `#111827`.

## Common changes

- **Add, remove or reorder a tool:** edit `$rows` in `tools/build_assets.ps1` (max 6 per row),
  rebuild, and update the `alt` text of `tech-stack.svg` in `README.md`.
  Also update the typing line if the tool should appear there.
- **New project card:** add a `New-Card` line in the script and an `<a><img></a>` in `README.md`.
- **New button / heading:** `New-Button` / `New-Heading` in the script.

## Traps already hit

- The analytics row must use **percentages with no spaces or line breaks between the images**;
  the gap is `gap.svg` at 0.8%. 3 x 32.6 + 2 x 0.8 = 99.4, the same as the graph, so the edges
  line up. Fixed pixel widths made the third card drop to the next line.
- The streak card needs `card_width=340&card_height=200` to match the height of the other two.
- `github-readme-stats.vercel.app` was returning 503 (Dec 2026), so it is not used.
- BrowserStack has a new hexagon logo; devicon and older CDNs still serve the old round one.
- External services can break. If an image is missing, open its URL and check the response.
- SVG animations only work as `<img>` files; the live view counter cannot be restyled into a custom shape.
- `build_assets.ps1` must stay ASCII (Windows PowerShell 5.1 misreads other characters).

## Preview before pushing

VS Code Markdown preview (`Ctrl+Shift+V`) is a rough view. For a closer one, send `README.md` to
GitHub's `POST https://api.github.com/markdown`, wrap the HTML in a dark page about 830px wide,
and screenshot it with headless Edge. Animations may be caught half way in a screenshot.
After a push, refresh with `Ctrl+F5` (GitHub caches images for a few minutes).
