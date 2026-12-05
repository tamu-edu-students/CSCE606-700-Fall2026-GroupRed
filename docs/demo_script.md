# Final Demo Script

Script for the demonstration video, due with the presentation video on Mon, Dec 7. It covers every row of the [final demo checklist](final_demo_checklist.md); the IDs in brackets (F1, Q3, P7…) match its rows.

**Limit: under 8 minutes.** The timings below add up to about 7 minutes 30 seconds. To stay under:

- Cut out every wait while editing, especially the 2–5 seconds each AI response takes.
- Sign in and open every window before recording; never type a password on camera.
- Read the lines below; don't add new ones. Each line is one or two sentences on purpose.

## Who presents

- **Option A, one driver:** one person drives the browser and narrates the whole video.
- **Option B, section owners:** each owner records their part, and the editor joins the clips. Owners: Part 1 Can, Part 2 Can, Part 3 Zachary and Sugam, Part 4 Colin.

| Part | Checklist rows | Time |
| --- | --- | --- |
| Intro | — | 0:25 |
| 1. Meet Wingman | F1, F2, F5 | 2:00 |
| 2. Start and keep conversations going | F3, F4 | 1:30 |
| 3. UI/UX | Q1–Q5 | 2:00 |
| 4. Security | P1–P9 | 1:20 |
| Wrap-up | — | 0:15 |
| **Total** | | **7:30** |

## Before recording

1. **Reseed the live site** so every demo account starts clean:
   ```bash
   heroku run bin/rails db:seed -a wingmain
   ```
   This resets Peter and Ada (so the live match works), Kara's unread message, Cara (paused), and Chad (banned).
2. **AI daily limit:** each account gets 20 companion requests a day, and one full run uses about 4 of Peter's. Reseeding does not reset the count, so do at most two full runs as Peter on recording day.
3. **Only ban Mike in the final take.** Banning him resolves Paige's report, and reseeding doesn't reopen it, so it would be missing from **Open reports** on the next take. In practice runs, show the report and skip the **Ban** click.
4. **Open these windows**, all on `https://wingmain-427a5124258b.herokuapp.com`, before you start recording:
   - **Window 1 (Chrome):** signed in as `peter.parker@wingmain.test`.
   - **Window 2 (Chrome private window):** signed in as `admin@wingmain.test`. Get the admin password with `heroku config:get ADMIN_PASSWORD -a wingmain` or from the pinned Discord message; never show it on screen.
   - **Window 3 (Chrome private window):** signed out, on the **Sign up** page.
5. Browser zoom 125%, unrelated tabs closed, notifications off. Record at 1080p (at least 720p is required).

Demo accounts (password `password123`, from the README):

| Account | Used for |
| --- | --- |
| `peter.parker@wingmain.test` | Main user: Discover, Ada match, Kara conversation, profile feedback |
| `admin@wingmain.test` | Admin dashboard, report on Mike, ban |
| `mike.rophone@wingmain.test` | Banned user who can't sign in (P4) |

---

## Intro (0:25)

Show the home page in Window 1.

> "This is wingmAIn, a dating app where you never browse alone. Swiping alone is lonely, and starting a conversation is the hardest part, so every user gets an AI companion, Wingman, that helps with both, in an app built to be safe."

## Part 1: Meet Wingman (2:00)

**F1: Companion reacts to profiles**
1. Click **Discover**. Ada Byte's profile shows with her photo, prompts and **"Wingman says…"**.

> "Wingman gives a quick take on every profile from their bio, prompts and interests, so you get a second opinion before you swipe."

**F2: Chat with the companion about a profile**
2. Type `What should I ask her about first?` under the reaction and click **Send**.

> "You can talk a profile through with Wingman before you decide."

**F5: Mutual-preference matching**
3. Click **Like**. **"It's a match!"** shows. Click **Matches**.

> "Discover only shows people who fit your preferences and whose preferences you fit, both ways. Ada already liked Peter, so it's a match."

## Part 2: Start and keep conversations going (1:30)

**F3: Opener ideas and reply suggestions**
1. Click **Message Ada Byte**, then **Help me start**. Click **Use this** on one idea, then **Send**.

> "The first message is the hardest. Wingman writes three openers from her profile; you pick one, edit it, and you send it. Nothing is sent automatically."

2. Point to **Conversations (1)** in the header. Open Kara's conversation and click **Suggest a reply**.

> "To keep a conversation going, Wingman drafts a reply from the recent messages, as an editable draft."

**F4: Profile feedback**
3. Click **Account → Profile**, then **What do you think?**

> "And it gives honest tips on your own profile, so you get more matches."

## Part 3: UI/UX (2:00)

**Q3: Navigation**
1. Open the **Account** menu, then go to `/admin` in the address bar. Peter is sent back with "You are not authorized to perform this action."

> "Every page shares the same header, and pages you can't open send you back with a clear message, not an error page."

**Q1: Accessibility**
2. Click the address bar and press **Tab**: **Skip to main content** appears, then focus moves visibly through the page. Press **Enter** on **Discover**.

> "Everything works by keyboard with a visible focus outline, photos require alt text, and an automated axe accessibility check runs on every page in CI."

**Q2: Responsive design**
3. Open DevTools (**Cmd+Option+I**), turn on the device toolbar (**Cmd+Shift+M**), and pick **iPhone**, then **iPad**, on Discover.

> "The layout adapts from phone to tablet to desktop."

**Q4: Performance** (say it while clicking **Matches** and **Conversations**)

> "Pages are server-rendered and load fast; we removed an N+1 query on Matches, and every AI call has a 10-second timeout with a fallback."

**Q5: Works with JavaScript disabled**
4. In DevTools press **Cmd+Shift+P**, type `Disable JavaScript`, press **Enter**, and reload. Send a message in Kara's conversation, then open Selina's profile from **Matches** and click **Block**: a confirmation page with **Cancel** shows. Click **Cancel**, then re-enable JavaScript.

> "Everything works without JavaScript. Even confirmations for Block, Delete and Unmatch are real pages, not browser pop-ups."

## Part 4: Security (1:20)

**P8: HTTPS**
1. Type `http://wingmain-427a5124258b.herokuapp.com` in the address bar; it redirects to `https://`.

**P1 and P2: Accounts and permissions**
2. In Window 3, enter a birth date under 18 on **Sign up**; it's refused. Then go to `/matches`; it sends you to **Sign in**.

> "Every request is forced onto HTTPS. Accounts use Devise with hashed passwords and an 18-and-over check, every page requires signing in, and Pundit checks you're allowed to see each conversation and admin page."

**P7 and P4: Reporting and bans**
3. In Window 2, open **Account → Admin**: Paige's report on Mike shows with his message quoted. Click **Ban Mike Rophone** (final take only). In Window 3, try to sign in as `mike.rophone@wingmain.test`; he can't.

> "Users can report a profile, a message or a companion reply, and admins see it quoted. A banned user can't sign in and disappears from Discover, Matches and conversations."

**P3, P5, P6, P9** (say over the admin page)

> "Blocking works both ways. API keys and the master key live only in Heroku config vars, never in the repo. The AI never receives email or date of birth. And photos sit in a private S3 bucket, shown through signed links that expire after five minutes."

## Wrap-up (0:15)

> "wingmAIn: an AI wingman for profiles, openers and replies, in an app that's accessible, works without JavaScript, and protects its users. Thanks for watching."

## After recording

- Watch the whole video once at full screen: under 8:00, every checklist row shown or said, no passwords or config values on screen.
- Reseed the live site so the demo accounts are clean for grading:
  ```bash
  heroku run bin/rails db:seed -a wingmain
  ```
