feat(app): family memory, what the last trip there was; ⚙ #179

A trip's record is deleted 400 days after its last change. The next trip
to the same place with the same people now carries it: days, last total,
lowest price check and how long before, landings, who drove.

- Model: 📖 in idea.notes after 💲 (at most 4 trips, no names, yields to
  the caption); tripMemory, memoryFor, holidayLike.
- App: 📖 Last time on the trip page, P-last with this trip's total beside
  it, a chip on the days step that leaves it out; Plan again takes a
  holiday's days as last time.
- Tests: the marker both ways, whose memory it is, the four-trip chain,
  real taps at 320px and a 23px root with two and seven flyers; #178's
  "nothing is written" check now looks at every request.
- BUILD, build.txt and <meta name="pialax-build"> 179. No Worker change.
