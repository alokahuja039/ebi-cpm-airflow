#!/usr/bin/env bash

set -Eeuxo pipefail

airflow db init
sleep 5

airflow users create -r Admin -u ${ADMIN_USER} -f Baselake -l ${ENVIRONMENT} -p ${ADMIN_PASS} -e ${ADMIN_EMAIL}
sleep 5


airflow webserver