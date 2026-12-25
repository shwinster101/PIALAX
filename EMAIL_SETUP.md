# Email to the organizer (PIA-176)

PIALAX can email the organizer when a trip needs them: everyone has answered, someone who was
coming is now out, or everyone has booked. It is off until the live Worker has two secrets and
this code. Free: Resend's free plan covers it, and no fare search is spent by the email itself.

## Set it up once (about 10 minutes, on a computer with this repo)

1. **Get a sending key.** Sign up at [resend.com](https://resend.com) **with the address that
   should get the emails**. API Keys → Create → "Sending access". Copy the key (`re_…`).
   Without a domain of your own, Resend delivers only to the address you signed up with.
2. **Get the current code and sign in to Cloudflare.** In the PIALAX folder:
   ```
   git checkout main && git pull
   npx wrangler login
   ```
3. **Save the two secrets.** Each command asks for the value; paste it there, never in a chat or a file.
   ```
   npx wrangler secret put RESEND_API_KEY
   npx wrangler secret put ORGANIZER_EMAIL
   ```
4. **Update the live server.**
   ```
   npx wrangler deploy
   ```
   It lists the same bindings as before (IDEAS, IDEA_ROOM, SPEND_METER) and no cron. Trips stay as they are.
5. **Check the email** (one email, no search). The token is the one in ⚙ on the organizer's phone.
   ```
   read -rs PIALAX_TOKEN && export PIALAX_TOKEN
   bash scripts/verify-mail.sh
   ```
   Look in the inbox, then in spam. Mark it "not spam" the first time.
6. **Check the server.** This one spends **one paid SerpAPI search**, on purpose:
   ```
   bash scripts/verify-live.sh
   unset PIALAX_TOKEN
   ```
7. **On the organizer's phone, open PIALAX once** (⚙ #176 or later). That turns the email on for
   every trip that phone organizes, and it stays on.

## What it does

| When | Email |
|---|---|
| The last person answers | "🎉 New Year: everyone answered", each answer, "Next: lock the dates." |
| Someone in or maybe changes to out | "🎉 New Year: 🗽 Anjo is out" |
| The last flight is booked | "🎉 New Year: everyone booked" |

- Only trips whose edit key **and** the organizer token are on the same phone. Trips other people make never email you.
- What you do yourself sends nothing. The same person going in and out, or 🎫 on and off, sends one email an hour at most;
  10 a day in all (`EMAIL_DAILY_CAP`).
- It holds the trip's name, its days, each person's answer and the group link. Never a price, a note, a key or the token.
  Those names and answers pass through Resend.
- An answer is saved whether or not the email goes out. A failed email is not sent again: resend.com → Emails shows why.

## Turn it off, or go back

- Off: `npx wrangler secret delete ORGANIZER_EMAIL`. Nothing else changes.
- Back to the code before: `npx wrangler rollback`. The mark on a trip is ignored by older code.
- Emails to the whole family need a domain verified in Resend, and a place to keep each address. Not built.
