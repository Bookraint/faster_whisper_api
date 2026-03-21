# 查找服务器有的模型
curl -X GET "http://localhost:8000/v1/models"


# 请求

# 1. 整段文字
export SPEACHES_BASE_URL="http://localhost:8000"
export TRANSCRIPTION_MODEL_ID="Systran/faster-whisper-large-v3"

curl -s "$SPEACHES_BASE_URL/v1/audio/transcriptions" -F "file=@ham.mp4" -F "model=$TRANSCRIPTION_MODEL_ID"



# 2. 带时间戳的分段
export SPEACHES_BASE_URL="https://bands-horse-naturally-trio.trycloudflare.com"
export TRANSCRIPTION_MODEL_ID="Systran/faster-whisper-large-v3"

curl -s "$SPEACHES_BASE_URL/v1/audio/transcriptions" \
  -F "file=@wstp.mp4" \
  -F "model=$TRANSCRIPTION_MODEL_ID" \
  -F "response_format=verbose_json" \
  -F "timestamp_granularities[]=segment" \
  -F "without_timestamps=false"