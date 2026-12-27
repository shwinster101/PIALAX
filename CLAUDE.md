# CLAUDE.md

## Purpose and release status

PIALAX coordinates family trips above Google Flights (booking) and Flighty
(day-of tracking). The shared trip is the source of place, dates, people, answers,
bookings and stage; the app helps the family decide and coordinate.

This branch implements PIA-147 for v2.0.0. Public cutover is pending the release
record in [RELEASE_V2.md](RELEASE_V2.md). The implementation follows
[PLAN_PIA_147_CUTOVER.md](PLAN_PIA_147_CUTOVER.md) and the current v2 requirements
in [PIALAX_HQ.md](PIALAX_HQ.md) §12. Historical v1 documents describe prior
releases; the purpose/disposition table in [V2_ACCEPTANCE.md](V2_ACCEPTANCE.md)
records v2's deliberate feature retirements.

## Architecture

No framework, package.json or build step. GitHub Pages serves
`https://shwinster101.github.io/PIALAX/` from main.

- `app.html`: the single vanilla HTML/CSS/JS app, IIFE + strict mode. Trips
  (Ideas/Family), Map, Calendar; one sheet at a time; light/dark system tokens;
  centered phone layout on desktop from 700px. No standalone web-app mode.
- `index.html`, `pialax.html`, `pialax-mobile.html`: fixed sibling redirects to
  `app.html`, preserving query and hash verbatim with `location.replace`.
  JavaScript-disabled fallback explains the requirement and offers an app link.
- `short/` (PIA-163): the whole Cloudflare Pages site of the short address
  (`pialax.pages.dev`; setup in [SHORT_LINK.md](SHORT_LINK.md)). `index.html`
  forwards to the fixed `https://shwinster101.github.io/PIALAX/app.html` with the
  query and hash verbatim; `_headers` and `_redirects` (`/i/<id>` → the Worker).
  The app never runs on a second origin: each phone's storage (list, edit keys,
  token, me) and the Worker's CORS belong to `shwinster101.github.io`. Moving
  the app needs a storage handoff and a budgeted Worker deploy. Live since
  2026-11-07 (Pages project `pialax`, Git-connected to main, output `short`).
  PIA-164: a link shared with the family starts with the model's `SHORT_URL`
  (the guest `/i/<id>`, a `?l=` list, an `&add=` invitation); the organizer's
  own-devices links (`#k=`, `#ks=`) stay on the app's folder.
- `scripts/trip-model.js`: pure derivation of the one shared `/idea` record.
  The marked region is inlined byte-identically in `app.html`; drift fails tests.
- `worker.js` + `wrangler.toml`: existing Cloudflare backend. PIA-147 does not
  deploy or change it. `/idea*` writes serialize through IdeaRoom, backed by KV.
  Paid routes require `authGate` and `spendGate`; SpendMeter makes caps exact.
  Fare cache uses canonical parameters and retains the original fetch timestamp.

## v2 contracts

- **D1:** cover or explicitly retire each v1 feature's purpose; do not revive
  estimated-price UI, extraction UI or duplicate desktop/mobile code for parity.
- **D2:** derive trip facts from `/idea` through the model on each render.
- **D3:** per-phone lists store known IDs, not a backend family list. Trips travel
  by shared links. Newly created trips do not automatically appear on other phones.
- **D4:** real fares only, explicit organizer search, shown cost before spending.
  At most 4 searches per tap and 8 per visit. Daily locks lift next UTC day;
  monthly locks follow their reset. Cached HITs preserve age and spend nothing.
  Amended by PIA-171 (the owner's choice): the group's real total may be shared, always
  with its age; searching stays the organizer's, and no guest path calls `/search`.
- **D5:** the same app and behaviors serve phone and centered desktop.

`familyForDate` uses JAX before 2026-09-01, then LGA with JFK in its alternate
set. Mom & Dad count as two, Ashwin one, Anjo one. Keep the Peoria ORD drive
pivot. A missing fare remains unsearched; no synthetic total or estimated week.

Answer-note markers (PIA-157) come after 📞/🛬/🛫 in one fixed order (🚗 claims,
🚌, 🚙, 🐈, 🧺, 🛬 airport, 🛫 airport (PIA-159; only an airport outside the hub,
on a booked leg with a time), 🧭 (PIA-172: whoever organizes the trip, in their own
answer; the first to go when a note is full), 🤝 (PIA-180: a later ride home), 🙌 (PIA-182: said they are there, or home), then the text); a new marker kind is only ever
appended last, so an older build keeps the markers it does not know as text,
byte for byte. A
ride claim lives in the driver's own answer; runs and ⏰ are derived, never
stored (a phone keeps just its last 📅 Phone signature of them, in `pialax_ui_v1`). No
flight numbers or confirmation codes. A marker or time write over 280 is
refused, never clipped. Pets (PIA-158) come from the family preset (`PETS`,
`familyKey`): only 🐈's legs are written, in the owner's answer; Kona and the
house scene are derived, never stored. `pialax_ui_v1` also keeps this phone's
P-pet ticks (`pet`) and its 🎊 flag (`party`), for the trips in its list, and a
create sheet's draft (`draft`): one closed before Create (PIA-167, with its step), one still
open when the page is hidden (PIA-177) or one a failed Create kept; ＋ reopens it, and 🗑 throws it away on a second tap.

A first trip is guided (PIA-170). A phone with no trips asks "What are you planning?"
(the next three holidays as tiles, or its kept draft). A holiday in a trip's name fills
its days, never over days someone picked. Create's airport fields take a city
(`cityMatches`, over AIRPORTS) or a code; one still to be picked is kept as typed
(`destT`, `apT`), never dropped. `pialax_ui_v1.coach` is the guide's next line (who,
dates, share, lock, book, then `done`), started only on a phone with no trip, no edit
key and no token, so the family's phones never have it.

The Watchlist's price (PIA-171) lives in `idea.notes` after 📌 and 🌙:
`💲<plan>:<total>@<yymmdd>,…`, newest first, one a day, at most 6. `<plan>` is `fareSig`
(place, each traveler's days, airports and headcount); a total of another plan is never
shown. Only `shareFare` writes it, after the organizer's own 🔍, when `fareToShare` says
every unbooked leg is fresh and real; every caption edit goes through `buildNotes`, which
keeps it. The caption wins the 500 characters: oldest checks go first, then the marker,
never clipped. Totals only: no names, flights or token. PIALAX links to the traveler's own
Google Flights search and never claims a fare is tracked.

Family memory (PIA-179, the owner's choices: price checks, kept in the next trip) lives in `idea.notes`
after 💲: `📖<place>:<trip>;…`, newest first, at most 4 (`readMemMark`, `memMark`). `tripMemory` derives a
finished trip's from its own record: booked or paid trips only, a driver only from a claim, a total only of
the plan as it was. `memoryFor` hands them to a new trip at Create, only to the same place with two of the
same people (or me alone both times); the days step's 📖 chip leaves it out. People are three characters of
their name (`who3`), never the name; another place's memory is not shown. With little room the oldest
memories go first, then the oldest checks, never the caption.

Fewest drives (PIA-178) is the model's `fewestDrives`, derived and never stored: every choice of the
offers the unbooked travelers' fresh fares keep, run through `rides`, so a drive there is a run in
P-rides; the least total beside the least road. Pickups only, the organizer's token phone only (from
P-total), never a search. It is null rather than a guess while any fare or landing time is unknown.
`drivesText` says the landing times, never a price.

Rides follow the real plan (PIA-180). A host's own days (`available_from/to`, "Days home" 🗓 on their line,
theirs or the organizer's to set) are the days they can drive and are counted there: nobody is asked for a
drive on another day. A booked traveler can ride home later than they land: `🤝<IATA><MMDD><HHMM>` in their own
answer (`meetRequest`; P-meet from the 🤝 on a pickup in P-rides, for everyone in the car on the organizer's
phone). `rides()` puts them in that day's run; their landing, days, fare plan and memory stay as they were.
It counts only while it fits (`meetOf`: booked, after the landing, inside their stay, one of the trip's
airports), and 🚌 / 🚙 on the way in replaces it. Someone who lives with the family by the preset's name but
flies in themselves (`keepsHome`) still drives, from the day they land. A run whose drivers get back that very
day is `oneway`: it starts where they meet, with no "leave home". Fixes to a ride never touch a flight.
They can meet anywhere (PIA-181): the marker may end in `+<minutes>@<place>`, spaces as `_`, at most 28 characters (`placeOf`),
both typed (P-meet's 📍); the drive home from there is never guessed. The airport before it stays, for the drivers' claims, but
`run.place` is where they meet: use `stopWhere`, never `rideWhere(r.ap)`, to name it. Such a run joins no other. `run.from` is
where its drivers land first, untimed. The place is readable by anyone with the trip's link.

The travel days (PIA-182): a booked traveler's card follows the phone's clock through the model's `travelPhase` (fly, land, stay, back,
home, safe) and `rollCall` (who said so, whom the day waits on), both derived on each render; `poll` redraws when the phase moves
(`phasePassed`). `🙌a<MMDD>d<MMDD>` in the traveler's own answer (`hereRequest`, from their own phone only) says they are there (the day
they land) and home (the day they leave); each counts only while it is that day of their stay, and un-booking takes it away. Only a tap
marks anyone: a landing is never claimed from the clock. Not asked on a paid or removed trip or on a trip of one. The message is
`hereText`'s; `pialax_ui_v1.told` keeps that it went.

The trip page has one call to action (PIA-169): the model's `tripPath` (Ask → Lock →
Book → Go, travelers standing at the stop they still have to do; hosts and Out stand
nowhere) and `nextStep` (what this phone does next, or whom the trip waits on) are
derived on each render, never stored. `nextStep` wraps `primaryAction`; a new state must
keep test-trip-model's "no dead ends" walk green. Whoever creates a trip is answered In.
Pass it on (PIA-172): a trip's link is shared with `passText`'s words (its name, its plan's
days, what is asked), never a price, note, key or token; once everyone answered, a guest's
one step is "Tell <organizer>" (🧭; "Tell the group" until known), with the group link, and
`pialax_ui_v1.told` keeps that this phone has.
A trip of one (PIA-173, `model.solo`: its only member is this phone's, travels and organizes
it) is derived too: Plan → Book → Go, Book before any 🔒, never share, lock, answer or wait;
its landing time is a quiet line. Someone joining brings the full path back. Create names a
trip after its city until a name is typed.
Go again (PIA-174): with no live trip the list is the first screen's question again, with the
last crew's faces and two holidays, above the Archive; a past trip's one step (`again`) is
Plan again. `draftFromTrip` carries name (no year), picture, place and people only, never an
answer, booking, note, price or old day, and leaves no draft unless it is changed (`D.again`).

An open tab updates itself (PIA-175): shown again after it was hidden, it reads `build.txt`
(main's build number, the app's one request beside the Worker and the map data; a bare GET,
at most every 3 minutes, only at the app's own address) and reloads when that is not `BUILD`,
later or, after a rollback, earlier. `updQuiet` holds it back until the next return while anything is open, typed, sent or
kept only in memory; whatever a later ticket keeps only in memory belongs there. One try per
build in 10 minutes, so never a loop. The organizer's own next write of their answer, the
same In tapped again included, adds 🧭 to a trip that names no organizer yet (`withLead`).

The organizer hears by email (PIA-176, in `worker.js`; needs `wrangler deploy` and the secrets
`RESEND_API_KEY` and `ORGANIZER_EMAIL`: [EMAIL_SETUP.md](EMAIL_SETUP.md), off without them):
everyone answered, someone in or maybe is now out, everyone booked (`tripNews`; `tripTally` must
mean what `tripModel` means, a test compares them). Only trips a phone with the edit key AND the
token has read: `mailAsks` sends the token on that one GET until the reply says `mail: true`, the
only `/idea` request that carries it. The Worker's marks (`notify`, `mailed`) never leave it. The
organizer's own writes mail nothing; an answer never waits for a mail or fails with it; the email
cap holds. Never a price, note, key or address in a mail, a trip, a reply or a log.

Shared storage keys retain v1 formats: `pialax_idea_keys_v1`,
`pialax_idea_me_v1`, `pialax_idea_seen_v1`, `pialax_proxy_token`,
`pialax_proxy_url`, price cache and quota keys. Never delete or replace an edit
key. `pialax_watchlist_v1` is read-only. Boot discovers legacy IDs once; explicit
PIA-146 import may rediscover later additions. Nothing seeds personal trips on boot.
The frozen history source exists only for explicit organizer review/import.

Keep legacy `?idea=`, `?w=`, `?wl=`, `?tripIdea=` and organizer fragment formats;
`?l=` is the v2 list format. Secrets leave the address bar after the app consumes
them. Organizer credentials never enter guest shares or calendar files. Fixed
entry redirects never use query values as a destination.

Migration progress lives in `pialax_transfer_v1`; Web Locks serialize tabs.
Confirmed IDs resume incomplete writes. An uncertain creation cannot be blindly
retried or cleared: the Worker has no creation-idempotency lookup. Actual-family
migration and on-device checks are recorded separately from fixture evidence.

## UI and security

Screens have at most 14 ordinary visible words (PIA-159) plus at most 5 marked label
words (`data-lbl3`, PIA-156) from the allowlist (Lock dates, I booked, Landing time,
Track, Lands, Leaves; Tue, Wed, Thu on Calendar only; Hosting in the trip page's key
rows only; Rides in the trip page's key rows and card only), plus, on the trip page
alone, at most 12 step words (`data-step`, PIA-169: the path's Ask Lock Book Go and its
next-step card). A first trip's guide line (`data-coach`, PIA-170) is counted apart, one
at a time and at most 6 words, Skip among them, on a screen or a popup. A Watchlist card's
status line and its price's age (`data-stat`, PIA-171) are counted apart, at most 6 a card,
on that list's cards only. Popups at most 20
and mark none. ✈ alone means booked. Count visible
whitespace-separated tokens with a Unicode letter, including names, airport
codes, labels, placeholders, typed values and a time's AM / PM. Trip names and the pet travel and at-home reference folds marked `data-free`,
numerals (a time's digits too), prices, dates, emoji and glyphs are exempt. A
person reads every clock time in 12-hour; it is stored as 24-hour HH:MM. Use named 44px targets,
keyboard focus/Back, glyph explanations and the existing sheet patterns.

Type, spacing and radii come from the :root tokens (PIA-160). Text sizes a person
reads come from seven tokens (13/15/17/18/20/22/28px); glyph-only boxes, face marks
and the named exceptions keep px. Weights are 400/600/700; spacing tokens are
4/8/12/16/24/32; controls and containers use 8/12/16/20/pill radii (faces stay
round). Nothing a family member reads is under 13px (the organizer's P-cheapest bar
values excepted); names shrink no lower than 13px; AM/PM is ≥13px in the time's
ink; inputs are ≥16px. iOS Text Size is honoured through `html { font:
-apple-system-body }`, screens capped at ×1.118 and sheets, toasts and labels at
×1.353. Tappable edges use --edge (≥3:1); small text is ≥4.5:1 in light, dark and
Increase Contrast; ink outlines mark selected or pressed (a booking toggle's stays
green), plus the organizer's invitations and an arrival on the Map's lanes; on the trip page, P-person and
P-rides dashed means not settled;
read-only controls are quiet (--sunk, --ink2, solid --edge), never faded. The
board, key, Map lanes and trip title share one name column (80px, 88px at larger
text). Board times stay inside their track; '+N' is a count, not a button. Every
attention motion has a still reduced-motion cue. System fonts only (ui-rounded for
numerals). Polish never adds a word: test-words compares each screen and popup it
measures with `scripts/fixtures/census-159.json` (captured at #159). Words are added
only by the owner's choice, with their census states re-baselined and nothing else:
PIA-166 added "＋ Add travelers" (step 2; since PIA-170 until someone besides me is there), "Dates optional" (step 3 before a
day is picked), "Your trip on a map" and "Your trip’s days" (an empty Map and
Calendar), 48 states re-baselined at #166; PIA-167 added "Next" on ▶ (steps 1 and 2)
and "Dates" / "Flexible" on step 3's modes, 241 states re-baselined at #167; PIA-169
added the path and its card, 151 states re-baselined and 5 that no longer exist dropped;
PIA-170 added the first screen's question and tiles, "City" for "Airport" and "Your name",
45 states re-baselined, and 4 long-press labels now behind the face button dropped;
PIA-171 added "Watchlist" for "Ideas", a card's status line, a price's age and "Watch
fares", 165 states re-baselined, and the "Add token" label dropped; PIA-172 added "Everyone’s in"
and "Tell" with a name or "the group", 17 states re-baselined;
PIA-173 added "Just me" ("Just us"), "Plan", "Ready to book" and "Planning", 6 states re-baselined;
PIA-174 added "Same crew again?" ("Go again?") and "Plan again", 20 states re-baselined;
PIA-178 added "Fewest drives" and "Cheapest" (P-drives, and its button in P-total), no recorded state changed;
PIA-179 added "Last time" (trip page, P-last, the days step), "Low", "weeks before" and "This time", no recorded state changed;
PIA-180 added "Ride home" (P-meet), no recorded state changed;
PIA-181 added "Place" (P-meet's field), no recorded state changed;
PIA-182 added the travel days' titles and buttons on the next-step card ("Have you landed?", "I’m here", "Home safe?" and the rest), no recorded state changed.

Preserve strict CSP, exact d3/topojson paths and their frozen SRI hashes, exact
world-atlas@2.0.2 URL and runtime SHA-256, no external fonts/styles/images, and
faces/pickups fallback if any map asset fails. Entry files load no external assets.
Credentials remain in existing storage/header formats, never logs or fixtures.

## Verification and shipping

`bash scripts/preflight.sh` is mandatory. It checks all four HTML files and
`short/index.html`, secrets, script balance, live SRI/map hashes, shell syntax, Worker, trust, model,
Google Flights links, app and all six browser suites (cutover, migration,
Calendar, words/taps, viewport, map). Missing or skipped required suites fail.
PIA-165: the job flows run in three groups at once (words; viewport then map;
cutover, migration then Calendar), words in four lanes (serp alone replaces
`fetch`) and viewport two passes at a time (PIA-167), so the gate takes about 7 minutes
on 4 cores (26 before). Under load a check reads an outcome, never a fixed sleep.
Shellcheck remains advisory unless `STRICT=1`.

Install Node, global Playwright and Chromium; configure `NODE_PATH` and
`PLAYWRIGHT_CHROMIUM_EXECUTABLE` if needed. `PIALAX_TEST_REPORT_DIR` chooses the
browser evidence directory. `PIALAX_MAP_ASSETS` can supply previously downloaded
assets, still verified by hash. Job-flow tests serve over local HTTP.
`node scripts/harness.js` defaults to `app.html`. Legacy UI suites and the
three-way builder drift check are retired; captured v1 compatibility fixtures
remain tested. Detailed coverage mapping is in `RELEASE_V2.md`.

Every ticket has one implementation commit, an Unreleased changelog entry, and
`scripts/messages/<ticket>.msg` plus `.files`. The manifest includes both envelope
files and exactly the ticket diff (including deleted paths). Run preflight before
push. Existing user authorization governs publishing; do not repeat approvals.
A build request can prepare a PR while actual release prerequisites are pending.
Never declare Pages current without comparing served and committed bytes.

A PIA ticket also bumps `build.txt`, `BUILD` and `<meta name="pialax-build">` in `app.html` to
its number (test-app fails otherwise). To check a phone's build against main, open
⚙ (ⓘ → ⚙ on any phone): ⚙ #NNN must equal main's `pialax-build`.

Release v2.0.0 only after the same-day migration and device/provider evidence in
`RELEASE_V2.md`. Date the changelog on release, then create an annotated tag at
verified main. Preserve unrelated Unreleased entries. Revert only PIA-147 for UI
rollback; retain shared records and local migration journals. No Worker deploy
is required. If a later ticket does deploy the Worker, `verify-live.sh` spends
one authorized SerpAPI search and must be explicitly budgeted.
