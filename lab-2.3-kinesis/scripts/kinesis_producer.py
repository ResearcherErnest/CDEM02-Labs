"""Send simulated user events to a Kinesis Data Stream."""

import argparse
import json
import random
import time
from datetime import datetime, timezone

import boto3

USER_IDS = ["user_001", "user_002", "user_003", "user_004", "user_005"]
EVENTS = [
    "play",
    "pause",
    "resume",
    "seek_forward",
    "seek_backward",
    "stop",
    "like",
    "dislike",
    "share",
]
CONTENT = ["Stranger Things", "The Crown", "Bridgerton", "The Witcher", "Black Mirror"]


def generate_event() -> dict:
    """Generate one PDF-derived sample streaming event."""
    return {
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "user_id": random.choice(USER_IDS),
        "event_type": random.choice(EVENTS),
        "content_title": random.choice(CONTENT),
        "watch_seconds": random.randint(1, 3600),
        "device": random.choice(["mobile", "web", "tv", "tablet"]),
    }


def produce(stream_name: str, region: str, records: int, rate: float) -> None:
    client = boto3.client("kinesis", region_name=region)
    delay = 1.0 / rate if rate > 0 else 0
    start_time = time.time()

    print(f"Starting producer for stream: {stream_name}")
    print("Press Ctrl+C to stop early")

    sent = 0
    try:
      for index in range(records):
          event = generate_event()
          client.put_record(
              StreamName=stream_name,
              Data=json.dumps(event).encode("utf-8"),
              PartitionKey=event["user_id"],
          )
          sent = index + 1
          if sent % 10 == 0:
              elapsed = max(time.time() - start_time, 0.001)
              print(f"[{sent}] Sent: {event['event_type']} by {event['user_id']} ({sent / elapsed:.1f} events/sec)")
          time.sleep(delay)
    except KeyboardInterrupt:
        print("\nStopped by user")

    elapsed = max(time.time() - start_time, 0.001)
    print(f"Total events sent: {sent}")
    print(f"Average rate: {sent / elapsed:.1f} events/sec")


def main() -> None:
    parser = argparse.ArgumentParser(description="Kinesis user-event producer")
    parser.add_argument("--stream", default="user-events-stream", help="Kinesis stream name")
    parser.add_argument("--region", default="us-east-1", help="AWS region")
    parser.add_argument("--records", type=int, default=150, help="Number of records to send")
    parser.add_argument("--rate", type=float, default=5.0, help="Records per second")
    args = parser.parse_args()

    produce(args.stream, args.region, args.records, args.rate)


if __name__ == "__main__":
    main()
