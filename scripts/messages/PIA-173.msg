feat(trip): a trip of one is Plan → Book → Go; ⚙ #173

A solo traveler was walked through a group's steps: add everyone, an Ask
with nobody to ask, Lock dates with yourself, then a landing time nobody
was waiting for. Next stayed grey until a trip name was typed.

- model.solo: the only member is this phone's, travels and organizes the
  trip. Derived, never stored; someone joining brings the full path back
  with every answer and booking as it was.
- primaryAction gives 'book' as soon as there is a place and days ahead;
  nextStep never gives answer, share, lock or wait. Booked is "You're all
  set" with the landing time as a quiet line.
- Create: "Just me" on the people step while mine is the only row; a trip
  with no name typed is called by its city (a group's too).
- No 1/1, group icon, In chip or share reminder; More says "Planning".
- BUILD and <meta name="pialax-build"> 173.

No Worker deploy, no new storage key or link.
