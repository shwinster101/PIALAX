feat(trip): pass it on; messages say what they ask, and guests tell the organizer; ⚙ #172

The last guest to answer saw "Dates aren't locked yet" and had no way to
tell the organizer, who found out only by opening the app. Share and
Remind sent a bare link whose preview always asks for an answer, even
when the ask was to book.

- passText / passHow (pure, beside rideText): a trip's link goes with its
  name, its plan's days and what is asked: are you in, time to book, or
  ready to lock the dates. Never a price, a note, a key or a token.
- nextStep's "open" is "tell": once everyone answered, a guest's card has
  one button, "Tell Ashwin", with the group link. After it, that phone
  says whom it waits on (pialax_ui_v1.told) until the plan or people change.
- The record does not say who organizes a trip, so the organizer's own
  answer carries a new last marker, 🧭. An older trip gets it with their
  next answer; until then the button says "Tell the group". It is the
  first thing dropped when a note is full.
- BUILD and <meta name="pialax-build"> 172.

No Worker deploy, no new link format.
