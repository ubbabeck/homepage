# Creating New Blog Posts

Posts are Markdown files in `posts/`. The build turns each one into
`posts/<name>.html` using `templates/post.html`, and generates
`data/posts.json` (the homepage post list) from the frontmatter.

## 1. Write the post

Create `posts/my-new-post.md`. The file name becomes the URL slug:

````markdown
---
title: Understanding Bitcoin Taproot
date: 2025-10-11
category: [Bitcoin, Cryptography]
excerpt: A short description shown on the homepage.
---

## Introduction

Some text with `inline code` and a [link](https://bitcoin.org).

```rust
fn main() {}
```

![Alt text, also used as caption](../images/diagram.png)
````

| Field      | Required | Description                                        |
| ---------- | -------- | -------------------------------------------------- |
| `title`    | yes      | Post title                                         |
| `date`     | yes      | `YYYY-MM-DD`; the homepage sorts by it             |
| `category` | yes      | List of names; should match `data/categories.json` |
| `excerpt`  | yes      | Summary for the homepage and `<meta description>`  |
| `subtitle` | no       | Italic line under the title                        |
| `lang`     | no       | HTML language code, defaults to `en` (e.g. `nb`)   |

The build fails if a required field is missing or the date is malformed.

Use `##`/`###` for section headings, since the page already has the title as
`<h1>`. Code fences with a language get syntax highlighting. Images live in
`images/` and are referenced as `../images/...`.

## 2. Preview

```bash
just dev   # builds into build/site and serves http://localhost:8000
```

## 3. Publish

Push to `main`. The GitHub Actions workflow runs `nix build` and deploys the
result to GitHub Pages.

## Changing the layout

- Page frame (header, nav, footer): `templates/post.html`
- Styling of post content: the `.post-body` rules in `input.css`
- Fields exported to `data/posts.json`: `templates/meta.jq`
