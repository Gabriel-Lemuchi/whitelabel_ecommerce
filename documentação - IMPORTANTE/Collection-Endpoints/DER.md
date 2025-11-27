┌────────────┐ ┌───────────────┐
│ Client │ 1 n │ User │
├────────────┤ ├───────────────┤
│ id (PK) │◄┤ clientId (FK) │
│ name │ │ email (unique)│
│ domain │ │ password │
└────────────┘ │ role │
. └───────────────┘
