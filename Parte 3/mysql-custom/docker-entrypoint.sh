#!/bin/bash
set -e

DATADIR="/var/lib/mysql"
SOCKET="/var/run/mysqld/mysqld.sock"

mkdir -p /var/run/mysqld
chown -R mysql:mysql /var/run/mysqld $DATADIR || true
chmod 777 /var/run/mysqld || true

if [ ! -d "$DATADIR/mysql" ]; then
  echo "=> Inicializando banco de dados MySQL..."
  mysqld --initialize-insecure --user=mysql --datadir="$DATADIR"
fi

mysqld_safe --skip-networking --socket=$SOCKET &
pid="$!"

until mysql --socket=$SOCKET -e "SELECT 1" &>/dev/null; do
  sleep 0.5
done

mysql --socket=$SOCKET <<-EOSQL
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
FLUSH PRIVILEGES;
EOSQL

kill "$pid" || true
exec mysqld_safe --datadir="$DATADIR"
