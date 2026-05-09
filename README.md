# docskin

`docskin` is a small shared CSS layer for static HTML documents.

Use it when several repos should share the same visual system but keep their own content, page structure, and small local overrides.

## Name

`docskin` is deliberately Unix-style: short, lowercase, one word, easy to type, and descriptive enough to remember.

## Repository layout

```text
src/          source CSS
v1/           stable version served by GitHub Pages
latest/       moving version served by GitHub Pages
examples/     local preview HTML
Makefile      build, clean, and preview commands
```

The public URLs are intended to look like this after enabling GitHub Pages from the repository root:

```html
<link rel="stylesheet" href="https://njlane314.github.io/docskin/v1/style.css">
```

or, for automatic updates:

```html
<link rel="stylesheet" href="https://njlane314.github.io/docskin/latest/style.css">
```

Use `v1` for controlled stability. Use `latest` only when both consuming sites should update immediately after each push to this repo.

## Use in another repo

In `grid` or `nobody`, replace duplicated style blocks with:

```html
<head>
  <link rel="stylesheet" href="https://njlane314.github.io/docskin/v1/style.css">
  <link rel="stylesheet" href="./local.css">
</head>
```

Then keep project-specific overrides in `local.css`:

```css
:root {
  --ds-accent: #22c55e;
}
```

Load local CSS after `docskin` so overrides win by normal cascade order.

## CSS contract

Shared CSS should contain:

- design tokens: colours, spacing, typography, radii, shadows
- base document rules: body, headings, links, media, tables, code
- reusable components: `.page`, `.card`, `.button`, `.badge`, `.callout`, `.grid`
- small utilities: `.muted`, `.center`, `.measure`, spacing helpers

Shared CSS should not contain page-specific selectors from `grid` or `nobody`.

Prefer this:

```css
.card {
  padding: var(--ds-space-6);
}
```

Avoid this:

```css
#nobody-intro .card {
  padding: 3rem;
}
```

## Build

No Node, bundler, or package manager is required.

```sh
make build
```

This copies `src/*.css` into both `v1/` and `latest/`.

Preview locally:

```sh
make preview
```

Then open:

```text
http://localhost:8000/examples/
```

## Publish on GitHub Pages

From inside this directory:

```sh
git init
git add .
git commit -m "initial import"
```

Create a GitHub repo named `docskin`, push it, then enable GitHub Pages with:

```text
Settings → Pages → Build and deployment → Deploy from a branch → main / root
```

After Pages is active, use:

```html
<link rel="stylesheet" href="https://njlane314.github.io/docskin/v1/style.css">
```

## Versioning policy

`v1/` should only receive changes that preserve existing class names and token names.

Safe changes:

- colour refinements
- spacing refinements
- better defaults
- new components
- new utilities

Breaking changes should go into a new directory such as `v2/`.

`latest/` may track the newest version and can break consumers that opt into it.

## Local override examples

For `grid`:

```css
:root {
  --ds-accent: #16a34a;
}
```

For `nobody`:

```css
:root {
  --ds-accent: #ef4444;
}
```

For a compact page:

```css
:root {
  --ds-page: 56rem;
}
```
