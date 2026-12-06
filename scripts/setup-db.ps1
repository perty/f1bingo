
docker run --name f1bingo-prodcopy -e POSTGRES_PASSWORD=mysecret -e POSTGRES_DB=postgres -e POSTGRES_USER=postgres -p 5535:5432 -d postgres:16

docker cp .\prodcopy2026.dump  f1bingo-prodcopy:/tmp/latest.dump

docker exec f1bingo-prodcopy pg_restore -U postgres -d postgres --no-owner --no-acl --exit-on-error  /tmp/latest.dump