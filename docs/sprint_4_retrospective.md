# Sprint 4 Retrospective

**Sprint:** Iteration 4 (Nov 23 – Dec 2, 2026)
**Format:** Members answered three questions in the team Discord or on the Dec 4 review call: what went well, one thing to change, and anything you got stuck on. We also collected one challenge and lesson from each member, and the AI tools each member used, for the final presentation.
**Result:** 20 of 20 planned points done (14 of 14 stories); all 21 final demo checklist rows pass.

## Answers by member

| Member | What went well | One change | Stuck on or waited on |
|---|---|---|---|
| Jason | Everyone agreed to the plan early and most PRs were up before the Nov 29 deadline. Reviews were fast, and agreeing on merge order (#159 first, Dependabot before #77) kept deadline day free of conflicts. | Do the walkthrough and dry run before the sprint ends; the code was on time, but checking slipped past Dec 2 because we never set a call time before the holiday. | CI failing for everyone after a Chrome update until #159 merged; the CI test database being seeded (fixed in #144); an old swipe on Heroku blocking the live match (fixed in #165). |
| Colin | All tasks completed and every requirement for the demo met. | Nothing; it went well. | Nothing. |
| Zachary | The application is fully tested and ready for users. | Nothing, since it's the last sprint. | Nothing; it was a small sprint. |
| Christopher | Teammate reviews caught issues, including duplicate feedback messages (#148). | Check changes on the live site sooner after merging. | Merge conflicts, and updating redirect tests for the message-form anchor. |
| Sugam | All three items done (#143, #142, #77); reviews were fast, and merging main before opening PRs kept conflicts small. | Catch shared-environment and CI breakage as soon as it appears, and keep README updates in the same PR when behavior changes. | The Chrome update that broke CI (worked around in `rails_helper.rb`), and waiting for the Dependabot PRs before merging #77. |
| Can | Finished all three of his stories on time, and PR feedback helped him catch bugs. | Post status updates more often. | The greeting and Discover reactions were ignoring the daily limit; he caught it while testing and fixed it in #147. |

## Challenges and lessons (for the presentation)

| Member | Challenge | Lesson |
|---|---|---|
| Jason | Tests passed, but the live demo didn't work because the demo data on Heroku had drifted from what the tests assume. | Treat demo data like code: seed it so reseeding fully resets it, and check it on the live site. |
| Zachary | Learning to use CI. | Once the test database setup was clear, CI became much easier. |
| Christopher | Merging changes in shared conversation files. | Coordinate with teammates and rerun the related tests after merging main. |

## Follow-up on Sprint 3 changes

| Sprint 3 change | Did we do it? |
|---|---|
| Post a short status at least every other day | **Mostly.** Updates came almost daily through Nov 29; the Thanksgiving days (Nov 26–27) and Dec 1 had none. |
| Update the README in the same PR as user-facing changes | **Yes.** Reviewers asked for it before approving (#147, #159, #164), and #164 also updated ADR 0007. |
| Write a "Done when" checklist before starting a story | **Yes.** Every Sprint 4 issue was created with one. |
| Check every merged story on the live site the same day | **Mostly.** Each merge day ended with a live check (seeds, Dependabot updates, the Ruby upgrade); not every story got its own. |
| Merge a PR as soon as it's approved and CI is green | **Yes.** Most PRs merged within hours of approval. |
| Test against the final demo requirements checklist | **Yes.** All 21 rows passed in the Dec 4 walkthrough. |

## How the sprint went

### Individuals and interactions
- Every member finished all of their Sprint 4 stories, and every member ends the project at 21 points.
- Can finished all three of his stories on day 2, including the two Sprint 3 carryovers.
- Thanksgiving and work travel made it hard to meet; the review and retrospective moved to Dec 4, and members who couldn't attend sent answers in Discord.

### Processes
- Moving the PR deadline to Nov 29 for the holiday worked: every story with code changes had its PR up by then (#141 needed none).
- Deadline day still held most merges, and an agreed merge order kept them clean.
- Live checks found problems tests couldn't: duplicate flash messages (#148) and stale demo data on Heroku (#165).

### Tools
- A Chrome update broke Capybara's session cleanup and failed CI on every PR until Sugam's workaround in #159.
- CI had been seeding the test database through `db:prepare`; #144 switched it to loading the schema only.
- Dependabot kept dependencies current (10 updates this sprint), and the Ruby upgrade (#162) deployed with no issues.

### Definition of Done
- Every merged story had tests and passed CI with 90%+ coverage per suite.
- READMEs and ADRs were updated in the same PRs as behavior changes.

## What went well
- 20 of 20 points done; every Sprint 3 Review gap fixed.
- All 21 final demo requirements pass on the live site.
- Fast reviews, with real fixes from review comments (duplicate flash messages, README updates, a CI guard that ran too often).
- The demo video was recorded during the review, under 8 minutes.

## Problems encountered
- The walkthrough, review and retrospective slipped two days past the sprint end.
- A Chrome update and the CI test-database seeding each blocked PRs until fixed.
- Demo data on Heroku drifted from what the seeds assumed, which needed follow-up seed fixes.

## Lessons for future projects

Sprint 4 was the last sprint, so these carry forward to future projects instead of a next sprint:

| Lesson | Why |
|---|---|
| Schedule the end-of-sprint walkthrough and review at planning time | Without a set time, Sprint 4's checks slipped past the sprint end |
| Treat demo and seed data like code | Stale demo data broke the live match even though tests passed |
| Fix shared CI breakage first, as a team | One Chrome update blocked every PR until one fix merged |
| Check every change on the live site the same day | Live checks caught issues the tests missed |
| Sketch lo-fi mockups before coding | We skipped them and had to draw them afterward for the presentation |
