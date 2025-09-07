# Storage Services

1. S3 Bucket (Simple Storage Service)
2. Amazon Elastic Block Store (EBS)
3. Elastic File System (EFS)
4. Amazon FSx
5. Amazon File Cache
6. AWS DataSync
7. AWS Snowball
8. AWS Storage Gateway
9. AWS Transfer Family
10. AWS Backup
11. AWS Elastic Disaster Recovery (EDR)

What is S3 bucket?
- store and retrieve any amount of data from anywhere
- Features
  - High Availability
  - 99.99999999% Durability
  - Unlimited Storage (Even terabytes or petabytes of data) but single file cannot be more than 5TB
  - upto 15GB Free Tier S3 Storage in AWS but there is a small cache that if multiple users are using the same storage space then there is a data transfer cost. not for single user


- Every object will be stored in a bucket
- Therefore you will need to create a bucket to upload files and folders (i.e Objects)
- GUID (globally unique identifier) if a person creates a bucket with xyz in ABC company and another person creates a bucket xyz in PQR company, then it will not be acceptable because it should be unique globally

## How to create a bucket in S3

- There are some naming rules that must be followed to create a bucket
- Click on Create bucket -> Give GUID -> Choose Object Ownership ->
- Block all public access (Disabled) - Usually like granting permission to which bucket is accessible and which are not.
- Bucket Versioning
- Bucket Tags (key value pair such as ENV - dev/test/prod, Project - ELC/HNI)
- Object Lock

## How to upload an object (file.txt) in S3 Bucket
- Click Upload -> add files or folders -> ACLs (Choose from predefined ACLs or else Specificy individual permissions)
- Predefined ACLs are
  - Private (Object owner will have read and write access)
  - Grant-public read access (Anyone in the world can access this object but object owner will have read and write access)
  - Choose Storage classes - based on usecases, first byte latency, availability zone, durability, availability, minimum storage charge, Retrieval charge
    - S3 Standard (Frequently accessed data in ms)
    - S3 Intelliget Tiering (Automatic cost savings for data with unknown or access changing patterns). Suppose if we have 10 files in the bucket and we are unsure which are all the files are not frequently used that will be monitored through AWS S3 Intelligent Tiering and costs only for what we have accessed.
    - S3 Express one zone (high performance storage for frequently accessed data) - single digit milliseconds performance
    - S3 Standard IA (Infrequent access) (30 days)
    - S3 One Zone IA (30 days)
    - S3 Glacier Instant Retrieval (milliseconds) (90 days)
    - S3 Glacier Flexible Retrieval (minutes or hours) (90 days)
    - S3 Glacier Deep Archive (hours) (180 days)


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
