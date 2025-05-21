#!/bin/bash

# Variables - Customize these
RESOURCE_GROUP="rg-database"
LOCATION="brazilsouth"
SQL_SERVER_NAME="rm55555"           # must be globally unique
SQL_ADMIN_USER="admin_fiap"
SQL_ADMIN_PASS="StrongP@ssword123"
SQL_DB_NAME="extremedb"
IP_ADDRESS="0.0.0.0"   # Optional - use your IP or 0.0.0.0 to allow all (not recommended)

# 1. Create resource group (if it doesn't exist)
az group create \
  --name $RESOURCE_GROUP \
  --location $LOCATION

# 2. Create SQL Server
az sql server create \
  --name $SQL_SERVER_NAME \
  --resource-group $RESOURCE_GROUP \
  --location $LOCATION \
  --admin-user $SQL_ADMIN_USER \
  --admin-password $SQL_ADMIN_PASS

# 3. Create SQL Database
az sql db create \
  --resource-group $RESOURCE_GROUP \
  --server $SQL_SERVER_NAME \
  --name $SQL_DB_NAME \
  --service-objective S0 \
  --backup-storage-redundancy Local

# 4. Set firewall rule to allow Azure services and your IP
az sql server firewall-rule create \
  --resource-group $RESOURCE_GROUP \
  --server $SQL_SERVER_NAME \
  --name AllowYourIP \
  --start-ip-address $IP_ADDRESS \
  --end-ip-address $IP_ADDRESS