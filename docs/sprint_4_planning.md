# Sprint 4 (Iteration 4: Nov 23 – Dec 2, 2026)

**Status:** Agreed. Proposed by Jason on Nov 23; Christopher and Colin agreed on Nov 23, and Sugam and Zachary on Nov 24, a majority of the team. Can didn't reply to the plan but finished all three of his stories on Nov 24. Issues created and assigned on Nov 24.

## Sprint goal

The app is ready for the final demo: every final demo requirement passes on the live Heroku site, the gaps found in the Sprint 3 Review are fixed, and the demo data, docs and README are complete. No new features.

## Capacity

20 story points across 6 team members (Fibonacci scale), the smallest sprint so far. This sprint is testing and polish over Thanksgiving week, and it brings everyone to exactly 21 points across the project (see the totals below).

## Team

| Lane | Member | GitHub |
| --- | --- | --- |
| A: Accounts, permissions & requirements | Colin | @cbakker207 |
| B: Testing, deploy & demo | Jason | @jatkins11-tamu |
| C: Profiles, conversations & docs | Christopher | @cjparker-1 |
| D: Layout, accessibility & responsive | Zachary | @zacharydaniel229 |
| E: AI companion | Can | @Cann-E |
| F: Messaging, no-JS & upkeep | Sugam | @SugamM123 |

## Backlog tasks

| Issue | Title | Owner | Points | Source |
| --- | --- | --- | --- | --- |
| [#108](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/108) | Show the companion's full profile feedback | Can | 1 | Carryover from Sprint 3 |
| [#109](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/109) | Keep the other opener ideas visible after "Use this" | Can | 1 | Carryover from Sprint 3 |
| [#132](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/132) | Companion failure and limit tests: AI down, slow, empty reply, and the daily limit for every AI feature | Can | 3 | Final demo requirements (performance, reliability) |
| [#133](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/133) | Final demo requirements checklist, with an owner and pass/fail for each item | Colin | 1 | Colin's retro answer |
| [#134](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/134) | Permission and data-protection tests: every page and action checked as a signed-out user, another user, a blocked user and a non-admin | Colin | 1 | Final demo requirements (security) |
| [#135](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/135) | Pause and admin polish: "Your profile is paused" note, hide paused profiles from swipe history until they unpause, admin search label, recap spec with a blocked or banned match | Colin | 1 | Sprint 3 Review |
| [#136](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/136) | Demo seed data for every feature: prompt answers, photos, matches, messages, reports and a banned user | Jason | 2 | Sprint 3 Review (prompts didn't show in the demo) |
| [#137](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/137) | Final demo script and demo accounts | Jason | 1 | Final presentation (Dec 9) |
| [#138](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/138) | Keep your place in a conversation after Send or Suggest a reply (anchor redirect, no JavaScript) | Christopher | 1 | Sprint 3 Review |
| [#139](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/139) | Final docs: architecture and data-model diagrams, ADRs up to date, user guide check | Christopher | 2 | Final deliverables (Dec 7) |
| [#140](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/140) | Accessibility pass: axe check on every signed-in page, plus a keyboard-only walkthrough | Zachary | 2 | Final demo requirements (accessibility) |
| [#141](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/141) | Responsive and cross-browser check: phone, tablet and desktop in Chrome, Safari and Firefox | Zachary | 1 | Final demo requirements (responsive design) |
| [#142](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/142) | Confirmations that work without JavaScript for Block, Delete message and Delete profile | Sugam | 2 | Sugam's Sprint 3 finding (`turbo_confirm` needs Turbo) |
| [#77](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/77) | Upgrade Ruby and move CI to a newer runner | Sugam | 1 | Sprint 2 postmortem |
| | **Total: 14 stories** | | **20** | |

Points per member: Colin 3, Jason 3, Christopher 3, Zachary 3, Can 5, Sugam 3. Can's two Sprint 3 carryovers bring him back to 18 first, so all six end at 21.

**Unpointed chores:**

- [#119](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/119) README user guide for the Sprint 3 features (Jason).
- [#143](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/143) Cleanup (Sugam): remove the unused `not-authorized` route and `public/403.html`, and eager-load photos on My Matches (N+1).

### Project totals

| Member | Sprint 1 | Sprint 2 | Sprint 3 | Sprint 4 (plan) | Total |
| --- | --- | --- | --- | --- | --- |
| Colin | 8 | 3 | 7 | 3 | 21 |
| Jason | 9 | 7 | 2 | 3 | 21 |
| Christopher | 5 | 6 | 7 | 3 | 21 |
| Zachary | 7 | 5 | 6 | 3 | 21 |
| Can | 9 | 7 | 0 | 5 | 21 |
| Sugam | 5 | 8 | 5 | 3 | 21 |
| **Team** | **43** | **36** | **27** | **20** | **126** |

## Final demo requirements

From the course's Presentation and Demonstration assignment, as Colin listed on Nov 23:

- **Key features:** show at least 4 client-/problem-specific features of the deployed app, and explain how they address the project's objectives.
- **UI/UX features:** accessibility, responsive design, navigation, performance, and works with JavaScript disabled.
- **Security features:** how users and data are protected.

Colin checks that we have something to demonstrate for each one; that check is his requirements checklist story.

## Final walkthrough (whole team, unpointed)

Once the stories are merged, everyone walks through the live Heroku site against Colin's checklist. Bugs found go to the owner of that area.

| Requirement | Lead |
| --- | --- |
| 4 client/problem-specific features and how they meet the project's objectives (e.g. companion reactions and chat, opener ideas, conversation coach, weekly recap) | Can |
| Accessibility | Zachary |
| Responsive design | Zachary |
| Navigation | Christopher |
| Performance | Sugam |
| Works with JavaScript disabled | Sugam |
| Security: how users and data are protected | Colin |
| Full demo flow on clean demo data | Jason |

## Availability over Thanksgiving

| Member | Unavailable |
| --- | --- |
| Christopher | Thu Nov 26, Fri Nov 27 |
| Colin | Wed Nov 25 (evening), Thu Nov 26, Fri Nov 27 |
| Can | From Wed Nov 25 (return date not given) |
| Jason | Thu Nov 26, Fri Nov 27 |
| Sugam | Not given |
| Zachary | Thu Nov 26 – Sat Nov 28 |

## Order of work

1. **Nov 23–24:** Colin posts the requirements checklist so everyone tests against the same list. Can finishes #108 and #109.
2. **Nov 24–25:** Jason updates the seed data first, because every other check needs good demo data. Christopher's anchor fix and Sugam's no-JS confirmations both change `matches/show.html.erb`; Christopher will coordinate with Sugam so one merges before the other.
3. **Nov 24–29:** Testing stories (accessibility, responsive, permissions, companion failures). Fix small bugs in the same PR; anything bigger becomes a new issue.
4. **#77 (Ruby upgrade) lands last of the code changes,** after the other PRs merge, so it doesn't break open branches.
5. **Nov 30 – Dec 1:** Full team walkthrough on the live site, then fixes.
6. **Dec 2:** Sprint 4 Review and Retrospective. Final deliverables are due Dec 7; presentation and demo on Dec 9.

## Working agreements

Carried over from Sprints 1–3:

- One branch per issue, named `<issue#>-short-name`; PR descriptions start with `Closes #<issue>`, get one approval, and the author merges.
- Run `bundle exec rspec && bundle exec cucumber && bin/rubocop` before pushing.
- Done means usable: tests in the same PR, the feature is reachable from the UI, and the README is updated when behavior changes.
- Pages stay server-rendered without JavaScript (ADR 0002).
- Merge `main` into your branch right before opening a PR, and post a heads-up in Discord before merging changes to shared files.

Added from the Sprint 3 retrospective:

- **Status at least every other day** in the Daily Scrum on [#131](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/131), even "no progress yet."
- **README in the same PR** as any user-facing change; reviewers ask for it before approving.
- **"Done when" checklist** on every issue before it moves to In progress.
- **Live check the same day** a story merges, AI features especially.
- **Merge as soon as it's approved** and CI is green.
- **Test against the final demo requirements checklist.**
- **PRs up by Nov 29** (Thanksgiving is Nov 26), leaving Nov 30 – Dec 1 for the walkthrough and fixes.

## After Sprint 4

- **Final deliverables:** due Dec 7.
- **Presentation and demo:** Dec 9.

## What we need from the team

- Post a status in the Daily Scrum on #131 at least every other day.
- Fill in the Result and Note columns of the [final demo checklist](final_demo_checklist.md) during the walkthrough (Nov 30 – Dec 1).
- Use the [demo script](demo_script.md) for rehearsals and the Dec 9 presentation.

## Planning history

- **Nov 22:** Sprint 3 Review and Retrospective held (27 of 29 points). The review found prompts missing from the demo accounts, the conversation page jumping to the top after Send, paused profiles still in swipe history, and an out-of-date admin search label.
- **Nov 23:** Jason created #131 (Sprint 4 Daily Scrum Log) and drafted this plan from the Sprint 3 Review, the retrospective answers and the final demo requirements, keeping project totals even at 21.
- **Nov 23:** Christopher and Colin agreed to their stories. Both voted to hide paused profiles from swipe history until they unpause, with no votes against. Colin shared the exact final demo requirements from the Presentation and Demonstration assignment.
- **Nov 24:** The PR deadline moved to Nov 29 because of Thanksgiving week. Sugam and Zachary agreed to their stories and voted to hide paused profiles, making it 4 votes for and none against, a majority of the team. Jason created the Sprint 4 issues (#132–#143).
- **Nov 25:** Christopher found that Undo Last Swipe and Change Decision also rely on JavaScript `confirm()` warnings; Sugam agreed to add no-JS confirmation pages for both to #142, with no change in points.
- **Nov 28:** Chrome 158 broke Capybara's session cleanup, failing `accessibility_spec.rb` locally and in CI; Sugam included a workaround in #159 (#142), which unblocked the other PRs.
- **Nov 29:** Colin's checklist review added rows for reporting, HTTPS and S3 photos; HTTPS is now forced in production (#134). Jason added seed follow-ups (#161, #165) so Peter can get "It's a match!" live with Ada after every reseed, and drafted the demo script (#137).
