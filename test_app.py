from app import app
# Testes para verificar os endpoints da aplicação Flask
def test_health():
    client = app.test_client()
    response = client.get('/health')
    assert response.status_code == 200
    assert response.json["status"] == "healthy"
# teste para verificar o endpoint raiz da aplicação Flask
def test_index():
    client = app.test_client()
    response = client.get('/')
    assert response.status_code == 200