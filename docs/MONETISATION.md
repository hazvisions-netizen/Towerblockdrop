# Fair monetisation plan (V0.7, DA-055)

**Update 2026-12-30 (Ben):** cheap repeat boosts with a mild advantage are now planned in DA-121 to DA-123, plus chaos purchases for the whole server in DA-125. For those boosts only, this replaces the cosmetic-only, no-consumables and always-earnable rules below; a free daily boost is proposed. Everything else stays: no random paid items, no countdown sales, clear words and prices, purchases off by default. Waiting for Haz to agree before anything is switched on.

**Status:** plan only, for developer approval. Nothing has been created, priced, published or purchased on Roblox. Purchase code stays disabled by default until it is approved (DA-056).

**Policy note:** the Roblox policy pages were not checked in this session. Every item marked "verify" must be checked against the Roblox Community Standards, the Creator Hub monetisation docs and the paid random items rules before approval.

## Principles

- **Cosmetic only.** Nothing sold changes damage, materials, scoring, round results, wins, XP or queue order.
- **Every cosmetic is also earnable.** Each paid item has a free route through play or daily and personal challenges (DA-053).
- **No loot boxes, random pulls or odds.** Every paid item is a fixed, named item.
- **No timers, streak pressure or fear of missing out.** No limited-time sales, countdowns or "last chance" text.
- **No pay-to-skip.** Nothing is sold to speed up progression, reset challenges or unlock gameplay.
- **Parent-friendly.** Clear price labels, plain disclosure, no pressure in the first session, and Roblox's own confirmation prompt.
- **The server decides ownership.** The client only displays state. The server checks ownership before applying any cosmetic.

## Proposed catalogue

Prices are suggestions within a common Robux band. Verify the current minimums and regional rules before setting anything.

| # | Product | Type | Suggested price (R$) | Also earnable in game | Asset needs |
|---|---|---|---|---|---|
| 1 | Tower skin pack (alternate module paint) | Game pass | 79-99 | Yes: reward after completing a set number of challenges | 3 colour or texture variants of existing module models |
| 2 | Floor trim set (plot edge trim) | Game pass | 25-39 | Yes: daily challenge reward | 2 trim meshes or decals |
| 3 | Payload trail (dust or spark trail on drops) | Game pass | 25-39 | Yes: personal challenge reward | 1 trail effect reusing existing debris particles |
| 4 | Victory banner (results screen) | Game pass | 15-25 | Yes: earned from completed rounds (count-based) | 1 banner decal, 1 UI frame |
| 5 | Plot flag (flag on the occupied plot) | Developer product, permanent unlock | 15-25 | Yes: challenge reward | 1 flag mesh, 2 colour options |
| 6 | Material palette swap (cosmetic colours for swatches) | Game pass | 39-49 | Yes: challenge reward | Colour set only, no stat changes |

For every row, the paid item and the earned item are the same item. Nothing is paid-only.

**Why game passes first:** a game pass is a one-time permanent purchase, so the server only checks ownership on join, which avoids most double-grant risk. The single developer-product row (item 5) is only for the case where a game pass is not practical. No consumables, boosts, refills or repeatable pulls.

## Assets and content

- Reuse existing tower, floor and debris assets where possible.
- Every new mesh, decal or sound must be original or properly licensed. No logos, third-party music or brands.
- Cosmetics must never hide contact points, sightlines or HUD text (see DESIGN_SYSTEM.md).

## Disclosure text (shown before purchase)

Shown on the store item and next to the purchase button:

> Cosmetic only. Does not change damage, scores, materials or round results. You can also earn this item by playing challenges in the game.

Any item without an earn route is not sold. No odds text is needed, because nothing is random.

## Purchase flow (for approval)

1. The client shows the item with its owned or earnable state from the server. The buy button is hidden when the item is already owned.
2. The client calls `MarketplaceService:PromptGamePassPurchase` (game pass) or `PromptProductPurchase` (developer product). Roblox handles payment.
3. For developer products, the server handles `MarketplaceService.ProcessReceipt`. It keys on `PurchaseId`, records that ID with the entitlement before returning `PurchaseGranted`, and returns the stored result for repeat receipts without granting again.
4. For game passes, the server checks `UserOwnsGamePassAsync` on join and after `PromptGamePassPurchaseFinished`. It caches the result for the session only.
5. Grants are written through the DA-052 and DA-062 persistence layer as versioned entitlement records, only after server verification.
6. The client receives the updated state. A failed or declined prompt changes nothing.

**Safety defaults:**
- Purchases are **disabled by default** behind a config flag (`MonetisationEnabled = false`). Enabling it needs developer approval.
- No client "I bought it" message is ever trusted.
- Mock tests (DA-056) cover success, failure, duplicate receipt and rejoin. No live purchase is run without an authorised test.

## Regional pricing

- Roblox sets local prices and taxes. Do not hard-code local currency amounts.
- Show Robux prices only.
- Sell the same items in every region. Check age and region rules each release.

## Refunds and support

- Roblox handles refunds. The game does not promise or run its own refund process.
- After a refund, ownership is rechecked on the next join. Default: keep the cosmetic rather than punish the player (developer decision below).
- Support text points billing issues to Roblox support and mentions the in-game earn route.
- Purchase errors are logged with `PurchaseId` only, never names or personal details.

## Policy checklist (verify before approval)

- [ ] Paid random items rules: confirm no random or odds-based sale is included.
- [ ] Each paid item is cosmetic and has an in-game earn route.
- [ ] Maturity label and age suitability reviewed.
- [ ] No unverified advertising claims ("best", "exclusive").
- [ ] No manipulative urgency: no timers, countdowns, "limited" or "last chance" text.
- [ ] No off-platform links in game or store text.
- [ ] No personal information collected or shown.
- [ ] Trademarks, music and logos cleared.
- [ ] Disclosure text on every paid item.

## Analytics (non-personal, DA-063)

Anonymous counts and rates only, bots excluded: `shop_viewed` (item), `item_owned_state` (owned, earnable or locked), `purchase_prompt_opened` (item), `purchase_result` (success, declined or failed), `entitlement_granted` (item, source purchase or challenge), `challenge_completed` (challenge). Use them to check fairness as well as revenue, for example whether challenge completion stays healthy.

## Open questions for developer approval

1. Should V0.7 include any paid cosmetics, or ship earned cosmetics only?
2. Game passes for everything, or keep the one developer-product unlock?
3. Are the price bands acceptable against current Roblox limits?
4. Keep or revoke cosmetics after a refund?
5. Who sets up the passes and products in Creator Hub, and when?
6. Does the maturity questionnaire need review before any paid item is shown?
7. Is the `MonetisationEnabled` flag the right kill switch, or should it be a remote config?

## Not done

- No products or game passes created on Roblox.
- No prices set on Roblox.
- No purchase prompts triggered and no real transactions.
- No assets created or imported for these products.
- Nothing published, and no change to public access or the store listing.
- Official Roblox policy pages not checked in this session.
