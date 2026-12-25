FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && \
    apt-get install -y --no-install-recommends apache2 && \
    rm -rf /var/lib/apt/lists/*
ENV TOMCAT_VERSION=9.0.125
ENV department=devops
COPY --chmod=644 index.html /var/www/html/index.html

WORKDIR /opt/
ADD https://dlcdn.apache.org/tomcat/tomcat-9/v${TOMCAT_VERSION}/bin/apache-tomcat-${TOMCAT_VERSION}/.tar.gz /opt/
RUN tar -xzf apache-tomcat-${TOMCAT_VERSION}.tar.gz && \
    rm apache-tomcat-${TOMCAT_VERSION}.tar.gz

EXPOSE 80
VOLUME [ "/var/www/html/" ]

CMD [ "apache2ctl", "-D", "FOREGROUND" ]
ENTRYPOINT [ "apache2ctl", "-D", "FOREGROUND" ]
