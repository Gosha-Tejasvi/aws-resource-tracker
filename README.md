

# AWS Resource Tracker

A Bash scripting project to monitor and retrieve AWS resource information using AWS CLI on Ubuntu Linux.

## About the Project

AWS Resource Tracker is a simple automation project developed using Bash scripting and AWS CLI.

It collects information about different AWS resources through a single shell script instead of running individual AWS commands manually.

## AWS Services Covered

- Amazon S3 – List S3 buckets.
- Amazon EC2 – Retrieve EC2 instance details.
- AWS IAM – List IAM users.
- AWS Lambda – List Lambda functions.

## Technologies Used

- Ubuntu Linux
- Bash Scripting
- AWS CLI
- Amazon Web Services
- Git and GitHub

## Project Structure

```text
aws-resource-tracker/
│
├── README.md
└── resource_tracker.sh
```

## Installation

### Step 1: Update Ubuntu

```bash
sudo apt update
```

### Step 2: Install required packages

```bash
sudo apt install curl unzip -y
```

### Step 3: Download AWS CLI

```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
```

### Step 4: Extract the downloaded file

```bash
unzip awscliv2.zip
```

### Step 5: Install AWS CLI

```bash
sudo ./aws/install
```

### Step 6: Verify AWS CLI installation

```bash
aws --version
```

## AWS Configuration

Configure AWS CLI:

```bash
aws configure
```

Verify AWS authentication:

```bash
aws sts get-caller-identity
```

## AWS CLI Commands Used

### 1. List S3 Buckets

```bash
aws s3 ls
```

### 2. List EC2 Instances

```bash
aws ec2 describe-instances
```

### 3. List IAM Users

```bash
aws iam list-users
```

### 4. List Lambda Functions

```bash
aws lambda list-functions
```

## Running the Project

Give execution permission:

```bash
chmod +x resource_tracker.sh
```

Execute the script:

```bash
./resource_tracker.sh
```

## Sample Output

```text
======================================
       AWS RESOURCE TRACKER
======================================

Checking AWS authentication...

========== S3 BUCKETS ==========
2026-12-20 10:30:00 example-bucket

========== EC2 INSTANCES ==========
InstanceId       InstanceType    State
i-xxxxxxxx       t2.micro        running

========== IAM USERS ==========
UserName
admin-user

========== LAMBDA FUNCTIONS ==========
FunctionName
example-function

======================================
 RESOURCE TRACKING COMPLETED
======================================
```

*Sample output is illustrative.*

## Learning Outcomes

- Understanding Linux commands.
- Writing and executing Bash scripts.
- Installing and configuring AWS CLI.
- Working with AWS services.
- Automating repetitive cloud operations.
- Understanding AWS resource management.

## Future Improvements

- Generate CSV reports.
- Add EC2 instance status monitoring.
- Add EBS volume information.
- Add RDS database inventory.
- Automate execution using cron jobs.
- Support multiple AWS regions.

## Author

Cloud and Infrastructure Engineering Enthusiast

