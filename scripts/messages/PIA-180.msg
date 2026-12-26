feat(app): rides that match the real plan; ⚙ #180

The ride plan knew a host as home for the whole trip or as a flyer who
never drives. It sent Mom & Dad to O'Hare two days before they were back,
and could not say "we meet on the 22nd and ride home together".

- Model: hosts' own days bound who can drive and who is there; 🤝 in a
  traveler's answer is a later ride home (meetOf, meetRequest); a run whose
  drivers get back that day is one-way; keepsHome: family who live there
  and fly in still drive.
- App: Days home on a host's line, P-meet from a pickup in P-rides, 🤝 on
  the Map, the board's sheets, the message and the calendar.
- Tests: the real Thanksgiving through the model, the app and real taps at
  320px and a 23px root with two and seven in the car.
- BUILD, build.txt and <meta name="pialax-build"> 180. No Worker change.
