#!/bin/bash
set -e

echo "=== Voice Recommendation System Startup ==="

# Clean up any stale HuggingFace download locks that might hang container startup
echo "Checking for stale HuggingFace lock files..."
CACHE_DIR="/root/.cache/huggingface"
if [ -d "$CACHE_DIR" ]; then
    find "$CACHE_DIR" -type f -name "*.lock" -delete 2>/dev/null || true
    echo "✓ HuggingFace stale lock files cleared"
fi

# Clean up any Whisper locks
WHISPER_CACHE="/root/.cache/whisper"
if [ -d "$WHISPER_CACHE" ]; then
    find "$WHISPER_CACHE" -type f -name "*.lock" -delete 2>/dev/null || true
    echo "✓ Whisper stale lock files cleared"
fi
MODELS_DIR="$CACHE_DIR/hub/models--ai4bharat--Cadence/snapshots/defe16c64db71b6b4a43f0125d436b57aa806670"
MODULES_DIR="$CACHE_DIR/modules/transformers_modules/ai4bharat/Cadence/defe16c64db71b6b4a43f0125d436b57aa806670"

# Create directories
mkdir -p "$MODELS_DIR"
mkdir -p "$MODULES_DIR"

# Copy fixed punctuation model file if it exists
if [ -f "/app/backend/punctuation_model_fix_/modeling_gemma3_punctuation.py" ]; then
    echo "Copying fixed punctuation model configuration..."
    cp /app/backend/punctuation_model_fix_/modeling_gemma3_punctuation.py "$MODELS_DIR/" 2>/dev/null || true
    cp /app/backend/punctuation_model_fix_/modeling_gemma3_punctuation.py "$MODULES_DIR/" 2>/dev/null || true
    echo "✓ Punctuation model fix applied"
else
    echo "⚠ Punctuation model fix file not found (will be applied if model downloads)"
fi

# Ensure backend directories exist
mkdir -p /app/backend/uploads /app/backend/logs


echo "✓ Backend directories ready"

echo "=== Starting Supervisor ==="
exec /usr/bin/supervisord -c /etc/supervisor/conf.d/supervisord.conf

