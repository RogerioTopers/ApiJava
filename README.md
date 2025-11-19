# Demo API (Spring Boot)
[![Java CI](https://github.com/RogerioTopers/ApiJava/actions/workflows/maven.yml/badge.svg)](https://github.com/RogerioTopers/ApiJava/actions)

Projeto exemplo de uma API REST em Java usando Spring Boot.

# Demo API (Spring Boot)

Projeto exemplo de uma API REST em Java usando Spring Boot.

Funcionalidades:
- CRUD simples para recursos Todo (em memória)

Requisitos:
- Java 17+
- Maven 3.6+

Como executar (PowerShell):

```powershell
# instalar dependências/build
mvn clean package

# rodar aplicação
mvn spring-boot:run
# ou
java -jar target/demo-api-0.0.1-SNAPSHOT.jar
```

Testes:

```powershell
mvn test
```

Docker (opcional):

```powershell
docker build -t demo-api:latest .
docker run -p 8080:8080 demo-api:latest
```

Scripts úteis (Windows PowerShell):

- `build.ps1` — executa `mvn -B -e clean package` e falha com mensagens claras se `mvn` não estiver disponível.
- `run.ps1` — executa `mvn spring-boot:run` se `mvn` estiver disponível, senão tenta executar o `jar` em `target`.

CI / Modo online

- Adicione este repositório a um remote no GitHub e faça push. O workflow GitHub Actions em `.github/workflows/maven.yml` executará `mvn -B -e clean package` em cada push/PR.

Exemplo de comandos para publicar no GitHub (já com repositório criado):

```powershell
Set-Location -Path C:\caminho\para\workspace\java-api
git init
git add .
git commit -m "Initial project"
git remote add origin https://github.com/<seu-usuario>/<seu-repo>.git
git branch -M main
git push -u origin main
```

Endpoints principais:
- GET /api/todos
- GET /api/todos/{id}
- POST /api/todos
- PUT /api/todos/{id}
- DELETE /api/todos/{id}
- DELETE /api/todos

Observações:
- Este projeto usa um repositório em memória para simplicidade. Para produção, substitua por JPA/DB.

=======
# ApiJava
api de testes em java maven
