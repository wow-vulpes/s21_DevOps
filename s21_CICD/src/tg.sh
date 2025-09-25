#!/bin/bash

TELEGRAM_BOT_TOKEN="8385247589:AAEzByzuxfsbYQjQog5BKgKewRemzerv-GQ"
TELEGRAM_USER_ID="-1003007752995"

TIME="5"

URL="https://api.telegram.org/bot$TELEGRAM_BOT_TOKEN/sendMessage"
TEXT="CI/CD Pipeline Notification%0A%0ACI status: $1%0ACD status: $2%0A%0AProject:+$CI_PROJECT_NAME%0AURL:+$CI_PROJECT_URL/pipelines/$CI_PIPELINE_ID/%0ABranch:+$CI_COMMIT_REF_SLUG."

curl -s --max-time $TIME -d "chat_id=$TELEGRAM_USER_ID&disable_web_page_preview=1&text=$TEXT" $URL > /dev/null