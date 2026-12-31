

# AWS Resource Tracker Using Bash & AWS CLI

A Linux Bash scripting project that automates AWS resource inventory collection using the AWS Command Line Interface (AWS CLI).

The script collects information about AWS S3 buckets, EC2 instances, IAM users, and Lambda functions and displays the results in the terminal.

## Project Overview

Cloud infrastructure engineers regularly need to monitor and inspect resources deployed in AWS accounts.

This project simplifies that process by combining multiple AWS CLI commands into a single Bash automation script.

Instead of executing individual commands manually, users can run one script to retrieve information about multiple AWS services.

## Objectives

- Automate AWS resource inventory collection.
- Practice Linux Bash scripting.
- Work with AWS CLI commands.
- Understand AWS authentication and IAM permissions.
- Collect information from multiple AWS services.
- Simplify repetitive infrastructure inspection tasks.

## Architecture

```text
             Ubuntu Linux
                  |
                  |
          Bash Automation
          resource_tracker.sh
                  |
                  |
               AWS CLI
                  |
                  |
          AWS Authentication
                  |
                  |
             AWS Account
                  |
       +----------+----------+
       |          |          |
      S3         EC2        IAM
                             
                  |
                Lambda
                  |
                  |
         Resource Information
                  |
                  |
          Terminal Output
```

## Technologies Used

| Technology | Purpose |
|---|---|
| Ubuntu Linux | Operating system |
| Bash | Automation scripting |
| AWS CLI v2 | AWS resource management |
| Amazon S3 | Bucket inventory |
| Amazon EC2 | Instance inventory |
| AWS IAM | User inventory |
| AWS Lambda | Function inventory |
| Git | Version control |
| GitHub | Project hosting |

## AWS Services and Commands

| AWS Service | AWS CLI Command |
|---|---|
| Amazon S3 | `aws s3 ls` |
| Amazon EC2 | `aws ec2 describe-instances` |
| AWS IAM | `aws iam list-users` |
| AWS Lambda | `aws lambda list-functions` |

## Prerequisites

- Ubuntu Linux or an Ubuntu EC2 instance.
- AWS CLI version 2.
- Valid AWS credentials or an attached IAM role.
- Required AWS IAM read permissions.
- Internet connectivity.

## Installation and Configuration

### 1. Update Ubuntu packages

```bash
sudo apt update
```

### 2. Install required packages

```bash
sudo apt install curl unzip -y
```

### 3. Download AWS CLI v2

```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
```

### 4. Extract the installer

```bash
unzip awscliv2.zip
```

### 5. Install AWS CLI

```bash
sudo ./aws/install
```

### 6. Verify installation

```bash
aws --version
```

### 7. Verify AWS authentication

```bash
aws sts get-caller-identity
```

Use an attached IAM role on EC2 where possible, instead of storing long-lived access keys.

## Project Setup

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/aws-resource-tracker.git
```

Navigate into the project:

```bash
cd aws-resource-tracker
```

Give execution permission:

```bash
chmod +x resource_tracker.sh
```

Execute the script:

```bash
./resource_tracker.sh
```

## Script Functionality

The script performs the following operations:

1. Checks whether AWS CLI is installed.
2. Validates AWS authentication.
3. Lists available S3 buckets.
4. Retrieves EC2 instance information.
5. Lists IAM users.
6. Retrieves Lambda function information.
7. Displays execution status.

## AWS IAM Permissions

The executing IAM identity requires these permissions:

```text
sts:GetCallerIdentity
s3:ListAllMyBuckets
ec2:DescribeInstances
iam:ListUsers
lambda:ListFunctions
```

Use least-privilege permissions and avoid using the AWS root account.

## Generate Resource Reports

Create a reports directory:

```bash
mkdir -p reports
```

Execute the script and save its output:

```bash
./resource_tracker.sh 2>&1 | tee "reports/report-$(date +%Y%m%d-%H%M%S).txt"
```

The generated report contains the output from the script execution.

## Important Notes

- EC2 and Lambda inventory is region-specific.
- S3 bucket listing and IAM user listing are account-level operations.
- Some resources may not be visible without appropriate IAM permissions.
- Never hardcode AWS credentials in the script.
- Never commit private keys or AWS secret keys to GitHub.
- Generated reports may contain infrastructure information; review them before publishing.

## Future Enhancements

- CSV and JSON report generation.
- EC2 instance state summaries.
- EBS volume inventory.
- RDS resource inventory.
- Multi-region resource collection.
- CloudWatch monitoring integration.
- Scheduled execution using Linux cron.
- Automated resource reporting.

## Learning Outcomes

This project provides practical experience with:

- Linux administration.
- Bash scripting.
- AWS CLI installation and configuration.
- AWS resource inventory.
- IAM permissions and authentication.
- Cloud infrastructure automation.
- Git and GitHub workflows.



