FROM nginx:1.29.4

RUN apt update && \
    apt install -y git && \
    apt clean && \
    rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/josejuansanchez/2048.git /tmp/2048 &&\
    cp -r /tmp/2048/* /usr/share/nginx/html/ && \
    rm -rf /tmp/2048