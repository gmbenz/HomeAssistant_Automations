#!/bin/bash
set -x

git -C /root/github/HomeAssistant_Automations pull
curl --ssl-no-revoke --cacert /ssl/rootCA.crt -X POST -H "Authorization: Bearer $(cat ~/.homeassistant/haapi.tok)" -H "Content-Type: application/json" -d '{}' https://homeassistant.local:8123/api/services/automation/reload