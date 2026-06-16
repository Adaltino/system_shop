# System Shop

System Shop é uma aplicação de e-commerce desenvolvida com Ruby on Rails.
O projeto permite cadastro de usuários, gerenciamento de produtos, carrinho de compras, criação de pedidos e integração com um gateway de pagamento externo.

## Funcionalidades

* Cadastro e autenticação de usuários
* Catálogo de produtos
* Carrinho de compras
* Checkout
* Pagamento via PIX
* Pagamento via cartão de débito
* Pagamento via cartão de crédito
* Histórico de pedidos
* Atualização automática do status do pedido

## Arquitetura

O projeto utiliza uma arquitetura baseada em serviços.
System Shop → Payment Service → Bank Service

## Tecnologias

* Ruby on Rails 8
* PostgreSQL
* Sidekiq / Active Job
* Turbo
* Stimulus
* TailwindCSS
* Faraday

## Fluxo de Pagamento

1. Cliente finaliza a compra.
2. System Shop cria o pedido.
3. Payment Service processa o pagamento.
4. Bank Service valida e executa a transação.
5. Payment Service atualiza o status.
6. System Shop recebe a confirmação.

## Env
```
PAYMENT_API_URL=http://localhost:3001/payments

PAYMENT_API_TOKEN=your-token

SHOP_API_TOKEN=your-token
```

## Executando o Projeto

```bash
bundle install
bin/rails db:create
bin/rails db:migrate
bin/rails s
bundle exec sidekiq
```

## Projeto Relacionado

* Payment Service
* Bank Service

## Melhorias Futuras

* Adicionar Docker e Docker Compose para execução completa do ambiente.
* Melhorar a interface do checkout e da página de pedidos.
* Exibir notificações de sucesso e erro de forma mais amigável.
* Implementar atualização automática do status do pedido utilizando Turbo Streams.
* Implementar cancelamento de pedidos.
* Criar fluxo de devolução e estorno.
* Implementar reserva de estoque durante pagamentos pendentes.
* Melhorar tratamento de erros durante integrações com serviços externos.
* Adicionar testes de integração para o fluxo completo de compra.
* Configurar pipeline de CI/CD.