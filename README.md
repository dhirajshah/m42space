# M42 Space Engineering — static site for GitHub Pages

A plain HTML/CSS/JS rebuild of the m42space.com homepage. No build step, no WordPress.

```
index.html
404.html
.nojekyll
CNAME                 ← delete or edit if you're not using m42space.com
get-images.sh         ← one-time helper to pull the images from the live site
assets/
  css/style.css
  js/main.js
  img/                ← images go here
```

## 1. Get the images (one time)

Run this from the site folder in Terminal while the WordPress site is still live:

```bash
cd ~/Downloads/m42space.com
bash get-images.sh
```

It saves the 13 images (logo, backgrounds, team photos, testimonial avatars, project logos) into `assets/img/`.

## 2. Publish on GitHub Pages

1. Create a repo (for example `m42space`) and push everything in this folder to the `main` branch.
2. In the repo, go to **Settings → Pages**, then set **Source: Deploy from a branch**, **Branch: main / (root)**.
3. **Custom domain:** the `CNAME` file already contains `m42space.com`. At your DNS provider:
   - Add `A` records for `@` pointing to `185.199.108.153`, `185.199.109.153`, `185.199.110.153` and `185.199.111.153`.
   - Add a `CNAME` record for `www` pointing to `<your-github-username>.github.io`.
   - Once DNS has propagated, turn on **Enforce HTTPS** in Settings → Pages.
   - If you only want to test at `username.github.io/repo` first, delete `CNAME`.

## 3. Wire up the contact form

GitHub Pages only serves static files, so it can't send email itself. The form posts to a third-party form backend.

**Formspree (default):**
1. Sign up at formspree.io and create a form. Set the notification email to the inbox you want.
2. Copy the form ID (for example `xyzabcd`).
3. In `index.html`, replace `YOUR_FORM_ID` in
   `action="https://formspree.io/f/YOUR_FORM_ID"`.
4. Submit a test message, then confirm the email Formspree sends you.

The form already has a honeypot field (`_gotcha`) for spam, a custom subject line, and an in-page success/error message, so visitors stay on the page.

**Alternatives** (swap the `action` URL and the hidden fields):
- **Web3Forms**: `action="https://api.web3forms.com/submit"`, then add `<input type="hidden" name="access_key" value="YOUR_KEY">`. Remove the `_gotcha` and `_subject` inputs and add `<input type="hidden" name="subject" value="...">` instead.
- **Basin / Getform / FormSubmit**: same pattern. Paste their endpoint URL into `action`.

## Font

The original uses Adobe Fonts' *Neue Haas Grotesk Display*. If you have an Adobe Fonts kit, add its `<link rel="stylesheet" href="https://use.typekit.net/XXXXXXX.css">` to `<head>` in `index.html` and add your domain to the kit. Without it, the site falls back to Helvetica Neue / Helvetica / Arial, which looks very close.
