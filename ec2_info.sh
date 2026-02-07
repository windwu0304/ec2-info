#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: sh ./ec2_info.sh <instance-id>"
  exit 1
fi

INSTANCE_ID="$1"

read INSTANCE_TYPE STATE LAUNCH_TIME VPC_ID SUBNET_ID PRIVATE_IP PUBLIC_IP <<< $(
  aws ec2 describe-instances \
    --instance-ids "$INSTANCE_ID" \
    --query "Reservations[0].Instances[0].[InstanceType,State.Name,LaunchTime,VpcId,SubnetId,PrivateIpAddress,PublicIpAddress]" \
    --output text
)

echo "=== EC2 Information ==="
echo "Instance ID   : $INSTANCE_ID"
echo "Instance Type : $INSTANCE_TYPE"
echo "State         : $STATE"
echo "Launch Time   : $LAUNCH_TIME"
echo "VPC ID        : $VPC_ID"
echo "Subnet ID     : $SUBNET_ID"
echo "Private IP    : $PRIVATE_IP"
echo "Public IP     : $PUBLIC_IP"
