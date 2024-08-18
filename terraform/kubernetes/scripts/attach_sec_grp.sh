#!/bin/bash

# Replace with your node pool ID and security group ID
NODE_POOL_ID="your-node-pool-id"
SECURITY_GROUP_ID="your-security-group-id"

# Install Scaleway CLI if not already installed
# curl -sL https://github.com/scaleway/scaleway-cli/releases/download/v2.3.0/scaleway-cli_2.3.0_linux_amd64.tar.gz | tar xz -C /usr/local/bin/

# Get instance IDs of the nodes in the pool
INSTANCE_IDS=$(scw k8s node list $NODE_POOL_ID --output json | jq -r '.[] | .instance_id')

# Attach the security group to each instance
for INSTANCE_ID in $INSTANCE_IDS; do
  scw instance server update $INSTANCE_ID security_group.id=$SECURITY_GROUP_ID
done