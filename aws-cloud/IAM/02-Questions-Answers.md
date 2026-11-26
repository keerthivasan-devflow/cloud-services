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

9. Can a single IAM user be added to multiple user groups?
   Yes, an IAM user can belong to multiple groups. This allows the user to inherit permissions from all associated groups.

10. If I assign policies directly to a user and also add them to a group with its own policies, which permissions apply?
    The user will receive both sets of permissions

11. What is the difference between an inline policy, a customer-managed policy, and an AWS-managed policy?

- When you attach AWS-managed or customer-managed policies to a user or group, those policies remain even if the user or group is deleted. However, if you create an inline policy for a user, deleting that user will also delete the associated policy.

12. What is IAM Role?
