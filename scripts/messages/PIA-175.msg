feat(app): an open tab updates itself; an older trip learns its organizer; ⚙ #175

Every release needed each person to close their old tab, and a trip made
before #172 kept saying "Tell the group": tapping the In the organizer
already had sent nothing.

- build.txt holds main's build number. Shown again after it was hidden,
  the app reads it (at most every 3 minutes) and reloads when it is not
  BUILD, later or, after a rollback, earlier.
- updQuiet: never with a sheet, a focused field, a tap since the return,
  a write, creation or search out, a Book tap away or back, an undo on
  screen, or a draft only in memory; then the next return. One try per
  build in 10 minutes.
- A bare GET of one exact address, added to connect-src; only from the
  app at its own address.
- withLead: the organizer's own next write, the same answer tapped again
  included, adds the organizer marker while the trip names nobody.
- test-app fails unless build.txt, BUILD and pialax-build agree.
- BUILD and <meta name="pialax-build"> 175.

No Worker deploy, no new word, storage key in localStorage, or link.
