## What is S3 bucket?

- Store and retrieve any amount of data from anywhere.
- Features
  - High Availability
  - 99.99999999% Durability
  - Unlimited Storage (Even TB or PB of data) but single file cannot be more than 5TB
  - upto 15GB Free Tier S3 Storage
  - But there is a small cache that if multiple users are using the same storage space then there is a Data Transfer Cost.

## How Amazon S3 Works

To store your data in Amazon S3, you first create a bucket and specify a bucket name and AWS Region. Then, you upload your data to that bucket as objects in Amazon S3. Each object has a key (or key name), which is the unique identifier for the object within the bucket.

S3 provides features that you can configure to support your specific use case. For example, you can use S3 Versioning to keep multiple versions of an object in the same bucket, which allows you to restore objects that are accidentally deleted or overwritten.

Buckets and the objects in them are private and can be accessed only if you explicitly grant access permissions. You can use bucket policies, AWS Identity and Access Management (IAM) policies, access control lists (ACLs), and S3 Access Points to manage access.

## Create a Bucket in S3

- Bucket Type
- Bucket Namespace - There are some naming rules that must be followed to create a bucket.
- Object Ownership
- Block Public Access settings for this bucket
- Bucket Versioning
- Bucket Tags (key-value pair such as Environments such as dev, test and prod and projects such as ELC, HNI)
- Default Encryption
- Bucket Key
- Object Lock - Store objects using a write-once-read-many (WORM) model to help you prevent objects from being deleted or overwritten for a fixed amount of time or indefinitely. Object Lock works only in versioned buckets

## Upload an Object in S3 Bucket

- Click Upload -> add files or folders -> ACLs (Choose from predefined ACLs or else Specificy individual permissions)
- Predefined ACLs are
  - Private (Object owner will have read and write access)
  - Grant-public read access (Anyone in the world can access this object but object owner will have read and write access)

## Storage classes - based on usecases, first byte latency, availability zone, durability, availability, minimum storage charge, Retrieval charge

- S3 Standard (Frequently accessed data in ms)
- S3 Intelliget Tiering (Automatic cost savings for data with unknown or access changing patterns). Suppose if we have 10 files in the bucket and we are unsure which are all the files are not frequently used that will be monitored through AWS S3 Intelligent Tiering and costs only for what we have accessed.
- S3 Express one zone (high performance storage for frequently accessed data) - single digit milliseconds performance
- S3 Standard IA (Infrequent access) (minimum 30 days)
- S3 One Zone IA (minimum 30 days)
- S3 Glacier Instant Retrieval (milliseconds) (minimum 90 days) - Long-lived data that is accessed fewer timer per year w/ low cost
- S3 Glacier Flexible Retrieval (minutes or hours) (minimum 90 days) - Backup and archive data rarely accessed and low cost
- S3 Glacier Deep Archive (hours) (minimum 180 days) - Archive data rarely accessed and very low cost

## Object Deletion in S3 Bucket

- If you accidentally delete an object from an S3 bucket, you can recover it using S3 Bucket Versioning, provided versioning was enabled before the deletion.

## Questions

- List out few naming rules for s3 bucket?
- Can we s3 bucket between different AWS accounts? yes, by choosing the object ownership as ACLs Enabled while creating S3 bucket? But there are two options actually. They are: ACLs Disabled (Recommended) and ACLs Enabled
- What is object lock? What is WORM (write once read many) model in S3 bucket? disable/enable whether the bucket should be deleted permanently or not unexpectedly
- What are all the available storage classes in S3 Bucket?
- What is first byte latency?
- What is durability and availability?
- What is minimum storage duration charge?
  - Example - if you put any files in the S3 Standard Storage Class, then you can move to any other storage classes whenever you want to. However if you put it in S3 Standard IA storage class, then your object must be in that class upto 30 days, then only you will be able to move it to any other storage classes.
- What is retrieval charge?
  - Usually no charge or per GB retrieved
  - If it's in S3 standard, you can retrieve as many times as you want but no charge whereas Standard IA per GB charges will be applied
- What is glacier?
  - Old files of company will be stored for long time.
- What is checksum in object creation? will check whether the object is uploaded correctly or not (algorithm)
- What is difference between S3 and EBS Volume?

| **Unit**      | **Abbreviation** | **Value (in Bytes)**                    |
| ------------- | ---------------- | --------------------------------------- |
| **Bit**       | b                | 1/8 of a byte (not a full byte)         |
| **Byte**      | B                | 1 byte                                  |
| **Kilobyte**  | KB               | 1,000 bytes                             |
| **Megabyte**  | MB               | 1,000,000 bytes                         |
| **Gigabyte**  | GB               | 1,000,000,000 bytes                     |
| **Terabyte**  | TB               | 1,000,000,000,000 bytes                 |
| **Petabyte**  | PB               | 1,000,000,000,000,000 bytes             |
| **Exabyte**   | EB               | 1,000,000,000,000,000,000 bytes         |
| **Zettabyte** | ZB               | 1,000,000,000,000,000,000,000 bytes     |
| **Yottabyte** | YB               | 1,000,000,000,000,000,000,000,000 bytes |

**Important**

1. Bucket names must be unique across all AWS accounts in all of the AWS Regions within a partition. A partition is a grouping of Regions. AWS currently has three partitions: aws (commercial Regions), aws-cn (China Regions), and aws-us-gov (AWS GovCloud (US) Regions).

2. A bucket name can't be used by another AWS account in the same partition until the bucket is deleted. After you delete a bucket, be aware that another AWS account in the same partition can use the same bucket name for a new bucket and can therefore potentially receive requests intended for the deleted bucket. If you want to prevent this, or if you want to continue to use the same bucket name, don't delete the bucket. We recommend that you empty the bucket and keep it, and instead, block any bucket requests as needed. For buckets no longer in active use, we recommend emptying the bucket of all objects to minimize costs while retaining the bucket itself.

3. When you create a general purpose bucket, you choose its name and the AWS Region to create it in. After you create a general purpose bucket, you can't change its name or Region.

4. Don't include sensitive information in the bucket name. The bucket name is visible in the URLs that point to the objects in the bucket.
