---
name: fonts
description: setkernel's font rule - every typeface is a self-hosted Google Font. Use when choosing, adding, loading or rendering a typeface in a site, app, document or generated image, or when a CSS font stack names a system font.
---

# Fonts

Every typeface (sites, apps, documents, generated images) is a self-hosted Google Font: subset woff2 for the web, TTF
for image renders, committed with its licence or from a pinned Fontsource package. No runtime fonts from
`fonts.googleapis.com`, `fonts.gstatic.com` or any CDN, and no system fonts (Arial, Georgia, `-apple-system`) except a
generic last fallback. Images render with a pinned fontconfig (`FONTCONFIG_FILE`). Swaps: Arimo for Arial, Gelasio for
Georgia, Tinos for Times New Roman, Cousine for Courier New. Native Apple apps are exempt.
