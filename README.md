# Sistema de Banco de Dados - Livraria
Projeto de modelagem e implementação de banco de dados para sistema de livraria, utilizando MySQL Workbench. Inclui DER, normalização, criação de tabelas, chaves primárias e estrangeiras, além de controle de vendas e movimentação de estoque.

## Entidades
- Usuario
- Cliente
- Livro
- Venda
- Item_Venda
- Mov_Estoque

## Funcionalidades
- Controle de vendas
- Controle de estoque
- Registro de movimentações

## Tecnologias
- MySQL
- MySQL Workbench

## Autor
Léo Queiroz de Lima


## Etapa 3 — dados e consultas

A etapa de alimentação, consultas, atualização e exclusão está disponível em [etapa3/01_laboratorio.sql](etapa3/01_laboratorio.sql). Execute uma única vez, em MySQL 8, pelo Workbench ou cliente mysql. Ela cria uma base de demonstração nova chamada `lerbem_etapa3_demo`, sem apagar ou migrar a base antiga `mydb` usada no modelo da Etapa 2.

O laboratório contém as seis entidades, dados fictícios, filtros e junções, atualizações e exclusões na ordem das chaves estrangeiras. A normalização de nomes e os testes estão descritos em [docs/validacao-etapa3.md](docs/validacao-etapa3.md).

### Correções para publicação

- Removida a exclusão automática do banco na instalação.
- E-mails de exemplo substituídos por endereços do domínio reservado example.test.
- Removidas senhas em texto claro; `senha_hash` permanece NULL, pois não há login implementado.
- Total líquido de venda recalculado após alterações de itens e descontos.
- A regra de total usa o valor unitário histórico do item; atualizar o preço de catálogo não reescreve a venda anterior.

Esta etapa é um exercício SQL de manutenção e integridade, não um sistema de contabilidade ou autenticação de produção. As operações DELETE são demonstrações acadêmicas com dados de laboratório.


## Repetir as verificações

O workflow usa um serviço MySQL descartável. A senha visível no YAML é exclusiva desse contêiner de CI, sem relação com suas contas locais. Para testar manualmente, use uma instância isolada, configure MYSQL_HOST, MYSQL_PORT, MYSQL_USER e, se necessário, MYSQL_PWD no ambiente e execute `python tests/verificar.py`. A importação requer bases novas; o teste não apaga bases que já existam.
