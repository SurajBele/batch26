FROM ubuntu:24.04

# Install required packages
RUN apt-get update && \
    apt-get install -y openjdk-21-jdk curl && \
    rm -rf /var/lib/apt/lists/*

# Set Tomcat version
ENV TOMCAT_VERSION=9.0.125
ENV TOMCAT_HOME=/opt/tomcat

# Download and extract Tomcat
RUN curl -fsSL https://dlcdn.apache.org/tomcat/tomcat-9/v${TOMCAT_VERSION}/bin/apache-tomcat-${TOMCAT_VERSION}.tar.gz \
    | tar -xz -C /opt && \
    mv /opt/apache-tomcat-${TOMCAT_VERSION} ${TOMCAT_HOME}

# Set environment variable (your practice variable)
ENV department=dev

# Expose Tomcat port
EXPOSE 8080

# Set working directory
WORKDIR ${TOMCAT_HOME}/bin

# Start Tomcat
CMD ["./catalina.sh", "run"]
