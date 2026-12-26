#!/bin/bash
set -x

# Update command:
# ssh root@homeassistant /root/github/HomeAssistant_Automations/update.sh

git -C /root/github/HomeAssistant_Automations pull
cp /homeassistant/automations.yaml /homeassistant/backup/automations.yaml-$(date +%Y%m%d%H%M%S)
cp /root/github/HomeAssistant_Automations/automations.yaml /homeassistant/automations.yaml
curl --ssl-no-revoke --cacert /ssl/rootCA.crt -X POST -H "Authorization: Bearer $(cat ~/.homeassistant/haapi.tok)" -H "Content-Type: application/json" -d '{}' https://homeassistant.local:8123/api/services/automation/reload