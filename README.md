# getrocketbrain.com

The RocketBrain website: a landing page plus the three pages Apple and Google ask for.
Plain HTML and CSS, no JavaScript, no cookies, no build step. Hosted free on GitHub Pages.

| Page | URL | Used by |
|---|---|---|
| Home | https://getrocketbrain.com/ | store listings ("Marketing URL"), ads |
| Privacy Policy | https://getrocketbrain.com/privacy | App Store Connect, Play Console, app paywall |
| Terms of Use | https://getrocketbrain.com/terms | App Store description (required for subscriptions), app paywall |
| Support | https://getrocketbrain.com/support | App Store Connect "Support URL", Play Console contact |

The app already points at these three URLs (`LINK_PRIVACY`, `LINK_TERMS`, `LINK_SUPPORT` in the app's `.env.example`).

## Files

```
index.html  privacy.html  terms.html  support.html  404.html
assets/site.css      colours from the app design system (dark violet, blueprint grid)
assets/logo.svg      placeholder mark until the real icon exists
assets/fonts/        Inter and Space Grotesk, self-hosted (OFL licence), so no Google Fonts calls
CNAME                tells GitHub Pages the custom domain
.nojekyll            serve files as they are (also lets .well-known through)
.well-known/security.txt   where to report a security problem
robots.txt  sitemap.xml
scripts/check.sh     run before pushing: catches leftover placeholders and broken links
```

Security: every page carries a strict Content-Security-Policy (only files from this site, no scripts,
no inline styles, no forms) and a referrer policy. There is nothing on the site to attack.
GitHub serves it over HTTPS once "Enforce HTTPS" is ticked (step 6).

## Setup, start to finish

### 1. Fill in the company details
Replace these in every `.html` file, then run `./scripts/check.sh` until it says `Site OK.`

- `LLC_LEGAL_NAME`: the LLC's exact legal name, e.g. `Example Labs LLC`
- `LLC_STATE`: the state the LLC is registered in, e.g. `Delaware`
- A postal address can be added under the LLC name in the Contact sections later if wanted.

```
sed -i 's/LLC_LEGAL_NAME/Example Labs LLC/g; s/LLC_STATE/Delaware/g; s/LLC_POSTAL_ADDRESS/1 Main St, City, ST 00000/g' *.html
./scripts/check.sh
```

### 2. Buy the domain (Cloudflare Registrar recommended)
Cloudflare sells domains at cost, includes WHOIS privacy and DNSSEC, and gives free email forwarding
for support@. Any registrar works; the DNS records in step 5 are the same everywhere.

1. Sign up at https://dash.cloudflare.com/sign-up (use the LLC's email).
2. Domain Registration > Register Domains, search `getrocketbrain.com`, buy it in the LLC's name
   (registrant organisation = the LLC). Turn on auto-renew.
3. Domain Registration > Manage Domains > getrocketbrain.com: confirm DNSSEC is on.

### 3. Create the repository
GitHub Pages is free only for **public** repositories, so the site gets its own public repo,
separate from the private app repo. Nothing secret lives in it.

1. https://github.com/new, name `rocketbrain-site`, Public, no README.
2. Push this folder:
   ```
   git remote add origin https://github.com/<you>/rocketbrain-site.git
   git push -u origin main
   ```
   (or, from the shared folder, `git clone rocketbrain-site.gitbundle rocketbrain-site` first).

### 4. Verify the domain with GitHub (stops anyone else claiming it)
1. GitHub > your profile picture > Settings > Pages > Add a domain > `getrocketbrain.com`.
2. GitHub shows a TXT record like `_github-pages-challenge-<you>` with a code.
   Add it in Cloudflare > getrocketbrain.com > DNS > Records > Add record (type TXT).
3. Back in GitHub, click Verify.

### 5. Point the domain at GitHub Pages
In Cloudflare > DNS > Records, add these. Set every one to **DNS only** (grey cloud), otherwise
GitHub can't issue the HTTPS certificate.

| Type | Name | Content |
|---|---|---|
| A | @ | 185.199.108.153 |
| A | @ | 185.199.109.153 |
| A | @ | 185.199.110.153 |
| A | @ | 185.199.111.153 |
| AAAA | @ | 2606:50c0:8000::153 |
| AAAA | @ | 2606:50c0:8001::153 |
| AAAA | @ | 2606:50c0:8002::153 |
| AAAA | @ | 2606:50c0:8003::153 |
| CNAME | www | `<you>.github.io` (your GitHub username, no repo name) |

### 6. Turn on Pages
1. Repo > Settings > Pages > Build and deployment: Source "Deploy from a branch", branch `main`, folder `/ (root)`, Save.
2. Custom domain: `getrocketbrain.com`, Save. Wait for the DNS check to go green (minutes, sometimes up to a day).
3. Tick **Enforce HTTPS** once it is offered.
4. Check https://getrocketbrain.com, https://www.getrocketbrain.com (redirects), /privacy, /terms, /support.

### 7. Support email
1. Cloudflare > getrocketbrain.com > Email > Email Routing > Get started.
2. Add a custom address `support@getrocketbrain.com` that forwards to your own inbox. Cloudflare adds the MX/SPF records.
3. Send yourself a test email.

Forwarding is free and enough for launch. To send replies *from* support@ (looks more professional,
and Apple's organisation enrolment prefers a work email on your own domain), add a mailbox later
(Google Workspace, Zoho Mail or iCloud+ custom domain) and remove the forwarding.

### 8. Use the links
- App Store Connect > App Information: Privacy Policy URL = /privacy. Version page: Support URL = /support, Marketing URL = home.
- App description (or the EULA field): add `Terms of Use: https://getrocketbrain.com/terms`. Apple rejects subscription apps without it.
- Play Console > Policy > App content > Privacy policy = /privacy. Store settings > contact email = support@getrocketbrain.com, website = home.

## Keeping the pages honest
The privacy policy describes the app as built on 18 Dec 2026: no accounts, progress on the device,
RevenueCat for subscriptions, optional lesson downloads from this site, no ads, analytics or crash
reporting. **If the app adds anything (Firebase, Meta SDK, Sentry, ad attribution), update
privacy.html and the store privacy labels in the same release.** Have a lawyer read the privacy policy
and terms before paid ads start.

When the app is live, swap the two "Coming soon" buttons in index.html for the official
App Store and Google Play badges and store links.
