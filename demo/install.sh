#!/bin/bash

touch FIRST_INSTALL

php vendor/bin/typo3 setup --force --no-interaction \
    --driver="mysqli" --host="db" --port="3306" \
    --dbname="$MYSQL_DATABASE" --username="$MYSQL_USER" --password="$MYSQL_PASSWORD" \
    --admin-username="$TYPO3_USER" --admin-user-password="$TYPO3_PASSWORD" \
    --create-site="https://$APACHE_DOMAIN/" --admin-email="admin@$APACHE_DOMAIN" \
    --project-name="$COMPOSE_PROJECT_NAME" --server-type="apache"

touch var/transient/ENABLE_INSTALL_TOOL

php vendor/bin/typo3 cache:flush

chown -R www-data:www-data /var/www/html
