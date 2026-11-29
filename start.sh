
#!/usr/bin/env bash

set -e

echo "Preparando o AsseTrack..."

echo "Criando link do armazenamento..."
php artisan storage:link --force

echo "Executando migracoes do banco de dados..."
php artisan migrate --force

echo "Iniciando servidor Apache..."
exec apache2-foreground
