# Lab 2.2: DataSync Batch Ingestion From On-Premises

## Objectives

- Understand data transfer architecture for batch file ingestion.
- Configure DataSync S3 source and destination locations.
- Create an incremental sync task with checksum verification.
- Monitor transfer health with CloudWatch and SNS.
- Validate copied files and document transfer results.

## Resources Created

- DataSync source location tagged `onprem-s3-raw-location`
- DataSync destination location tagged `aws-s3-processed-location`
- DataSync task `raw-to-processed-sync`
- CloudWatch log group
- SNS topic `datasync-notifications`
- CloudWatch alarm for `TaskExecutionsFailed`

## Prepare Sample Data

Upload the files in `sample-data/raw/` to:

```text
s3://data-lake-prod-<aws_account_id>/raw/
```

## Run

```bash
cd lab-2.2-datasync
terraform init
terraform apply -var-file="../terraform.tfvars"
```

Start `raw-to-processed-sync` manually for the first validation run. The task is also scheduled daily at `03:00 UTC`.

## Validate

- Source location uses `/raw`.
- Destination location uses `/processed`.
- Task mode is sync/incremental.
- Verification is enabled for transferred files.
- First run copies `customer_master.csv`, `sales_history.csv`, and `transaction_log.csv`.
- CloudWatch logging is enabled.
- SNS topic and failed-execution alarm exist.

For incremental sync, upload `sample-data/incremental/new_customers.csv` to `raw/` and run the task again. Only the new file should be copied.

## Teardown

```bash
terraform destroy -var-file="../terraform.tfvars"
```
