#!/bin/bash
set -x -o pipefail

if [ "$(hostname)" != "core-ssh" ]; then ssh root@homeassistant /root/github/HomeAssistant_Automations/update.sh; exit; fi

status="$(git -C /root/github/HomeAssistant_Automations pull | tee /dev/stderr)"
if [ "$status" == "Already up to date." ]; then exit; fi

cp /homeassistant/automations.yaml /homeassistant/backup/automations.yaml-$(date +%Y%m%d%H%M%S)
cp /root/github/HomeAssistant_Automations/automations.yaml /homeassistant/automations.yaml
curl --ssl-no-revoke --cacert /ssl/rootCA.crt -d '{}'\
     -X POST -H "Authorization: Bearer $(cat ~/.homeassistant/haapi.tok)" -H "Content-Type: application/json" \
     https://homeassistant.local:8123/api/services/automation/reload