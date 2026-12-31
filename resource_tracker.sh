
#!/bin/bash

# AWS Resource Tracker
# This script displays AWS resource information.

echo "======================================"
echo "       AWS RESOURCE TRACKER"
echo "======================================"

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
