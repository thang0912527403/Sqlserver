#!/bin/bash
# Start SQL Server in the background
/opt/mssql/bin/sqlservr &

echo "⏳ Waiting for SQL Server to start..."
sleep 20s

echo "🚀 Running init-db.sql..."
/opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P $SA_PASSWORD -i /usr/src/app/init-db.sql

echo "✅ Database created successfully!"
wait
