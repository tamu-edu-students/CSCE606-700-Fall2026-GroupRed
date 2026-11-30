# Final Demo Script

Script for the Presentation and Demonstration (Dec 9). It follows the [final demo checklist](final_demo_checklist.md) in order. Each step shows what to click and what to say, and the IDs in brackets (F1, Q3, P7…) match the checklist rows.

**Target length:** about 15 minutes. Check the assignment's time limit on Canvas and trim with the **Cut if short on time** notes.

## Who presents

Pick one option before recording:

- **Option A, one or two drivers:** Jason drives the browser for everything (a second person can take Part 3, Security). Section owners can record a short voice-over for their section, or skip it.
- **Option B, section owners:** whoever owns a section in the checklist presents it, sharing their own screen. Switch presenters at each part heading.

| Part | Checklist rows | Owner (Option B) | Time |
| --- | --- | --- | --- |
| Intro | — | Jason | 1 min |
| 1. Meet Wingman | F1, F2, F5 | Can (or Zachary for F5) | 3 min |
| 2. Keep the conversation going | F3, F4, F6 | Can, Colin | 3 min |
| 3. UI/UX | Q1–Q5 | Zachary, Christopher, Sugam | 4 min |
| 4. Security | P1–P9 | Colin, Jason | 3.5 min |
| Wrap-up | — | Jason | 0.5 min |

## Before recording

1. **Reseed the live site** so every demo account starts clean:
   ```bash
   heroku run bin/rails db:seed -a wingmain
   ```
   This resets Peter and Ada (so the live match works), Kara's unread message, Cara (paused), Chad (banned), and Paige's report on Mike.
2. **AI daily limit:** each account gets 20 companion requests a day, and a full run uses about 5 of Peter's (chat, openers, reply suggestion, profile feedback, My week). Reseeding does not reset the count, so **do at most two full rehearsals as Peter on recording day.**
3. **Only ban Mike in the real presentation.** Banning him resolves Paige's report, and reseeding unbans him but doesn't reopen the report, so it would be gone from **Open reports** next time. In rehearsals and the walkthrough, stop after showing the report (P7) and skip the **Ban** click (P4).
4. **Open these windows**, all on `https://wingmain-427a5124258b.herokuapp.com`:
   - **Window 1 (Chrome):** signed in as `peter.parker@wingmain.test`.
   - **Window 2 (Chrome private window):** signed out. Used for the admin and the security checks.
   - Get the admin password with `heroku config:get ADMIN_PASSWORD -a wingmain`, or from the pinned Discord message. Don't show it on screen.
5. Set the browser zoom to 125% so text is readable in the recording, and close unrelated tabs.

Demo accounts (password `password123`, from the README):

| Account | Used for |
| --- | --- |
| `peter.parker@wingmain.test` | Main user: Discover, Ada match, Kara conversation, profile feedback, My week |
| `admin@wingmain.test` | Admin dashboard, report on Mike, ban |
| `mike.rophone@wingmain.test` | Banned user who can't sign in (P4) |

---

## Intro (1 min)

> "This is wingmAIn, a dating app where you never browse alone. Dating apps leave you swiping by yourself, and starting a conversation is the hardest part. So every user gets an AI companion, Wingman, that reacts to profiles, talks them through with you, and helps you start and keep conversations going, in an app that's built to be safe to use. It's a Rails 8 app on Heroku, built by our six-person team over four sprints."

Show the home page in Window 1 (signed in as Peter).

## Part 1: Meet Wingman (3 min)

**F1: Companion reacts to profiles**
1. Click **Discover**. Ada Byte's profile shows, with her photo and prompts.
2. Point to **"Wingman says…"** under the profile.

> "Wingman gives a quick take on every profile, based on their bio, prompts and interests, so you get a second opinion before you swipe."

**F2: Chat with the companion about a profile**
3. In the box under the reaction, type `What should I ask her about first?` and click **Send**.

> "You can talk a profile through with Wingman before deciding. The conversation stays on the page."

**F5: Mutual-preference matching**
4. Click **Like**. **"It's a match!"** shows.

> "Discover only shows people who fit your preferences and whose preferences you fit: gender, who they're interested in, and age range, both ways. Ada had already liked Peter, so it's a match right away."

5. Click **Matches**. Ada and Kara are listed with their photos.

## Part 2: Keep the conversation going (3 min)

**F3: Opener ideas**
1. On **Matches**, click **Message Ada Byte**. The conversation is empty.
2. Click **Help me start**. Three opener ideas appear, based on her profile.
3. Click **Use this** on one. It goes into the message box, the other ideas stay listed, and the page stays at the message box.
4. Click **Send**.

> "The hardest part is the first message. Wingman writes three openers from her profile. You pick one, edit it if you want, and you're the one who sends it. Nothing is sent automatically."

**F3: Reply suggestions**
5. Point to the header: **Conversations (1)**. Click it, then **Open conversation** with Kara. The unread count clears.
6. Click **Suggest a reply**. A draft appears in the box based on the last 10 messages and Kara's profile.

> "To keep a conversation going, Wingman drafts a reply from the recent messages. It's an editable draft, so the user stays in control."

**F4: Profile feedback**
7. Click **Account → Profile**, then **What do you think?** The full feedback shows.

> "Wingman also gives honest tips on your own profile, so you get more matches."

**F6: Your own companion** (*Cut if short on time*)
8. Click **Companion**. Show **My week**: new matches, likes and unread conversations from the last 7 days.
9. Optional: click **Customize Wingman** to show the name and personality settings (don't save).

> "Each user's companion is their own. They can rename it and change its personality, and it keeps up with their week."

## Part 3: UI/UX (4 min)

**Q3: Navigation**
1. Point to the header: **Discover**, **Matches**, **Companion**, **Conversations** with the unread count, and the **Account** menu (open it: Profile, Blocked people, My reports, Account settings).
2. In the address bar, go to `/admin` as Peter. He's sent back with "You are not authorized to perform this action."

> "Every page has the same header. If you open something you're not allowed to see, you're sent back with a clear message instead of an error page."

**Q1: Accessibility**
3. Click in the address bar, then press **Tab** repeatedly: the **Skip to main content** link appears first, then focus moves visibly through the header and the page. Press **Enter** on **Discover**.
4. Optional: show `spec/system/accessibility_spec.rb` or the green CI run.

> "Every page works by keyboard with a visible focus outline, photos require alt text, and an automated axe accessibility check runs on every page in CI."

**Q2: Responsive design**
5. Open DevTools (**Cmd+Option+I**) and turn on the device toolbar (**Cmd+Shift+M**). Choose **iPhone**, then **iPad**, and show Discover and a conversation.

> "The layout adapts from phone to tablet to desktop."

**Q4: Performance** (*Cut if short on time*)
6. Click between **Discover**, **Matches** and **Conversations**; each loads quickly.

> "Pages are server-rendered and load quickly. We removed an N+1 query on Matches, save the companion's reactions so they aren't requested again, and every AI call has a 10-second timeout with a friendly fallback."

**Q5: Works with JavaScript disabled**
7. In DevTools, press **Cmd+Shift+P**, type `Disable JavaScript`, and press **Enter**. Reload.
8. Go to **Discover** and click **Pass** or **Like**; open a conversation and send a message.
9. On a profile in **Matches**, click **View profile**, then **Block**: a confirmation page with **Cancel** shows. Click **Cancel**.
10. Re-enable JavaScript (**Cmd+Shift+P** → `Enable JavaScript`) and close DevTools.

> "Everything works without JavaScript: plain forms and server-rendered pages. Even confirmations like Block, Delete and Unmatch are real pages, not browser pop-ups."

## Part 4: Security (3.5 min)

**P8: HTTPS**
1. In the address bar, type `http://wingmain-427a5124258b.herokuapp.com`. It redirects to `https://`, and the padlock shows.

> "Every request is forced onto HTTPS, and cookies are secure."

**P1: Accounts**
2. In Window 2 (signed out), click **Sign up** and enter a birth date under 18. It's refused with an error.

> "Accounts use Devise, passwords are stored hashed, and you have to be 18 or older."

**P2: Permissions**
3. Still signed out, go to `/matches`. You're sent to **Sign in**.

> "Every page requires signing in, and Pundit policies check that you're allowed to see each conversation, message and admin page; you saw that earlier with /admin."

**P7: Reporting**
4. In Window 2, sign in as `admin@wingmain.test` and open **Account → Admin**. Paige's report on Mike Rophone shows, with his message quoted.

> "Users can report a profile, a message, or a companion reply. Admins see the reported message quoted."

**P4: Bans**
5. Click **Ban Mike Rophone** (presentation only; skip in rehearsals). Then sign out, and try to sign in as `mike.rophone@wingmain.test`. He can't.

> "A banned user can't sign in, and disappears from Discover, Matches and conversations."

**P3: Blocking** (*Cut if short on time*)
6. Back in Window 1 as Peter, open Selina from **Matches**, click **Block Selina Kyle**, and confirm. Selina is gone from Matches. Unblock her from **Account → Blocked people**.

> "Blocking works both ways: neither person can see the other or message them."

**P5: Secrets, P6: Data sent to the AI, P9: Photos on S3** (say these over a slide or the README)

> "API keys, the database URL and the Rails master key live only in Heroku config vars, never in the repo. The companion is sent display names, bios, prompts and interests, never email or date of birth. Photos are stored in a private S3 bucket and shown through short-lived signed links, with required alt text."

## Wrap-up (30 sec)

> "To recap: Wingman reacts to profiles, helps you talk them through, writes openers and replies, and coaches your profile, inside an app that's accessible, works without JavaScript, and protects its users. Every change was test-driven with RSpec and Cucumber at over 90% coverage, and deployed to Heroku through CI. Thanks!"

## After recording

- Reseed the live site so the demo accounts are clean for grading:
  ```bash
  heroku run bin/rails db:seed -a wingmain
  ```
- The reseed pardons Mike; his report stays resolved, which is fine once the presentation is done.
