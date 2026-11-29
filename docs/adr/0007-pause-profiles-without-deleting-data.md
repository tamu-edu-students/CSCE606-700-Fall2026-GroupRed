# ADR 0007: Pause profiles without deleting their data

**Status:** Implemented for Discover and swipe history.

## Context

Users need a temporary break from discovery while keeping their profile, matches and conversations.

This requires a reversible visibility setting separate from profile deletion or an administrator suspending an account.

## Decision

Store the setting in `profiles.paused`, a non-null boolean that defaults to `false`.

The profile owner uses Pause profile or Unpause profile to update this setting through the existing profile update action.

Pausing preserves the profile and its associated data. It does not change the account's `suspended_at` value.

### Current behavior

- Discover selects prospects whose `paused` value is `false`.
- The new-swipe action also rejects a paused target, including a directly submitted request.
- Existing matches and conversations remain available, subject to their normal access checks.
- Swipe history hides paused profiles while paused and shows them again after unpausing.
- The owner's profile page shows a visible "Your profile is paused" note while paused.
- Direct profile pages do not currently filter profiles by their paused state.

## Consequences

- Users can pause and resume without rebuilding their profile.
- Existing matches and messages are retained.
- Each listing must apply the intended visibility rule explicitly.

## References

- [Paused-state migration](../../db/migrate/20261121015832_add_paused_to_profiles.rb)
- [Profile controller](../../app/controllers/profiles_controller.rb)
- [Discover and swipe-history controller](../../app/controllers/swipes_controller.rb)
- [Profile viewing controller](../../app/controllers/people_controller.rb)
- [Pause and admin polish: issue #135](https://github.com/tamu-edu-students/CSCE606-700-Fall2026-GroupRed/issues/135)
- [Data model](../data-model.md)
