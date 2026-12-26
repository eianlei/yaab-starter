# YAAB Starter

YAAB Starter is a Markdown-first blog built with Astro and the reusable
`@yaab/core` package. It generates a static site from Markdown content, so the
built site can be hosted by a static web host.

See example at https://yaab.ianleiman.com/ and more documentation.


## Relationship to YAAB Core

This repository is the complete, customizable site template: it owns the
content, `site.yaml` configuration, Astro routes, and site-specific setup.
`@yaab/core` is the shared package used by the site for reusable layouts,
components, and helpers. Updating the package updates shared code; it does not
replace your content or the routes in this repository. A breaking package
change may still require corresponding changes to your site.

For more documentation about YAAB and the core package, see the
[YAAB repository](https://github.com/eianlei/yaab).

## Template versus Fork
This repository is intended to be used with GitHub's Use this template feature, not as a traditional fork.

Your new repository has its own Git history, content and configuration. It is not expected to synchronize with this starter repository. Reusable functionality is maintained through the YAAB core dependency instead.

## Requirements

- Node.js `>=22.23.4`
- pnpm

## Get started on development system

1. Sign in to GitHub and open the
   [YAAB Starter repository](https://github.com/eianlei/yaab-starter).
2. Select **Use this template** > **Create a new repository**, choose an owner
   and repository name, then create the repository.
3. Clone your new repository, then install dependencies and start the
   development server. Replace `YOUR-USERNAME` and `YOUR-REPOSITORY` with
   your repository's owner and name.
 
```bash
git clone https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
cd YOUR-REPOSITORY
pnpm install --frozen-lockfile
pnpm exec playwright install
pnpm exec astro dev --background
```
Playwright's browser installation is required for rendering Mermaid diagrams
and must be run before building in each new environment. Repeat it when a
Playwright update requires new browser versions.

After the dev server starts you should see something like:
```
Added 1 entry to minimumReleaseAgeExclude in pnpm-workspace.yaml (set minimumReleaseAgeStrict to true to gate these updates with a prompt):
  @yaab/core@0.1.1
Packages: +1 -1 (98% reused)
↓-

dependencies:
↑ @yaab/core 0.1.0 → 0.1.1

✓ Lockfile passes supply-chain policies

Done in 594ms using pnpm v12.29.0
Dev server running at http://localhost:4321 (pid 22568)
  Stop:   astro dev stop
  Status: astro dev status
  Logs:   astro dev logs
```
Now you can see the dev site at `http://localhost:4321`

And stop it by `astro dev stop`

### build for production preview
If you already have the project directory, install dependencies and
Playwright's browsers as shown above before building.
Astro prints the local URL in the terminal. To build and preview the static
site:

```bash
pnpm build
pnpm preview
```

The production site is generated in `dist/`. Deploy that directory to a static
host.  

## Deploy `dist/` to production
You can use the sample [deploy-yaab.sh](deploy-yaab.sh) script to deploy the generated `dist/` to production. Configure the script with your site-specific details, and run `pnpm exec playwright install` in the project directory on the server before its first build.

## Deploy to a Linux VPS example
See the following article:

https://yaab.ianleiman.com/posts/publish_example/

## Customize the site

Update [`site.yaml`](./site.yaml) to change the site name and URLs, landing
page title and cover image, navigation, and selected display settings. Replace
the sample branding and links before deployment.

The Astro routes and site-specific files live in `src/`. Shared layouts,
components, and helpers are provided by `@yaab/core`; your routes and content
remain in this repository when you update that package.

The content-image helper scans the two image folders described below. If you
move that helper, update its alias in both [`astro.config.mjs`](./astro.config.mjs)
and [`tsconfig.json`](./tsconfig.json).

## Add posts and pages

- Add Markdown posts under `content/posts/`. They appear on the front page and
  have URLs under `/posts/`.
- Add Markdown pages under `content/pages/`. They have URLs under `/pages/`;
  add them to `site.yaml` navigation or link to them from other content.
- Post and page slugs are based on their Markdown file paths relative to their
  respective content folders.

Each Markdown file needs a `title`. `date`, `categories`, `tags`, and
`coverImage` are optional. Categories and tags can each be a string or a list
of strings. For example:

```yaml
---
title: "A new post"
date: 2026-12-26
categories:
  - Notes
tags: [astro, blogging]
coverImage: new-post.jpg
---

Write the post body in Markdown.
```

Place post images in `content/posts/images/` and page images in
`content/pages/images/`. Embed an image in Markdown with a relative link, for
example `![Description](images/new-post.jpg)`. Set `coverImage` to the image's
filename; use unique filenames across both image folders.

Original images are also available at `/media/posts/<filename>` and
`/media/pages/<filename>`. Keep the two image directories in place, even if
one is empty, because the build generates media routes from them.

## Included features

- Post and page detail routes, archives, search, categories, tags, and
  year-based browsing
- Responsive content cards and navigation, with Vue-powered interactive
  components
- Syntax-highlighted code and Markdown support for emojis, KaTeX math, and
  Mermaid diagrams
- Static image processing through Astro and Sharp

## Updating dependencies

Dependency versions and the lockfile are maintained in `package.json` and
`pnpm-lock.yaml`. To update the shared YAAB package within its declared version
range:

```powershell
pnpm update @yaab/core
pnpm build
```

Review and commit the resulting manifest and lockfile changes. For an update
outside the declared range, review the package's release notes and update it
deliberately before rebuilding.

## [More documentation at yaab core repository](https://github.com/eianlei/yaab)

Even more documentation with examples at https://yaab.ianleiman.com/.

## Contributing

Improvements to the starter template belong in the yaab-starter repository.

Changes to reusable blogging functionality belong in the YAAB core repository.

Your blog content remains in your own repository.

## License and sample content

See [`LICENSE.txt`](./LICENSE.txt) for the repository's CC BY-NC-SA 4.0
license. Check that its terms fit your intended use. Sample posts and images
may have separate attribution or reuse requirements; verify their rights
before redistributing them, or replace them with content you are authorized to
use.
