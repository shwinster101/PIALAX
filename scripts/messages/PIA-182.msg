feat(app): the trip days: I'm here, home safe, and a card that knows the hour; ⚙ #182

A walk of New Year's as each family member found every booked phone saying
"Follow your flight" for six days, landed or not, and no way to see who had
arrived or got home.

- Model: travelPhase, rollCall, wishOn; 🙌 (last marker) with herePatch,
  hereRequest, hereGuard; hereText. nextStep gains land, stay, home, safe;
  primaryAction offers Track only while a flight is ahead.
- App: the card's faces, 🙌 I'm here / 🏠 I'm home with ↩, Tell the group;
  poll redraws when the phase moves.
- Fix: a removed trip no longer says "Follow your flight" on its days.
- Tests: every hour of the week through the model (6,000), the real Worker,
  real taps for three and eight at 320px and a 23px root.
- BUILD, build.txt and <meta name="pialax-build"> 182. No Worker change.
