FROM apache/airflow:2.9.0


ENV AIRFLOW_HOME=/usr/local/airflow

USER root
## permisos airflow y docker
RUN usermod -u 1025 airflow
RUN groupadd -g 992 docker
RUN usermod -G docker airflow

RUN apt-get update && apt-get install -y \
    python3-pip \
    libcurl4-gnutls-dev \
    librtmp-dev \
    python3-dev \
    libpq-dev \
    default-libmysqlclient-dev \
    default-mysql-client


# Install OpenJDK-11
RUN apt update && \
    apt-get install -y openjdk-17-jdk && \
    apt-get install -y ant && \
    apt-get clean;

# Set JAVA_HOME
ENV JAVA_HOME /usr/lib/jvm/java-17-openjdk-amd64/
RUN export JAVA_HOME

USER airflow

RUN pip install --no-cache-dir install pymssql PyGreSQL argcomplete pycurl apache-airflow-providers-microsoft-mssql mysql-connector-python mysqlclient pandas SQLAlchemy apache-airflow-providers-docker yfinance apache-airflow-providers-ssh minio JayDeBeApi dicttoxml presto-python-client XlsxWriter python-gnupg apache-airflow-providers-http apache-airflow-providers-slack filesplit shortuuid openpyxl trino 'apache-airflow[amazon]'
USER root

COPY ./config/* ${AIRFLOW_HOME}/config/
COPY ./dags ${AIRFLOW_HOME}/dags
COPY ./logs ${AIRFLOW_HOME}/logs


RUN mkdir -p ${AIRFLOW_HOME}/logs ${AIRFLOW_HOME}/plugins
RUN chown -R airflow: ${AIRFLOW_HOME}/{logs,dags,plugins}

RUN chown -R airflow: ${AIRFLOW_HOME}

EXPOSE 8080

USER airflow

WORKDIR ${AIRFLOW_HOME}