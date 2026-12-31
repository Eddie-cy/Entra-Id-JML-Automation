
```mermaid
flowchart TD
    A["Oscar Hall"] --> G["PIM-Entra-Eligible-Admins"]
    B["Charlie Thompson"] --> G

    G --> C["Eligible User Administrator Role"]
    C --> D["Oscar requests activation"]
    D --> E["MFA + Business Justification"]
    E --> F["Admin Approval Required"]
    F --> H["Administrator approves request"]
    H --> I["User Administrator Role Activated"]
    I --> J["Temporary Privileged Access"]
    J --> K["Access expires automatically"]
```
