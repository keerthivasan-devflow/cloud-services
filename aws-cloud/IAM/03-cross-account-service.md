## Cross Account Services Connection

## Scenario-Based Question

- A company has two separate AWS accounts:
  - Account 1: An EC2 instance is running, and an application hosted on that instance needs to access an S3 bucket
  - Account 2: An S3 bucket has been created to store application files and data.

- The EC2 instance in Account 1 needs permission to access the S3 bucket in Account 2.
- How can you establish secure communication between the EC2 instance and the S3 bucket across these two AWS accounts using IAM policies?

## Cross-Account EC2-to-S3 Access

To enable communication between an EC2 instance in Account 1 and an S3 bucket in Account 2, we need to configure cross-account access using IAM roles and an S3 bucket policy.

## Step 1: Account 1 – Configure IAM Role

- Create an IAM role in Account 1.
- Attach a trust policy that allows the EC2 service to assume this role.
- Attach an IAM permissions policy to the role.
- In the permissions policy, specify the S3 bucket ARN belonging to Account 2 under the Resource key.
- Attach this IAM role to the EC2 instance.

## Step 2: Account 2 – Configure S3 Bucket Policy

- Open the S3 bucket in Account 2.
- Navigate to Permissions → Bucket Policy.
- Add a bucket policy that allows the IAM role from Account 1 to access the S3 bucket.
- Under the Principal key, specify the IAM role ARN from Account 1.
- Define the required S3 actions, such as s3:GetObject, s3:PutObject, and s3:ListBucket.
