feat(app): a ride home can start at any named place; ⚙ #181

The family met at a cafe on 11/22, not at an airport, and home was three
hours away. #180 could only offer an airport and that airport's drive.

- Model: 🤝 may carry a place and the typed drive home (meetRead, meetTok,
  placeOf, driveRead); run.place, run.from; its own run, its own location
  in the calendar event.
- App: 📍 with two fields in P-meet; the place in P-rides and on the drive
  button; the drivers' landing before it.
- Fix: ↩ after a changed or removed ride (#180). The drive button caps its
  faces, so a full car no longer stretches the page.
- Tests: the real lunch through the model, the app and real taps at 320px
  and a 23px root with two and seven in the car.
- BUILD, build.txt and <meta name="pialax-build"> 181. No Worker change.
