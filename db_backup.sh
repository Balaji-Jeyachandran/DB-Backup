#!/bin/bash

# Configurations
CONTAINER_NAME="kaveri-app-db-1"
DB_NAME="kaveri"
DB_USER="root"
DB_PASSWORD=$(cat ~/.kaveri_db_pass)
LOCAL_PATH="/tmp"
DATE=$(date +%F)
BACKUP_FILE="${DB_NAME}_backup_${DATE}.sql"
COMPRESSED_FILE="${BACKUP_FILE}.gz"

# Start backup
echo "Starting backup for database '$DB_NAME'..."

docker exec $CONTAINER_NAME sh -c "exec mysqldump \
  -u$DB_USER \
  -p$DB_PASSWORD \
  --databases $DB_NAME \
  --single-transaction \
  --quick" > $LOCAL_PATH/$BACKUP_FILE

# Compress the backup
gzip -f $LOCAL_PATH/$BACKUP_FILE

# Done
echo "Backup completed!"
echo "Backup file: $LOCAL_PATH/$COMPRESSED_FILE"