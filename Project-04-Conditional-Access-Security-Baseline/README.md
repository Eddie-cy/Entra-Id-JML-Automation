# Project 04 — Microsoft Entra Conditional Access Security Baseline

## 1. Project Overview

This project demonstrates the design and implementation of Microsoft Entra Conditional Access policies to improve identity and access security.

The business scenario is a simulated organisation with employees, privileged administrators and emergency access accounts.

The objective is to create a security baseline that protects user identities, cloud resources and authentication sessions.

This project uses a personal Microsoft Entra ID lab and synthetic test accounts.

## 2. Technology Used

- Microsoft Entra ID
- Conditional Access
- Microsoft Authenticator
- Microsoft Entra authentication methods
- Authentication strengths
- Microsoft Entra sign-in logs

## 3. Security Objectives

The planned Conditional Access baseline covers:

1. MFA for all users.
2. MFA for administrative roles.
3. Blocking legacy authentication.
4. Location-based access restrictions.
5. Compliant-device requirements.
6. Sign-in frequency.
7. Persistent browser sessions.
8. High sign-in risk protection.
9. High user risk remediation.
10. Phishing-resistant MFA using FIDO2 passkeys.

## 4. Initial Implementation — Administrative MFA

### Policy

`CA01- Require MFA - Global Administrators`

### Configuration

- Target: Global Administrator directory role.
- Resources: All cloud resources.
- Grant control: Require multifactor authentication.
- Additional conditions: None configured.
- Session controls: None configured.
- Policy state: Report-only.

### Why this policy?

Global Administrators have extensive permissions across Microsoft Entra ID and the organisation's cloud environment.

Requiring MFA provides an additional authentication control to help protect privileged accounts if passwords are compromised.

## 5. Testing and Validation

The policy was created in Report-only mode to evaluate its potential impact before enforcement.

A test sign-in evaluation showed:

- User matched the policy.
- Azure Resource Manager matched the target resources.
- Grant controls were satisfied.
- Report-only evaluation result: Success.

The test-account role assignment and emergency-account exclusion still require independent verification before this policy is considered ready for enforcement.

## 6. Security Considerations

- Emergency access accounts must have carefully designed exclusions and independent protection.
- Report-only policies evaluate impact but do not enforce access requirements.
- Ordinary MFA and phishing-resistant MFA are different authentication requirements.
- Policies must be tested before enforcement to avoid disrupting legitimate access.

## 7. Project Status and Next Steps

The initial administrative MFA policy has been created and evaluated in Report-only mode.

Further work will cover workforce MFA, legacy authentication blocking, location restrictions, session management, risk-based access and phishing-resistant authentication.

Device-compliance testing requires an appropriately configured Intune environment.

Risk-based Conditional Access testing requires the appropriate Microsoft Entra ID Protection licensing.

## 8. Scope and Limitations

This is a personal hands-on lab using synthetic identities. It is not a production deployment.

The project is being developed incrementally. A policy configuration or Report-only evaluation should not be represented as an enforced production security control.

## 9. Learning Outcomes

This exercise developed practical understanding of:

- Directory-role targeting.
- Conditional Access policy assignments.
- Cloud-resource targeting.
- MFA grant controls.
- Report-only evaluation.
- Sign-in log investigation.
- Controlled security-policy deployment.
