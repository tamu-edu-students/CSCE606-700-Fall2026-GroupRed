
Feature: Swipe on other profiles

    As a user
    I want to like or pass on other profiles
    So that I can find people I'm interested in

    Scenario: Like a profile
        Given a user with email "sam@example.com" who is 26 years old exists
        And "sam@example.com" has a profile with:
            | display_name  | Sam   |
            | gender        | Man   |
            | interested_in | Women |
            | age_min      | 21    |
            | age_max      | 30    |
        And a compatible profile exists
        And I am logged in as "sam@example.com"
        When I visit the swipe page
        And I like the available profile
        Then my like should be recorded

    Scenario: Pass on a profile
        Given a user with email "sam@example.com" who is 26 years old exists
        And "sam@example.com" has a profile with:
            | display_name  | Sam   |
            | gender        | Man   |
            | interested_in | Women |
            | age_min      | 21    |
            | age_max      | 30    |
        And a compatible profile exists
        And I am logged in as "sam@example.com"
        When I visit the swipe page
        And I pass on the available profile
        Then my pass should be recorded

    Scenario: Mutual like creates a match
        Given two compatible profiles exist
        And the other profile has already liked my profile
        And I am logged in as "sam@example.com"
        When I visit the swipe page
        And I like the available profile
        Then a match should exist between the two profiles

    Scenario: Manage swipe history and change decisions
        Given two compatible profiles exist
        And a second compatible profile exists
        And the other profile has already liked my profile
        And the second profile has already liked my profile
        And I am logged in as "sam@example.com"
        When I visit the swipe page
        And I undo my last swipe
        Then I should see that no swipe was available to undo
        When I return to the swipe page
        When I like the available profile
        And I pass on the available profile
        Then exactly one match should exist
        When I return to the swipe page
        And I visit my swipe history
        And I view the profile for "Taylor"
        And I close the profile
        And I view the profile for "Jordan"
        And I close the profile
        And I change the decision for "Taylor"
        And I change the decision for "Jordan"
        And I visit my matches page
        Then I should see "Jordan" as my only match

    Scenario: No profiles are available
        Given a user with email "sam@example.com" who is 26 years old exists
        And "sam@example.com" has a profile with:
            | display_name  | Sam   |
            | gender        | Man   |
            | interested_in | Women |
            | age_min      | 21    |
            | age_max      | 30    |
        And I am logged in as "sam@example.com"
        When I visit the swipe page
        Then I should see that no profiles are available

    Scenario: User has not created a profile
        Given a user with email "sam@example.com" exists
        And I am logged in as "sam@example.com"
        When I visit the swipe page
        Then I should be on the new profile page

    Scenario: A blocked user does not appear in swipes
        Given two compatible profiles exist
        And I have blocked my match
        And I am logged in as "sam@example.com"
        When I visit the swipe page
        Then I should see that no profiles are available
    
    Scenario: A user who has blocked me does not appear in swipes
        Given two compatible profiles exist
        And my match has blocked me
        And I am logged in as "sam@example.com"
        When I visit the swipe page
        Then I should see that no profiles are available
    
    Scenario: A suspended user does not appear in swipes
        Given two compatible profiles exist
        And the other user is suspended
        And I am logged in as "sam@example.com"
        When I visit the swipe page
        Then I should see that no profiles are available

    Scenario: A paused user does not appear in swipes
        Given two compatible profiles exist
        And the other user is paused
        And I am logged in as "sam@example.com"
        When I visit the swipe page
        Then I should see that no profiles are available

    Scenario: A user cannot swipe on a profile they already swiped on
        Given two compatible profiles exist
        And I have already swiped on the other profile
        And I am logged in as "sam@example.com"
        When I attempt to swipe on the other profile
        Then I should see "You have already swiped on this profile."
        And no swipe should be added

    Scenario: A user cannot swipe on a suspended profile
        Given two compatible profiles exist
        And the other user is suspended
        And I am logged in as "sam@example.com"
        When I attempt to swipe on the other profile
        Then I should see "That profile isn't available."
        And no swipe should be added

    Scenario: A user cannot swipe on their own profile
        Given two compatible profiles exist
        And I am logged in as "sam@example.com"
        When I attempt to swipe on my own profile
        Then I should see "You cannot swipe on your own profile."
        And no swipe should be added
    
    Scenario: A user cannot swipe on a paused profile
        Given two compatible profiles exist
        And the other user is paused
        And I am logged in as "sam@example.com"
        When I attempt to swipe on the other profile
        Then I should see "That profile isn't available."
        And no swipe should be added
    
    Scenario: A paused user is hidden from my swipe history until they unpause
        Given two compatible profiles exist
        And I have already swiped on the other profile
        And the other user is paused
        And I am logged in as "sam@example.com"
        When I visit the swipe page
        And I visit my swipe history
        Then I should not see "Taylor"
        Given the other user is unpaused
        When I visit the swipe page
        And I visit my swipe history
        Then I should see "Taylor"
