#!/bin/bash
echo "Iniciando Ollama..."
ollama serve &
OLLAMA_PID=$!

echo "Aguardando Ollama iniciar..."
for i in {1..60}; do
    if curl -s http://localhost:11434/api/tags > /dev/null 2>&1; then
        echo "Ollama online!"
        break
    fi
    sleep 1
done

echo "Criando modelo personalizado: rhezinha..."
ollama create rhezinha -f Modelfile

echo "Iniciando Rhezinha (Flask)..."
gunicorn --bind 0.0.0.0:5000 app:app