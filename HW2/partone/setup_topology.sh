#!/bin/bash

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

ip link add br1 type bridge
ip link add br2 type bridge
ip link set br1 up
ip link set br2 up

ip netns add node1
ip netns add node2
ip netns add node3
ip netns add node4
ip netns add router

ip link add veth-n1 type veth peer name veth-n1-br
ip link add veth-n2 type veth peer name veth-n2-br
ip link add veth-n3 type veth peer name veth-n3-br
ip link add veth-n4 type veth peer name veth-n4-br

ip link add veth-r1 type veth peer name veth-r1-br
ip link add veth-r2 type veth peer name veth-r2-br

ip link set veth-n1 netns node1
ip link set veth-n2 netns node2
ip link set veth-n3 netns node3
ip link set veth-n4 netns node4

ip link set veth-r1 netns router
ip link set veth-r2 netns router

ip link set veth-n1-br master br1
ip link set veth-n2-br master br1
ip link set veth-r1-br master br1

ip link set veth-n3-br master br2
ip link set veth-n4-br master br2
ip link set veth-r2-br master br2

ip link set veth-n1-br up
ip link set veth-n2-br up
ip link set veth-r1-br up
ip link set veth-n3-br up
ip link set veth-n4-br up
ip link set veth-r2-br up

ip netns exec node1 ip addr add 172.0.0.2/24 dev veth-n1
ip netns exec node1 ip link set veth-n1 up
ip netns exec node1 ip link set lo up

ip netns exec node2 ip addr add 172.0.0.3/24 dev veth-n2
ip netns exec node2 ip link set veth-n2 up
ip netns exec node2 ip link set lo up

ip netns exec router ip addr add 172.0.0.1/24 dev veth-r1
ip netns exec router ip link set veth-r1 up

ip netns exec node3 ip addr add 10.10.0.2/24 dev veth-n3
ip netns exec node3 ip link set veth-n3 up
ip netns exec node3 ip link set lo up

ip netns exec node4 ip addr add 10.10.0.3/24 dev veth-n4
ip netns exec node4 ip link set veth-n4 up
ip netns exec node4 ip link set lo up

ip netns exec router ip addr add 10.10.0.1/24 dev veth-r2
ip netns exec router ip link set veth-r2 up
ip netns exec router ip link set lo up

ip netns exec router sysctl -w net.ipv4.ip_forward=1

ip netns exec node1 ip route add default via 172.0.0.1
ip netns exec node2 ip route add default via 172.0.0.1
ip netns exec node3 ip route add default via 10.10.0.1
ip netns exec node4 ip route add default via 10.10.0.1
