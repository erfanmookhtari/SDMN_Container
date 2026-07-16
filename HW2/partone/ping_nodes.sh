#!/bin/bash

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <source_node> <destination_node>"
  exit 1
  fi

SRC_NODE=$1
DST_NODE=$2

declare -A IP_MAP
IP_MAP[node1]="172.0.0.2"
IP_MAP[node2]="172.0.0.3"
IP_MAP[router]="172.0.0.1"
IP_MAP[node3]="10.10.0.2"
IP_MAP[node4]="10.10.0.3"

DST_IP=${IP_MAP[$DST_NODE]}

if [ -z "$DST_IP" ]; then
  if [ "$DST_NODE" == "router" ]; then
    if [[ "$SRC_NODE" == *"node3"* || "$SRC_NODE" == *"node4"* ]]; then
      DST_IP="10.10.0.1"
    else
      DST_IP="172.0.0.1"
    fi
  else
    echo "Unknown destination node: $DST_NODE"
    exit 1
  fi
fi

ip netns exec "$SRC_NODE" ping -c 4 "$DST_IP"
