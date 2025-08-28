# Dockerfile.tm
FROM wso2/wso2am-tm:4.5.0

# Define arguments
ARG USER=wso2carbon
ARG USER_HOME=/home/${USER}
ARG WSO2_SERVER_NAME=wso2am-tm
ARG WSO2_SERVER_VERSION=4.5.0
ARG WSO2_SERVER=${WSO2_SERVER_NAME}-${WSO2_SERVER_VERSION}
ARG WSO2_SERVER_HOME=${USER_HOME}/${WSO2_SERVER}


# Switch to root to perform file operations
USER root

# Download and add PostgreSQL JDBC driver with ownership
ADD --chown=${USER}:${USER} https://jdbc.postgresql.org/download/postgresql-42.7.3.jar ${WSO2_SERVER_HOME}/repository/components/lib/

# Optional: Remove MySQL driver if it exists (cleaner image)
RUN rm -f ${WSO2_SERVER_HOME}/repository/components/lib/mysql-connector-java*.jar

# Switch back to non-root user
USER ${USER}
