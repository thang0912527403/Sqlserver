FROM mcr.microsoft.com/mssql/server:2022-latest

ENV ACCEPT_EULA=Y
ENV SA_PASSWORD=YourStrong!Passw0rd

WORKDIR /usr/src/app

# Copy SQL script and entrypoint
COPY init-db.sql .
COPY entrypoint.sh .

# Cấp quyền thực thi cho script
RUN chmod +x ./entrypoint.sh

# Expose cổng SQL Server
EXPOSE 1433

# Chạy entrypoint để khởi tạo DB
CMD ["./entrypoint.sh"]
