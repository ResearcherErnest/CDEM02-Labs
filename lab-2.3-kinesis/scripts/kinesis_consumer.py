"""Read and summarize events from a Kinesis Data Stream."""

import argparse
import json
import time
from collections import Counter

import boto3


def get_shard_ids(client, stream_name: str) -> list[str]:
    response = client.list_shards(StreamName=stream_name)
    return [shard["ShardId"] for shard in response.get("Shards", [])]


def consume(stream_name: str, region: str, duration: int) -> None:
    client = boto3.client("kinesis", region_name=region)
    shard_ids = get_shard_ids(client, stream_name)
    iterators = []
    event_counts = Counter()
    processed = 0
    end_time = time.time() + duration

    for shard_id in shard_ids:
        iterator_response = client.get_shard_iterator(
            StreamName=stream_name,
            ShardId=shard_id,
            ShardIteratorType="LATEST",
        )
        iterators.append(iterator_response["ShardIterator"])

    print(f"Consuming from {stream_name} for {duration} seconds across {len(iterators)} shards")

    while time.time() < end_time:
        next_iterators = []
        for shard_iterator in iterators:
            records_response = client.get_records(ShardIterator=shard_iterator, Limit=100)
            next_iterator = records_response.get("NextShardIterator")
            if next_iterator:
                next_iterators.append(next_iterator)

            for record in records_response.get("Records", []):
                event = json.loads(record["Data"].decode("utf-8"))
                event_counts[event.get("event_type", "unknown")] += 1
                processed += 1

        iterators = next_iterators
        time.sleep(1)

    print(f"Events processed: {processed}")
    for event_type, count in event_counts.most_common():
        print(f"{event_type}: {count}")


def main() -> None:
    parser = argparse.ArgumentParser(description="Kinesis user-event consumer")
    parser.add_argument("--stream", default="user-events-stream", help="Kinesis stream name")
    parser.add_argument("--region", default="us-east-1", help="AWS region")
    parser.add_argument("--duration", type=int, default=60, help="Consumer runtime in seconds")
    args = parser.parse_args()

    consume(args.stream, args.region, args.duration)


if __name__ == "__main__":
    main()
