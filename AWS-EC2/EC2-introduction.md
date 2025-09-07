# Elastic Compute Cloud (EC2)

- Before EC2 - AWS Cloud
  - Rent | Buy Physical Server
  - Install necessary softwares
  - Capacity to handle more traffic effectively (should be scalable) so we need a high specification of server
  - Storage of website content and files (Hard Disk on local machine)
  - Manage technical issues
    - May be crashed due to system failure
    - May be hosting issue or hosting environment issue
    - May be Denial of Service attack

## How to make a cloud server or EC2 instance?

- Search for EC2 → Launch Instance

  1. Name & Tag
  2. Choose AMI → [Quick Start AMIs] or [Browse More AMIs] → (Optional: Create Your Own AMI Later)
  3. Instance Types - Choose the appropriate **Instance Type** based on your workload. Click **Compare Instance Types**

  - **vCPUs** (e.g., 1 vCPU)
  - **Architecture**
  - **RAM** (e.g., 1 GB)
  - **Storage options**
  - **Network performance**

  - Reference: https://aws.amazon.com/ec2/instance-types/
  - Categories include:
    - **General Purpose**
    - **Compute Optimized**
    - **Memory Optimized**
    - **Storage Optimized**
    - **Accelerated Computing**

  4. Key Pair

  - To securely connect your local machine to the EC2 instance over the internet, AWS uses a **lock-and-key mechanism**.
  - Provide a **Key Pair Name**
  - Choose an **Encryption Algorithm**
  - Select the **Private Key File Format**:
    - `.pem` (recommended for Windows)
    - `.ppk` (used with PuTTY)

  5. Network Settings

  - Enable **RDP (Remote Desktop Protocol)** traffic to allow remote access.
  - This is essential for connecting to Windows-based instances from your local machine.

  6. Storage Settings

  - upto 30GB Free-Tier

  7. Advanced Details (will see later)

- What is 2/2 status check in EC2 instance?
  - 2/2 system process check - means it has passed instance check(OS level ) and and system check(Hardware Level)

## How to connect your machine to cloud server which is actually created using EC2 instance in the AWS Cloud?

- EC2 Instance Public IP Address
- EC2 Username
- EC2 Password (key pair)
- You can easily connect to a cloud server from a Windows machine using built-in remote desktop software. For Linux-based servers, use PuTTY along with PuTTYgen to convert your `.pem` key to `.ppk` format, enabling secure SSH access.

🛠️ Service 💬 What It Does 🧩 Best For
Amazon EC2 Rent virtual computers (servers) Full control over setup, like installing your own OS and software
AWS Lambda Run code without managing servers Quick tasks, automation, or backend logic (serverless computing)
Amazon ECS / EKS Manage containers (small, portable app units) Apps built with Docker or Kubernetes
AWS Elastic Beanstalk Automatically deploy and manage web apps Developers who want to focus on code, not infrastructure
