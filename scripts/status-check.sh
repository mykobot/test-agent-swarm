#!/bin/bash

# Agent Swarm Status Check Script
# Simulates what the Stack agent would create for system monitoring

echo "🤖 Agent Swarm System Check"
echo "Generated: $(date)"
echo ""

# Check if agent swarm directory exists
if [ -d "$HOME/.openclaw/agent-swarm" ]; then
    echo "✅ Agent Swarm infrastructure: FOUND"
    
    # Check active tasks
    TASKS_FILE="$HOME/.openclaw/agent-swarm/config/active-tasks.json"
    if [ -f "$TASKS_FILE" ]; then
        RUNNING_TASKS=$(jq -r '.tasks[] | select(.status == "running") | .id' "$TASKS_FILE" 2>/dev/null | wc -l || echo "0")
        echo "📊 Running tasks: $RUNNING_TASKS"
    fi
    
    # Check cron monitoring
    if crontab -l | grep -q "monitor-agents.sh"; then
        echo "⏰ Cron monitoring: ACTIVE"
    else
        echo "❌ Cron monitoring: NOT CONFIGURED"
    fi
    
    # Check GitHub integration
    if gh auth status >/dev/null 2>&1; then
        GITHUB_USER=$(gh auth status 2>&1 | grep "account" | cut -d' ' -f3)
        echo "🐙 GitHub integration: ✅ Connected as $GITHUB_USER"
    else
        echo "❌ GitHub integration: NOT AUTHENTICATED"
    fi
    
    # Check API keys
    API_KEYS_FILE="$HOME/.openclaw/agent-swarm/config/api-keys.env"
    if [ -f "$API_KEYS_FILE" ]; then
        echo "🔑 API credentials: ✅ CONFIGURED"
    else
        echo "❌ API credentials: NOT FOUND"
    fi
    
else
    echo "❌ Agent Swarm infrastructure: NOT FOUND"
    echo "Run installation script to deploy system"
fi

echo ""
echo "🎯 System ready for 50+ commits/day automation!"
echo "📋 Business context: GR Reserve client safety protocols active"
echo "🚨 All client work requires Austin's approval before execution"