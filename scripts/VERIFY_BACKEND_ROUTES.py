#!/usr/bin/env python3
"""
Quick script to verify backend routes are loaded
Run this to check if /api/fields endpoint exists
"""

import requests
import sys

def check_backend():
    base_url = "http://localhost:8000"
    
    print("=" * 50)
    print("Checking Backend Routes")
    print("=" * 50)
    print()
    
    # Check 1: Health endpoint
    try:
        response = requests.get(f"{base_url}/health", timeout=2)
        if response.status_code == 200:
            print("✅ Backend is running")
        else:
            print(f"❌ Backend returned status {response.status_code}")
            return False
    except requests.exceptions.ConnectionError:
        print("❌ Backend is NOT running!")
        print("   Start it with: cd backend && python main.py")
        return False
    except Exception as e:
        print(f"❌ Error connecting to backend: {e}")
        return False
    
    # Check 2: Test fields endpoint
    try:
        response = requests.get(f"{base_url}/api/test/fields", timeout=2)
        if response.status_code == 200:
            print("✅ Fields router is loaded!")
            print(f"   Response: {response.json()}")
            return True
        else:
            print(f"❌ Fields endpoint returned status {response.status_code}")
            print("   Backend needs restart!")
            return False
    except requests.exceptions.ConnectionError:
        print("❌ Cannot connect to fields endpoint")
        return False
    except Exception as e:
        print(f"❌ Error: {e}")
        return False

if __name__ == "__main__":
    success = check_backend()
    sys.exit(0 if success else 1)

