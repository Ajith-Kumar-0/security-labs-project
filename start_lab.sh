#!/bin/bash
# Security Labs Project - Interactive Terminal Lab

clear
echo "======================================="
echo "   🚀 Welcome to Security Labs Project "
echo "======================================="
echo "Choose a module to begin:"
echo "1) Networking Basics"
echo "2) Linux Basics"
echo "3) Security Labs"
echo "4) Exit"
echo "---------------------------------------"

read -p "Enter your choice [1-4]: " choice

case $choice in
  1)
    echo "👉 Starting Networking Lab..."
    bash networking/ping_test.sh
    ;;
  2)
    echo "👉 Starting Linux Lab..."
    bash linux/permissions_demo.sh
    ;;
  3)
    echo "👉 Starting Security Lab..."
    bash security/nmap_scan.sh
    ;;
  4)
    echo "👋 Exiting. See you next time!"
    exit 0
    ;;
  *)
    echo "❌ Invalid choice. Please run again."
    ;;
esac
