# v2 acceptance review — PIA-145–147

PIA-144/145 established this acceptance contract. PIA-146 adds explicit migration;
PIA-147 implements entry cutover as a release candidate. See [RELEASE_V2.md](RELEASE_V2.md)
for the coverage disposition and pending actual-family launch checks.
The acceptance contract is the owner's posted PIA-140–145 checklist and the
repository's documented job/tap targets. The separate original “six asks” text
was not available; this review does not invent it or claim to verify its wording.

## Browser evidence and gate

`bash scripts/preflight.sh` runs the Node suites and `test-job-flows.sh`.
The latter must launch Chromium and complete every suite; an unavailable browser,
a skip, a timeout or a failing assertion blocks shipping. It serves the app over
loopback HTTP, so file-URL browser policy cannot silently remove coverage.
Per-suite logs and `report.json` are written under the printed evidence directory
(`PIALAX_TEST_REPORT_DIR` overrides its temporary default).

| Contract | Required evidence |
|---|---|
| PIA-140: one real-fare total, cost before spend, limits and shared cache | Existing app/trust/word/viewport cases; map destination cases; no guest prices; 4/tap and 8/visit, daily UTC and monthly reset checks |
| PIA-141: Thanksgiving S1, fixed dinner day, no estimated fare | Model and real-Worker browser S1 jobs; pinned event date; cached/current/week total agreement |
| PIA-142: people × trips, hosting counts, four columns at 360px | Full Family word/viewport jobs, role/answer cases and board model tests |
| PIA-143: exact SRI/data pins and useful fallback | Live security hashes plus verified-asset browser jobs, each library/data/digest failure, shared airport choices and destination-preview races |
| PIA-144: presence and double-bookings | Calendar browser jobs at all three widths/themes; every day checked against the shared record; inclusive overlap, headcount two, Maybe, cross-phone Out, person/Back and dated creation |
| PIA-145: bounded jobs and consistent facts | Full word jobs, Calendar, v2 viewport and map suites invoked by the required preflight gate |

The existing Diwali/Tahoe totals remain 13/19 taps: 11/17 in-app taps plus two
assumed native chat/Send steps, as their original assertions document. Browser
tests verify the actual share payload; they do not automate a phone's native
share sheet. Group-link RSVP remains three steps. Calendar adds one tap from a
trip/list to Calendar, one from a day to P-day, one from its face to P-person,
and one from P-day ＋ to the normal create flow with the selected date.

PIA-154 re-measured both: Diwali and Tahoe stay 13/19 (the new trip's Share is
its primary, one tap, as 📣 was). Paths it moved, each counted by `test-words`
with real clicks: the phone calendar is 3 taps (⋯ More, 📅 Calendar, 📅 Phone),
Edit and the caption 2 (⋯, the row); sharing a trip is 1 for the organizer (the
Share primary while someone waits, else the nav's share symbol) and 2 for a guest
(⋯, Share); nudging one waiting person 2 (their face, Share); locking the dates 1
once everyone answered ("🔒 Lock dates", ↩ in its toast), else 2 from P-dates;
changing my answer 2 (my answer chip, the new answer); the organizer's booking
mark for someone 2 (their face, "☐ Booked", 🎫 until PIA-156); flights before 🔒 2 (my bar, ✈↗); the build
check stays 2 (ⓘ, ⚙). Group-link RSVP stays three steps; a nudge link two.
Two jobs got longer on purpose: moving the plan a day is 3 taps (the pill, −1 or
+1 in P-dates, Save) where the trip page's ±1 was 1, since a set plan rarely
moves; and 🧭↗ Explore for an idea with no place is the organizer's card alone
(guests cannot change the destination, and the trip page's primary is Share).

PIA-155 adds three, each counted by `test-words` with real taps through the real
Worker: removing a trip for everyone is 3 taps (⋯ More, 🗑 Remove for everyone,
🗑 Remove) from its card or its trip page, a v1 trip too, as it is (before, it was
impossible without ⤒ Update trip first); ↩ in the toast, or on the removed card on
the 🗄 Archive shelf, puts it back as it stood (paid with its amount, or chosen
with its own stored choice and estimate), and other phones see it there like any
removed trip; a removal or ↩ another organizer phone made first settles with
nothing sent. Hiding a trip on this phone is 2 taps (⋯ More, 🗄 Hide on my
phone; "Show on my phone" once hidden; nothing is sent). Pricing one unbooked
traveler after 🔒 is 2 taps (their face, 🔍N with its cost), since the trip page
shows no price row after 🔒 until a fare is cached.

PIA-156 adds one and keeps the rest, counted by `test-words` with real taps:
reminding the one traveler still to book is 1 tap on the organizer's phone (the
key's Remind, "Remind Anjo", ending its first row, ⏳ Waiting: their own guest
link; before, her face then Share, and her sheet offered no Share once she had
answered In); several waiting is 1 tap too (the key's Remind, the trip's guest
share, or the Share primary when that is already the primary, and the key then
adds none). Nudging someone who has not answered stays 2 from their sheet (or 1
from the key when they are the only one waiting besides the organizer). The
booking toggles keep their taps ("☐ I booked" 1; "☑ I booked" 2 to undo; the
organizer's "☐ Booked" 2 from the face). The word rule allows 5 marked label
words a screen (Booked, Waiting, Hosting join the list, for the key's rows only;
a row past the 5 keeps its glyph and faces and drops its word). On a short phone
(678px tall) the key takes only the space under the rows that were already there
(the price row, 💵 Paid), so they keep their first-screen place, and its ⏳ Waiting
row with Remind comes first.

PIA-169 moves these jobs into the trip page's one card, counted by `test-words` with
real taps: Remind and Share stay 1 tap (the card's button or its quiet line; the key's
⏳ Waiting row and its Remind are gone), "☐ I booked" stays 1, and a traveler who is In
sees their own flights before the 🔒 in 1 (See flights ↗). Whoever creates a trip is
answered In, so a new organizer's first tap is Share.

PIA-170 shortens the first trip, counted by `test-words` with real taps: from a phone with
no trips to a 4-person New Year's trip in 9 (the 🎉 tile, Next, ＋ for each of three others,
a tap for each of two cities with several airports, Next, Create). The Tahoe job of PIA-136
AC9 is 18, one under the spec's 19 (step 2 opens on my own row).

PIA-171 gives every phone the price, counted by `test-words` with real taps on two phones: a
guest reads the group's total, its change and its age on the card in 0 taps (before, never),
its last checks and their own Google Flights search in 1. The organizer's check is as
before: 2 taps, its cost shown first.

PIA-174 starts the next trip from the last one: a past trip to the same crew and place in 1
tap (the place was retyped before), with nothing else of it carried over.

PIA-173 shortens a trip of one: from the first screen to its Book button in 7 taps and 3
typed fields (8 and 4 before), with no share, answer or lock on the way.

PIA-172 closes the gap between phones: once everyone answered, a guest tells the organizer in
1 tap and Send (before, not possible), checked by `test-app` on two phones through the real
Worker.

PIA-157 adds rides, each counted by `test-words` with real taps through the real
Worker: Mom & Dad claim a run in 2 taps from the list (the card's 🚗?, then
"☐ 🚗 Drive" in P-rides) and in 2 from their own link (the "🚗 Rides" primary,
then Drive); ↩ in the toast takes it back in 1; their runs go to the phone's
calendar in 1 more from the same sheet (📅 Phone). The organizer asks a driver in
1 (the key's Ask: Mom & Dad's own link with the ride in words), covers a run for
someone in 2 (its chip, their face; their answer is marked 📞 when it was their
first), puts a moved ride back in 2 (its ⚠ chip, ✓) and reminds a driver in 2
(the Rides row, the run's share). A traveler marks their own 🚌 or 🚙 for a leg
in 2 (their chip, the glyph), and the organizer for them in 2. The word rule
allows Rides as a marked word in the key's row and the primary only; P-rides
keeps ≤20 words, unmarked, on the 8-member trip too.

PIA-159 adds each leg's real airport and 12-hour times, counted by `test-words`
with real taps through the real Worker: a traveler's first times on a rides trip
in 6 ("🛬 Landing time", PM, Midway, the 🛫 field, PM, ⌄; the 🛫 follows the
landing's airport), a time change in 3 (the bar, the leg's [code time], ⌄; the
saved time's AM / PM carried), and the organizer's airport-only fix of times
entered before #159 in 4 (the bar, the leg, Midway, ⌄), with "Tell" for the driver
the move affects. On a rides trip a leg's first time asks for its airport (+1 tap
against a default). The word rule becomes 14 + 5: a screen keeps at most 14
ordinary words and 5 marked label words (the list unchanged); a time's digits are
free and its AM / PM counts; a popup keeps 20, unmarked.

The suites compare dates, event-day constraints, answers, stages, bookings,
headcounts, airport choices and totals with the same shared record/model.
Writing jobs use the real in-process Worker. Paid upstreams are fixtures; no
live search, email, extraction or other paid action is used for acceptance.

## v1 purposes and their v2 disposition

Reviewed against `FEATURE_INVENTORY_UI_OVERHAUL.md`, current v1 page controls and
the later PIA-047–131 implementations in the shipping pages. Rows group controls
by purpose; keeping a purpose does not require keeping every v1 widget (D1).
Retirements below are explicit design choices under D1/D4, not claims of parity.

| v1 purpose / controls | Disposition in v2 |
|---|---|
| Find, create and revisit trips; watchlist stages and quick-add | Covered by the Watchlist (Ideas until PIA-171), the create flow, stage controls, shelf and shared trip links; PIA-155: ⋯ More's 🗄 Hide on my phone (this phone) and 🗑 Remove for everyone (a v1 trip too, before ⤒ Update trip), both undone from the shelf |
| Keep each trip's decisions coherent across surfaces | Covered by the shared `/idea` record and derived trip model; no second local trip-facts store |
| Coordinate arbitrary people, family defaults and party sizes | Covered by create/edit presets and members; date-aware JAX/LGA transition, Mom & Dad ×2 retained |
| Solo travel versus family meetups | Covered by the same one-person/multi-person trip model; separate app modes retired |
| Ask who is coming and let people answer | Covered by personal/group links, face choice, In/Maybe/Out, joins, nudges and organizer proxy answers |
| Agree on dates without erasing people's own plans | Covered by plan/own-date pickers, presence board, lock/unlock and booked-date guards |
| Choose a holiday and keep the dinner/event day fixed | Covered by holiday picks, pin and shared date constraints |
| Compare candidate travel weeks | Covered by on-demand real-fare cheapest week, S1 regression and explicit Move; mock cheap-day scores retired |
| Compare a different meeting city / hub | Covered by explicit Map destination previews and Use; automatic estimated all-hub rankings retired |
| Use PIA/ORD or LGA/JFK and different in/home airports | Covered by hub/metro rules, open-jaw links and personal airport choices; ORD drive pivot retained |
| Search nearby origin airports and identify the real winner | Covered by capability-gated multi-airport searches, winner facts and editable origin; no synthetic saving claims |
| Book a traveler's flight with correct party size and dates | Covered by Google Flights handoffs, per-leg links and golden-link tests |
| Standalone global one-way search mode | Deliberately retired; dated shared trips and their one-way leg handoffs are retained |
| See a single family cost and who is still unpriced | Covered by the shared priceRows/priceTrip rule, total/parts and partial-fare faces; PIA-171: the group total on every phone, with its age |
| Know price age, quality, source and movement | Covered by age, stops, Google price level, real previous-fetch delta and unsearched/no-fare states |
| Synthetic price charts and long-term sample-price history | Deliberately retired; no estimated history masquerades as a real offer |
| Trigger live pricing while controlling spend | Covered by the single explicit runSearch path, shown cost, cache, visit/day/month caps and token gate |
| Remember a traveler booked and record flight times | Covered by booking marks (✈, PIA-156; the trip page's key says who booked, who is still to book and who hosts), flight-time entry, return invitation and recorded pickup times |
| Track an actual flight on travel day | Covered by Flighty handoff; live flight tracking remains outside PIALAX |
| Coordinate rides, arrival gaps and alternate airports | Covered by Map, shared pickup lanes, P-day map mode and cheapest cached pickup pair; PIA-157: who drives each run (claims in the driver's own answer), a traveler's own 🚌 / 🚙, ⏰ when to leave home, the key's 🚗 Rides row and primary, P-rides, the driver's timed events in the phone's calendar, Ask / Remind / Tell in words beside a guest link; departures bracketed ⏱ too; PIA-159: each leg's real airport (Midway), one drive to two airports, 12-hour times |
| See geographic routes at home or abroad | Covered by pinned world map, origin faces, routes, destination/alternate pins and fallback roster |
| See who hosts and who should host next | Covered by Family's cross-trip hosting counts and headcounts |
| Hosting prep and potluck (PIA-158) | Covered by P-house (the trip header's picture on a hosted trip): the house drawn from the record by day (who is home, who is on the way, Kona at the door), ⏳ the days left, and 🧺 what each person brings (up to 3 dishes in their own answer, the driver's claims kept); Kona at home on Mom & Dad's sheet and "At home with Kona" in P-pet; 🎊 once a phone when everyone is booked and every ride covered |
| Nebby's travel guidance (PIA-148) | Moved, not retired (PIA-158): from every trip's Note sheet to P-pet, on the trips where Ashwin travels (once he has answered), with "☐ 🐈 Nebby" in his flight section (🐈 legs in his own answer), his checklist kept on his phone, "+ Nebby 🐈" in the ride words and the driver's calendar events; the fold's stale "Still unconfirmed" line replaced by the checklist |
| Expense allocation, reimbursements and cash settlement | Deliberately retired; the paid trip total remains, but PIALAX is not a settlement ledger |
| Spot schedule conflicts and people present each day | Covered by Calendar and P-day using existing presence/clash rules; other-trip knowledge is limited to this phone |
| Put a trip into an external calendar | Covered by `.ics` and Google Calendar handoffs, own dates and exclusive event-end tests |
| Communicate a plan to another person | Covered by native share/copy and safe guest links; standalone exported image cards retired |
| Move an organizer's access to another device | Covered by own-device organizer links; guest payloads exclude keys/tokens |
| Save/share a set of trips | Covered by per-phone lists and list links; newly created trips do not silently appear on another phone |
| Preserve legacy link/storage compatibility | Covered by existing link/storage/router tests; live legacy-document/history conversion is explicitly PIA-146 |
| Keep a short trip caption or personal note | Covered by shared captions and response notes, with visible limits rather than hidden loss |
| Paste/email/PDF extraction, assistant fact/event log and decision engine | Deliberately retired from v2; direct shared edits, bookings and notes replace its planning inputs, not its full extraction feature |
| Structured passport/PTO/baggage task lists and local blocker/next-action widgets | Deliberately retired as separate task-management controls; not claimed to be reproduced by a short caption |
| Price targets, background watches, emailed alerts and outbox/test-email UI | Deliberately retired from the v2 interface; manual freshness/spend controls remain. Existing Worker/v1 services are not changed by these tickets |
| Saved-search setup and automatic seeded personal trips | Separate setup/seed engine retired; real shared trips, own origins and explicit group presets remain. Personal history import is PIA-146 |
| Desktop/mobile navigation, themes, labels and touch access | Covered by three labelled tabs, centered desktop phone layout (PIA-160: a framed 430px column), one sheet, keyboard focus/Back, glyph key, strict words and viewport gates |
| Readable for every family member (Text Size, contrast, motion) | Covered by PIA-160: one type scale of seven :root tokens that grows with an iPhone's Text Size (capped ×1.118 on screens, ×1.353 in sheets, toasts and labels), a 13px floor for what a family member reads and 16px inputs, --edge on tappable controls and ≥4.5:1 small text in light, dark and Increase Contrast, quiet (not faded) read-only controls, still reduced-motion cues, toasts and labels that stay long enough to read; ⚙'s 📐 / 🔠 for a device check |
| Security, credentials and cache trust | Covered by unchanged Worker authorization plus app token/header, share-privacy, CSP/SRI/data-digest and v1 cache-compatibility tests |
| Debug flags, mock/live badges and unrestricted proxy overrides | Debug/mock presentation retired; settings are limited to the configured CSP Worker peers and explicit organizer access |
| Root URL / old-page replacement | Implemented by PIA-147 redirect shims; public deployment pending release checks |

## PIA-146 migration and history import

`P-migrate` is offered only with valid organizer access. It reviews the existing
plan or the confirmed travelers' span, names/faces and notes. It updates the same
record and preserves member codes, access keys, personal dates, airport picks,
answers and booking marks. Booked travelers' inherited dates are pinned before
a plan move. Chosen legacy prices are removed; undated ideas retain their window.
Fresh reads reject a stale review before writing. Partial steps are journalled,
and a lost update reply is recognized from its resulting record rather than
blindly repeated. A changed record requires review again.

Settings' explicit 📜 import reconstructs v1's six real starter records with its
existing corrections, local overrides and added items. It also discovers live
shared IDs/keys added since this phone first opened v2. Linked trips are reused;
new records require review of dates, travelers and the shortened shared note.
Original notes can be read in pages, and a source-only JSON backup preserves
the full original storage and resolved records without keys or tokens. The v1
storage is never modified. Importing a past booking marks confirmed travelers,
not a fabricated payment. Postponed Cary is dropped without attendance; NYC
keeps its absent return, shows its known departure and has no invented continuous
Calendar presence. London uses four people and Anjo's historical JAX origin.

`pialax_transfer_v1` holds per-phone progress, source mappings and migration
steps. Web Locks serialize imports across tabs. Unsupported locking, corrupt
progress or unavailable durable storage stops creation. Confirmed creations
resume remaining writes after reload; known matching shared history is reused.
There is no global list: another phone must receive the shared IDs before it can
recognize those records. The unchanged Worker generates a random ID/key on
creation and has no idempotency lookup. If its creation response is lost, that
source is marked uncertain and cannot be blindly retried. This is a deliberate
duplicate-prevention stop, not a claim of automatic recovery of unknown IDs.

`test-migration-browser.js` runs real Chromium against the in-process Worker,
covering the three mobile widths and both themes, storage/source compatibility,
partial and lost writes, stale reviews, booking protection, history, word budgets,
44px targets and no paid requests. It is required by the job-flow preflight gate.
These are fixture migrations; no family's live shared records are changed by tests.

## Remaining cutover requirements

Implementation order, test-retirement mapping, intent-level acceptance criteria,
release evidence and rollback are specified in
[`PLAN_PIA_147_CUTOVER.md`](PLAN_PIA_147_CUTOVER.md). This is a plan, not evidence
that the pending checks below have passed.

- Use PIA-146's review/import on the organizer's actual phone and reconcile the
  resulting shared IDs before PIA-147. A green fixture suite is not a live-data import.
- PIA-147 switches entry URLs, preserving query strings and hashes, only after migration.
- Record the two-person shared-list comprehension check and Mom & Dad icon check.
- Complete previously recorded real-device booking-return, keyboard and calendar-file checks and the real adults=2 fare-price verification. Browser fixtures are not proof of a provider's live party-price convention.
- If the separate original six-asks document becomes available, reconcile its exact wording before claiming that original review complete.
- PIA-157 rides on real phones (pending): ⚙ #157 on Mom's and Dad's phones; a multi-event rides `.ics` from 📅 Phone offers Add All on iPhone with both alarms, and adding it again after a change updates the events by their UID rather than duplicating them (PIA-159 changes the UID's format once: an event added on #157 / #158 is added again beside the old one); the ⏰ times (12-hour since PIA-159) read clearly to Mom & Dad; 🚗 and 🚙 are told apart at the key's and the Map's sizes, light and dark.
- PIA-159 on real phones (pending, never auto-passed): ⚙ #159 on Mom's and Dad's phones before 11/19 and before anyone claims a ride (owner #10); the rollout order ship → ⚙ #159 on the parents' phones → Anjo enters her times only once her phone shows ⚙ #159 → claims (owner #11). Mom's iPhone: the 13px board labels, the 17px P-rides lines and the drive primary read without glasses at her text size; 📅 Phone imports the Midway pickup as Fri 7:45 PM to Sat 1:15 AM with alarms Thu 7:45 PM and Fri 7:15 PM, its location opens Maps at Midway, its notes show the words and the link, and adding it again after an airport change replaces the event by UID; the 🎊 or echo toast never covers the drive primary. Anjo's iPhone: ⚙ #159 before she enters her times; the number pad with the [AM | PM] segment in 6 taps, the Midway pick and the echo; the app-switch flush. Ashwin's iPhone: retyping 3:47 PM in 3 taps with the carried PM's pulse and the echo. A stale #157 / #158 tab, if any, shows "🛬MDW 🛫MDW" as note text and loses nothing. Before ship: confirm nobody added P town's rides with 📅 Phone (the UID format change would add them again once), that the live trip has no ride claims yet, and that no live note holds prose starting with 🛬 or 🛫 and three capital letters (#159 reads it as an airport marker and its next write drops it).
- PIA-159 browser checks not written yet (pending; the behaviour was checked by hand, nothing guards it): the moved 🚗 alt-airport tag on the board; the 13px label overlap on the 8-member trip (at 14 words its labels are dropped, so P town's board carries that check); the two-face drive primary on the day before at 360; Mom's cover-both (2 taps) and all-three (4 taps) flows; the hold and the flush as real clicks (they are `test-app` cases); the Map ladder's drop order; P town's exact fitter outcomes and the full AM / PM word lists in `test-words`' P-rides pins.
- PIA-160 on real phones (pending, never auto-passed): Mom's iPhone shows ⚙ #160; write down its 📐 and 🔠 with Settings › Display & Brightness › Text Size and Display Zoom; without glasses, in dark mode at night, she reads the board's names, "MDW 10:30 PM" and its PM, the key's words, the drive primary's "⏰ 12:05 PM" and P-rides' times; one Text Size step up visibly enlarges P-rides and P-person with nothing overlapping, the board grows a little and every time label stays on its bar's track; the long-press bubble and a grey control's "why" can be read before they hide; "☐ 🚗 Drive" has a visible edge; tapping a field never zooms the page; with Reduce Motion, 🛬 Landing time shows a still ring; with Increase Contrast, edges and grey words are darker (Text Size, not Safari's aA page zoom). Dad's iPhone: ⚙ #160, the same Text Size check, and the card slot "🚗⏰ / 12:05 PM" in daylight. Anjo's iPhone: rounded digits look right, the 6-tap entry by thumb, the echo is readable, no grey square after tapping ⓘ, and one sentence on whether it feels like an iPhone app. Ashwin: the same on his iPhone and a tap visibly dims; on desktop Safari and Chrome, Tab through the trip page with rings never under the sticky bar, the arrows in [AM | PM], the framed column, a hovered ✓ / booked toggle keeping its green, and Chrome's "Very large" font size growing the sheets. The owner's 440pt iPhone (⚙ 📐 440): the first screen keeps ⏳ Waiting and Remind above the primary, and the Rides row shows 2 chips, "+2" and Ask with a visible gap before Ask.
- PIA-160 checks not automated (pending): the census, the text-size runs and the new geometry run in Chromium on Linux, which has neither SF Pro, SF Rounded nor `-apple-system-body` (Text Size is emulated by overriding the root's size), so the real iOS widths and fonts are the device checks above. Targets under 44px that PIA-160 leaves as they were at #159: the trip card's title button (42.5px tall; the card's overlay is its real target) and, at 320px, the Calendar and P-dates day cells (about 41px wide) and P-new's scene tiles (about 39px). Not written as browser checks yet (nothing guards them): Anjo's 6-tap first entry at a 23px root, and P-person's edit row there (the field and [AM | PM] side by side); a 320×568 smoke run (P-house's five dish columns, the Rides row with no chip at a larger text size) and an 11-day trip with a traveler on days 5–7 at 320 and at 360 with a 19px root (fitTimes' pinning); the owner's Rides row with its no-time chips ("2 chips +2" at 430 / 440); the tapped "☐ 🚗 Drive" keeping its place (it moves up about 56px on the first claim at 390×844, as at #159, while the sheet grows by its 📅 Phone row); ink gaps between the board's day numerals (test-app pins the steps at 360px: 10 days every day, 11 every other, 22 every third); the names census of roles, accessible names, data-lbl and data-act in DOM order (the words census holds words only; the new wrappers, +N's role and the roving tabindex are checked by test-app's markup regexes); runs at a 19px root (beyond the times echo's toast) and a 28px root, 844×390 landscape and 1440×900; Increase Contrast and reduced motion on a phone (the laptop run has both); Tab runs on Mom & Dad's page, P-person and P-rides (only Ashwin's trip page is tabbed); the size-token × scale equalities beyond the board's labels, P-rides' legs and its day heads; the card title at 360 with a 19px root; the 8-member board's names; the toast's 398px cap on a desktop (the laptop run checks only that the times echo and its share symbol stay inside the toast and the column); P-rides' 24px / 8px around its day heads, the toast's and the bubble's 17px wrap, the long-press bubble's size, the calmer host hatch and the Out names' ink (the edges and small-text contrast are measured on the list, P town, P-rides, P-person, P-house, ⚙ and the echo, in light and dark).
- PIA-161 on real phones (pending, never auto-passed): ⚙ #161 on Mom's iPhone; at Text Size two and three steps above the default (🔠 21 and 23) and at her 📐 width, P-rides before and after she claims: each leg one line ("💪🐈 ORD 2:35 PM 🌽", "① 💪🐈 ORD 3:47 PM 🌽"), 🛬 / 🛫 beside the ⏰ range, Drive at each card's right edge, nothing sideways; with Display Zoom (📐 320) a leg is one line or its face over the indented "ORD 3:47 PM 🌽", never a 🌽 or 🚗? alone, and the trip card reads "thanksgiving" whole with its slot under it. The iPhone estimate leaves about 1px for the not-yet-claimed 11/30 legs at 375 with 🔠 23: note whether they are one line there (two planned lines are acceptable); with Display Zoom (📐 320) at the default Text Size, Chromium leaves as little as 4px for a leg's one line: note whether the legs stay on one line (two planned lines are acceptable there too). At 🔠 19 (one step above the default) and her 📐 width, note whether the Drive she taps for her first claim moves away under her finger as the 📅 Phone row appears (in Chromium it moves up 46px at 375–402px, where #160 moved it 0–13px: HQ §12). Anjo's and Ashwin's iPhones at 🔠 21 and 23: P-person's "[MDW 10:30 PM] 🚗?" one line or under the day together, and [✈ Track ↗ | ☑ I booked] inside the sheet; on Anjo's own P-rides at 🔠 21 and 23, never a 🌽 or 🚗? alone under a time, and 🚌 🚙 together at the card's right edge (on the leg's line or under it).
- PIA-161 checks not automated (pending): Chromium on Linux draws Inter and Noto emoji, so iPhone widths (SF, SF Rounded, Apple emoji, ①) are estimates (text ×1.03); the moved (⚠🌽) and two-driver legs, the three-line tail ([code] over [time driver]) on a joined run with a two-digit hour at 320 with a 23px root, the organizer's candidate faces and 🚌 🚙 rows (their right edge is checked on Ashwin's own P-rides at each context's own size only), Anjo's own P-rides (her legs with 🚌 🚙, the others' 🚗?) and her own editable P-person rows (including the read row beside an open edit row, where a tap can move the time to the line above: HQ §12), and dark mode beyond each context's own size are not walked by the matrix; nor is the tapped "☐ 🚗 Drive" keeping its place on Mom & Dad's first claim (at 390×844 it moves up 87px, #160 56px; with a 19px root 46px at 375–402px, where #160 moved it 0–13px; HQ §12 has the table).
- PIA-169 on real phones (pending, never auto-passed): ⚙ #169; a new organizer goes create → Share → Lock dates and a guest opens the link → In → Book without asking anyone what to do next; the path's words and faces read without glasses in dark mode; the face's slide to its next stop is seen (and its still ring with Reduce Motion on).
- PIA-170 on real phones (pending, never auto-passed): ⚙ #170; someone who has never seen the app makes a trip from a holiday tile without asking anything; the iPhone keyboard leaves a typed city's airport chips in view and tappable; autocorrect does not rewrite a city; the tips read as help, and Skip is found; a guest opening their first link taps their face.
- PIA-171 on real phones (pending, never auto-passed): ⚙ #171; the organizer checks prices once and Mom, on her own phone, says what the number on the card is, whose flights it covers and how old it is; "Watch fares ↗" opens her own search in Google Flights (or its app) with the Track prices switch in sight; a phone still on an older build shows the 💲 marker as note text until it reloads.
- PIA-172 on real phones (pending, never auto-passed): ⚙ #172; the last guest to answer taps "Tell <organizer>", picks the family chat, and the message arrives with its words and the link's preview; the organizer opens it and locks the dates; Remind after the 🔒 reads "Time to book".
- PIA-173 on real phones (pending, never auto-passed): ⚙ #173; one person makes a trip for themselves without asking what "Just me" means and books it; then someone joins from the shared link and both see the four stops.
- PIA-174 on real phones (pending, never auto-passed): ⚙ #174; after a trip ends, the list shows its crew and the next holidays, and Plan again opens setup with them.
- PIA-175 on real phones (pending, never auto-passed): after one last reload by hand to ⚙ #175, leave the tab open; after the next release, switch away and back in Safari: ⚙ shows the new number, on the same trip, with nothing lost.
- PIA-176 on the live Worker (pending, never auto-passed): EMAIL_SETUP.md done; `verify-mail.sh` and `verify-live.sh` pass; the test email arrives; after ⚙ #176 opens once on the organizer's phone, a real trip's last answer sends one email.

No pre-cutover human check is represented as an automated pass.
