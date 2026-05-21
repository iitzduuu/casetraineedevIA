from flask import Flask, jsonify
from datetime import datetime
# Criando a aplicação Flask
app = Flask(__name__)
# erndpoint de saúde para verificar se a aplicação está rodando corretamente
@app.route('/health')
def health():
    return jsonify({
        "status": "healthy",
        "timestamp": datetime.utcnow().isoformat(),
        "version": "1.0.0"
    })
# endpoint raiz para fornecer uma mensagem de boas-vindas
@app.route('/')
def index():
    return jsonify({"message": "Trainee DevOps API"})
# rodando a aplicação Flask
if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)