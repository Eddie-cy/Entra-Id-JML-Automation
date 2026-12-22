# Project 04.1 — Blocking Legacy Authentication

## Project Overview

For this exercise, I worked on blocking legacy authentication in Microsoft Entra ID using Conditional Access.

The aim was to understand how an organisation can stop older authentication methods from accessing its cloud resources and improve account security.

## Tools Used

- Microsoft Entra ID
- Conditional Access
- Microsoft Entra sign-in logs

## Why I Did This

Older authentication methods can create security problems because they may not support modern security controls such as multifactor authentication (MFA).

This can make accounts more vulnerable when passwords are stolen.

Blocking legacy authentication helps reduce this risk.

## What I Configured

I created a Conditional Access policy with the following settings:

| Setting | Configuration |
|---|---|
| Policy name | block-legacy-authentication |
| Target resources | All cloud resources |
| Exchange ActiveSync clients | Selected |
| Other clients | Selected |
| Browser | Not selected |
| Mobile apps and desktop clients | Not selected |
| Access control | Block access |
| Policy state | Report-only |

## What I Did

- Created the Conditional Access policy.
- Selected all cloud resources.
- Opened the client apps condition.
- Selected Exchange ActiveSync clients.
- Selected Other clients.
- Configured the Block access control.
- Reviewed the final policy configuration.
- Checked the available sign-in activity.

## Testing and Results

I reviewed the available sign-in activity to look for legacy authentication attempts.

No matching legacy authentication activity was found in the results I reviewed.

The policy remained in Report-only mode. This allowed me to examine its potential impact without blocking users.

I did not capture a live legacy authentication attempt being blocked, so I have not claimed that a successful blocking test was completed.

## What I Learned

This exercise helped me understand:

- What legacy authentication means.
- Why older authentication methods can create security risks.
- How to identify legacy authentication clients in Conditional Access.
- How Exchange ActiveSync and Other clients are selected.
- How the Block access control works.
- Why Report-only mode is useful before enforcing a policy.
- Why sign-in logs should be reviewed before making security changes.

## Security Considerations

Before enforcing this policy in a real organisation, administrators should check whether any existing applications or services still depend on legacy authentication.

Those applications should be reviewed and migrated to modern authentication where possible.

The policy should be tested before enforcement to avoid disrupting legitimate business activity.

## Scope and Limitations

This was a personal Microsoft Entra ID lab using test accounts.

The policy was configured in Report-only mode. No live legacy authentication attempt was captured as successfully blocked.

This was a learning exercise, not a production deployment.

## Microsoft Documentation

[Block legacy authentication using Conditional Access](https://learn.microsoft.com/en-us/entra/identity/conditional-access/block-legacy-authentication)
