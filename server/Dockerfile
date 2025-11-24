# server/Dockerfile
FROM python:3.12-slim

# 1) Cài tool build + libgpiod
RUN apt-get update && apt-get install -y \
    build-essential \
    pkg-config \
    libgpiod-dev \
    && rm -rf /var/lib/apt/lists/*

# 2) Copy code C + makefile đúng cấu trúc
WORKDIR /app/capp

COPY makefile .
COPY src/ src/
COPY hal/src/ hal/src/
COPY osal/src/ osal/src/
COPY include/ include/
COPY hal/include/ hal/include/
COPY osal/include/ osal/include/

# 3) Build osal_demo bằng makefile
RUN make    # output = osal_demo

# 4) Copy Python server
WORKDIR /app
COPY server.py .
COPY gpio_demo_pb2.py .
COPY gpio_demo_pb2_grpc.py .
COPY requirements.txt .
RUN pip install -r requirements.txt

# 5) Expose gRPC port
EXPOSE 50051

# 6) Chạy Python server (osal_demo sẽ được gọi từ server.py)
# CMD ["python", "server.py"]

# Copy script start.sh vào image
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

# Dùng script làm entrypoint
CMD ["/app/start.sh"]
