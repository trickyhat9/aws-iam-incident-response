# AWS Cloud Incident Response – Unauthorized IAM Credential Use

## Project Overview

An end-to-end cloud security incident investigation conducted within a personal AWS sandbox, based on the AWS Customer Incident Response Team (CIRT) Unauthorized IAM Credential Use workshop.

The investigation covers compromised IAM credentials, privilege escalation, persistence, unauthorized infrastructure provisioning, and incident reconstruction.

## Key Findings

- Investigated 25 incident-related API events.
- Identified three affected IAM identities and four access keys.
- Confirmed privilege escalation within six seconds of initial observed credential usage.
- Identified two unauthorized EC2 instance launches.
- Reconstructed six minutes and 29 seconds of observed incident activity.

## Telemetry Engineering

During the investigation, missing CloudTrail telemetry required additional troubleshooting and evidence recovery beyond the original workshop scope.

- Restored visibility into newly generated IAM activity through CloudTrail configuration changes.
- Recovered 107 historical management events through CloudTrail Event History.
- Created supplemental Athena tables using NDJSON and OpenX JSON SerDe.
- Resolved schema differences between native and recovered datasets.
- Identified 184 duplicate event records.
- Implemented a deduplicated analytical view using SQL window functions.
- Preserved evidence provenance and established SHA-256 integrity baselines.

## Lab Architecture

![AWS Incident Response Architecture](architecture/architecture.png)

## Technologies Used

- AWS CloudTrail
- AWS IAM
- Amazon Athena
- Amazon S3
- AWS Glue Data Catalog
- AWS CloudFormation
- AWS CLI
- SQL
- JSON / NDJSON
- MITRE ATT&CK

## Investigation Report

[View the complete incident response report](report/Incident_Report.pdf)

## Skills Demonstrated

- Cloud incident response
- IAM security analysis
- Privilege escalation investigation
- Digital evidence preservation
- Security telemetry troubleshooting
- SQL-based log analysis
- Data normalization and deduplication
- Incident timeline reconstruction
- Threat modeling and remediation planning

## Disclaimer

All activity was conducted within an authorized personal AWS sandbox for educational and professional development purposes. Sensitive identifiers have been redacted where appropriate, and raw investigative evidence is retained privately.

## Author

Hunter Gottholm