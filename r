graph TD
A[Start App] --> B{Is User ID Saved?}
B -- Yes --> C[Login Screen]
B -- No --> D[Signup Screen]

D -->|Enter User Details| E[Save Local User Settings]
E --> C

C -->|Enter User ID & Password| F{Are Credentials Valid?}
F -- No --> G[Show Error Message]
G --> C
F -- Yes --> H[Home Screen]

H --> I[Fetch Remote Data & Update Local Database]
H --> J[Display Donor List]

J -->|Search or Filter| K[Filter Donor List]
J -->|Long Tap Item| L[Delete Donor from Database]
J -->|Tap Add New or Edit Item| M[Profile Screen]

M -->|Enter or Edit Donor Info| N[Tap Save]
N --> O[Save Info to Local Database]
O --> P[Send Backup Data to Server]
P --> H
