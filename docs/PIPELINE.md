# Pipeline e operação

## Ambientes

| Ambiente | Tipo de sandbox | Uso | Quem promove para ele |
|---|---|---|---|
| DEV-<NOME> | Developer (com source tracking) | desenvolvimento individual | o próprio admin |
| INT | Developer Pro | integração das frentes e testes | admins |
| UAT | Partial ou Full | homologação do cliente (estágio de bundling) | arquiteto |
| Produção | Produção | | arquiteto e backup |

AMS usa pipeline curto: DEV > UAT > Produção.

Pré-requisito: na produção, ativar "Enable Source Tracking in Developer and Developer Pro Sandboxes" antes de criar as sandboxes de desenvolvimento.

## Cadência

- INT: a qualquer momento.
- UAT: toda TERÇA (ajustar com o cliente).
- Produção: janela quinzenal acordada com o cliente.
- Refresh das sandboxes DEV após cada release em produção.
- Daily de conflitos: 10 minutos, revisando a matriz de propriedade (docs/CONVENCOES.md).

## Permissões

| Pessoa | GitHub | Salesforce (produção) |
|---|---|---|
| Arquiteto | Owner / Admin | DevOps Center Admin + Deployment Manager |
| Backup | Owner / Admin | Deployment Manager |
| Admins | Member, Write via Team `sf-<cliente>` | Limited Access - Free + DevOps Center User |

MFA obrigatorio no Salesforce e 2FA obrigatorio na organização GitHub.

## Entrada de pessoa no projeto

- [ ] Adicionar ao Team `sf-<cliente>` no GitHub
- [ ] Criar usuário na produção (Limited Access - Free) com DevOps Center User
- [ ] Criar sandbox DEV-<NOME> e usuário admin nela
- [ ] Conectar GitHub e ambiente de desenvolvimento no DevOps Center
- [ ] Apresentar CONVENCOES.md e PIPELINE.md

## Saída de pessoa do projeto (no mesmo dia)

- [ ] Remover do Team no GitHub (ou da organização)
- [ ] Desativar usuário na produção e nas sandboxes
- [ ] Reatribuir work items abertos
