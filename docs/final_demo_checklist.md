# Final Demo Checklist

Requirements from the Presentation and Demonstration assignment, with what we'll show for each, who owns it, and the result of our team walkthrough on Nov 30 – Dec 1. Everyone tests against this list. See the [demo script](demo_script.md) for the presentation order.

**Walkthrough instructions**
- Run the demo on the live app (https://wingmain-427a5124258b.herokuapp.com)
- Owner runs through **What we'll demonstrate** column.
- Fill in **Result** (Pass or Fail) and a short **Note** if something is wrong/need a fix.

## 1. Client- and problem-specific features

The problem: dating apps leave you browsing alone, and starting conversations is hard. Our objective is an AI companion that reacts to profiles, talks them through with you, and helps you start and keep conversations going, inside a dating app that is safe to use.

Six features address this problem; we'll pick the best four for the demo

| # | Feature | What we'll demonstrate | How it addresses the objectives | Owner | Result | Note |
| --- | --- | --- | --- | --- | --- | --- |
| F1 | Companion reacts to profiles | Sign in as Peter, open **Discover**, and read "Wingman says…" on a profile | You never browse alone, profiles get a second opinion | Can | Pass | |
| F2 | Chat with the companion about a profile | Ask Wingman a question under its reaction and click **Send** | Talk through whether someone is a good fit before you swipe | Can | Pass | |
| F3 | Opener ideas and reply suggestions | In Peter's conversation with Kara, click **Help me start** and then **Use this**, then **Suggest a reply** | AI helps start conversations and keep them going | Can | Pass | |
| F4 | Companion profile feedback | On **Account -> Profile**, click **What do you think?** | Helps users write a profile that gets matches | Can | Pass | |
| F5 | Mutual-preference matching | Like someone on **Discover** to get **"It's a match!"**, then open **Matches** | Discover only shows people who fit preferences both ways, so matches are mutual | Zachary | Pass | |
| F6 | Your own companion | On **Companion**, click **Customize Wingman**, then show **My week** | The companion is personalized and follows your activity | Colin | Pass | |

## 2. Accessibility, responsive design, navigation, performance, no JavaScript

| # | Requirement | What we'll demonstrate | Owner | Result | Note |
| --- | --- | --- | --- | --- | --- |
| Q1 | Accessibility | The axe checks pass on the signed-in pages, and a keyboard-only run through sign-in -> Discover -> message works with visible focus | Zachary | Pass | |
| Q2 | Responsive design | The demo flow at phone, tablet and desktop widths in Chrome, Safari and Firefox | Zachary | Pass | |
| Q3 | Navigation | The header, the **Account** menu and the home page, and the message when you open a page you aren't allowed to see | Christopher | Pass | |
| Q4 | Performance | Discover, Matches and Conversations load quickly on the live app, and AI response caching, N+1 fix #151 | Sugam | Pass | |
| Q5 | Works with JavaScript disabled | With JavaScript off in DevTools, sign in, swipe, open a match and send a message | Sugam | Pass | |
| Q6 | Full demo flow on clean demo data | Reseed, then run the whole demo as Peter | Jason | Pass | |

## 3. How users and data are protected

| # | Protection | What we'll demonstrate | Owner | Result | Note |
| --- | --- | --- | --- | --- | --- |
| P1 | Accounts (Devise, 18+ check) | Signing up with an under-18 birth date is refused, and passwords are stored hashed | Colin | Pass | |
| P2 | Permissions (Pundit) | A regular user who opens `/admin`, or a conversation they aren't part of, is sent back, and every page sends a signed out visitor to sign in | Colin | Pass | |
| P3 | Blocking | After Peter blocks someone, neither of them can see the other's profile, and they disappear from Discover and Matches | Colin | Pass | |
| P4 | Bans | The admin bans a reported user, and that user can no longer sign in, and their profile can't be viewed | Colin | Pass | |
| P5 | Secrets in config vars | API keys and the master key live only in Heroku config vars | Jason | Pass | |
| P6 | Data sent to the AI | `CompanionService` never sends email or date of birth | Can | Pass | |
| P7 | Reporting | Report a message, admin sees it quoted on the dashboard | Colin | Pass | |
| P8 | HTTPS | Requires HTTPS | Colin | Pass | |
| P9 | S3 Photo storage | Profile photos are uploaded to S3 through Active Storage and shown through short lived signed links | Colin | Pass | |

