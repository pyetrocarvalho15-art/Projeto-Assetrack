
#!/usr/bin/env bash

set -e

echo "Preparando o AsseTrack..."

echo "Criando link do armazenamento..."
php artisan storage:link --force

echo "Executando migracoes do banco de dados..."
php artisan migrate --force

echo "Verificando erros do Laravel..."
if [ -f storage/logs/laravel.log ]; then
    tail -n 80 storage/logs/laravel.log
else
    echo "Arquivo de log ainda nao existe."
fi

echo "Iniciando servidor Apache..."
exec apache2-foreground
