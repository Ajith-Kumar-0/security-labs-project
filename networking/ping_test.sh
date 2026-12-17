#!/bin/bash
# Networking Lab: Complete Ping & ICMP Practice (Beginner-Friendly)

# Define colors
YELLOW='\033[33m'   # Questions / Instructions
CYAN='\033[36m'     # User input prompts
MAGENTA='\033[35m'  # Explanations / Teaching notes
NC='\033[0m'        # Default (real terminal output)

echo "📘 Networking Lab: Understanding ICMP & Ping (Step-by-Step)"
echo "============================================================"

# Step 0: Teach ICMP First (Before running any command)
echo -e "${MAGENTA}--- Lesson 1: What is ICMP? ---${NC}"
echo -e "${MAGENTA}1. Before using 'ping', you need to know the protocol behind it: ICMP.${NC}"
echo -e "${MAGENTA}2. ICMP stands for Internet Control Message Protocol (Network Layer 3).${NC}"
echo -e "${MAGENTA}3. Unlike websites (which use ports 80/443), ICMP does NOT use port numbers—it talks directly to IP addresses.${NC}"
echo -e "${MAGENTA}4. How it works: Your PC sends an 'Echo Request' (Type 8) -> Target replies with an 'Echo Reply' (Type 0).${NC}"
echo ""

# Teach Ping Basics
echo -e "${MAGENTA}--- Lesson 2: What Does 'ping' Measure? ---${NC}"
echo -e "${MAGENTA}- Connectivity: Is the remote server alive and reachable?${NC}"
echo -e "${MAGENTA}- Latency (time=XX ms): How fast a packet travels to the target and back (round-trip time).${NC}"
echo -e "${MAGENTA}- Packet Loss (%): Did any packets get dropped by weak Wi-Fi, traffic jams, or a firewall?${NC}"
echo -e "${MAGENTA}- TTL (Time To Live): A counter that drops by 1 at every router hop (also helps guess the target's OS!).${NC}"
echo ""

# Step 1: Run ping
while true; do
  echo -e "${YELLOW}Q1: Type the command to ping google.com 2 times.${NC}"
  echo -e "${CYAN}Your answer:${NC}"
  read -p "" ans1

  if [ "$ans1" == "ping -c 2 google.com" ]; then
    echo "✅ Correct! Running your command..."
    echo "------------------------------------"
    ping -c 2 google.com   # Safer execution than running raw $ans1
    echo "------------------------------------"

    # Explain every part of the real output
    echo -e "${MAGENTA}Line-by-Line Output Breakdown:${NC}"
    echo -e "${MAGENTA}- PING google.com (...): DNS translated 'google.com' into its real IP address.${NC}"
    echo -e "${MAGENTA}- 64 bytes from ...: Google sent back a 64-byte ICMP Echo Reply.${NC}"
    echo -e "${MAGENTA}- icmp_seq=1, 2: Packet sequence numbers (helps spot if packets arrive out of order).${NC}"
    echo -e "${MAGENTA}- ttl=XX: Remaining hops before the packet expires.${NC}"
    echo -e "${MAGENTA}- time=XX ms: Round-trip speed (lower ms = faster connection).${NC}"
    echo ""
    break
  else
    echo "❌ Hint: Use '-c 2' to stop after 2 packets, followed by 'google.com'. Try again!"
  fi
done

# Step 2: Average Latency
while true; do
  echo -e "${YELLOW}Q2: Look at the bottom summary line ('rtt min/avg/max'). What is the average latency (avg)?${NC}"
  echo -e "${CYAN}Type the number only (e.g., 24.5):${NC}"
  read -p "" ans2

  if [[ $ans2 =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
    echo "✅ Correct! Average latency is $ans2 ms."
    echo -e "${MAGENTA}Tip: 'avg' is the middle number in 'min/avg/max'—it tells you your overall connection speed.${NC}"
    echo ""
    break
  else
    echo "❌ Hint: Look at the very last line of the ping output (rtt min/avg/max/mdev). Type just the 2nd number!"
  fi
done

# Step 3: Packet Loss
while true; do
  echo -e "${YELLOW}Q3: What was the packet loss percentage?${NC}"
  echo -e "${CYAN}Type the number only (e.g., 0):${NC}"
  read -p "" ans3

  if [[ $ans3 =~ ^[0-9]+$ ]]; then
    echo "✅ Correct! Packet loss was $ans3%."
    echo -e "${MAGENTA}Tip: 0% means every packet returned safely. High packet loss means bad Wi-Fi, congestion, or firewall drops.${NC}"
    echo ""
    break
  else
    echo "❌ Hint: Look at the line showing '2 packets transmitted, 2 received, X% packet loss'. Try again!"
  fi
done

# Step 4: TTL & Security Fingerprinting
while true; do
  echo -e "${YELLOW}Q4: Look at 'ttl=XX' in the reply lines. What TTL number did Google return?${NC}"
  echo -e "${CYAN}Type the number only (e.g., 118 or 56):${NC}"
  read -p "" ans4

  if [[ $ans4 =~ ^[0-9]+$ ]]; then
    echo "✅ Correct! You spotted ttl=$ans4."
    echo -e "${MAGENTA}Security Note (OS Fingerprinting):${NC}"
    echo -e "${MAGENTA}- Linux/Android devices start with TTL = 64.${NC}"
    echo -e "${MAGENTA}- Windows devices start with TTL = 128.${NC}"
    echo -e "${MAGENTA}- Every router along the internet subtracts 1 from TTL, so hackers use this number to guess the target's OS and distance!${NC}"
    echo ""
    break
  else
    echo "❌ Hint: Look right after 'icmp_seq=1' for 'ttl=...' and type that number!"
  fi
done

# Step 5: Real-World Security Catch (Firewalls)
while true; do
  echo -e "${YELLOW}Q5: Security Check — If a website gives 100% packet loss on ping, does that ALWAYS mean the server is offline? (yes/no)${NC}"
  echo -e "${CYAN}Your answer (yes or no):${NC}"
  read -p "" ans5

  if [[ "${ans5,,}" == "no" ]]; then
    echo "✅ Spot on! 'No' is the right answer."
    echo -e "${MAGENTA}Why: Many servers and firewalls intentionally block ICMP Echo Requests (stealth mode) so attackers cannot easily scan them.${NC}"
    echo -e "${MAGENTA}When ping is blocked, security analysts switch to TCP tools like 'curl', 'nc', or 'nmap' to check open ports.${NC}"
    echo ""
    echo "🎉 Lab Complete! You now understand ICMP, Ping, Latency, Packet Loss, TTL Fingerprinting, and Firewall Stealth!"
    break
  else
    echo "❌ Hint: Think about firewalls! Even if a server's website is online, a firewall can silently drop ping packets. Try 'no'!"
  fi
done
