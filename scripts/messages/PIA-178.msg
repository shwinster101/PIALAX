feat(app): fewest drives, the flights that ask least of whoever drives; ⚙ #178

The cheapest fare for each person can mean a second five-hour drive for
the family. P-total now offers 🚗 Fewest drives +$60 (★ when the
cheapest already is it), and P-drives sets the two choices side by side.

- Model: fewestDrives tries every offer the unbooked travelers' fresh
  fares keep through rides(), so a drive is a run in P-rides; null while
  any fare or landing time is unknown. drivesText: landing times, no
  price.
- App: SHEETS.drives, drives / telldrives, two key entries. No search,
  nothing stored, the organizer's token phone only.
- Tests: 60 random trips checked against rides(); real taps at 320px and
  a 23px root; seven flyers over two airports within 20 words.
- BUILD, build.txt and <meta name="pialax-build"> 178.
