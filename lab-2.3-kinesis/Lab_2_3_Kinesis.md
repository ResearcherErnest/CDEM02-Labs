# Lab 2.3: Kinesis Real-Time Data Streaming

## Objectives

- Understand streaming architecture for real-time decisions.
- Create a provisioned Kinesis Data Stream with four shards.
- Create a Python producer for simulated user events.
- Create a Python consumer to process stream records.
- Archive the stream to S3 with Firehose.
- Monitor stream health with CloudWatch.

## Resources Created

- Kinesis Data Stream `user-events-stream`
- Firehose delivery stream `user-events-to-s3`
- Firehose IAM role and policy
- CloudWatch log group and stream for Firehose delivery
- CloudWatch dashboard `kinesis-monitoring`

## Run Terraform

```bash
cd lab-2.3-kinesis
terraform init
terraform apply -var-file="../terraform.tfvars"
```

## Run Producer

```bash
python scripts/kinesis_producer.py --stream user-events-stream --region us-east-1 --records 150 --rate 5
```

## Run Consumer

Start the consumer in another terminal while the producer is running:

```bash
python scripts/kinesis_consumer.py --stream user-events-stream --region us-east-1 --duration 60
```

## Validate

- `user-events-stream` is active.
- Stream uses provisioned capacity with `4` shards by default.
- Firehose `user-events-to-s3` is active.
- Firehose writes gzip JSON records to `s3://data-lake-prod-<aws_account_id>/streaming-data/`.
- CloudWatch dashboard shows incoming records, incoming bytes, iterator age, throttling, and Firehose S3 delivery.

Download one Firehose object from S3, decompress it, and confirm the records are JSON events with `timestamp`, `user_id`, `event_type`, `content_title`, `watch_seconds`, and `device`.

## Teardown

```bash
terraform destroy -var-file="../terraform.tfvars"
```
