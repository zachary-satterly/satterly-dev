# satterly.dev

My [personal site](https://satterly.dev). Plain HTML, CSS and JavaScript. No framework, external fonts or analytics.

## Four dogs

I traced the dogs from photos using characters in the page typeface. Use the arrow buttons, keyboard arrows or a swipe to switch scenes.

1. Drag the sunglasses or the chain of letters. A rope simulation keeps the letters together.
2. Tug the crown and let it spring back.
3. Drag the yard to look for seven bugs. Tap each one to catch it.
4. Pet the dog to reveal a link to GitHub.

The art and interactions live in `main.js`, with styles in `home.css`.

## Pages

- [Research](https://satterly.dev/security) links each contribution to its source. Keep the project name and role stable. Use the public credit, merged change, paper or recording as the source. Advisory dates are publication dates.
- [Projects](https://satterly.dev/projects) links to selected repositories.
- [About](https://satterly.dev/about) has a short bio and contact links.

These pages share `pages.css`. When adding a page, update navigation, canonical links and `sitemap.xml`. The site uses clean URLs. Cloudflare Pages serves `security.html` at `/security`.

## Local preview and deployment

Use an empty directory or a previous export. Unknown files stop the build. The script copies an explicit list of public files and renders `social.html` to a 1200 × 630 PNG using headless Chrome. Set `CHROME` to a Chromium executable or `SOCIAL_PNG` to an existing preview image to skip rendering. There are no package installs.

```sh
bash build.sh public
wrangler pages dev public
```

Check the four scenes, links, narrow screens and reduced motion before publishing. The project uses Cloudflare Pages Direct Upload. A push to GitHub does not deploy the site.

```sh
wrangler pages deploy public --project-name satterly-dev --branch main --commit-hash "$(git rev-parse HEAD)"
```

`_headers` restricts scripts, styles and images to this origin. Keep the security contact in `.well-known/security.txt` up to date.

## License

Site content © Zachary Satterly.
