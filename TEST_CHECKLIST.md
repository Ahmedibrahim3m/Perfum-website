# NOIRÉ · Manual QA Checklist

Before running tests: `Setup.bat` once, `Start.bat`, and configure demo payment info in Admin → Settings. Use a private/incognito window for customer tests. Do **not** use real payment transfers in testing.

## Authentication and access control

- [ ] Login with `admin / admin123` only in local development, then change password to a unique 12+ character secret.
- [ ] Admin dashboard `/admin` is accessible as Admin, forbidden for User and logged-out visitor.
- [ ] Customer signup creates a USER only; login/logout works; no role chooser is exposed.
- [ ] Customer cannot PATCH/POST admin APIs, even with browser dev tools or direct HTTP requests.
- [ ] User A cannot open User B's `/order/NR-...` or update User B's transfer reference.

## Storefront and visuals

- [ ] Switch Light ↔ Dark, reload; stored preference persists. Black/gold Dark remains readable.
- [ ] On Light, champagne particles are visible against cream with gentle sunlit glows; Dark keeps gold dust.
- [ ] Navigation, product, collection and button hover animations work; phone has no tap/click obstruction.
- [ ] Motion becomes static when OS prefers reduced motion; scroll works smoothly on low-end phone.
- [ ] Collections, full product pages, pictures, note pyramid, search, sort, size, max price and stock filters work.

## Checkout/payment/stock

- [ ] Add items, reload and confirm cart persistence, quantity controls, maximum 20 each.
- [ ] Checkout requires login and a valid Egyptian mobile number and detailed address.
- [ ] Governorate selection updates the exact shipping fee; disabling a zone rejects checkout.
- [ ] COD toggled off for a zone cannot be chosen; unconfigured wallet/InstaPay options disabled.
- [ ] Create a 10% promo and fixed-value promo, test min spend, usage cap, expiry and invalid codes.
- [ ] Server calculates subtotal, discount, shipping and grand total, regardless of edited client values.
- [ ] Place COD order: reference appears, initial payment status PENDING; stock decreases exactly once.
- [ ] Place manual wallet/InstaPay order: reference appears; transaction reference submits; status remains PENDING until Admin checks funds.
- [ ] Admin confirms payment, adjusts courier and order status; customer sees updates in order tracking.
- [ ] Cancel an order: stock replenishes exactly once and coupon usage count reverses; canceled order cannot reopen.

## Customer reviews and policy content

- [ ] Unpurchased customer cannot review a perfume; non-delivered purchase also rejected.
- [ ] Delivered purchaser submits a single review, pending moderation; not visible publicly until approved.
- [ ] Admin approves/rejects review and product detail reviews update accordingly.
- [ ] Admin updates shipping/returns/privacy text; `/policies` reflects edits; Brand Story `/story` reflects admin settings.

## Admin dashboard / production checks

- [ ] Overview confirmed revenue counts only confirmed non-canceled payments, low stock and top perfumes accurately.
- [ ] Admin edits product photo, notes, price, stock and collection, frontend updates.
- [ ] Admin shipping zone rates, coverage, ETA and COD flags save and reload.
- [ ] SEO product title/description, product JSON-LD, `/sitemap.xml`, `/robots.txt` use actual `NEXT_PUBLIC_SITE_URL`.
- [ ] Check mobile viewport 360px–430px, desktop, keyboard navigation, WhatsApp link, images and no console errors.
- [ ] Before launch: remove demo catalog/rates, change password, set licensed images, policies, back up data, migrate from SQLite/local uploads to durable hosting.

## V5 Luxury experience acceptance tests

- [ ] Desktop/mobile home navigation shrinks after ~90px scroll and is not blocked by dust particles; no layout jump.
- [ ] Product/story/policies/orders/order tracking headers stay visible while scrolling, show Back/NOIRÉ/bag, and theme toggle persists.
- [ ] Review rating is five interactive gold stars; click, hover, keyboard arrows/Home/End and screen-reader labels work. Rating is required to submit.
- [ ] Existing product with no extra gallery images displays its one real primary image; no made-up photos or broken thumbnails.
- [ ] Admin upload a genuine secondary photo, save product, reload details: secondary thumbnail appears and opens in lightbox; Escape closes.
- [ ] Admin rejects invalid gallery URLs and more than 8 secondary images; existing products/orders not altered by a rejected update.
- [ ] Gallery images stay proportional on desktop/mobile in Light Champagne and Dark Studio modes.
- [ ] Footer social buttons only appear for configured Instagram profile/WhatsApp number; `@powered by ARVELL` with tiny transparent icon displays correctly.
- [ ] Set `NEXT_PUBLIC_ARVELL_PORTFOLIO_URL` to real HTTPS URL; signature opens it. Without URL signature is not a dead link.
- [ ] Brand Story displays Philosophy/Experience/Signature, with editable description and working collection CTA, without unverified brand claims.
- [ ] Regression: signup USER vs single ADMIN, product updates, checkout quote, manual transfer approval, COD zone flags, coupon, cancellation stock rollback, approved reviews and order history all work.
