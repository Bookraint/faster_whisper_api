# export HF_HUB_CACHE=/workspace/speaches/models/faster-whisper-large-v3
export UVICORN_PORT=8000
uvicorn --factory --host 0.0.0.0 --port 8000 speaches.main:create_app