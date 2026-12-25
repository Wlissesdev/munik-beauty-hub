# Munik Beauty Hub — Security baseline

## Dados tratados
O sistema pode armazenar nomes, telefones, e-mails, datas de nascimento, observações de clientes, agenda, serviços e histórico comercial. Considere esses dados pessoais e mantenha acesso por conta/tenant.

## Controles no código
- Supabase Row Level Security habilitado nas tabelas principais.
- Políticas de acesso por user_id para clientes, serviços, agenda, histórico, produtos e perfis privados.
- Migração adicional valida que agendamentos e histórico referenciem clientes/serviços do mesmo tenant.
- Nenhuma credencial de service_role deve ser usada no navegador.

## Rollout pendente
- A migração supabase/migrations/20261225110000_harden_tenant_relationships.sql foi criada no GitHub, mas não foi aplicada ao Supabase.
- Teste com duas contas separadas em um projeto Supabase de staging antes de produção.
- Cadastre SUPABASE_URL e SUPABASE_ANON_KEY como variáveis públicas de Vite somente se o projeto ainda usar import.meta.env; nunca coloque service_role no frontend.
- Revise permissões de Storage, autenticação e políticas adicionais antes de publicar.

Este documento não é certificação e não afirma que a instância de produção já recebeu as políticas.
