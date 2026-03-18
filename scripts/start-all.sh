#!/bin/bash
echo "🚀 Iniciando Samsung MDM Removal Tool..."

# Iniciar backend en segundo plano
cd backend
npm run start > backend.log 2>&1 &
echo "✅ Backend iniciado en puerto 3001"

# Iniciar frontend en segundo plano
cd ../frontend
npm start > frontend.log 2>&1 &
echo "✅ Frontend iniciado en puerto 3000"

# Iniciar dashboard en segundo plano
cd ../dashboard
npm start > dashboard.log 2>&1 &
echo "✅ Dashboard iniciado en puerto 3002"

echo "⏳ Esperando a que los servicios estén listos..."
sleep 10

echo "🎉 Todo listo. Accede a las aplicaciones:"
echo "📱 Frontend: http://localhost:3000"
echo "📊 Dashboard: http://localhost:3002"
echo "🔗 Backend API: http://localhost:3001"
