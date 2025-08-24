FROM ubuntu:24.04
LABEL maintainer="DZDStudio<dzd@dzdstudio.cn>"

# 配置环境以及工作目录
ENV RUN_PATH=/app
WORKDIR $RUN_PATH

# 安装 Deno
RUN apt-get update && \
    apt-get install -y curl unzip && \
    curl -fsSL https://deno.land/x/install/install.sh | sh && \
    echo 'export PATH="$PATH:/root/.deno/bin"' >> /etc/environment

# 设置环境变量并运行应用
CMD ["/bin/bash", "-c", "source /etc/environment && deno task run"]