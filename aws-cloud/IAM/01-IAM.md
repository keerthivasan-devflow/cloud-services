## Identity and Access Management (IAM)

1. Root User → The primary account owner with full access to all AWS services and resources.
2. IAM User → An identity created within an AWS account with specific permissions assigned by an administrator.

## How to create a IAM user

## 1. Initiate User Creation

- Navigate to the IAM dashboard in AWS.
- Click “Create user”.

## 2. Enable Console Access

- Check the box: “Provide user access to the AWS Management Console.”

## 3. Confirm Console Access Setup

- A prompt will appear: “Are you providing access to the console?”
  - Choose: “I want to create an IAM user” (instead of Identity Center) - [but it's recommended - will see in future]

## 4. Set Console Password

- Choose how the user will log in:
  - Auto-generated password (AWS creates a secure password).
  - Custom password (you define the password manually).

## 5. Proceed to Permissions

- Click “Next” to move to the permissions step.
- Select appropriate policies to assign permissions:
  - AWS offers 1000+ pre-built policies to choose from.
  - You can also attach custom policies if needed.
- Types of policies
  - Identity Based Policy (creating a policy for an user)
    - AWS Managed Policy → Cannot be modified
    - Customer Managed Policy → Customizable
    - Inline Policy
  - Resource Based Policy → Bucket policy which will be applied only for S3 bucket.

## Permission Boundary

- In AWS IAM, it's best practice to follow the principle of least privilege, which means starting with minimal access for users. Over time, you can gradually expand permissions as needed. This minimizes the risk of accidental changes, data exposure, or malicious activity. For example, if a user only needs to read data from an S3 bucket, they shouldn’t be given permissions to delete or modify it.

## How to create users groups

Imagine a company has three teams: Development, Testing, and Operations. In AWS IAM, you can create multiple groups and assign permissions based on each team's responsibilities.

Therefore, "user1" can access both EC2 and S3 without assigning those permissions individually. Suppose "user1" moves from the Development Team to another department but still needs S3 access. Instead of manually changing individual permissions, the administrator can simply remove "user1" from the Development Team while keeping them in the Testing Team.

- I will create a group named "Development Team" and grant all members `EC2 Full Access` permissions.
- Additionally, the existing user "user1" will retain their specific `Amazon S3 Full Access` permissions.
- Multiple groups can be created in Amazon IAM, and a single user can also be a member of multiple groups simultaneously.

## Policies

- Create Policy
- Choose the specific AWS service (e.g., EC2, S3, RDS) that the policy will apply to. You can also include multiple services within a single policy to define permissions
- Select actions (LIST | READ | WRITE | TAGGING | PERMISSION MANAGEMENT)
- Choose resources (If you have 100 EC2 instances, you can restrict access to only 50 of them.)
- Request conditions
  - User is MFA → Requiring Multi-Factor Authentication (MFA)
  - Requested from IP → (Restricting access to a specific IP address)

- ec2-user (Linux based EC2 Instance - Created in AWS EC2)
- sudo su - root
- aws [to check AWS CLI installed or not for linux]
- aws s3 ls
- aws configure - creates aws directory along with two files only for credentials and output format along with default region
- Then provide access key and secret access key
- ap-south-1 (choose default region)
- output format - JSON
- aws s3 ls

## IAM Role

- AWS Service to AWS Service Connection
- Like AWS Lambda to AWS CloudWatch
- To acheive service to service connection IAM role needs to be created and attached.
