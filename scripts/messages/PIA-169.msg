feat(trip): the path and the one next step; ⚙ #169

The trip page knew each person's next step but showed it only to some, at
some stages; a guest who tapped In had nothing to do until the 🔒.

- Model: tripPath (Ask, Lock, Book, Go: done / now / next, and who stands
  at each) and nextStep (what this phone does next, or whom the trip waits
  on), derived on each render; nextStep wraps primaryAction.
- App: the path and one card under the dates (one sentence, one button, at
  most one quiet line) hold the answer row, the primary and Remind; the
  key keeps Rides and Hosting. A face that moves a stop slides there, or
  wears a still ring with reduced motion. "See flights" before the 🔒 for
  a traveler who is In. Whoever creates a trip is answered In.
- Words: data-step, the trip page only, at most 12, apart from 14 + 5;
  Coming?, Hosting?, Waiting and Booked leave the marked list. The census
  is re-baselined for the trip page's states and the key alone.
- Tests: 98,304 trip pages with no dead end; every card; layout at every
  width; the slide. Also two checks that already failed on main: a clock
  pinned in test-trust, flex-end / flow-end in test-viewport.
- BUILD and <meta name="pialax-build"> 169.

No storage format, link, Worker or shared-record change.
