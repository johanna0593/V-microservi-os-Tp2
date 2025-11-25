# 🧩 TP2 – Microsserviços (Produto-Service | Pedido-Service)

Este repositório contém os dois microsserviços desenvolvidos na disciplina, organizados dentro da pasta `Tp2/`:

Tp2/
├── produto-service/
└── pedido-service/

markdown
Copiar código

Cada microsserviço segue o padrão de arquitetura orientada a serviços (SOA/Microsserviços), utilizando **Spring Boot** e **Eureka** para descoberta de serviços.

---

# ✅ **Parte 3 — Implementação do Produto-Service**

O **Produto-Service** é responsável por gerenciar os produtos cadastrados na aplicação.  
Ele expõe endpoints REST para criação, consulta e listagem de produtos.

### **Tecnologias utilizadas**
- Java 17  
- Spring Boot  
- Spring Web  
- Spring Data JPA  
- H2 Database  
- Lombok  
- Eureka Client  

### **Funcionalidades**
- **Cadastrar produtos**  
- **Listar produtos**  
- **Buscar produto por ID**

### **Principais arquivos**
- `Produto.java` – Entity  
- `ProdutoRepository.java` – Repository  
- `ProdutoService.java` – Regras de negócio  
- `ProdutoController.java` – Endpoints REST  

### **Exemplo de endpoint**
GET /produtos

markdown
Copiar código

---

# ✅ **Parte 4 — Implementação do Pedido-Service**

O **Pedido-Service** é o microsserviço responsável pela criação e consulta de pedidos.  
Ele consome o **Produto-Service** via REST para validar se o produto existe antes de criar o pedido.

### **Tecnologias utilizadas**
- Java 17  
- Spring Boot  
- Spring Web  
- Spring Data JPA  
- Lombok  
- Eureka Client  
- RestTemplate / WebClient (dependendo da implementação usada)

### **Funcionalidades**
- **Criar pedidos** (com validação de produto no Produto-Service)  
- **Listar pedidos**  
- **Buscar pedido por ID**

### **Fluxo da criação de pedido**
1. O cliente envia um POST com dados do pedido.  
2. O Pedido-Service chama o Produto-Service para verificar o produto.  
3. Caso exista, o pedido é salvo.  
4. Caso não exista, um erro é retornado.

### **Exemplo de endpoint**
POST /pedidos

csharp
Copiar código

### **Integração com Produto-Service**
Chamando o Produto-Service dentro do Pedido-Service:
```java
Produto produto = restTemplate
  .getForObject("http://produto-service/produtos/" + produtoId, Produto.class);
📡 Descoberta de Serviços com Eureka
Ambos os microsserviços utilizam o Eureka para se registrarem automaticamente:

bash
Copiar código
eureka.client.serviceUrl.defaultZone=http://localhost:8761/eureka
produto-service registra como PRODUTO-SERVICE

pedido-service registra como PEDIDO-SERVICE

Isso permite que um serviço encontre o outro sem precisar de IP fixo ou porta.

▶️ Como executar os serviços
Suba o Eureka Server (caso exista no seu projeto).

Suba o produto-service.

Suba o pedido-service.

Teste os endpoints no Postman, Insomnia ou navegador.

📁 Estrutura do Repositório
css
Copiar código
Tp2/
 ├── produto-service/
 │    ├── src/
 │    ├── pom.xml
 │    └── README.md (opcional)
 │
 └── pedido-service/
      ├── src/
      ├── pom.xml
      └── README.md (opcional)
📝 Autora
Johanna Liliana Liza Herrera
