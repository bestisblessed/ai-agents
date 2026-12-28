#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Error: No task provided."
    echo "Usage: ./run.sh \"<task description>\""
    echo ""
    echo "Example:"
    echo "  ./run.sh \"Create a React component called TodoList.jsx\""
    exit 1
fi

if ! curl -s http://localhost:11434/api/tags > /dev/null 2>&1; then
    echo "Error: Ollama server is not running."
    echo "Please start it manually with: ollama serve"
    echo "Then run this script again."
    exit 1
fi

echo "Ollama server is running. Starting agent..."

python agent.py "$@"
