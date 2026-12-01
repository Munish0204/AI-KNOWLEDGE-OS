
#!/bin/bash

set -e

AWS_REGION="ap-south-1"
NAMESPACE="AIKnowledgeOS/Memory"

# Read total and available memory in KB
MEMORY_DATA=$(awk '
/MemTotal/ { total=$2 }
/MemAvailable/ { available=$2 }
END {
    if (total > 0) {
        printf "%.2f", ((total - available) / total) * 100
    }
}' /proc/meminfo)

# Publish memory utilization to CloudWatch
aws cloudwatch put-metric-data \
    --region "$AWS_REGION" \
    --namespace "$NAMESPACE" \
    --metric-name MemoryUtilization \
    --dimensions Environment=AI-KNOWLEDGE-OS \
    --value "$MEMORY_DATA" \
    --unit Percent
