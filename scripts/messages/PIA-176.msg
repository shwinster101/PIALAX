feat(worker): the organizer hears by email; ⚙ #176

PIALAX notified nobody: a trip waited until its organizer opened the app
or someone pressed Tell.

- worker.js mails the organizer (Resend) when everyone answered, someone
  in or maybe is now out, or everyone booked: tripTally before and after
  the write, tripNews. Stored first; the reply does not wait for it.
- Off without the secrets RESEND_API_KEY and ORGANIZER_EMAIL.
- Only trips a phone with the edit key and the organizer token has read.
  app.html sends the token on that one GET /idea until the reply says
  mail: true (mailAsks); never on a write or someone else's trip.
- The organizer's own writes mail nothing; once an hour for the same
  news; the daily email cap holds; none for a trip that is over.
- Never a price, note, key, token or the address in a mail, trip, reply
  or log. The marks (notify, mailed) are stripped from every reply.
- EMAIL_SETUP.md, scripts/verify-mail.sh (one email, no search).
- BUILD, build.txt and <meta name="pialax-build"> 176.

Needs `wrangler deploy`, by hand; without it nothing changes.
