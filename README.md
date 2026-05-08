# CDEM02-Labs: Data Logistics, Cataloging, and Streaming

This repository contains Terraform and supporting scripts for CDEM02 labs, rebuilt from the Module 2 PDFs.

## Lab Inventory

| Lab | Branch | Services | Outcome |
| --- | --- | --- | --- |
| 2.1 Glue Data Crawler and Catalog | `lab-2.1-glue-crawler` | Glue, Athena, S3 | Catalog raw data and query it with Athena |
| 2.2 DataSync Batch Ingestion | `lab-2.2-datasync` | DataSync, S3, CloudWatch, SNS | Sync raw files into processed storage on a schedule |
| 2.3 Kinesis Real-Time Data Streaming | `lab-2.3-kinesis` | Kinesis, Firehose, S3, CloudWatch | Stream events, consume them with Python, and archive to S3 |

`main` contains all three labs. Each lab branch contains only the files needed to present that lab separately plus shared modules.

## Prerequisites

- Terraform 1.5+
- AWS CLI configured for the target account
- Python 3.8+ and `boto3` for Lab 2.3
- Prior foundation resources from earlier labs:
  - IAM access to create Glue, DataSync, Kinesis, Firehose, CloudWatch, and SNS resources
  - S3 data lake bucket named `data-lake-prod-<aws_account_id>`
  - Raw sample data under `raw/`

## Standard Workflow

```bash
cp terraform.tfvars.example terraform.tfvars
# edit terraform.tfvars and set aws_account_id

git checkout lab-2.1-glue-crawler
cd lab-2.1-glue-crawler
terraform init
terraform validate
terraform apply -var-file="../terraform.tfvars"
```

Destroy resources after each lab session:

```bash
terraform destroy -var-file="../terraform.tfvars"
```

## Branch Presentation

Use the dedicated branch for the lab you are presenting:

```bash
git checkout lab-2.1-glue-crawler
git checkout lab-2.2-datasync
git checkout lab-2.3-kinesis
```

Each branch is intentionally small and focused so the audience sees one lab at a time.
