
#!/bin/bash

# AWS Resource Tracker
# Collect AWS resource information using AWS CLI.

echo "======================================"
echo "       AWS RESOURCE TRACKER"
echo "======================================"

# Verify AWS CLI installation
if ! command -v aws >/dev/null 2>&1; then
    echo "AWS CLI is not installed."
    exit 1
fi

# Verify AWS authentication
echo ""
echo "Checking AWS authentication..."

if ! aws sts get-caller-identity --output table; then
    echo "AWS authentication failed."
    exit 1
fi

# List S3 buckets
echo ""
echo "========== S3 BUCKETS =========="
aws s3 ls

# List EC2 instances
echo ""
echo "========== EC2 INSTANCES =========="
aws ec2 describe-instances --output table

# List IAM users
echo ""
echo "========== IAM USERS =========="
aws iam list-users --output table

# List Lambda functions
echo ""
echo "========== LAMBDA FUNCTIONS =========="
aws lambda list-functions --output table

echo ""
echo "======================================"
echo " RESOURCE TRACKING COMPLETED"
echo "======================================"
