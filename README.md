# 📊 Portfólio de Validação de Dados & SQL para QA

Este repositório reúne um conjunto de scripts e consultas SQL avançadas focadas na validação de integridade, manipulação de dados estruturados e auditoria de bancos de dados relacionais. A capacidade de inspecionar diretamente o banco de dados e garantir a consistência das tabelas é uma habilidade indispensável para um Analista de QA moderno.

## 🛠️ Tecnologias Utilizadas
* **MySQL** (Motor de banco de dados relacional)
* **MySQL Workbench** (Ambiente de desenvolvimento integrado para queries)

## 🎯 Evidências Práticas & Cenários de Teste

### 1. Manipulação Dinâmica de Dados (CRUD & Sessão Segura)
Execução de inserções e atualizações simulando o fluxo de dados de uma aplicação, gerenciando explicitamente as travas do banco com segurança.
<!-- ARRASTE O ARQUIVO "fazendo um upgrad do salario para 8000.png" EXATAMENTE NA LINHA ABAIXO -->

<img width="697" height="641" alt="fazendo um upgrad do salario para 8000" src="https://github.com/user-attachments/assets/1ab393de-ca48-43f7-8c09-0a7bad4ee40b" />


### 2. Análise Temporal e Métricas de Negócio
Uso de funções nativas como `TIMESTAMPDIFF` combinadas com operações matemáticas dinâmicas para calcular tempo de empresa e projeções financeiras.
<!-- ARRASTE O ARQUIVO "Mostre o nome, o tempo de empresa (em anos), o salário e uma estimativa do total que cada pessoa ganhou, ordenando do menor tempo de empresa para o maior.” .png" EXATAMENTE NA LINHA ABAIXO -->

<img width="700" height="701" alt="Mostre o nome, o tempo de empresa (em anos), o salário e uma estimativa do total que cada pessoa ganhou, ordenando do menor tempo de empresa para o maior ” " src="https://github.com/user-attachments/assets/fbe33f9a-66b0-4c2c-8c20-663c4bceff30" />

### 3. Agrupamentos e Consolidação (Métricas de QA)
Agregação inteligente de registros usando `GROUP BY` e `COUNT` para validar o volume de dados injetados por categorias de cargos.
<!-- ARRASTE O ARQUIVO "Mostre cada cargo e quantas pessoas existem em cada cargo.” .png" EXATAMENTE NA LINHA ABAIXO -->
<img width="604" height="719" alt="Mostre cada cargo e quantas pessoas existem em cada cargo ” " src="https://github.com/user-attachments/assets/047b6017-bea6-43fb-85d8-49c648afdddf" />


### 4. Filtros Condicionais de Alta Precisão
Garantia de qualidade da massa de dados com cláusulas numéricas restritivas para auditorias rápidas de faixas salariais.
<!-- ARRASTE O ARQUIVO "conta todos os salarios maiores de 5000.png" EXATAMENTE NA LINHA ABAIXO -->
<img width="506" height="227" alt="conta todos os salarios maiores de 5000" src="https://github.com/user-attachments/assets/80c6d76d-2215-4f07-80b7-534af619918b" />


## 🚀 Principais Habilidades Demonstradas
* Escrita de queries complexas (DML e DQL).
* Validação de regras de negócio direto na camada de dados.
* Domínio de funções nativas de manipulação de strings, datas e agrupamentos matemáticos.
* Resolução prática de restrições de ambiente (Safe Updates)
