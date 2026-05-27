#!/usr/bin/env bash
# Script de build para Render.com
set -o errexit

# Instalar dependencias Ruby
bundle install

# Instalar dependencias Node (Tailwind CSS)
npm install

# Compilar CSS con Tailwind
npm run build:css

# Precompilar assets
bundle exec rails assets:precompile

# Ejecutar migraciones
bundle exec rails db:migrate

# Crear datos iniciales solo si la BD está vacía
bundle exec rails db:seed
