# 托管设备节点镜像（jx-shupan-node）
#
# 镜像内只装 `disk`（jianxing-shupan CLI）：网关以
#   docker run --name jx-node-<id> -v <host_root>/<lease_id>:/data \
#     <image> daemon --data-dir /data --port 6888 --label <label> --indexer-url <url>
# 启动一个「用户购买的设备节点」，节点数据目录即挂载卷。
#
# 构建：
#   docker build -t jx-shupan-node:0.1.0 .

# ---------- builder ----------
FROM rust:1.100.1-bookworm AS builder

RUN apt-get update \
    && apt-get install -y --no-install-recommends pkg-config libssl-dev ca-certificates git 

RUN git clone https://gitee.com/jinisu/jianxing-gateway
RUN mv jianxing-gateway /build

WORKDIR /build

RUN cargo build --release -p jxs-api
RUN cargo build --release -p jxs-bridge
RUN cargo build --release -p jxs-relay
RUN cargo build --release -p jxs-worker
RUN cargo build --release -p jxs-kms