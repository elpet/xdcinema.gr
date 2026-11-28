#!/bin/sh
# Εκκίνηση: φάκελοι storage (volume), cache ρυθμίσεων/διαδρομών/views, μετά Apache.
set -e
cd /var/www/xdcinema
mkdir -p storage/framework/cache/data storage/framework/sessions storage/framework/views storage/logs storage/app/public
chown -R www-data:www-data storage bootstrap/cache
su -s /bin/sh www-data -c "php artisan package:discover --ansi && php artisan config:cache && php artisan route:cache && php artisan view:cache"
exec apache2-foreground
