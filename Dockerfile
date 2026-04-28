FROM nvidia/cuda:12.6.0-runtime-ubuntu22.04

RUN apt-get update && apt-get install -y \
    python3\
    python3-pip \
    python3-dev \
    build-essential \
    libopenblas-dev \
    libomp-dev \
    curl \
    tmux \
    supervisor \
    figlet \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN pip install notebook ipykernel 

RUN pip install torch==2.10.0 --index-url https://download.pytorch.org/whl/cu126

COPY requirements.txt .

COPY  brain_tokeniser ./brain_tokeniser

COPY weights/rubin-2b/ /app/rubin-2b/weights/

RUN pip install -r requirements.txt --no-cache-dir --timeout 300

COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

EXPOSE 8888 

ENTRYPOINT ["bash", "/entrypoint.sh"]

CMD [ "/usr/bin/supervisord" ]