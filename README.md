# sf-CLIENTE

Repositório Salesforce do cliente **CLIENTE**, mantido pela Datago.
Fonte de verdade dos metadados da org. Mudanças entram somente pelo **DevOps Center**.

| Item | Valor |
|---|---|
| Org de produção | `https://CLIENTE.my.salesforce.com` |
| Tipo de contrato | Projeto / AMS |
| Arquiteto responsável | Nome |
| Frentes ativas | PRJA, PRJB, PRJC |

## Como usar este template

1. No GitHub, clique em **Use this template** e crie o repositório `sf-<cliente>` na organização Datago-Salesforce (privado).
2. Troque `CLIENTE` neste README e no `sfdx-project.json`.
3. Ajuste o `manifest/package.xml` ao escopo do cliente.
4. Dê ao Team `sf-<cliente>` permissão **Write** e ao Team `arquitetos` permissão **Maintain**.
5. Rode a baseline: `./scripts/baseline.sh <alias-producao>`.
6. Conecte o repositório ao projeto no DevOps Center e configure o pipeline (docs/PIPELINE.md).
7. Preencha `docs/CONTEXT.md` com o vocabulário do cliente.

## Regras do repositório

- Ninguém faz push direto em `main` nem nos branches de estágio. Tudo passa pelo DevOps Center.
- Ninguém altera nada direto em UAT ou Produção.
- Acesso a dados e funcionalidades somente via Permission Set. Profiles ficam fora do repositório.
- Decisões de arquitetura difíceis de reverter viram ADR em `docs/adr/`.

## Estrutura

```
force-app/main/default/   metadados Salesforce (formato SFDX)
manifest/package.xml      escopo da baseline
scripts/baseline.sh       recuperação inicial da produção
config/                   definição de scratch org (opcional)
docs/CONVENCOES.md        padroes de nomenclatura e de trabalho
docs/PIPELINE.md          ambientes, cadencia e entrada/saida de pessoas
docs/CONTEXT.md           glossario do negócio do cliente
docs/adr/                 registros de decisão de arquitetura
.github/                  CODEOWNERS e template de PR
```
