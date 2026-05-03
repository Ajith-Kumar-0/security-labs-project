#!/bin/bash
# Networking Lab: Ping Practice with Beginner-Friendly Colors

# Define colors
YELLOW='\033[33m'   # Questions / Instructions
CYAN='\033[36m'     # User input prompts
MAGENTA='\033[35m'  # Explanations / Teaching notes
NC='\033[0m'        # Default (real output)

echo "📘 Networking Lab: Ping Practice"

# Teach ICMP
echo -e "${MAGENTA}Ping uses ICMP (Internet Control Message Protocol).${NC}"
echo -e "${MAGENTA}It sends Echo Requests and expects Echo Replies to check connectivity.${NC}"

# Teach Latency & Packet Loss
echo -e "${MAGENTA}Each ping line shows 'time=XX ms' (round-trip latency).${NC}"
echo -e "${MAGENTA}At the end, ping shows packet statistics: transmitted, received, and packet loss percentage.${NC}"

# Step 1: Run ping
while true; do
  echo -e "${YELLOW}Q1: Type the command to ping google.com 2 times.${NC}"
  echo -e "${CYAN}Your answer:${NC}"
  read -p "" ans1

  if [ "$ans1" == "ping -c 2 google.com" ]; then
    echo "✅ Correct! Running your command..."
    echo "------------------------------------"
    $ans1   # Real output in default terminal color
    echo "------------------------------------"

    # Explain the output
    echo -e "${MAGENTA}Explanation:${NC}"
    echo -e "${MAGENTA}- Ping sent 64-byte ICMP Echo Requests to google.com.${NC}"
    echo -e "${MAGENTA}- Google replied with Echo Replies, showing latency (time=XX ms).${NC}"
    echo -e "${MAGENTA}- TTL shows how many hops remain before the packet expires.${NC}"
    echo -e "${MAGENTA}- Packet loss shows stability: 0% means perfect connectivity.${NC}"
    echo -e "${MAGENTA}- Average latency (avg) is the key measure of network speed.${NC}"
    break
  else
    echo "❌ Hint: Use -c 2 and google.com as the target. Try again!"
  fi
done

# Step 2: Latency
while true; do
  echo -e "${YELLOW}Q2: What is the average latency (look for 'avg' in the summary)?${NC}"
  echo -e "${CYAN}Type the number only (e.g., 114.465):${NC}"
  read -p "" ans2

  if [[ $ans2 =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
    echo "✅ Correct! You found the average latency: $ans2 ms."
    break
  else
    echo "❌ Hint: Look at the last line of ping output (rtt min/avg/max). Try again!"
  fi
done

# Step 3: Packet Loss
while true; do
  echo -e "${YELLOW}Q3: What was the packet loss percentage?${NC}"
  echo -e "${CYAN}Type the number only (e.g., 0):${NC}"
  read -p "" ans3

  if [[ $ans3 =~ ^[0-9]+$ ]]; then
    echo "✅ Correct! Packet loss was $ans3%."
    echo -e "${MAGENTA}Reflection: Packet loss shows network stability. 0% means perfect connectivity.${NC}"
    echo "🎉 Lab complete — you now understand ICMP, latency, and packet loss."
    break
  else
    echo "❌ Hint: Look at the summary line (transmitted/received/packet loss). Try again!"
  fi
done

