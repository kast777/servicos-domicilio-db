# 🏠 Gestão de Serviços ao Domicílio - Base de Dados

Este repositório contém o projeto prático desenvolvido para a unidade curricular de **Bases de Dados**. O sistema foi desenhado para gerir a interação entre prestadores de serviços domésticos (limpeza, canalização, eletricidade, etc.) e os seus clientes.

> **Classificação Final do Trabalho: 15 / 20**

---

## 👥 Autoria e Divisão de Trabalho

O projeto foi fruto de um trabalho de equipa, com a seguinte distribuição de responsabilidades:

* **Componente de Dados (Base de Dados):** Desenvolvida em **colaboração por ambos os elementos**. Trabalhámos em conjunto em todas as fases:
    * Modelação Entidade-Associação (EA).
    * Derivação para o Modelo Relacional.
    * Criação dos scripts SQL (DDL e DML) e desenvolvimento das queries de análise.
* **Componente de Software (Aplicação Java):** Desenvolvida na íntegra pelo **meu colega de grupo**. A aplicação está incluída para demonstrar a integração do sistema, embora o meu foco técnico tenha sido exclusivamente a camada de dados.

---

## 🛠️ Estrutura do Repositório

O projeto está organizado da seguinte forma para facilitar a navegação:

```text
📂 nome-do-repo
├── 📂 docs                 # Documentação e diagramas
│   ├── modelo_ea.png       # Diagrama Entidade-Associação
│   └── modelo_relacional.txt
├── 📂 sql                  # Scripts SQL para a base de dados
│   ├── 01_schema.sql       # Criação das tabelas e restrições (DDL)
│   ├── 02_data.sql         # Povoamento com dados de teste (DML)
│   └── 03_queries.sql      # Consultas do enunciado e queries extra
└── 📂 app                  # Código fonte da aplicação Java (Autoria: Colega)
```

## 🖼️ Modelação de Dados

Modelo Entidade-Associação (EA)
Abaixo encontra-se a representação visual da estrutura lógica planeada para o sistema:

(Nota: Caso a imagem não carregue, verifique o ficheiro na pasta /docs)

---

## 📝 Notas de Implementação e Aprendizagem

Este projeto representou a minha primeira exposição ao mundo das Bases de Dados Relacionais. Durante o processo, foram identificados os seguintes pontos:

Experiência Inicial: Sendo o primeiro contacto com SQL, o foco esteve na compreensão das formas normais e na integridade referencial.

Gestão via DBeaver: Algumas alterações pontuais na estrutura e correções de dados foram realizadas diretamente através da interface gráfica do DBeaver. Por este motivo, alguns comandos de manipulação intermédia não foram registados nos scripts de histórico, embora o estado final da base de dados esteja refletido no script 01_schema.sql.

Queries Relevantes: Além das consultas obrigatórias, foram desenvolvidas queries adicionais para extrair métricas de negócio, como por exemplo: o volume de faturação por tipo de serviço ou o ranking de prestadores melhor classificados.

---

## 🚀 Como Executar

Para replicar a base de dados localmente:

Crie um novo schema no seu motor de base de dados (ex: MySQL/PostgreSQL).

Execute o ficheiro sql/01_schema.sql para gerar as tabelas.

Execute o ficheiro sql/02_data.sql para inserir os dados de exemplo.

Utilize o ficheiro sql/03_queries.sql para testar as funcionalidades e relatórios.

---
