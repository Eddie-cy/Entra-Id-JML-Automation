# Project 04.2 — Blocking Access from Outside the UK

## Project Overview

For this project, I created a Microsoft Entra Conditional Access policy to restrict access from outside the United Kingdom.

I wanted to understand how location-based access controls work and, more importantly, test what happens when a user connects from another country.

I used a test account named Oscar and NordVPN to simulate a connection from Germany.

## Tools Used

- Microsoft Entra ID
- Conditional Access
- Named locations
- Microsoft Entra sign-in logs
- NordVPN
- Microsoft Azure Portal

## Why I Did This

Organisations sometimes need to restrict access to company resources based on approved network locations.

For example, a company operating only in the UK might decide that employees should not access certain resources from outside the UK.

Conditional Access allows administrators to use network location information when making access decisions.

## Policy Configuration

**Policy name:** `Block-Non-Uk-Access-Oscar-pilot`

| Setting | Configuration |
|---|---|
| Included user | Oscar (lab test account) |
| Target resources | All resources |
| Network inclusion | Any network or location |
| Network exclusion | UK-Named-Location |
| Grant control | Block access |
| Initial policy state | Report-only |
| Final policy state | On |

The policy was designed to exclude the approved UK location and block access from other locations.

## What I Did

- Created a new Conditional Access policy.
- Selected Oscar as the only test user.
- Selected all cloud resources.
- Included any network or location.
- Excluded the UK named location.
- Configured Block access as the grant control.
- Created the policy in Report-only mode.
- Tested a normal UK connection.
- Connected to a German VPN server.
- Checked the resulting sign-in logs.
- Enabled the policy.
- Repeated the German VPN sign-in test.

## Testing and Results

### Test 1 — Normal UK connection

I signed in using my normal UK internet connection.

Microsoft Entra identified the connection as coming from the UK. The UK named location was excluded from the blocking policy, so the location condition did not match.

Oscar was able to access the resource.

### Test 2 — Germany VPN connection in Report-only mode

I connected to a German server using NordVPN and attempted to sign in as Oscar.

Microsoft Entra identified the VPN exit location as Messel, Germany.

The sign-in log showed:

- User: Matched
- Resource: Matched
- Network: Matched
- Grant control: Block
- Result: Report-only failure

This showed that the policy would block the sign-in if enforcement were enabled.

### Test 3 — Germany VPN connection with enforcement enabled

I changed the Conditional Access policy from Report-only to On and repeated the test.

The result was:

- Oscar successfully authenticated.
- The connection was identified as coming from Germany.
- The network condition matched.
- The Block access grant control was applied.
- Access to the protected resource was denied.

The Microsoft sign-in screen displayed an access restriction message.

The Conditional Access details independently confirmed that the policy was enabled and the grant control was Block.

**Final result: The German VPN connection was blocked by the Conditional Access policy.**

## What I Learned

This exercise helped me understand:

- How named locations work in Microsoft Entra.
- How to include all network locations and exclude an approved country.
- How Conditional Access evaluates network locations.
- How a VPN can change the public IP location seen by Microsoft Entra.
- Why Report-only mode is useful before enforcement.
- How to investigate Conditional Access decisions in sign-in logs.
- How to confirm that a policy actually blocks access.

An important lesson was that the VPN changes the network location seen by Entra. It does not change the user's physical location.

## Security Considerations

- Emergency access accounts must be protected from accidental lockout.
- Location-based policies should be tested before enforcement.
- VPNs, mobile networks and changing public IP addresses can affect location detection.
- IP-based geolocation is not proof of a user's physical location.
- Organisations should consider legitimate business travel and approved access exceptions.
- A location restriction should be combined with other identity security controls rather than treated as complete protection.

## Scope and Limitations

This was a personal Microsoft Entra ID lab using one test account.

The test used Azure Resource Manager as the observed resource and a NordVPN German exit location.

The policy targeted all resources, but this exercise did not independently test every application in the tenant.

This was not a production deployment.


## Evidence

The Evidence folder contains 11 screenshots showing the policy setup and testing process:

1. Created the UK named location.
2. Selected Oscar as the test user.
3. Excluded the UK named location.
4. Created the Conditional Access policy.
5. Verified that a normal UK sign-in was not blocked.
6. Connected NordVPN to a German server.
7. Repeated Oscar's sign-in attempt.
8. Reviewed the additional MFA requirement.
9. Checked the Report-only result for the German VPN sign-in.
10. Captured Oscar's access-denied message.
11. Verified the final Conditional Access block in Entra sign-in logs.

## Microsoft Documentation

[Conditional Access network assignment](https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-assignment-network)

[Conditional Access location conditions](https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-assignment-network)
