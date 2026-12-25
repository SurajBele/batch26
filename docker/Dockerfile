FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && \
    apt-get install -y --no-install-recommends apache2 && \
    rm -rf /var/lib/apt/lists/*

COPY index.html /var/www/html/index.html

WORKDIR /opt/
ADD https://dlcdn.apache.org/tomcat/tomcat-9/v9.0.125/bin/apache-tomcat-9.0.125.tar.gz /opt/
RUN tar -xzf apache-tomcat-9.0.125.tar.gz && \
    rm apache-tomcat-9.0.125.tar.gz

EXPOSE 80
VOLUME [ "/var/www/html/" ]

CMD [ "apache2ctl", "-D", "FOREGROUND" ]
ENTRYPOINT [ "apache2ctl", "-D", "FOREGROUND" ]
