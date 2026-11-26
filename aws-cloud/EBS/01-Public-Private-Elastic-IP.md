## Public IP vs Private IP

- AWS owns a pool of public IP addresses and dynamically assigns an available IP address to an EC2 instance when it is launched.
- Using this public IP address, we can connect to an EC2 instance running in an AWS region (for example, an instance hosted in the Asia Pacific region) from anywhere in the world, such as Chennai.
- When an EC2 instance is stopped or terminated, its automatically assigned public IP address is released back into AWS's pool and can be assigned to another EC2 instance.
- Public IP will change every time.

## Elastic IP

Elastic IP: A static public IPv4 address that you can retain and reassign to another EC2 instance.

Security Group → Elastic IP → Allocate Elastic IP → Associate Elastic IP → Choose EC2 Instance

One important clarification: When you associate an Elastic IP with an instance that already has an automatically assigned public IP, the Elastic IP becomes its public IPv4 address. The automatically assigned public IP is released.

So, technically, all three can be associated with the same EC2 instance, but only one public IPv4 address is used as its primary public address at a time.

## What is data lifecycle manager | AWS lambda | AWS Backup

You’re charged based on the amount of data stored, not the size of the volume. For example, if only 60 GiB of a 100 GiB volume is used, you pay for 60 GiB

## Retention Rules: You’ll need to set up retention rules to specify:

1. Which resources should be protected
2. How long they should stay in the Recycle Bin
3. Whether rules apply by tag or region

You can create tag-level rules (protect specific resources with certain tags) or region-level rules (protect all resources of a type in a region)

## A retention rule specifies:

1. Resource type: Either EBS snapshots or EBS-backed AMIs
2. Retention period: How many days (up to 365) the deleted resource stays in the Recycle Bin
3. Scope:
   1. Tag-level rule: Applies only to resources with specific tags
   2. Region-level rule: Applies to all resources of a type in a region
4. You can also lock a rule to prevent changes, adding an extra layer of protection

Recycle Bin works with the following services:

AWS CloudTrail — Enables you to record events that occur in Recycle Bin. For more information
