#!/bin/bash

echo "íº€ Iniciando limpieza del proyecto..."

# Limpiar backend
echo "í·¹ Limpiando backend..."
cd backend
rm -rf node_modules package-lock.json
echo "âœ… Backend limpio"

# Limpiar frontend
echo "í·¹ Limpiando frontend..."
cd ../frontend/ecommerce-app
rm -rf node_modules package-lock.json dist
echo "âœ… Frontend limpio"

# Limpiar archivos de prueba
echo "í·¹ Limpiando archivos de prueba..."
cd ../backend
rm -f test-connection.js test-db.js
echo "âœ… Archivos de prueba eliminados"

# Limpiar cache de npm
echo "í·¹ Limpiando cache de npm..."
npm cache clean --force
echo "âœ… Cache limpio"

# Reinstalar dependencias
echo "í´„ Reinstalando dependencias..."
cd ../frontend/ecommerce-app
npm install
cd ../backend
npm install

echo "í¾‰ Limpieza completada exitosamente!"
echo "í´§ Ahora puedes reiniciar tu servidor:"
echo "   Backend: cd backend && npm run dev"
echo "   Frontend: cd frontend/ecommerce-app && ng serve"


