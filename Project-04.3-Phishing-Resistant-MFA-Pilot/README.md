# Project 04.3 – Phishing-Resistant MFA with FIDO2 Passkeys and Conditional Access

## Overview

In this project, I worked on setting up phishing-resistant authentication in Microsoft Entra ID using FIDO2 passkeys and Conditional Access.

I wanted to understand how an organisation can move beyond ordinary MFA notifications and introduce stronger authentication methods for its users.

I used a small test group and worked through the process using Charlie Thompson as my test user.

This was a hands-on Microsoft Entra ID home lab.

## What I wanted to achieve

- Enable passkey registration for a selected group.
- Understand how Temporary Access Pass (TAP) can help users register new authentication methods.
- Register Microsoft Authenticator and a separate device-bound passkey.
- Create a Conditional Access policy requiring phishing-resistant MFA.
- Test the policy with a real sign-in.
- Review the sign-in and Conditional Access results.

## Environment

- Microsoft Entra ID
- Microsoft Authenticator
- Microsoft Graph / Entra administration
- Conditional Access
- Authentication Methods Policy
- Temporary Access Pass
- FIDO2 / Passkeys
- Test user: Charlie Thompson
- Test device: iPhone XR

## What I built

### 1. FIDO authentication group

I used a dedicated group called `FIDO-AUTHENTICATION-GROUP`.

The purpose was to control which users could register and use the passkey authentication method rather than enabling the pilot for everybody.

### 2. Temporary Access Pass

Charlie did not have a registered MFA method when I started this part of the lab.

I generated a Temporary Access Pass and used it to help Charlie complete his initial sign-in.

This helped me understand how TAP can be used when onboarding users who need to register their authentication methods.

### 3. Microsoft Authenticator registration

I registered Microsoft Authenticator for Charlie and completed the MFA approval.

This was an important step because registering the Authenticator app and registering a passkey are two different things.

### 4. Passkey registration

I then selected:

`Passkey in Microsoft Authenticator`

After completing the additional MFA verification, Charlie successfully registered his passkey.

The Security info page showed:

- Password
- Microsoft Authenticator – Push MFA
- Passkey (Device bound) – Microsoft Authenticator, iOS device

This confirmed that the passkey was registered separately from the normal Authenticator notification method.

### 5. Conditional Access policy

I created the following policy:

`CA-FIDO-PILOT-PHISHING-RESISTANT-MFA`

The grant control was configured as:

`Require authentication strength → Phishing-resistant MFA`

I kept the policy in Report-only during the initial configuration and then enabled it for the enforcement test.

The intention was to require an authentication method that meets Microsoft's phishing-resistant MFA authentication strength.

This does not mean that FIDO2 is the only accepted method. Microsoft's built-in phishing-resistant strength can also accept other qualifying methods.

## Testing and results

I tested Charlie's sign-in and reviewed the Conditional Access results.

The results showed:

| Check | Result |
|---|---|
| Conditional Access policy | Enabled |
| User | Charlie Thompson – Matched |
| Resource | Azure Resource Manager – Matched |
| Overall result | Success |
| Grant controls | Satisfied |
| Sign-in status | Success |
| MFA requirement | Satisfied by claim in the token |

The policy evaluation showed that Charlie matched the policy and the required grant control was satisfied.

I also checked the passkey registration and carried out a passkey sign-in test.

**Evidence note:** The Conditional Access result and Basic info screenshot confirm the successful policy evaluation and MFA claim. The sign-in Authentication details view is the evidence needed to identify the exact authentication method as `Passkey (device-bound)`.

## What I learned

This project helped me understand the difference between:

- Enabling an authentication method and enforcing its use.
- Microsoft Authenticator push notifications and passkeys.
- Temporary Access Pass and normal password sign-in.
- Authentication Methods Policy and Conditional Access.
- MFA in general and phishing-resistant MFA.

One important lesson was that registering a passkey does not automatically force a user to use it. Conditional Access is what allows an organisation to enforce an authentication requirement.

I also learned why it is important to test policies with a controlled group before rolling them out more widely.

## Important considerations

This was a small pilot, not a production deployment.

Before applying this policy to a wider group, every included user needs an appropriate authentication method that satisfies the required authentication strength.

Emergency access accounts must also be protected from accidental lockout through a properly tested exclusion strategy.

## Evidence

The Evidence folder contains screenshots covering:

1. FIDO group membership.
2. Passkey registration policy.
3. Temporary Access Pass creation and sign-in.
4. Microsoft Authenticator registration.
5. Passkey registration.
6. Passkey sign-in testing.
7. Conditional Access policy configuration.
8. Phishing-resistant authentication strength.
9. Policy creation and enforcement.
10. Charlie's sign-in and Conditional Access results.

## Final outcome

I successfully registered a device-bound passkey for Charlie and configured a Conditional Access policy requiring phishing-resistant MFA.

I also tested the enabled policy and reviewed the successful sign-in result.

This project gave me practical experience with identity onboarding, authentication methods and Conditional Access enforcement in Microsoft Entra ID.
