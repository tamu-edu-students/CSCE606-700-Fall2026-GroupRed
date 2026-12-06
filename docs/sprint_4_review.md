# Sprint 4 Review

**Sprint:** Iteration 4 (Nov 23 – Dec 2, 2026)
**Date held:** Dec 4, 2026, about 7:00–8:47 PM CT, Zoom call (recorded, with transcript). Held two days after the sprint ended because most of the team was unavailable Dec 2–3.
**Attended:** Jason, Colin and Zachary; Can joined at the end. Christopher and Sugam were unavailable and sent their updates in Discord.
**Presented by:** Jason shared his screen and ran every row of the [final demo checklist](final_demo_checklist.md) on the live Heroku site, with each row's owner speaking to it.
**Stakeholders:** No TA or instructor attended. As with Sprints 1–3, Dr. Ritchey's Nov 2 email says the instructor/TA presence requirement is usually waived for the online section.

## Sprint goal

> The app is ready for the final demo: every final demo requirement passes on the live Heroku site, the gaps found in the Sprint 3 Review are fixed, and the demo data, docs and README are complete. No new features.

**Result: Met.** All 21 rows of the final demo checklist passed on the live site, every Sprint 3 Review gap is fixed, and the demo video was recorded during the review. All 20 planned points are done, which brings every team member to 21 points for the project.

## Progress towards product goal

### Done (20 points)

| Issue | Story | Owner | Points | PR |
|---|---|---|---|---|
| #108 | Show the companion's full profile feedback (from Sprint 3) | Can | 1 | #145 |
| #109 | Keep the other opener ideas visible after "Use this" (from Sprint 3) | Can | 1 | #146 |
| #132 | Companion failure and limit tests for every AI feature | Can | 3 | #147 |
| #133 | Final demo requirements checklist | Colin | 1 | #160, #171 |
| #134 | Permission and data-protection tests | Colin | 1 | #163 |
| #135 | Pause and admin polish | Colin | 1 | #164 |
| #136 | Demo seed data for every feature | Jason | 2 | #144, #161, #165 |
| #137 | Final demo script and demo accounts | Jason | 1 | #167, #172 |
| #138 | Keep your place in a conversation after Send or Suggest a reply | Christopher | 1 | #148 |
| #139 | Final docs: diagrams, ADRs and user guide check | Christopher | 2 | #150 |
| #140 | Accessibility pass on every signed-in page | Zachary | 2 | #166 |
| #141 | Responsive and cross-browser check | Zachary | 1 | No code changes needed; results on the issue |
| #142 | Confirmations that work without JavaScript (Block, Delete message, Delete profile, Undo, Change Decision) | Sugam | 2 | #159 |
| #77 | Upgrade Ruby to 3.4.12 and unpin the CI runner | Sugam | 1 | #162 |

Unpointed chores also done: the README user guide for Sprint 3 features (#119, PR #149) and cleanup of the unused not-authorized route and the Matches N+1 query (#143, PR #151).

**Velocity:** 20 points completed against 20 planned (Sprint 1: 43, Sprint 2: 36, Sprint 3: 27). See the Iteration 4 burnup on the project board.

| Member | Planned | Done | Project total |
|---|---|---|---|
| Colin | 3 | 3 | 21 |
| Jason | 3 | 3 | 21 |
| Christopher | 3 | 3 | 21 |
| Zachary | 3 | 3 | 21 |
| Can | 5 | 5 | 21 |
| Sugam | 3 | 3 | 21 |
| **Team** | **20** | **20** | **126** |

Other merged work: a Chrome/Capybara workaround that fixed CI for every PR (in #159), a CI fix so the test database is no longer seeded (in #144), HTTPS forced in production (in #163), and Dependabot updates #152–#158 and #168–#170.

### Quality at the end of the sprint
- CI runs RSpec, Cucumber and RuboCop on every PR with 90% coverage required per suite; the latest runs were about 97% (RSpec) and 94% (Cucumber).
- Axe accessibility checks now run on every page, including Discover with a profile showing.
- Every destructive action has a confirmation page that works without JavaScript.
- The app runs on Ruby 3.4.12 on an unpinned CI runner, and production forces HTTPS.
- Every AI feature is tested with the AI unavailable, timing out, returning nothing, and at the daily limit.

### Walkthrough (live on Heroku)

| Checklist section | Rows | Result | Notes |
|---|---|---|---|
| Client- and problem-specific features | F1–F6 | All pass | Reactions, chat, openers, reply suggestions, profile feedback, the Ada live match and Customize Wingman all worked as Peter. |
| UI/UX | Q1–Q6 | All pass | Axe checks pass in CI; Zachary confirmed keyboard-only use and phone use earlier. With JavaScript turned off in Firefox (`about:config` → `javascript.enabled`), swiping, undo, messaging and the Block confirmation page all worked. |
| Security | P1–P9 | All pass | Under-18 sign-up refused, signed-out visitors sent to sign in, block and unblock both ways, banned Chad can't sign in, secrets only in Heroku config vars (names only shown), Paige's report on Mike quoted for the admin, `http://` redirects to `https://`, photos served through signed S3 links. |

No bugs were found that needed fixing before recording.

### Demo video
The team recorded the demonstration video during the review, following [the demo script](demo_script.md): Jason drove and narrated Part 1, Zachary narrated Parts 2–3, and Colin narrated Part 4. The final take ran about 7 minutes, under the 8-minute target. Colin re-recorded his last two lines because his audio cut out for Jason. Jason will edit and upload it.

The first take was stopped to fix the script:
- Go straight to `/admin` in the address bar; Peter has no Admin link in the Account menu.
- Start keyboard navigation by clicking in the page, not the address bar (Shift+Tab goes back).
- The demo uses Firefox: the responsive view is the device-toolbar icon at the right of DevTools, and JavaScript is turned off with `about:config`, not Chrome's Command+Shift+P. An older iPhone preset showed "browser not supported"; the iPad Pro preset worked.

## Adjustments to product backlog

Sprint 4 was the last sprint. Ideas for future work, carried into the presentation's future-plans slide:
- Live message updates, added on top so the app still works without JavaScript
- Email or push notifications for new matches and messages
- Moderation for uploaded photos and rate limiting on reports
- Richer matching filters, such as distance and shared interests
- A companion that remembers past conversations
- Update the demo script's Chrome-specific steps for Firefox (found in the review)

**Remaining project deliverables (due Mon, Dec 7, 11:59 PM):** presentation slides (Christopher), recording the presentation video on Sunday, Dec 6 (Jason, Colin and Can), editing and uploading both videos, and each member's Individual Deliverables and Peer Evaluation.
