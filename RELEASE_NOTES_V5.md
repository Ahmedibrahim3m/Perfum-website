# NOIRÉ V5 — Luxury Experience Upgrade

### What's changed

- **Luxury Smart Sticky Header**: homepage nav gently shrinks on scroll; product, story, policy, order tracking and order history use a shared compact sticky NOIRÉ header with contextual Back, theme button and bag access.
- **Luxury Animated Star Rating**: genuine five-star rating input with animated champagne-gold hover, click-to-select, text description, keyboard arrow/Home/End accessibility and reset after successful review submission.
- **Luxury Interactive Product Gallery**: multiple real photos per product, thumbnail navigation, fullscreen lightbox, left/right arrow navigation, Escape to close, hover zoom, responsive Light Champagne / Dark Studio framing, signature product gold accent. No fabricated second angles.
- **Admin gallery management**: add up to eight supplementary URLs per product, or upload individual original PNG/JPG/WebP images. Stored in Prisma as an additive `galleryImages` JSON string column. Main `imageUrl` stays the primary image.
- **Luxury editorial Brand Story**: cinematic hero + 3 chapters (Philosophy, Experience, Signature), CTA and editable store story description. Copy deliberately does not claim the company makes fragrances itself.
- **Luxury Editorial Footer**: new brand CTA, clear navigation and social icons only when configured. Exact small `@powered by ARVELL` credit uses the owner's authentic transparent symbol (no white badge or competing full logo). Optional portfolio URL in `.env`.
- **Perfume image presentation**: improved Light/Dark backgrounds, contain fit to avoid arbitrary cropping, restrained spotlight on signature products. Real product images are **not artificially replaced**; replace demo images with authorized accurate photos via Admin.
- Existing user accounts, admin permissions, manual payments, governorate shipping, coupons, orders and SEO are preserved.

### New optional environment variable

```
NEXT_PUBLIC_ARVELL_PORTFOLIO_URL=
```

Set it to your real `https://` portfolio URL to make the small footer credit clickable. Leave blank and the signature stays decorative, not a broken link.

### Existing databases / migration

**Back up `prisma/dev.db` before upgrading.** An additive `Product.galleryImages` column was introduced. Do not replace a populated database with an empty demo. After copying source to your deployment, run `npm install`, then `npx prisma generate && npx prisma db push` (review any schema warnings), then `npm run db:seed`. The seed does not replace your existing product photos, admin password, or orders. For fresh installs use `Setup.bat`.

### Image integrity and rights

The bundled demo perfumes are not verified product photography. The storefront uses the existing sample image URLs, with better styling and an expandable gallery UI. Before retail launch, supply original/authorized high-quality photos of **the exact bottle and packaging**, plus permitted alternate angles. Do not display an invented bottle as though it's the product sold. For best results choose consistent 4:5 crops, soft studio lights, and compress originals to WebP at sensible sizes.

### Testing status

Static source checks, previous permission boundaries, domain pricing checks, TS/TSX syntax parsing, and the V5 structural checks have been run. Dependencies were not available offline, so Prisma generation, typecheck, Next.js build, and browser end-to-end checkout/payment/admin/gallery flows **must be verified locally** before deployment. See `TEST_CHECKLIST.md`.
