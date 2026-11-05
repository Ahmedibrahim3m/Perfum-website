# NOIRÉ — Luxury Perfume Commerce · ARVELL Edition v5.0

**Next.js 15 App Router · React 19 · TypeScript · Prisma ORM · SQLite (local demo)**

A small, single-brand fragrance storefront, not a retail POS. Includes **one seeded ADMIN** and normal **USER** accounts, with server-enforced access control. Dark mode preserves the black and champagne-gold look; light mode adds **Champagne Gold Dust + Golden Sunlight** with a restrained mouse parallax.

## First run on Windows

1. Install **Node.js 20+** from https://nodejs.org/ and ensure it is on PATH.
2. **Extract the complete ZIP** into a local folder (do not run inside ZIP).
3. Double-click **`Setup.bat`** to create `.env`, install dependencies, generate Prisma, create SQLite and seed example perfumes and shipping zones.
4. After setup completes, double-click **`Start.bat`**. Browser opens at `http://localhost:3000` when ready.
5. Click **LOGIN** in the upper-right. The **local demo admin** is `admin` / `admin123`. This is deliberately unsafe for a public site; **change the password immediately in Admin → Settings before hosting**.

Only one ADMIN is seeded if none exists. Public Sign Up creates USER accounts only. Running Setup again preserves the existing admin credentials and saved data; it does not add a second admin. When upgrading a previous populated version, **back up `prisma/dev.db` first**. Prisma schema changes may require migration review rather than blindly copying over a real database.

See **`RELEASE_NOTES_V5.md`** for the upgraded Luxury Smart Sticky Header, animated review stars, multi-photo gallery, editorial story/footer, authentic ARVELL signature and existing-database migration precautions.

## Customer experience

- Landing page → collections → products, fragrance search, size filter, price ceiling, sorting and stock filter.
- Each perfume has an independent `/perfume/[slug]` page with fragrance concentration and **Top / Heart / Base notes**, price, availability and SEO metadata.
- Bag → sign in if necessary → enter Egyptian phone, governorate, district and delivery address.
- Shipping cost and coupon discounts are **calculated on the server** and previewed before submitting the order; final prices are recalculated transactionally when creating it. Stock is reserved atomically.
- Pay by **Cash on Delivery**, **manual mobile wallet transfer** or **manual InstaPay transfer**. The latter methods are not connected to payment providers; payment remains **PENDING** until the admin verifies funds. Customers can submit a transfer reference; a screenshot/reference never automatically marks an order paid.
- Order confirmation includes reference and a link to `/order/[reference]` showing a progress timeline, courier/tracking reference (when manually entered), payment status and breakdown.
- Only customers who received an order containing a given perfume can submit one review; reviews are **PENDING** until admin approval.
- WhatsApp branded floating chat button; visible when a business number is configured.

## Admin controls · `/admin`

- **Overview:** all-time order count, pending payments, confirmed-payment revenue (excluding cancellations), most ordered perfumes, low stock, pending reviews.
- **Products:** images/URLs, name, price, stock, collection, size, concentration and top/heart/base note descriptions.
- **Collections:** names, images, order, hide/show.
- **Orders:** buyer details, payment status, order status, coupon discount, customer-supplied transfer reference, courier name and tracking reference. Cancelling replenishes stock and releases a used coupon once; cancelled orders cannot be reopened.
- **Shipping zones:** 27 Egyptian governorates seeded with **DEMO delivery fees of 75 EGP**, COD availability and 4-day **placeholder** estimates. Set actual courier rates and disable unsupported areas/COD before real orders. **The legacy flat shipping fee setting is ignored by the new quote system.**
- **Coupons:** percent or fixed-EGP discount, minimum spend, usage limit, expiration, active flag; redemption count updated atomically and reversed on cancellation.
- **Reviews:** view and approve/reject customer feedback.
- **Customers:** view/disable USER accounts. No admin account creation in UI/API.
- **Settings:** hero/about images, brand copy, WhatsApp, Instagram, wallet/InstaPay details, free shipping threshold, editable shipping, returns and privacy policies. Admin password can be changed here.

## Developer commands (any OS)

```bash
npm install
# Copy .env.example to .env and configure it
npm run setup
npm run dev
```

For QA after dependencies are installed:

```bash
npm run verify
npm run typecheck
npm run build
```

The `verify` script checks static security boundaries, gold-dust motion and pure-domain quote tests. **These checks are not a replacement for browser/API E2E tests.** See `TEST_CHECKLIST.md` for full purchase and admin scenarios.

## Project architecture

- `components/storefront.tsx` — collections, catalog, search/filter, bag, theme and authenticated checkout trigger.
- `components/checkout-dialog.tsx` — zone selection, payment methods, coupon preview, checkout confirmation and transfer reference.
- `components/admin-dashboard.tsx`, `components/admin-extras.tsx` — administrator UI and feature management.
- `components/reviews.tsx`, `components/payment-reference.tsx` — customer forms.
- `components/gold-dust.tsx` and `app/globals.css` — layered ambience, lightweight 30fps capped canvas and light sunlight glows, reduced-motion support.
- `app/perfume/[slug]`, `app/order/[reference]`, `app/story`, `app/policies` — new pages.
- `app/api/...` — JSON route handlers with auth, ownership and admin checks. `lib/pricing.ts` is the single authoritative pricing/zone/coupon calculator.
- `prisma/schema.prisma` — User, Session, Collection, Product, StoreSettings, Order, OrderItem, ShippingZone, Coupon and Review.
- `prisma/seed.ts` — initial demo data. Does not overwrite existing products or admin password.
- `app/sitemap.ts`, `app/robots.ts` — discoverable catalog and policies; private routes excluded.

## Before public launch (required)

1. **Change `admin123`, never deploy with demo credentials.** Move off sample passwords and securely store `.env` secrets; enable HTTPS and use a trusted auth/hosting setup. Consider email verification/reset and persistent login-rate limiting.
2. Use a managed production database (e.g. PostgreSQL) and persistent object storage. **SQLite + local uploads are for this local demo, not an ephemeral serverless deployment**. Implement backups and tested migrations first.
3. Admin → Settings: enter **real WhatsApp, Instagram, wallet and InstaPay details**, approved legal policies, shipping arrangements and real product copy/images. No payment is automatically validated.
4. Admin → Shipping zones: **replace all demo shipping prices, ETA placeholders and COD flags with the courier's confirmed offering**. Nationwide shipping is conditional on courier coverage.
5. Set `NEXT_PUBLIC_SITE_URL=https://your-real-domain.example` in `.env` (and deployment environment) before releasing, so canonical URLs/sitemap use the real public domain.
6. Test sign up/login, product admin, coupon redemption, manual payment verification, cancellation stock return, shipping exceptions, mobile display, accessibility and checkout in an actual browser. Confirm tax/company, distance selling, privacy and consumer protection compliance appropriate for your business.
7. Product photos are external sample URLs; obtain suitable usage rights and verify they load. Blank demo Top/Heart/Base fields are **intentional**, not invented fragrance claims.

### Honest validation status

Static TS/TSX syntax, domain pricing tests and structural route/style checks were run for this delivery. **`npm install`, Prisma generation, database migration, full TypeScript typecheck, Next.js build and browser end-to-end flows could not be executed here** because npm registry access was unavailable. Run all commands on your own development machine before considering the software production-ready.
