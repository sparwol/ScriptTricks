# AWS

Enumeration helpers for engagements with AWS access (either client-granted
creds for a cloud-config review, or creds found during the assessment).

- `iam-enum.sh` - quick inventory of who/what the current credentials can
  see: caller identity, users, roles, and any user with an "Admin"-named
  policy attached.
- `s3-bucket-check.sh` - checks a list of candidate bucket names for public/
  anonymous read access.
