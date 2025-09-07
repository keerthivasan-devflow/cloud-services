
## Identity And Management Services (IAM)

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
  - AWS Managed Policy (cannot be modified)
  - Customer Managed Policy (customizable)
  - Inline Policy
- Resource Based Policy (There is a bucket policy which will be applied only for S3 bucket)


## IAM Credentials

- Username: `prmattap`  
- Password: `Prasad@123`  
- AWS Account ID: `072153967194`  
- Account Alias: `prasadmattap`

After creating an IAM user and logging in with the provided credentials, the user will have access only to the S3 service. Any attempt to use EC2 will result in an "Access Denied" or "You're not authorized to perform this operation" message.

## Permission Boundary
- In AWS IAM, it's best practice to follow the principle of least privilege, which means starting with minimal access for users. Over time, you can gradually expand permissions as needed. This minimizes the risk of accidental changes, data exposure, or malicious activity. For example, if a user only needs to read data from an S3 bucket, they shouldn’t be given permissions to delete or modify it.
    
- For example, if you set a permission boundary using AmazonS3ReadOnlyAccess, even if you later attach a broader policy like AdministratorAccess, the user will still be restricted by the boundary. So, actions outside of S3 read operations—such as launching EC2 instances or creating new S3 buckets—will be blocked, resulting in errors like "Access Denied".

## How to create users groups

## How to create custom policies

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

## Roles [Service to Service Connection]

## Questions

1. What is the Root User in AWS?
The root user is the original account owner created when signing up for AWS. It has full administrative access to all AWS services and resources. This user can perform critical tasks like managing billing, deleting resources, and changing account settings. For security, it's recommended to use the root user sparingly and enable multi-factor authentication (MFA).

2. What is an IAM User?
An IAM (Identity and Access Management) user is a user created within your AWS account to manage access for individuals or applications. Each IAM user has its own credentials and permissions, allowing fine-grained control over what they can do in AWS. Unlike the root user, IAM users can be restricted to specific services or actions.

3. How is IAM Different from Other AWS Services?
- IAM is a global service, meaning it is not tied to any specific AWS region.
- Other AWS services (like EC2, S3, RDS) are region-specific, meaning resources are created and managed within a selected region.

4. What Are the Two Ways to Access an AWS Account?
- Console (GUI) → Web-based graphical interface for managing AWS services.
- CLI (Command Line Interface) → Text-based tool for executing AWS commands via terminal or shell.

5. What are policies and its types?
- They specify what actions are allowed or denied for users, groups, or roles on specific AWS resources. These policies help enforce security and control access across your AWS environment.

Think of policies as rulebooks that tell AWS who can do what.
  
6. What is least privilege access?
7. What are permission boundaries?
8. What are user groups in AWS IAM Service?

9.  Can a single IAM user be added to multiple user groups?
Yes, an IAM user can belong to multiple groups. This allows the user to inherit permissions from all associated groups.

10.  If I assign policies directly to a user and also add them to a group with its own policies, which permissions apply?
The user will receive both sets of permissions

11. What is the difference between an inline policy, a customer-managed policy, and an AWS-managed policy?
- When you attach AWS-managed or customer-managed policies to a user or group, those policies remain even if the user or group is deleted. However, if you create an inline policy for a user, deleting that user will also delete the associated policy.

12. What is IAM Role?